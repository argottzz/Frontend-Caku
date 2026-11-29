## Catatan dari refleksi VibeCode

### back-button-conditional

Screens in this app are sometimes reachable two ways: as a tab inside a shell (not pushed, so the Navigator stack is empty) and as a route pushed from another screen. A back arrow is therefore gated on `Navigator.of(context).canPop()` and handed to the shared `CakuAppBar` as `showBack`, so the tab variant never renders a back button with nothing to pop. `showBack` already pops via `maybePop()` and carries the "Kembali" tooltip, so no separate back widget is needed.

<!-- ditambahkan 2026-11-29T00:36:11.226Z -->
