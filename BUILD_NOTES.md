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
