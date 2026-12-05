-- =============================================================================
-- Sınavist (iç ad: Kadro) — Apple ile Giriş: Hesap Silmede Apple Yetkisinin İptali
-- Dosya: docs/supabase_migrations/20_apple_token_revocation.sql
-- Görev: TASK-192 (Ortak Sözleşme)
--
-- Neden?
--   App Store İnceleme Kuralı 5.1.1(v): "Apple ile Giriş" sunan uygulama, kullanıcı
--   hesabını sildiğinde Apple REST API ile (`POST https://appleid.apple.com/auth/revoke`)
--   kullanıcının Apple yetkisini de iptal etmelidir. İptal için Apple'ın oturum açışta
--   verdiği refresh token gerekir; Supabase bu jetonu yalnızca giriş anında
--   (`provider_refresh_token`) istemciye bir kez verir, sonra saklamaz.
--
-- Ne Yapar?
--   1. public.apple_oauth_tokens: kullanıcı başına tek satır Apple refresh token.
--      RLS açık ve HİÇ politika yok: istemci (anon / authenticated) satırı okuyamaz,
--      yazamaz. Yalnızca aşağıdaki SECURITY DEFINER RPC yazar, yalnızca
--      `revoke-apple-token` Edge Function'ı (service role) okur ve siler.
--   2. public.store_apple_refresh_token(p_token): Apple ile girişten hemen sonra
--      istemci çağırır. Kullanıcının gerçekten Apple kimliği yoksa sessizce yok sayar.
--   3. auth.users silinince satır ON DELETE CASCADE ile kendiliğinden gider; bu yüzden
--      istemciler iptali `delete_user_account()` ÇAĞRISINDAN ÖNCE yapar.
--
-- Çalıştırma: Supabase Dashboard → SQL Editor → tümünü yapıştır → Run. Tekrar
-- çalıştırılabilir (idempotent).
-- =============================================================================

-- 1. Jeton tablosu -------------------------------------------------------------
create table if not exists public.apple_oauth_tokens (
    user_id uuid primary key references auth.users (id) on delete cascade,
    refresh_token text not null,
    updated_at timestamptz not null default now()
);

comment on table public.apple_oauth_tokens is
    'Apple ile Giriş refresh token''ı; yalnızca hesap silmede Apple yetkisini iptal etmek için. İstemciye kapalı (RLS politikasız), yalnızca service role okur.';

alter table public.apple_oauth_tokens enable row level security;

revoke all on table public.apple_oauth_tokens from public, anon, authenticated;
grant select, delete on table public.apple_oauth_tokens to service_role;

-- 2. Jetonu kaydeden RPC -------------------------------------------------------
create or replace function public.store_apple_refresh_token(p_token text)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
    v_uid uuid := (select auth.uid());
begin
    if v_uid is null then
        raise exception 'Oturum açılmamış.';
    end if;

    if p_token is null or length(btrim(p_token)) = 0 or length(p_token) > 4096 then
        return;
    end if;

    -- Yalnızca Apple kimliği bağlı hesaplar için sakla.
    if not exists (
        select 1 from auth.identities i
        where i.user_id = v_uid and i.provider = 'apple'
    ) then
        return;
    end if;

    insert into public.apple_oauth_tokens (user_id, refresh_token, updated_at)
    values (v_uid, p_token, now())
    on conflict (user_id) do update
        set refresh_token = excluded.refresh_token,
            updated_at = now();
end;
$$;

revoke execute on function public.store_apple_refresh_token(text) from public, anon;
grant execute on function public.store_apple_refresh_token(text) to authenticated;
