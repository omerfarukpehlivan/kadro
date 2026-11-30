---
name: web-split-nextjs
description: Kadro web tarafı ayrı bir Next.js projesine taşındı; bu Flutter repo yalnızca mobil
metadata:
  node_type: memory
  type: project
  originSessionId: e174e283-bf7c-4c3a-98e3-b5c68687f4cc
  modified: 2026-11-20T17:34:06.934Z
---

Kadro'nun web sürümü bu Flutter reposundan çıkarıldı ve ayrı bir Next.js projesine taşındı (2026-11 itibarıyla). Bu repo (`gunisigi`, paket `com.omer.kadro`) artık yalnızca mobil (Android/iOS) uygulama.

**Why:** Kullanıcı başta Flutter Web ile yayınlamayı düşündü ama SEO açısından Next.js'i daha uygun buldu.

**How to apply:** Bu repoda web'e özel kod (kIsWeb dalları, URL strategy, desktop sidebar/responsive web layout) önerme veya geri ekleme; silinmiş web dosyaları kasıtlı. Web ile ilgili istekler ayrı Next.js projesine ait. Supabase backend iki proje arasında ortak olabilir — şema değişikliklerinde web tarafını da etkileyebileceğini hatırlat.
