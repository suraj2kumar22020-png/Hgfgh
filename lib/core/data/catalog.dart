/// 250-field catalog — Home/Search ka aadhar.
/// Har field ke paas [pathId] ho to uska poora roadmap taiyaar hai;
/// na ho to app sirf "Roadmap ban raha hai" dikhayega
/// (galat/adhura roadmap kabhi nahi — v4 ka pakka niyam).
class CatalogField {
  final String id;
  final String nameHi;
  final String nameEn;
  final String categoryEn;
  final String? oneLineHi;
  final String? oneLineEn;
  final String? pathId;

  const CatalogField({
    required this.id,
    required this.nameHi,
    required this.nameEn,
    required this.categoryEn,
    this.oneLineHi,
    this.oneLineEn,
    this.pathId,
  });

  bool get ready => pathId != null;

  String name(bool en) => en ? nameEn : nameHi;
  String? oneLine(bool en) => en ? (oneLineEn ?? oneLineHi) : oneLineHi;

  /// Us field ki asal photo (roadmap screen ke sabse upar).
  String get photoAsset => 'assets/images/fields/$id.webp';

  factory CatalogField.fromJson(Map<String, dynamic> j) => CatalogField(
        id: j['id'] as String,
        nameHi: j['name_hi'] as String? ?? '',
        nameEn: j['name_en'] as String? ?? '',
        categoryEn: j['category'] as String? ?? '',
        oneLineHi: j['one_line_hi'] as String?,
        oneLineEn: j['one_line_en'] as String?,
        pathId: j['path_id'] as String?,
      );
}

class CatalogCategory {
  final String en;
  final String hi;
  const CatalogCategory({required this.en, required this.hi});
  String name(bool isEn) => isEn ? en : hi;
  factory CatalogCategory.fromJson(Map<String, dynamic> j) =>
      CatalogCategory(
        en: j['name_en'] as String? ?? '',
        hi: j['name_hi'] as String? ?? '',
      );
}

class FieldCatalog {
  final List<CatalogField> fields;
  final List<CatalogCategory> categories;
  const FieldCatalog({required this.fields, required this.categories});

  CatalogField? byId(String id) {
    for (final f in fields) {
      if (f.id == id) return f;
    }
    return null;
  }

  int get readyCount => fields.where((f) => f.ready).length;

  List<CatalogField> byCategory(String? categoryEn) {
    if (categoryEn == null) return fields;
    return fields.where((f) => f.categoryEn == categoryEn).toList();
  }

  /// Search: naam/one-line me shabd mile to field milega —
  /// Hindi, English dono me khoj chalti hai.
  List<CatalogField> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return fields;
    bool hit(String? s) => s != null && s.toLowerCase().contains(q);
    return fields
        .where((f) =>
            hit(f.nameEn) ||
            hit(f.nameHi) ||
            hit(f.oneLineEn) ||
            hit(f.oneLineHi) ||
            hit(f.categoryEn))
        .toList();
  }

  factory FieldCatalog.fromJson(Map<String, dynamic> j) => FieldCatalog(
        fields: ((j['fields'] as List?) ?? const [])
            .map((e) => CatalogField.fromJson((e as Map).cast<String, dynamic>()))
            .toList(),
        categories: ((j['categories'] as List?) ?? const [])
            .map((e) =>
                CatalogCategory.fromJson((e as Map).cast<String, dynamic>()))
            .toList(),
      );
}
