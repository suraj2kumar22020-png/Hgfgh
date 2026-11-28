/// App ki UI bhasha — Hindi (default chunav pehli screen par hota hai)
/// ya English. Jo bhasha chuni, poora app usi me dikhta hai
/// (user ka pakka order, 2026-11-28).
enum AppLang { hi, en }

extension AppLangX on AppLang {
  bool get isEn => this == AppLang.en;
  String get code => this == AppLang.en ? 'en' : 'hi';
}

AppLang langFromCode(String? code) =>
    code == 'en' ? AppLang.en : AppLang.hi;

/// UI ke saare sthir shabd — ek hi jagah, dono bhashaon me.
/// Node/catalog ka varnan data se aata hai (node_text.dart dekho).
class S {
  final AppLang lang;
  const S(this.lang);
  bool get en => lang.isEn;

  String get appName => en ? 'Raasta' : 'रास्ता';
  String get tagline => en
      ? 'Every field, step by step — from where you are'
      : 'हर field का कदम-दर-कदम रास्ता — वहीं से जहाँ तुम हो';
  String get chooseLanguage =>
      en ? 'Choose your language' : 'अपनी भाषा चुनो';
  String get chooseLanguageSub => en
      ? 'The whole app will stay in this language. You can change it later from Profile.'
      : 'पूरा app इसी भाषा में रहेगा। बाद में Profile से बदल सकते हो।';
  String get hindiLabel => 'हिन्दी';
  String get englishLabel => 'English';

  String get welcome => en ? 'Welcome!' : 'स्वागत है!';
  String get welcomeSub => en
      ? 'Tell us your name and class — your journey starts here. No account, no password — everything stays on your phone.'
      : 'अपना नाम और class बताओ — तुम्हारा रास्ता यहीं से शुरू होगा। कोई account नहीं, कोई password नहीं — सब कुछ तुम्हारे phone पर ही रहता है।';
  String get yourName => en ? 'Your name' : 'तुम्हारा नाम';
  String get nameHint => en ? 'e.g. Aarav' : 'जैसे: Aarav';
  String get yourClass => en ? 'Your class' : 'तुम्हारी class';
  String get start => en ? 'Start' : 'शुरू करो';
  String get nameRequired =>
      en ? 'Please write your name first' : 'पहले अपना नाम लिखो';

  String hello(String name) => en ? 'Hello, $name' : 'नमस्ते, $name';
  String get searchHint => en
      ? 'Search any field — CA, MBBS, Pilot…'
      : 'कोई field खोजो — CA, MBBS, Pilot…';
  String get categories => en ? 'Categories' : 'श्रेणियाँ';
  String get allCategory => en ? 'All' : 'सभी';
  String get roadmapReady => en ? 'Roadmap ready' : 'Roadmap तैयार है';
  String get roadmapBuilding =>
      en ? 'Roadmap coming soon' : 'Roadmap बन रहा है';
  String get roadmapBuildingMsg => en
      ? 'The step-by-step roadmap for this field is being made. It will appear here as soon as it is ready and checked.'
      : 'इस field का कदम-दर-कदम roadmap अभी बन रहा है। तैयार और जाँचा होते ही यहाँ दिखेगा।';
  String get noResults => en ? 'No field found' : 'कोई field नहीं मिला';
  String get noResultsSub => en
      ? 'Try another word — like CA, Doctor, Pilot, Engineer'
      : 'कुछ और लिखकर खोजो — जैसे CA, Doctor, Pilot, Engineer';
  String get fieldsCount => en ? 'fields' : 'fields';

  String get myGoal => en ? 'My Goal' : 'मेरा गोल';
  String get setGoal => en ? '✓ This is my goal' : '✓ यह मेरा गोल है';
  String get goalSet => en ? 'This is your goal ✓' : 'यह तुम्हारा गोल है ✓';
  String get removeGoal => en ? 'Remove goal' : 'गोल हटाओ';
  String get viewRoadmap => en ? 'View roadmap' : 'Roadmap देखो';
  String get goalWord => en ? 'GOAL' : 'मंज़िल';
  String get startHere => en ? 'Start here' : 'यहाँ से शुरू';
  String stepWord(int n) => en ? 'Step $n' : 'कदम $n';
  String get duration => en ? 'Time' : 'समय';
  String get eligibility => en ? 'Eligibility' : 'योग्यता';
  String get exam => en ? 'Exam / Entry' : 'परीक्षा / प्रवेश';
  String get timeToJob => en ? 'Time to first job' : 'नौकरी तक का समय';
  String get jobs => en ? 'Jobs you can get' : 'मिलने वाली नौकरियाँ';
  String get aDay => en ? 'A day in this life' : 'इस काम में एक दिन';
  String get growth => en ? 'Growth ahead' : 'आगे की बढ़त';
  String get markDone => en ? 'Done' : 'पूरा किया';
  String get samjhao => en
      ? 'Explain this to parents'
      : 'माता-पिता को समझाओ';

