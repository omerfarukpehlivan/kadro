import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Apple ile Giriş yapan kullanıcılar için hesap silmede Apple yetkisinin iptali
/// (App Store İnceleme Kuralı 5.1.1(v), TASK-192).
///
/// Akış: Apple ile girişte Supabase oturumu Apple'ın refresh token'ını yalnızca bir
/// kez verir ([Session.providerRefreshToken]); bu jeton istemcinin okuyamadığı
/// `apple_oauth_tokens` tablosuna `store_apple_refresh_token` RPC'siyle yazılır.
/// Hesap silinmeden hemen önce `revoke-apple-token` Edge Function'ı jetonu Apple'a
/// iptal ettirir.
///
/// Web/Angular benzetmesi: Bileşenlerden bağımsız, yalnızca HTTP çağrısı yapan
/// küçük bir `@Injectable` servis gibidir.
class AppleTokenRevocation {
  const AppleTokenRevocation._();

  /// Kullanıcının hesabına bağlı bir Apple kimliği var mı?
  static bool isAppleUser(User? user) {
    if (user == null) return false;
    final identities = user.identities ?? const <UserIdentity>[];
    if (identities.any((i) => i.provider == 'apple')) return true;
    final providers = user.appMetadata['providers'];
    if (providers is List && providers.contains('apple')) return true;
    return user.appMetadata['provider'] == 'apple';
  }

  /// Apple ile girişten hemen sonra refresh token'ı sunucuda saklar.
  ///
  /// Hata girişi bozmamalı; yalnızca kaydedilir.
  static Future<void> storeRefreshToken(
    SupabaseClient client,
    Session session,
  ) async {
    final token = session.providerRefreshToken;
    if (token == null || token.isEmpty) return;
    if (!isAppleUser(session.user)) return;
    try {
      await client.rpc('store_apple_refresh_token', params: {'p_token': token});
    } catch (e) {
      debugPrint('store_apple_refresh_token hatası: $e');
    }
  }

  /// Hesap silinmeden önce Apple yetkisini iptal ettirir.
  ///
  /// "En iyi çaba" ile çalışır: iptal başarısız olsa bile kullanıcının KVKK silme
  /// hakkı engellenmez, hata yalnızca kaydedilir.
  static Future<void> revokeBeforeDeletion(SupabaseClient client) async {
    if (!isAppleUser(client.auth.currentUser)) return;
    try {
      await client.functions.invoke('revoke-apple-token');
    } catch (e) {
      debugPrint('revoke-apple-token hatası: $e');
    }
  }
}
