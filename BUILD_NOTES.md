# Raasta — Build Notes (Charan-0 / neev)

**Spec:** User ka v4 Antim (`~/workspace/user/files/Raasta_Blueprint_v4_Antim.pdf`)
+ `~/workspace/career_roadmap_app/COMPARISON_V4.md` ka "BUILD KE LIYE ZAROORI DELTA" khand.
(Mera FINAL_BLUEPRINT_V4 sirf data/gahrai ka sandarbh hai.)

## Vatavaaran
- Flutter 3.24.5 / Dart 3.5.4 — `~/workspace/tools/flutter`
- JDK 17 — `~/workspace/tools/android/jdk-17.0.21.1+2`
- Android SDK (android-34/36, build-tools 34) — `~/workspace/tools/android/sdk`
- Env: `source ~/workspace/tools/flutter_env.sh`
- `flutter doctor` is VM par ek baar 36+ min atka tha (proxy artifact download) — andhaadhundh dobara mat chalao.

## VM seema — APK build (2026-11-26 ko jaancha gaya)
- **Is VM par Java ke loopback (127.0.0.1) socket connections beech me roke jate hain.**
  Saboot: chhota Java test — server ne byte 42 bheja, client ko 109 ('m') mila;
  wahi test Python me sahi chala. Gradle daemon client↔daemon baat loopback
  socket se karta hai, isliye `flutter build apk` har baar
  "Could not receive a message from the daemon / Unexpected type tag 109" par rukta hai.
  Yah code ki galti nahi, vatavaaran ki seema hai — APK kisi aisi machine par
  banna chahiye jahan Java loopback saaf ho (user ka PC / CI).
- Gradle wrapper download bhi Java se proxy ke kaaran nahi hota; workaround:
  zip curl se laakar (~/workspace/tools/gradle-8.3-all.zip) wrapper properties me
  asthaayi `distributionUrl=file:///...` rakho, build ke baad https wapas karo
  (repo me https hi rakha hai). AGP dependencies ke liye Java ko proxy
  GRADLE_OPTS/JAVA_TOOL_OPTIONS se dena padta hai (env ke https_proxy se banta hai).

## Chalana / jaanch
```bash
source ~/workspace/tools/flutter_env.sh
cd ~/workspace/raasta_app
flutter analyze        # saaf hona chahiye
# Host par DB tests ke liye libsqlite3 ka dev-naam chahiye:
mkdir -p /tmp/sqlitelib && ln -sf /lib/x86_64-linux-gnu/libsqlite3.so.0 /tmp/sqlitelib/libsqlite3.so
LD_LIBRARY_PATH=/tmp/sqlitelib flutter test
dart run build_runner build --delete-conflicting-outputs   # Drift codegen, schema badle to
flutter build apk --debug   # Gradle heap 1536m, daemon off (android/gradle.properties)
```

## Pakke faisle (v4 se)
- minSdk 24 (~Android 7). Package: com.raasta.raasta (store-naam antim nahi).
- Data: bundle JSON → Drift (SQLite) import, UI hamesha DB se padhta hai.
  User tables content-update se kabhi nahi badalte.
- "Verified nahi = dikhao mat": sirf `live` seedha, `building` badge ke saath;
  `draft/review/deprecated` kabhi nahi dikhte.
- Salary/pakki fees data model me hain hi nahi.
- Seed: `assets/data/roadmap_data.json` (55 nodes, v4 schema) —
  banaya gaya `~/workspace/raasta_app_seed/convert_seed.py` se,
  jaancha `validate_seed.py` se (structural errors 0; content debt report usi ki hai).

