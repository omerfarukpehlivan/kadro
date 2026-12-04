# Apple ile Giriş — Kurulum Rehberi (TASK-188)

Kod tarafı hazır: mobil (`AuthNotifier.signInWithApple`, giriş ekranındaki "Apple ile Devam Et") ve web (`auth-form.tsx`). İkisi de Supabase'in OAuth akışını kullanır; iPhone'da Apple ile açılan hesap Android tablette ve web'de aynı düğmeyle açılır. Aşağıdaki adımlar Apple ve Supabase panellerinde **senin** yapacağın ayarlardır. Bunlar yapılmadan düğme "Apple ile giriş hatası" verir.

> Neden yerel (native) Apple sayfası değil de OAuth? Yerel akış `com.apple.developer.applesignin` yetkisi ister; ücretli Apple Developer hesabı ve bu yetkiyle imzalanmış profil olmadan iOS derlemesi cihazda imzalanamaz. OAuth akışı yetki istemez ve üç platformda aynı çalışır. App Store incelemesinde yerel akış istenirse `sign_in_with_apple` paketiyle `signInWithIdToken` yoluna geçilir (ayrı görev).

## 1. Apple Developer (developer.apple.com → Certificates, Identifiers & Profiles)
1. **App ID** (`com.omer.kadro`): Capabilities'te **Sign In with Apple**'ı işaretle.
2. **Services ID** oluştur (ör. `com.omer.kadro.signin`). Bu kimlik, web/OAuth akışının "client ID"sidir.
   - Sign In with Apple'ı aç → **Configure**:
     - Primary App ID: `com.omer.kadro`
     - Domains: `axfxciyuvcdbavhzsfwu.supabase.co` (ve web yayına girince `sinavist.app`)
     - Return URLs: `https://axfxciyuvcdbavhzsfwu.supabase.co/auth/v1/callback`
3. **Keys** → yeni anahtar → **Sign In with Apple** → Primary App ID `com.omer.kadro` → `.p8` dosyasını indir (bir kez indirilebilir). **Key ID** ve hesabın **Team ID**'sini not et.

## 2. Supabase Dashboard (Authentication → Providers → Apple)
1. Apple sağlayıcısını **Enable** et.
2. **Client IDs**: Services ID (`com.omer.kadro.signin`) ve App ID (`com.omer.kadro`), virgülle.
3. **Secret Key**: Supabase'in Apple sayfasındaki araçla Team ID + Key ID + `.p8` içeriğinden üretilen JWT'yi yapıştır. Bu anahtar en fazla 6 ay geçerlidir; süresi dolmadan yenilenmeli (takvime not düş).
4. **Authentication → URL Configuration → Redirect URLs** listesinde şunlar olmalı (Google için eklenenler yeterli):
   - `com.omer.kadro://login-callback`
   - `https://sinavist.app/auth/callback` (web yayına girince) ve yerel geliştirme için `http://localhost:3000/auth/callback`

## 3. Doğrulama
- Web: `/giris` → "Apple ile Devam Et" → Apple sayfası → panel.
- Mobil: giriş ekranı → "Apple ile Devam Et" → tarayıcı sayfası → uygulamaya dönüş.
- İlk girişte Apple adı yalnızca bir kez gönderir; Supabase bunu `full_name` olarak saklar ve ana sayfa "Günaydın, <ad>" selamında kullanılır. Kullanıcı e-postasını gizlerse adres `@privaterelay.appleid.com` olur; bu normaldir.
- Apple, hesap silme kuralı gereği kullanıcı uygulamadan hesabını sildiğinde Apple bağlantısının da iptal edilmesini bekler; ileride Apple REST API ile token iptali eklenecek (yayın öncesi kontrol listesine not).
