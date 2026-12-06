# Apple ile Giriş — Kurulum Rehberi (TASK-188)

Kod tarafı hazır: mobil (`AuthNotifier.signInWithApple`, giriş ekranındaki "Apple ile Devam Et") ve web (`auth-form.tsx`). İkisi de Supabase'in OAuth akışını kullanır; iPhone'da Apple ile açılan hesap Android tablette ve web'de aynı düğmeyle açılır. Aşağıdaki adımlar Apple ve Supabase panellerinde **senin** yapacağın ayarlardır. Bunlar yapılmadan düğme "Apple ile giriş hatası" verir.

> Neden yerel (native) Apple sayfası değil de OAuth? Yerel akış `com.apple.developer.applesignin` yetkisi ister; ücretli Apple Developer hesabı ve bu yetkiyle imzalanmış profil olmadan iOS derlemesi cihazda imzalanamaz. OAuth akışı yetki istemez ve üç platformda aynı çalışır. App Store incelemesinde yerel akış istenirse `sign_in_with_apple` paketiyle `signInWithIdToken` yoluna geçilir (ayrı görev).

## 1. Apple Developer (developer.apple.com → Certificates, Identifiers & Profiles)
1. **App ID** (`com.sinavist.app`): Capabilities'te **Sign In with Apple**'ı işaretle.
2. **Services ID** oluştur (ör. `com.sinavist.app.signin`). Bu kimlik, web/OAuth akışının "client ID"sidir.
   - Sign In with Apple'ı aç → **Configure**:
     - Primary App ID: `com.sinavist.app`
     - Domains: `axfxciyuvcdbavhzsfwu.supabase.co` (ve web yayına girince `sinavist.com.tr`)
     - Return URLs: `https://axfxciyuvcdbavhzsfwu.supabase.co/auth/v1/callback`
3. **Keys** → yeni anahtar → **Sign In with Apple** → Primary App ID `com.sinavist.app` → `.p8` dosyasını indir (bir kez indirilebilir). **Key ID** ve hesabın **Team ID**'sini not et.

## 2. Supabase Dashboard (Authentication → Providers → Apple)
1. Apple sağlayıcısını **Enable** et.
2. **Client IDs**: Services ID (`com.sinavist.app.signin`) ve App ID (`com.sinavist.app`), virgülle.
3. **Secret Key**: Supabase'in Apple sayfasındaki araçla Team ID + Key ID + `.p8` içeriğinden üretilen JWT'yi yapıştır. Bu anahtar en fazla 6 ay geçerlidir; süresi dolmadan yenilenmeli (takvime not düş).
4. **Authentication → URL Configuration → Redirect URLs** listesinde şunlar olmalı (Google için eklenenler yeterli):
   - `com.sinavist.app://login-callback`
   - `https://sinavist.com.tr/auth/callback` (web yayına girince) ve yerel geliştirme için `http://localhost:3000/auth/callback`

## 3. Doğrulama
- Web: `/giris` → "Apple ile Devam Et" → Apple sayfası → panel.
- Mobil: giriş ekranı → "Apple ile Devam Et" → tarayıcı sayfası → uygulamaya dönüş.
- İlk girişte Apple adı yalnızca bir kez gönderir; Supabase bunu `full_name` olarak saklar ve ana sayfa "Günaydın, <ad>" selamında kullanılır. Kullanıcı e-postasını gizlerse adres `@privaterelay.appleid.com` olur; bu normaldir.
- Apple, hesap silme kuralı gereği kullanıcı uygulamadan hesabını sildiğinde Apple bağlantısının da iptal edilmesini bekler; bu TASK-192 ile kodlandı, kurulumu aşağıda.

## 4. Hesap silmede Apple yetkisinin iptali (TASK-192)
Kod hazır: girişte Apple refresh token'ı saklanır, hesap silinmeden önce `revoke-apple-token` fonksiyonu Apple'a iptal gönderir. Ayarlar yapılmadan da silme çalışır; yalnızca Apple tarafındaki iptal atlanır.
1. **SQL:** `docs/supabase_migrations/20_apple_token_revocation.sql` dosyasını SQL Editor'de çalıştır.
2. **Fonksiyonu yayınla:** depo kökünde (`kadro/`) Supabase CLI ile:
   ```bash
   supabase functions deploy revoke-apple-token --project-ref axfxciyuvcdbavhzsfwu
   ```
   (CLI yoksa: Dashboard → Edge Functions → *Deploy a new function* → ad `revoke-apple-token`, içerik `supabase/functions/revoke-apple-token/index.ts`.) "Verify JWT" açık kalmalı.
3. **Gizli değişkenler** (Dashboard → Edge Functions → Secrets):
   - `APPLE_TEAM_ID`: Team ID
   - `APPLE_KEY_ID`: §1.3'teki anahtarın Key ID'si
   - `APPLE_PRIVATE_KEY`: `.p8` dosyasının tam içeriği (BEGIN/END satırları dahil)
   - `APPLE_CLIENT_ID`: Services ID (`com.sinavist.app.signin`), yani Supabase Apple sağlayıcısındaki ilk Client ID
4. **Doğrulama:** Apple ile giriş yapılmış bir deneme hesabını sil → Edge Function günlüğünde hata olmamalı ve appleid.apple.com → *Apple ile Giriş Yap* listesinde Sınavist görünmemeli.