- 2026-11-27 — GitHub push commit `62c80f4b14d7d66d7d4945eee3584d2663ab5f17` (suraj2kumar22020-png/Hgfgh, main) — PAT route se push, Actions build SUCCESS (run 45999656164); arm64 debug APK release `apk-latest` se prapt, sha256 cb6b4b84…060, local copy: Raasta.apk
- 2026-11-27 — Har field ka apna logo (user ka design order): naya `lib/core/widgets/node_icons.dart` — node-id based icon+rang map (parivaar prefix niyam: CA=calculator/hara, MBBS=heart-pulse/laal, ITI-electrician=bolt/sunehra; khaas ids: Science=flask/neela, PCM/B.Tech=gear/indigo, PCB=biotech, Commerce=chart/amber, Arts=palette/gulabi, Law=scales/baingani, NDA=defence/hara-bhoora, BCA=code/aasmani, Design=design-pen/fuchsia, UPSC=gavel, Govt=bank/hara aadi) + `NodeIconBadge` (rangila gradient, dark mode me glow, light me naram shadow). Cards icon-led hue: Home ke 5 darwaze (badge 50), Paths grid cards (badge 62, beech me bada), Choice/Path/Detail headers, alt-door tiles, Career tile + Career screen AppBar. flutter analyze saaf, 15/15 tests pass. GitHub push commit `86e291b2ed76cef1ba44ff22bce7cafe5c6c88f2` (main, parent 62c80f4b) — PAT route; Actions run 46006118473 SUCCESS; arm64 debug APK release `apk-latest` se prapt, sha256 f228fdbb…fa8dd, local copy: Raasta.apk (77,698,395 B)
- 2026-11-28 — Sphere view (user ke bheje black wildlife-archive web design ka core — ghumta 3D gola): naya `lib/features/tree/sphere_view.dart` — Paths (Choice) screen par gola default, header me 2×2-grid ⇄ gola toggle (purana card-grid jaisa tha waisa hi maujood). Ganit reference ke hisaab se: children Fibonacci sphere par (GA = π(3−√5), y = 1 − (i/(N−1))·2), har card Matrix4 perspective (1/820) + translate3d(x·R, −y·R, z·R) rotateY(lon) rotateX(−lat); R = max(105, min(300, h·0.36, w·0.44)) × zoom (0.8–1.3, pinch/scroll). Card = kaala premium (#101013, halki border) + NodeIconBadge logo + naam; depth par kaala wash (1−depthT)×0.74. Beech me sthir headline (root par «अपना रास्ता चुनो», andar node ka naam) — peeche ke cards uske neeche, aage ke upar se guzarte hain. Drag se yaw+pitch, chhodne par inertia (velocity decay) + dheema auto-rotate 0.10 rad/s; sirf aage wale aadhe gole (z ≥ −0.05) ke cards tappable. Background shudh kaala + radial vignette; splash/film/menu/cursor nahi liya. Naya test file `test/sphere_view_test.dart` (Fibonacci unit-length + render/drag smoke). flutter analyze saaf, 18/18 tests pass. GitHub push commit `39badd838307224cf599cd40b60ee89c023a2839` (main, parent bc7ce1df) — PAT route, sirf 3 files; Actions run 46098203280 SUCCESS; arm64 debug APK release `apk-latest` se prapt, sha256 658d9461…1eac (CI status.txt se mel), local copy: Raasta.apk (77,726,155 B)
- 2026-11-28 — Samjhao screen chat-bubble UI (user ka bheja shadcn Bubble demo, Flutter roop): naya `lib/core/widgets/chat_bubbles.dart` — `ChatBubble` (align start/end; variant primary=teal bhara/safed text, muted=halka surface/gehra text; gol kinare, bubble wale kone par halki nok radius 6), `ChatBubbleGroup` (ek taraf ke bubbles 4dp gap par), `ChatBubbleReactions` (bubble ke neeche chipki chhoti pill, text roop). Samjhao rebuild: shuruaat me user ka daayein teal bubble (chune career ka sawaal), guide ki baatein baayein muted bubbles me section-wise groups me — kram wahi §8.1 (रास्ता → समय → ख़र्चा → सुरक्षा → नौकरी → तारीख़ें → Plan B); intro bubble par 👍 🔥 reactions, सुरक्षा warning par 👀; neeche wali TTS-note wali patti aparivartit. Koi AI/chat feature nahi — sirf presentation. flutter analyze saaf, 15/15 tests pass. GitHub push commit `bc7ce1dfac01f606a3e058fae2202bbe49498bcb` (main, parent 86e291b2) — PAT route, sirf 2 files; Actions run 46095391777 SUCCESS; arm64 debug APK release `apk-latest` se prapt, sha256 2cba96d4…9c79 (CI status.txt se mel), local copy: Raasta.apk (77,704,859 B)
- 2026-11-28 — Obsidian style (user ke bheje "Obsidian Home" smart-home UI reference se): poora app ka mukhya look dark Obsidian me — gehra charcoal background gradient (#1B1B26 → #14141C), neumorphic ObsidianCard (surface #24242F, radius 24, 1px rgba(255,255,255,0.05) border, dual soft shadow), violet accent #9D8CFF (gradient #BCA9FF → #7E6BFF, glow blur 18 / opacity 0.45), text #F4F3FA / dim #9B99AD. themeMode hamesha dark (system light par bhi Obsidian hi). Naya `lib/core/widgets/obsidian_card.dart` — ObsidianCard + GradientButton (violet gradient CTA) + ObsidianScaffold (gradient background). Sab screens isi roop me: Home (greeting me naam violet, Mera Raasta hero card violet-tint), Paths grid cards + alt-door tiles + step tiles, Sphere cards (surface #24242F + aage wale cards par violet glow; background palette se mila hua), Samjhao bubbles (muted = obsidian surface, primary = violet gradient), Career/Path/Profile/Stage/Me/MyPath/Trust cards. Bottom navigation ab floating gol pill bar — chuna hua icon violet gradient gole me glow ke saath. Switch/Slider/Checkbox/Radio/Progress/Chip theme bhi violet. Field ke apne icon rang (node_icons) aparivartit — pehchan wahi. Data layer, sphere ganit, navigation, text — aparivartit. flutter analyze saaf, 18/18 tests pass (koi test badalna nahi pada — design-token test sirf teal/haldi pehchan rang aur body 17/1.65 maangta hai, dono bane rahe).
- 2026-11-28 — Light/Dark toggle (user ka agla order, upar wali entry ka dark-sthir faisla palta gaya): themeMode ab band nahi — **default Dark (Obsidian)**, user ki pasand DB setting `theme_mode` me save (ThemeModeNotifier, providers.dart). **Light theme** = usi Obsidian design ka ujla roop (ObsidianPalette.light): background gradient #F8F8FB → #EFF0F5, safed cards soft neumorphic shadows ke saath (highlight safed, parchhaai halki neeli-grey), accent gehra violet #7E6BFF (safed par saaf dikhe), text gehra #1D1B2E / dim #6E6C82, hero/selected halke violet tint. Saare widgets paletteOf(context) se rang lete hain — ObsidianCard, GradientButton, ObsidianScaffold (gradient AnimatedContainer se 350ms cross-fade), chat bubbles, bottom pill bar, warning/success rang. **Toggle**: Home header me upar-dayein, avatar se pehle — naya `lib/core/widgets/theme_toggle.dart`: pill-aakar switch 64×36 (tap area 44dp), andar 30dp gola knob 280ms me aaram se sarakta hai, knob ka icon AnimatedSwitcher se morph (chand ⇄ sooraj), pill ke andar bayein sooraj aur dayein chand ke chhote nishan, dark mode me pill ke kinare violet neon glow (border violet 0.65 + shadow blur 12, opacity 0.45). Sphere view jaanboojh kar hamesha dark stage hi rehta hai (uski pehchan hi kaala gola hai). flutter analyze saaf, 18/18 tests pass.
- 2026-11-28 — Upar wali do entries (Obsidian + Light/Dark toggle) ka mila-jula build: GitHub push commits `db0a8bf017df8dd54d19ad7bae66c779c583bbec` (Obsidian, parent 39badd83) aur `7ef2b326142ae081e4e4c46e76e7a09f5bc3d1d6` (toggle + Light theme, parent db0a8bf0) — PAT route; Actions run 46099512436 SUCCESS; arm64 debug APK release `apk-latest` se prapt, sha256 e345bcd8…4664 (CI status.txt se mel), local copy: Raasta.apk (77,743,591 B), aapt badging: com.raasta.raasta, versionName 0.1.0, minSdk 24.
