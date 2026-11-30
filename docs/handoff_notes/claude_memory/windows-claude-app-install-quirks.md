---
name: windows-claude-app-install-quirks
description: Bu makinede Claude masaüstü uygulaması içinden araç kurmak bozuk sonuç verir (MSIX sanal AppData + Smart App Control açık)
metadata:
  node_type: memory
  type: reference
  originSessionId: e174e283-bf7c-4c3a-98e3-b5c68687f4cc
  modified: 2026-11-20T18:39:47.594Z
---

Kullanıcının Windows 11 makinesinde (2026-11-20 tespit):
- Claude masaüstü uygulaması paketli (MSIX). Claude içinden çalışan komutların `%APPDATA%` / `%LOCALAPPDATA%` yazımları `C:\Users\omere\AppData\Local\Packages\Claude_pzs8sxrjxfjjc\LocalCache\...` sanal klasörüne gider; dışarıdaki terminalde görünmez ve sanal kopya, Claude içinde gerçek kurulumu gölgeler.
- Akıllı Uygulama Denetimi (Smart App Control) AÇIK (`VerifiedAndReputablePolicyState=1`): uv'nin indirdiği python-build-standalone `unicodedata.pyd` engellendi. python.org'un imzalı Python 3.12'si sorunsuz.
- Kullanıcı terminali çoğunlukla **cmd** (`C:\Users\omere>`): komutları `%VAR%` sözdizimiyle ver, `$env:` değil.
- Python yok sayılmasın: python.org Python 3.12 (`%LOCALAPPDATA%\Programs\Python\Python312`) + uv var; graphify `uv tool` ile kurulu (`~/.local/bin/graphify`).

**How to apply:** Yeni araç/paket kurulumlarını Claude içinden yapma; kullanıcıya kendi terminalinde (cmd) çalıştıracağı komutları ver. SAC'ı kapatmayı asla önerme. İlgili: [[web-split-nextjs]]
