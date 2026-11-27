/// Static Sync (v4 §12 / F25 — V2 ka feature, design yahan tay hai):
/// - Do muft mirrors: GitHub Pages + Cloudflare Pages.
/// - manifest.json: har pack ka version + Ed25519 signature.
/// - Dost se mila pack bhi bina valid signature ke RADD (import nahi hoga).
/// - User tables (profiles/plans/progress) sync se kabhi nahi badalte.
/// Is file me abhi sirf manifest ka model hai — network code V2 me aayega.
class PackManifest {
  final int dataVersion;
  final String packUrl;
  final String signatureBase64;
  final String sha256;

  const PackManifest({
    required this.dataVersion,
    required this.packUrl,
    required this.signatureBase64,
    required this.sha256,
  });

  factory PackManifest.fromJson(Map<String, dynamic> j) => PackManifest(
        dataVersion: j['data_version'] as int,
        packUrl: j['pack_url'] as String,
        signatureBase64: j['signature'] as String,
        sha256: j['sha256'] as String,
      );
}
