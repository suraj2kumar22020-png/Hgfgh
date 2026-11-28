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
  final String labelEn;
  const StageOption(this.id, this.labelHi, this.labelEn);
  String label(bool en) => en ? labelEn : labelHi;
}

const stageOptions = <StageOption>[
  StageOption('stage.9_10', '9th–10th में हूँ', 'In Class 9–10'),
  StageOption('stage.10pass', '10th pass', 'Class 10 passed'),
  StageOption('stage.11_12', '11–12 में हूँ', 'In Class 11–12'),
  StageOption('stage.12pass', '12th pass', 'Class 12 passed'),
  StageOption('stage.grad', 'Graduate', 'Graduate'),
  StageOption('stage.left', 'पढ़ाई छोड़ी / काम कर रहा हूँ', 'Left studies / working'),
];

String? stageLabel(String? id) {
  for (final s in stageOptions) {
    if (s.id == id) return s.labelHi;
  }
  return null;
}

String? stageLabelFor(String? id, bool en) {
  for (final s in stageOptions) {
    if (s.id == id) return s.label(en);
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
  final String labelEn;
  const DocDef(this.id, this.labelHi, this.labelEn);
  String label(bool en) => en ? labelEn : labelHi;
}

const docDefs = <DocDef>[
  DocDef('doc.aadhaar', 'आधार कार्ड', 'Aadhaar Card'),
  DocDef('doc.marksheet', 'Marksheet (पिछली class)', 'Marksheet (last class)'),
  DocDef('doc.caste', 'जाति प्रमाण पत्र', 'Caste Certificate'),
  DocDef('doc.income', 'आय प्रमाण पत्र', 'Income Certificate'),
  DocDef('doc.residence', 'निवास प्रमाण पत्र', 'Residence Certificate'),
  DocDef('doc.bank', 'Bank खाता / पासबुक', 'Bank account / passbook'),
  DocDef('doc.photo', 'Passport size photo', 'Passport size photo'),
];
