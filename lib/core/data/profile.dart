/// Ek phone, kai bacche — local profile (v4 §11.3 / F10 / F23-mere-V4).
/// Koi account nahi, koi data phone se bahar nahi.
class ChildProfile {
  final String id;
  final String name;
  final int colorValue;
  final String? stageId;
  final String? stateCode;

  const ChildProfile({
    required this.id,
    required this.name,
    required this.colorValue,
    this.stageId,
    this.stateCode,
  });

  ChildProfile copyWith({String? stageId, String? stateCode, String? name}) =>
      ChildProfile(
        id: id,
        name: name ?? this.name,
        colorValue: colorValue,
        stageId: stageId ?? this.stageId,
        stateCode: stateCode ?? this.stateCode,
      );
}

/// "Tum abhi kahan ho?" — 6 charan (v4 §4.1).
class StageOption {
  final String id;
  final String labelHi;
  const StageOption(this.id, this.labelHi);
}

const stageOptions = <StageOption>[
  StageOption('stage.9_10', '9th–10th में हूँ'),
  StageOption('stage.10pass', '10th pass'),
  StageOption('stage.11_12', '11–12 में हूँ'),
  StageOption('stage.12pass', '12th pass'),
  StageOption('stage.grad', 'Graduate'),
  StageOption('stage.left', 'पढ़ाई छोड़ी / काम कर रहा हूँ'),
];

String? stageLabel(String? id) {
  for (final s in stageOptions) {
    if (s.id == id) return s.labelHi;
  }
  return null;
}

/// Profile ke rang (avatar/chip ke liye).
const profileColors = <int>[
  0xFF0F766E, // teal
  0xFFB45309, // haldi
  0xFF1D4ED8, // neela
  0xFFBE185D, // gulabi
  0xFF15803D, // hara
  0xFF6D28D9, // baingani
];

/// Documents checklist ki sthir soochi (v4 screen 17).
class DocDef {
  final String id;
  final String labelHi;
  const DocDef(this.id, this.labelHi);
}

const docDefs = <DocDef>[
  DocDef('doc.aadhaar', 'आधार कार्ड'),
  DocDef('doc.marksheet', 'Marksheet (पिछली class)'),
  DocDef('doc.caste', 'जाति प्रमाण पत्र'),
  DocDef('doc.income', 'आय प्रमाण पत्र'),
  DocDef('doc.residence', 'निवास प्रमाण पत्र'),
  DocDef('doc.bank', 'Bank खाता / पासबुक'),
  DocDef('doc.photo', 'Passport size photo'),
];
