// Sınavist — Apple ile Giriş yetkisini iptal eden Edge Function (TASK-192).
//
// Hesap silinmeden ÖNCE istemci (mobil `accountDeletionRemoteProvider`, web
// `deleteOwnAccountAction`) bu fonksiyonu kullanıcının kendi oturum jetonuyla çağırır.
// Fonksiyon, `public.apple_oauth_tokens` tablosundaki refresh token'ı service role ile
// okur, Apple'ın `POST /auth/revoke` uç noktasına gönderir ve başarılıysa satırı siler.
//
// Gizli değişkenler (Dashboard → Edge Functions → Secrets):
//   APPLE_TEAM_ID       Apple Developer hesabının Team ID'si (10 karakter)
//   APPLE_KEY_ID        Sign in with Apple anahtarının Key ID'si
//   APPLE_PRIVATE_KEY   .p8 dosyasının tam içeriği (BEGIN/END satırları dahil)
//   APPLE_CLIENT_ID     Jetonu veren istemci: OAuth akışında Services ID
//                       (ör. com.omer.kadro.signin)
// SUPABASE_URL, SUPABASE_ANON_KEY ve SUPABASE_SERVICE_ROLE_KEY platformca verilir.
//
// Yanıt her zaman JSON'dur: { revoked: boolean, reason?: string }.
// Gizli değişkenler girilmemişse 200 + reason "not_configured" döner; istemciler
// silmeyi engellemez (iptal "en iyi çaba" ile yapılır, KVKK silme hakkı öncelikli).

import { createClient } from "jsr:@supabase/supabase-js@2";

const APPLE_REVOKE_URL = "https://appleid.apple.com/auth/revoke";

function json(body: Record<string, unknown>, status = 200): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "Content-Type": "application/json" },
  });
}

function base64Url(bytes: Uint8Array | string): string {
  const data =
    typeof bytes === "string" ? new TextEncoder().encode(bytes) : bytes;
  let binary = "";
  for (const b of data) binary += String.fromCharCode(b);
  return btoa(binary).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/, "");
}

/** .p8 (PKCS#8 PEM) içeriğini ES256 imzalama anahtarına çevirir. */
async function importApplePrivateKey(pem: string): Promise<CryptoKey> {
  const body = pem
    .replace(/-----BEGIN PRIVATE KEY-----/, "")
    .replace(/-----END PRIVATE KEY-----/, "")
    .replace(/\\n/g, "")
    .replace(/\s+/g, "");
  const der = Uint8Array.from(atob(body), (c) => c.charCodeAt(0));
  return await crypto.subtle.importKey(
    "pkcs8",
    der,
    { name: "ECDSA", namedCurve: "P-256" },
    false,
    ["sign"],
  );
}

/**
 * Apple'ın istediği "client secret": ES256 ile imzalanmış kısa ömürlü JWT.
 * Web Crypto ECDSA imzası zaten JWS'in beklediği ham r||s (64 bayt) biçimindedir.
 */
async function buildClientSecret(opts: {
  teamId: string;
  keyId: string;
  clientId: string;
  privateKeyPem: string;
}): Promise<string> {
  const now = Math.floor(Date.now() / 1000);
  const header = base64Url(JSON.stringify({ alg: "ES256", kid: opts.keyId }));
  const payload = base64Url(
    JSON.stringify({
      iss: opts.teamId,
      iat: now,
      exp: now + 300,
      aud: "https://appleid.apple.com",
      sub: opts.clientId,
    }),
  );
  const key = await importApplePrivateKey(opts.privateKeyPem);
  const signature = await crypto.subtle.sign(
    { name: "ECDSA", hash: "SHA-256" },
    key,
    new TextEncoder().encode(`${header}.${payload}`),
  );
  return `${header}.${payload}.${base64Url(new Uint8Array(signature))}`;
}

Deno.serve(async (req) => {
  if (req.method !== "POST") {
    return json({ revoked: false, reason: "method_not_allowed" }, 405);
  }

  const authHeader = req.headers.get("Authorization");
  if (!authHeader) {
    return json({ revoked: false, reason: "unauthorized" }, 401);
  }

  const supabaseUrl = Deno.env.get("SUPABASE_URL")!;
  const anonKey = Deno.env.get("SUPABASE_ANON_KEY")!;
  const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;

  // 1) Çağıranın kimliği: yalnızca kendi jetonunu iptal ettirebilir.
  const userClient = createClient(supabaseUrl, anonKey, {
    global: { headers: { Authorization: authHeader } },
    auth: { persistSession: false },
  });
  const {
    data: { user },
    error: userError,
  } = await userClient.auth.getUser();
  if (userError || !user) {
    return json({ revoked: false, reason: "unauthorized" }, 401);
  }

  const admin = createClient(supabaseUrl, serviceKey, {
    auth: { persistSession: false },
  });

  // 2) Saklanan jeton
  const { data: row, error: rowError } = await admin
    .from("apple_oauth_tokens")
    .select("refresh_token")
    .eq("user_id", user.id)
    .maybeSingle();
  if (rowError) {
    console.error("[revoke-apple-token] jeton okunamadı:", rowError.message);
    return json({ revoked: false, reason: "token_lookup_failed" }, 500);
  }
  if (!row) {
    return json({ revoked: false, reason: "no_token" });
  }

  // 3) Apple anahtarları
  const teamId = Deno.env.get("APPLE_TEAM_ID");
  const keyId = Deno.env.get("APPLE_KEY_ID");
  const privateKeyPem = Deno.env.get("APPLE_PRIVATE_KEY");
  const clientId = Deno.env.get("APPLE_CLIENT_ID");
  if (!teamId || !keyId || !privateKeyPem || !clientId) {
    console.warn("[revoke-apple-token] Apple gizli değişkenleri tanımlı değil.");
    return json({ revoked: false, reason: "not_configured" });
  }

  // 4) Apple'a iptal isteği
  let clientSecret: string;
  try {
    clientSecret = await buildClientSecret({
      teamId,
      keyId,
      clientId,
      privateKeyPem,
    });
  } catch (e) {
    console.error("[revoke-apple-token] client secret üretilemedi:", e);
    return json({ revoked: false, reason: "bad_private_key" }, 500);
  }

  const response = await fetch(APPLE_REVOKE_URL, {
    method: "POST",
    headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body: new URLSearchParams({
      client_id: clientId,
      client_secret: clientSecret,
      token: row.refresh_token,
      token_type_hint: "refresh_token",
    }),
  });

  if (!response.ok) {
    const detail = await response.text();
    console.error(
      "[revoke-apple-token] Apple iptali başarısız:",
      response.status,
      detail,
    );
    return json({ revoked: false, reason: "apple_rejected" }, 502);
  }

  // 5) İptal edildi; jetonu tut(ma)
  await admin.from("apple_oauth_tokens").delete().eq("user_id", user.id);
  return json({ revoked: true });
});
