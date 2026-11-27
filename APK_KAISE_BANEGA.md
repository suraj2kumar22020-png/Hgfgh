# Raasta — APK कैसे बनेगा (स्थिति: 27 Nov 2026)

## तैयार क्या है
- पूरा Flutter project (Charan-0): code, design system, data layer, Home + CA रास्ता।
  `flutter analyze` साफ़, tests 15/15 pass (BUILD_NOTES.md देखें)।
- `.github/workflows/build-apk.yml` — GitHub Actions workflow तैयार है:
  binaries restore → pub get → analyze → test → `flutter build apk --debug --split-per-abi`
  → APK release asset + status/log `apk-latest` branch पर।
- Binary files (fonts, launcher icons, gradle-wrapper.jar) `ci/binaries.tar.gz.b64`
  में हैं; workflow `ci/restore-binaries.sh` से उन्हें byte-exact restore करता है।

## APK के लिए बचा एकमात्र कदम
इस VM पर APK नहीं बन सकता (Java loopback सीमा — BUILD_NOTES.md में सबूत),
और Muse GitHub App को user के repo `suraj2kumar22020-png/Hgfgh` पर
**write access नहीं है** (Contents PUT पर GitHub का जवाब:
`403 Resource not accessible by integration` — दो बार जाँचा गया, approval
मिलने के बाद भी)। App repo को पढ़ सकता है, push नहीं कर सकता।

इसलिए कोई ONE विकल्प चुनना होगा:
1. **Muse App को write access दें** — GitHub → Settings → Applications →
   Installed GitHub Apps → Meta Muse AI → repository permissions में
   Contents: Read and write करें और repo शामिल करें। इसके बाद Kayro वही
   तैयार push + workflow चलाकर APK ला देगा — code में कोई बदलाव नहीं चाहिए।
2. **खुद किसी repo में यह zip डालें** — इस project को किसी GitHub repo में
   upload/push करते ही शामिल workflow अपने आप चलेगा और arm64 debug APK
   release asset के रूप में मिल जाएगा।

## Web build की स्थिति
`flutter build web` आज़माया गया — नहीं बना। कारण: data layer Drift/native
sqlite3 (`dart:ffi`) पर है, जो web पर उपलब्ध नहीं; यह mobile-first design
का जाना-बूझा परिणाम है, code की गलती नहीं। Web संस्करण चाहिए तो data layer
में drift-wasm वाला अलग रास्ता जोड़ना होगा (अलग काम)।
