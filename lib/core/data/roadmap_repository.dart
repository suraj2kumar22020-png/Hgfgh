import 'node.dart';

/// Node-graph par saare sawaalon ka jawab — UI hamesha yahin se padhegi.
/// (V1 build me iske peeche Drift DB aayega; graph ka vyavhaar wahi rahega.)
class RoadmapGraph {
  final Map<String, RoadmapNode> _byId;
  final int dataVersion;

  RoadmapGraph(SeedData seed)
      : dataVersion = seed.dataVersion,
        _byId = {for (final n in seed.nodes) n.id: n};

  RoadmapNode? node(String id) => _byId[id];
  Iterable<RoadmapNode> get all => _byId.values;
  int get totalCount => _byId.length;

  /// "Verified nahi = dikhao mat": draft/review/deprecated yahan se kabhi
  /// bahar nahi aayenge. 'building' badge ke saath aayega.
  List<RoadmapNode> visibleChildrenOf(String id) {
    final n = _byId[id];
    if (n == null) return const [];
    return n.children
        .map((c) => _byId[c])
        .whereType<RoadmapNode>()
        .where((c) => c.isVisible)
        .toList();
  }

  List<RoadmapNode> visibleAltDoorsOf(String id) {
    final n = _byId[id];
    if (n == null) return const [];
    return n.altDoors
        .map((c) => _byId[c])
        .whereType<RoadmapNode>()
        .where((c) => c.isVisible)
        .toList();
  }

  /// 5 jad-darwaze (root ke visible children).
  List<RoadmapNode> get rootDoors => visibleChildrenOf('root');

  /// Kisi node se root tak ka pehla-parent rasta (breadcrumb ke liye
  /// asal navigation stack ko prathmikta di jati hai; yah sahayak hai).
  List<RoadmapNode> pathFromRoot(String id) {
    final parent = <String, String>{};
    for (final n in _byId.values) {
      for (final c in n.children) {
        parent.putIfAbsent(c, () => n.id);
      }
    }
    final chain = <RoadmapNode>[];
    var cur = id;
    final guard = <String>{};
    while (true) {
      final n = _byId[cur];
      if (n == null || !guard.add(cur)) break;
      chain.insert(0, n);
      final p = parent[cur];
      if (p == null || cur == 'root') break;
      cur = p;
    }
    return chain;
  }

  /// Course ke kadam: step/exam children (kram me) + ant ka career.
  List<RoadmapNode> stepsOf(String courseId) {
    final kids = visibleChildrenOf(courseId);
    return kids
        .where((k) =>
            k.type == NodeType.step ||
            k.type == NodeType.exam ||
            k.type == NodeType.course)
        .toList();
  }

  RoadmapNode? careerOf(String courseId) {
    for (final k in visibleChildrenOf(courseId)) {
      if (k.type == NodeType.career) return k;
    }
    return null;
  }

  /// Ek course "path" hai jab uske kadam (step/exam) hain.
  bool isPathNode(RoadmapNode n) =>
      n.type == NodeType.course &&
      visibleChildrenOf(n.id).any((k) =>
          k.type == NodeType.step || k.type == NodeType.exam);
}