  String get tabHome => en ? 'Home' : 'घर';
  String get tabPaths => en ? 'Paths' : 'रास्ते';
  String get tabMyPath => en ? 'My Path' : 'मेरा रास्ता';
  String get tabAaj => en ? 'Today' : 'आज';
  String get tabMe => en ? 'Me' : 'मैं';

  String get language => en ? 'Language' : 'भाषा';
  String get myDetails => en ? 'My details' : 'मेरी जानकारी';
  String get nameLabel => en ? 'Name' : 'नाम';
  String get classLabel => en ? 'Class' : 'Class';
  String get save => en ? 'Save' : 'Save करो';
  String get saved => en ? 'Saved ✓' : 'Save हो गया ✓';
  String get trust => en ? 'Trust & safety' : 'भरोसा और सुरक्षा';
  String get changeLanguageNote => en
      ? 'Changing the language changes the whole app — every screen and every roadmap.'
      : 'भाषा बदलते ही पूरा app बदल जाएगा — हर screen और हर roadmap।';
  String get noGoalYet => en
      ? 'No goal chosen yet. Open any field\'s roadmap and tap "This is my goal".'
      : 'अभी कोई गोल नहीं चुना। किसी field का roadmap खोलकर "यह मेरा गोल है" दबाओ।';
  String get browsePaths => en ? 'Browse all paths' : 'सारे रास्ते देखो';
  String get whereAreYou => en ? 'Where are you now?' : 'तुम अभी कहाँ हो?';

  // ---------- 0.5.0: Compare / Scholarship / Kahani / Progress / Backup ----------
  String get compareTitle => en ? 'Compare two fields' : 'दो fields की तुलना';
  String get comparePickFirst => en ? 'Choose the first field' : 'पहला field चुनो';
  String get comparePickSecond => en ? 'Choose the second field' : 'दूसरा field चुनो';
  String get compareTapToPick => en ? 'Tap to choose' : 'चुनने के लिए छुओ';
  String get cmpMainCourse => en ? 'Main course time' : 'मुख्य course का समय';
  String get cmpTimeToJob => en ? 'Time to first job' : 'पहली नौकरी तक का समय';
  String get cmpCost => en ? 'Cost level' : 'ख़र्च का स्तर';
  String get cmpSteps => en ? 'Steps in roadmap' : 'Roadmap के कदम';
  String get cmpDifficulty => en ? 'Difficulty (of 5)' : 'कठिनाई (5 में से)';
  String get cmpJobs => en ? 'Job directions' : 'नौकरी की दिशाएँ';
  String get costLow => en ? 'Low' : 'कम';
  String get costMedium => en ? 'Medium' : 'मध्यम';
  String get costHigh => en ? 'High' : 'अधिक';

  String get scholarshipsTitle => en ? 'Scholarships for this path' : 'इस रास्ते की छात्रवृत्तियाँ';
  String get scholarshipsSub => en
      ? 'Real government schemes — check the latest details and dates on the official portal before applying.'
      : 'असल सरकारी योजनाएँ — आवेदन से पहले official portal पर ताज़ा जानकारी और तारीख़ें ज़रूर देखो।';
  String get generalScheme => en ? 'General' : 'आम';

  String get successStoryTitle => en ? 'A real success story' : 'एक असली सफलता-कहानी';
  String get successPathTitle => en ? 'The usual road to success here' : 'यहाँ सफलता का आम रास्ता';

  String get progressCardTitle => en ? "This month's progress" : 'इस महीने की प्रगति';
  String get progressStepsDone => en ? 'steps completed' : 'कदम पूरे किए';
  String get progressStreak => en ? 'day study streak' : 'दिन की पढ़ाई-श्रृंखला';
  String get progressGoal => en ? 'Goal progress' : 'Goal की प्रगति';
  String get shareCard => en ? 'Share card' : 'Card share करो';
  String get viewProgressCard => en ? "See this month's progress card" : 'इस महीने का progress card देखो';

  String get backupTitle => en ? 'Backup — save / restore your data' : 'Backup — अपना data save / restore करो';
  String get backupSub => en
      ? 'Your goal, tasks, streak and settings — saved in one file, without internet. Keep the file safe; on a new phone, restore from it.'
      : 'तुम्हारा goal, tasks, streak और settings — एक file में, बिना internet। File संभालकर रखो; नए phone पर इसी से restore होगा।';
  String get backupExport => en ? 'Export backup file' : 'Backup file निकालो';
  String get backupImport => en ? 'Restore from a backup file' : 'Backup file से restore करो';
  String get backupDone => en ? 'Backup file shared — save it somewhere safe.' : 'Backup file share हो गई — उसे सुरक्षित जगह रखो।';
  String get backupRestored => en ? 'Data restored. Restart the app once to see everything fresh.' : 'Data restore हो गया। सब ताज़ा देखने के लिए app एक बार बंद करके खोलो।';
  String get backupFailed => en ? 'That file could not be read as a Raasta backup.' : 'वह file Raasta backup के रूप में पढ़ी नहीं जा सकी।';
}
