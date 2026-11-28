import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import 'catalog.dart';

/// ScholarshipScheme yojana (asal, jaanch-yogya) — assets/data/scholarships.json se.
/// Rakam jaanboojh kar nahi rakhi: woh har saal badalti hai; naam, dene
/// wala aur kiske-liye — yahi sthir tathya hain.
class ScholarshipScheme {
  final String id;
  final String name;
  final String providerEn;
  final String providerHi;
  final String whoEn;
  final String whoHi;
  final List<String> tags;
  final bool general;

  const ScholarshipScheme({
    required this.id,
    required this.name,
    required this.providerEn,
    required this.providerHi,
    required this.whoEn,
    required this.whoHi,
    required this.tags,
    required this.general,
  });

  String provider(bool en) => en ? providerEn : providerHi;
  String who(bool en) => en ? whoEn : whoHi;

  factory ScholarshipScheme.fromJson(Map<String, dynamic> j) => ScholarshipScheme(
        id: j['id'] as String,
        name: j['name'] as String,
        providerEn: j['provider_en'] as String,
        providerHi: j['provider_hi'] as String,
        whoEn: j['who_en'] as String,
        whoHi: j['who_hi'] as String,
        tags: ((j['tags'] as List?) ?? const []).cast<String>(),
        general: j['general'] as bool? ?? false,
      );
}

Future<List<ScholarshipScheme>> loadScholarships() async {
  try {
    final raw = await rootBundle.loadString('assets/data/scholarships.json');
    final j = jsonDecode(raw) as Map<String, dynamic>;
    return ((j['schemes'] as List?) ?? const [])
        .map((e) => ScholarshipScheme.fromJson((e as Map).cast<String, dynamic>()))
        .toList();
  } catch (_) {
    return const [];
  }
}

/// Category ke hisaab se field ke tag — scholarship jodne ke liye.
List<String> fieldTags(CatalogField f) {
  final tags = <String>{};
  final cat = f.categoryEn;
  if (cat.contains('Medical')) tags.add('medical');
  if (cat.contains('Engineering')) tags.add('engineering');
  if (cat.contains('ITI') || cat.contains('Vocational')) tags.add('iti');
  if (cat.contains('Law')) tags.add('law');
  if (cat.contains('Design') || cat.contains('Media') || cat.contains('Creative')) {
    tags.add('design');
    tags.add('media');
  }
  if (cat.contains('Defence') || cat.contains('Govt')) {
    tags.add('defence');
    tags.add('govt');
  }
  if (cat.contains('Education')) tags.add('education');
  if (cat.contains('Sports')) tags.add('sports');
  if (cat.contains('Commerce')) tags.add('commerce');
  if (cat.contains('Science')) tags.add('science');
  if (cat.contains('Arts') || cat.contains('Humanities')) tags.add('arts');
  if (cat.contains('Agriculture')) tags.add('agriculture');
  return tags.toList();
}

/// Ek field ke liye yojanaen: pehle usi varg ki (general nahi), phir
/// aam yojanaen (general chinh ke saath UI me dikhengi).
List<ScholarshipScheme> scholarshipsFor(List<ScholarshipScheme> all, CatalogField field) {
  final tags = fieldTags(field).toSet();
  final specific = all
      .where((s) => !s.general && s.tags.any(tags.contains))
      .toList();
  final general = all.where((s) => s.general).toList();
  return [...specific, ...general];
}

/// Asal safalta-kahani — assets/data/success_stories.json se.
/// Sirf wahi fields jinke liye pakki, prasiddh kahani hai; baaki par
/// UI data se bana "aam rasta" dikhata hai (ghadi kahani kabhi nahi).
class SuccessStory {
  final String person;
  final String titleEn;
  final String titleHi;
  final String storyEn;
  final String storyHi;

  const SuccessStory({
    required this.person,
    required this.titleEn,
    required this.titleHi,
    required this.storyEn,
    required this.storyHi,
  });

  String title(bool en) => en ? titleEn : titleHi;
  String story(bool en) => en ? storyEn : storyHi;

  factory SuccessStory.fromJson(Map<String, dynamic> j) => SuccessStory(
        person: j['person'] as String,
        titleEn: j['title_en'] as String,
        titleHi: j['title_hi'] as String,
        storyEn: j['story_en'] as String,
        storyHi: j['story_hi'] as String,
      );
}

Future<Map<String, SuccessStory>> loadSuccessStories() async {
  try {
    final raw = await rootBundle.loadString('assets/data/success_stories.json');
    final j = jsonDecode(raw) as Map<String, dynamic>;
    final m = (j['stories'] as Map?) ?? const {};
    return m.map((k, v) => MapEntry(
        k as String, SuccessStory.fromJson((v as Map).cast<String, dynamic>())));
  } catch (_) {
    return const {};
  }
}
