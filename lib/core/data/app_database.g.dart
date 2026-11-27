// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $NodesTable extends Nodes with TableInfo<$NodesTable, Node> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NodesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameHiMeta = const VerificationMeta('nameHi');
  @override
  late final GeneratedColumn<String> nameHi = GeneratedColumn<String>(
      'name_hi', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
      'name_en', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _oneLineHiMeta =
      const VerificationMeta('oneLineHi');
  @override
  late final GeneratedColumn<String> oneLineHi = GeneratedColumn<String>(
      'one_line_hi', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _descHiMeta = const VerificationMeta('descHi');
  @override
  late final GeneratedColumn<String> descHi = GeneratedColumn<String>(
      'desc_hi', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _durationMeta =
      const VerificationMeta('duration');
  @override
  late final GeneratedColumn<String> duration = GeneratedColumn<String>(
      'duration', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        type,
        nameHi,
        nameEn,
        oneLineHi,
        descHi,
        duration,
        payloadJson,
        status
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nodes';
  @override
  VerificationContext validateIntegrity(Insertable<Node> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('name_hi')) {
      context.handle(_nameHiMeta,
          nameHi.isAcceptableOrUnknown(data['name_hi']!, _nameHiMeta));
    }
    if (data.containsKey('name_en')) {
      context.handle(_nameEnMeta,
          nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta));
    }
    if (data.containsKey('one_line_hi')) {
      context.handle(
          _oneLineHiMeta,
          oneLineHi.isAcceptableOrUnknown(
              data['one_line_hi']!, _oneLineHiMeta));
    }
    if (data.containsKey('desc_hi')) {
      context.handle(_descHiMeta,
          descHi.isAcceptableOrUnknown(data['desc_hi']!, _descHiMeta));
    }
    if (data.containsKey('duration')) {
      context.handle(_durationMeta,
          duration.isAcceptableOrUnknown(data['duration']!, _durationMeta));
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Node map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Node(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      nameHi: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name_hi']),
      nameEn: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name_en']),
      oneLineHi: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}one_line_hi']),
      descHi: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}desc_hi']),
      duration: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}duration']),
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
    );
  }

  @override
  $NodesTable createAlias(String alias) {
    return $NodesTable(attachedDatabase, alias);
  }
}

class Node extends DataClass implements Insertable<Node> {
  final String id;
  final String type;
  final String? nameHi;
  final String? nameEn;
  final String? oneLineHi;
  final String? descHi;
  final String? duration;
  final String payloadJson;
  final String status;
  const Node(
      {required this.id,
      required this.type,
      this.nameHi,
      this.nameEn,
      this.oneLineHi,
      this.descHi,
      this.duration,
      required this.payloadJson,
      required this.status});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || nameHi != null) {
      map['name_hi'] = Variable<String>(nameHi);
    }
    if (!nullToAbsent || nameEn != null) {
      map['name_en'] = Variable<String>(nameEn);
    }
    if (!nullToAbsent || oneLineHi != null) {
      map['one_line_hi'] = Variable<String>(oneLineHi);
    }
    if (!nullToAbsent || descHi != null) {
      map['desc_hi'] = Variable<String>(descHi);
    }
    if (!nullToAbsent || duration != null) {
      map['duration'] = Variable<String>(duration);
    }
    map['payload_json'] = Variable<String>(payloadJson);
    map['status'] = Variable<String>(status);
    return map;
  }

  NodesCompanion toCompanion(bool nullToAbsent) {
    return NodesCompanion(
      id: Value(id),
      type: Value(type),
      nameHi:
          nameHi == null && nullToAbsent ? const Value.absent() : Value(nameHi),
      nameEn:
          nameEn == null && nullToAbsent ? const Value.absent() : Value(nameEn),
      oneLineHi: oneLineHi == null && nullToAbsent
          ? const Value.absent()
          : Value(oneLineHi),
      descHi:
          descHi == null && nullToAbsent ? const Value.absent() : Value(descHi),
      duration: duration == null && nullToAbsent
          ? const Value.absent()
          : Value(duration),
      payloadJson: Value(payloadJson),
      status: Value(status),
    );
  }

  factory Node.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Node(
      id: serializer.fromJson<String>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      nameHi: serializer.fromJson<String?>(json['nameHi']),
      nameEn: serializer.fromJson<String?>(json['nameEn']),
      oneLineHi: serializer.fromJson<String?>(json['oneLineHi']),
      descHi: serializer.fromJson<String?>(json['descHi']),
      duration: serializer.fromJson<String?>(json['duration']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<String>(type),
      'nameHi': serializer.toJson<String?>(nameHi),
      'nameEn': serializer.toJson<String?>(nameEn),
      'oneLineHi': serializer.toJson<String?>(oneLineHi),
      'descHi': serializer.toJson<String?>(descHi),
      'duration': serializer.toJson<String?>(duration),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'status': serializer.toJson<String>(status),
    };
  }

  Node copyWith(
          {String? id,
          String? type,
          Value<String?> nameHi = const Value.absent(),
          Value<String?> nameEn = const Value.absent(),
          Value<String?> oneLineHi = const Value.absent(),
          Value<String?> descHi = const Value.absent(),
          Value<String?> duration = const Value.absent(),
          String? payloadJson,
          String? status}) =>
      Node(
        id: id ?? this.id,
        type: type ?? this.type,
        nameHi: nameHi.present ? nameHi.value : this.nameHi,
        nameEn: nameEn.present ? nameEn.value : this.nameEn,
        oneLineHi: oneLineHi.present ? oneLineHi.value : this.oneLineHi,
        descHi: descHi.present ? descHi.value : this.descHi,
        duration: duration.present ? duration.value : this.duration,
        payloadJson: payloadJson ?? this.payloadJson,
        status: status ?? this.status,
      );
  Node copyWithCompanion(NodesCompanion data) {
    return Node(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      nameHi: data.nameHi.present ? data.nameHi.value : this.nameHi,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      oneLineHi: data.oneLineHi.present ? data.oneLineHi.value : this.oneLineHi,
      descHi: data.descHi.present ? data.descHi.value : this.descHi,
      duration: data.duration.present ? data.duration.value : this.duration,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Node(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('nameHi: $nameHi, ')
          ..write('nameEn: $nameEn, ')
          ..write('oneLineHi: $oneLineHi, ')
          ..write('descHi: $descHi, ')
          ..write('duration: $duration, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, type, nameHi, nameEn, oneLineHi, descHi,
      duration, payloadJson, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Node &&
          other.id == this.id &&
          other.type == this.type &&
          other.nameHi == this.nameHi &&
          other.nameEn == this.nameEn &&
          other.oneLineHi == this.oneLineHi &&
          other.descHi == this.descHi &&
          other.duration == this.duration &&
          other.payloadJson == this.payloadJson &&
          other.status == this.status);
}

class NodesCompanion extends UpdateCompanion<Node> {
  final Value<String> id;
  final Value<String> type;
  final Value<String?> nameHi;
  final Value<String?> nameEn;
  final Value<String?> oneLineHi;
  final Value<String?> descHi;
  final Value<String?> duration;
  final Value<String> payloadJson;
  final Value<String> status;
  final Value<int> rowid;
  const NodesCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.nameHi = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.oneLineHi = const Value.absent(),
    this.descHi = const Value.absent(),
    this.duration = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NodesCompanion.insert({
    required String id,
    required String type,
    this.nameHi = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.oneLineHi = const Value.absent(),
    this.descHi = const Value.absent(),
    this.duration = const Value.absent(),
    required String payloadJson,
    required String status,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        type = Value(type),
        payloadJson = Value(payloadJson),
        status = Value(status);
  static Insertable<Node> custom({
    Expression<String>? id,
    Expression<String>? type,
    Expression<String>? nameHi,
    Expression<String>? nameEn,
    Expression<String>? oneLineHi,
    Expression<String>? descHi,
    Expression<String>? duration,
    Expression<String>? payloadJson,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (nameHi != null) 'name_hi': nameHi,
      if (nameEn != null) 'name_en': nameEn,
      if (oneLineHi != null) 'one_line_hi': oneLineHi,
      if (descHi != null) 'desc_hi': descHi,
      if (duration != null) 'duration': duration,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NodesCompanion copyWith(
      {Value<String>? id,
      Value<String>? type,
      Value<String?>? nameHi,
      Value<String?>? nameEn,
      Value<String?>? oneLineHi,
      Value<String?>? descHi,
      Value<String?>? duration,
      Value<String>? payloadJson,
      Value<String>? status,
      Value<int>? rowid}) {
    return NodesCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      nameHi: nameHi ?? this.nameHi,
      nameEn: nameEn ?? this.nameEn,
      oneLineHi: oneLineHi ?? this.oneLineHi,
      descHi: descHi ?? this.descHi,
      duration: duration ?? this.duration,
      payloadJson: payloadJson ?? this.payloadJson,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (nameHi.present) {
      map['name_hi'] = Variable<String>(nameHi.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (oneLineHi.present) {
      map['one_line_hi'] = Variable<String>(oneLineHi.value);
    }
    if (descHi.present) {
      map['desc_hi'] = Variable<String>(descHi.value);
    }
    if (duration.present) {
      map['duration'] = Variable<String>(duration.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NodesCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('nameHi: $nameHi, ')
          ..write('nameEn: $nameEn, ')
          ..write('oneLineHi: $oneLineHi, ')
          ..write('descHi: $descHi, ')
          ..write('duration: $duration, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EdgesTable extends Edges with TableInfo<$EdgesTable, Edge> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EdgesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _fromIdMeta = const VerificationMeta('fromId');
  @override
  late final GeneratedColumn<String> fromId = GeneratedColumn<String>(
      'from_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _toIdMeta = const VerificationMeta('toId');
  @override
  late final GeneratedColumn<String> toId = GeneratedColumn<String>(
      'to_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
      'kind', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, fromId, toId, kind];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'edges';
  @override
  VerificationContext validateIntegrity(Insertable<Edge> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('from_id')) {
      context.handle(_fromIdMeta,
          fromId.isAcceptableOrUnknown(data['from_id']!, _fromIdMeta));
    } else if (isInserting) {
      context.missing(_fromIdMeta);
    }
    if (data.containsKey('to_id')) {
      context.handle(
          _toIdMeta, toId.isAcceptableOrUnknown(data['to_id']!, _toIdMeta));
    } else if (isInserting) {
      context.missing(_toIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
          _kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Edge map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Edge(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      fromId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}from_id'])!,
      toId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}to_id'])!,
      kind: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
    );
  }

  @override
  $EdgesTable createAlias(String alias) {
    return $EdgesTable(attachedDatabase, alias);
  }
}

class Edge extends DataClass implements Insertable<Edge> {
  final int id;
  final String fromId;
  final String toId;
  final String kind;
  const Edge(
      {required this.id,
      required this.fromId,
      required this.toId,
      required this.kind});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['from_id'] = Variable<String>(fromId);
    map['to_id'] = Variable<String>(toId);
    map['kind'] = Variable<String>(kind);
    return map;
  }

  EdgesCompanion toCompanion(bool nullToAbsent) {
    return EdgesCompanion(
      id: Value(id),
      fromId: Value(fromId),
      toId: Value(toId),
      kind: Value(kind),
    );
  }

  factory Edge.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Edge(
      id: serializer.fromJson<int>(json['id']),
      fromId: serializer.fromJson<String>(json['fromId']),
      toId: serializer.fromJson<String>(json['toId']),
      kind: serializer.fromJson<String>(json['kind']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fromId': serializer.toJson<String>(fromId),
      'toId': serializer.toJson<String>(toId),
      'kind': serializer.toJson<String>(kind),
    };
  }

  Edge copyWith({int? id, String? fromId, String? toId, String? kind}) => Edge(
        id: id ?? this.id,
        fromId: fromId ?? this.fromId,
        toId: toId ?? this.toId,
        kind: kind ?? this.kind,
      );
  Edge copyWithCompanion(EdgesCompanion data) {
    return Edge(
      id: data.id.present ? data.id.value : this.id,
      fromId: data.fromId.present ? data.fromId.value : this.fromId,
      toId: data.toId.present ? data.toId.value : this.toId,
      kind: data.kind.present ? data.kind.value : this.kind,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Edge(')
          ..write('id: $id, ')
          ..write('fromId: $fromId, ')
          ..write('toId: $toId, ')
          ..write('kind: $kind')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, fromId, toId, kind);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Edge &&
          other.id == this.id &&
          other.fromId == this.fromId &&
          other.toId == this.toId &&
          other.kind == this.kind);
}

class EdgesCompanion extends UpdateCompanion<Edge> {
  final Value<int> id;
  final Value<String> fromId;
  final Value<String> toId;
  final Value<String> kind;
  const EdgesCompanion({
    this.id = const Value.absent(),
    this.fromId = const Value.absent(),
    this.toId = const Value.absent(),
    this.kind = const Value.absent(),
  });
  EdgesCompanion.insert({
    this.id = const Value.absent(),
    required String fromId,
    required String toId,
    required String kind,
  })  : fromId = Value(fromId),
        toId = Value(toId),
        kind = Value(kind);
  static Insertable<Edge> custom({
    Expression<int>? id,
    Expression<String>? fromId,
    Expression<String>? toId,
    Expression<String>? kind,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fromId != null) 'from_id': fromId,
      if (toId != null) 'to_id': toId,
      if (kind != null) 'kind': kind,
    });
  }

  EdgesCompanion copyWith(
      {Value<int>? id,
      Value<String>? fromId,
      Value<String>? toId,
      Value<String>? kind}) {
    return EdgesCompanion(
      id: id ?? this.id,
      fromId: fromId ?? this.fromId,
      toId: toId ?? this.toId,
      kind: kind ?? this.kind,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fromId.present) {
      map['from_id'] = Variable<String>(fromId.value);
    }
    if (toId.present) {
      map['to_id'] = Variable<String>(toId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EdgesCompanion(')
          ..write('id: $id, ')
          ..write('fromId: $fromId, ')
          ..write('toId: $toId, ')
          ..write('kind: $kind')
          ..write(')'))
        .toString();
  }
}

class $ExamCalendarTable extends ExamCalendar
    with TableInfo<$ExamCalendarTable, ExamCalendarData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExamCalendarTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, payloadJson];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exam_calendar';
  @override
  VerificationContext validateIntegrity(Insertable<ExamCalendarData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExamCalendarData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExamCalendarData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
    );
  }

  @override
  $ExamCalendarTable createAlias(String alias) {
    return $ExamCalendarTable(attachedDatabase, alias);
  }
}

class ExamCalendarData extends DataClass
    implements Insertable<ExamCalendarData> {
  final String id;
  final String payloadJson;
  const ExamCalendarData({required this.id, required this.payloadJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload_json'] = Variable<String>(payloadJson);
    return map;
  }

  ExamCalendarCompanion toCompanion(bool nullToAbsent) {
    return ExamCalendarCompanion(
      id: Value(id),
      payloadJson: Value(payloadJson),
    );
  }

  factory ExamCalendarData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExamCalendarData(
      id: serializer.fromJson<String>(json['id']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payloadJson': serializer.toJson<String>(payloadJson),
    };
  }

  ExamCalendarData copyWith({String? id, String? payloadJson}) =>
      ExamCalendarData(
        id: id ?? this.id,
        payloadJson: payloadJson ?? this.payloadJson,
      );
  ExamCalendarData copyWithCompanion(ExamCalendarCompanion data) {
    return ExamCalendarData(
      id: data.id.present ? data.id.value : this.id,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExamCalendarData(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payloadJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExamCalendarData &&
          other.id == this.id &&
          other.payloadJson == this.payloadJson);
}

class ExamCalendarCompanion extends UpdateCompanion<ExamCalendarData> {
  final Value<String> id;
  final Value<String> payloadJson;
  final Value<int> rowid;
  const ExamCalendarCompanion({
    this.id = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExamCalendarCompanion.insert({
    required String id,
    required String payloadJson,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        payloadJson = Value(payloadJson);
  static Insertable<ExamCalendarData> custom({
    Expression<String>? id,
    Expression<String>? payloadJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExamCalendarCompanion copyWith(
      {Value<String>? id, Value<String>? payloadJson, Value<int>? rowid}) {
    return ExamCalendarCompanion(
      id: id ?? this.id,
      payloadJson: payloadJson ?? this.payloadJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExamCalendarCompanion(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ScholarshipsTable extends Scholarships
    with TableInfo<$ScholarshipsTable, Scholarship> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScholarshipsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, payloadJson];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'scholarships';
  @override
  VerificationContext validateIntegrity(Insertable<Scholarship> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Scholarship map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Scholarship(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
    );
  }

  @override
  $ScholarshipsTable createAlias(String alias) {
    return $ScholarshipsTable(attachedDatabase, alias);
  }
}

class Scholarship extends DataClass implements Insertable<Scholarship> {
  final String id;
  final String payloadJson;
  const Scholarship({required this.id, required this.payloadJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload_json'] = Variable<String>(payloadJson);
    return map;
  }

  ScholarshipsCompanion toCompanion(bool nullToAbsent) {
    return ScholarshipsCompanion(
      id: Value(id),
      payloadJson: Value(payloadJson),
    );
  }

  factory Scholarship.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Scholarship(
      id: serializer.fromJson<String>(json['id']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payloadJson': serializer.toJson<String>(payloadJson),
    };
  }

  Scholarship copyWith({String? id, String? payloadJson}) => Scholarship(
        id: id ?? this.id,
        payloadJson: payloadJson ?? this.payloadJson,
      );
  Scholarship copyWithCompanion(ScholarshipsCompanion data) {
    return Scholarship(
      id: data.id.present ? data.id.value : this.id,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Scholarship(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payloadJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Scholarship &&
          other.id == this.id &&
          other.payloadJson == this.payloadJson);
}

class ScholarshipsCompanion extends UpdateCompanion<Scholarship> {
  final Value<String> id;
  final Value<String> payloadJson;
  final Value<int> rowid;
  const ScholarshipsCompanion({
    this.id = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ScholarshipsCompanion.insert({
    required String id,
    required String payloadJson,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        payloadJson = Value(payloadJson);
  static Insertable<Scholarship> custom({
    Expression<String>? id,
    Expression<String>? payloadJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ScholarshipsCompanion copyWith(
      {Value<String>? id, Value<String>? payloadJson, Value<int>? rowid}) {
    return ScholarshipsCompanion(
      id: id ?? this.id,
      payloadJson: payloadJson ?? this.payloadJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScholarshipsCompanion(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GlossaryTable extends Glossary
    with TableInfo<$GlossaryTable, GlossaryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GlossaryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, payloadJson];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'glossary';
  @override
  VerificationContext validateIntegrity(Insertable<GlossaryData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GlossaryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GlossaryData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
    );
  }

  @override
  $GlossaryTable createAlias(String alias) {
    return $GlossaryTable(attachedDatabase, alias);
  }
}

class GlossaryData extends DataClass implements Insertable<GlossaryData> {
  final String id;
  final String payloadJson;
  const GlossaryData({required this.id, required this.payloadJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload_json'] = Variable<String>(payloadJson);
    return map;
  }

  GlossaryCompanion toCompanion(bool nullToAbsent) {
    return GlossaryCompanion(
      id: Value(id),
      payloadJson: Value(payloadJson),
    );
  }

  factory GlossaryData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GlossaryData(
      id: serializer.fromJson<String>(json['id']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payloadJson': serializer.toJson<String>(payloadJson),
    };
  }

  GlossaryData copyWith({String? id, String? payloadJson}) => GlossaryData(
        id: id ?? this.id,
        payloadJson: payloadJson ?? this.payloadJson,
      );
  GlossaryData copyWithCompanion(GlossaryCompanion data) {
    return GlossaryData(
      id: data.id.present ? data.id.value : this.id,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GlossaryData(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payloadJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GlossaryData &&
          other.id == this.id &&
          other.payloadJson == this.payloadJson);
}

class GlossaryCompanion extends UpdateCompanion<GlossaryData> {
  final Value<String> id;
  final Value<String> payloadJson;
  final Value<int> rowid;
  const GlossaryCompanion({
    this.id = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GlossaryCompanion.insert({
    required String id,
    required String payloadJson,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        payloadJson = Value(payloadJson);
  static Insertable<GlossaryData> custom({
    Expression<String>? id,
    Expression<String>? payloadJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GlossaryCompanion copyWith(
      {Value<String>? id, Value<String>? payloadJson, Value<int>? rowid}) {
    return GlossaryCompanion(
      id: id ?? this.id,
      payloadJson: payloadJson ?? this.payloadJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GlossaryCompanion(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FraudPatternsTable extends FraudPatterns
    with TableInfo<$FraudPatternsTable, FraudPattern> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FraudPatternsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, payloadJson];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fraud_patterns';
  @override
  VerificationContext validateIntegrity(Insertable<FraudPattern> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FraudPattern map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FraudPattern(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
    );
  }

  @override
  $FraudPatternsTable createAlias(String alias) {
    return $FraudPatternsTable(attachedDatabase, alias);
  }
}

class FraudPattern extends DataClass implements Insertable<FraudPattern> {
  final String id;
  final String payloadJson;
  const FraudPattern({required this.id, required this.payloadJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload_json'] = Variable<String>(payloadJson);
    return map;
  }

  FraudPatternsCompanion toCompanion(bool nullToAbsent) {
    return FraudPatternsCompanion(
      id: Value(id),
      payloadJson: Value(payloadJson),
    );
  }

  factory FraudPattern.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FraudPattern(
      id: serializer.fromJson<String>(json['id']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payloadJson': serializer.toJson<String>(payloadJson),
    };
  }

  FraudPattern copyWith({String? id, String? payloadJson}) => FraudPattern(
        id: id ?? this.id,
        payloadJson: payloadJson ?? this.payloadJson,
      );
  FraudPattern copyWithCompanion(FraudPatternsCompanion data) {
    return FraudPattern(
      id: data.id.present ? data.id.value : this.id,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FraudPattern(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payloadJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FraudPattern &&
          other.id == this.id &&
          other.payloadJson == this.payloadJson);
}

class FraudPatternsCompanion extends UpdateCompanion<FraudPattern> {
  final Value<String> id;
  final Value<String> payloadJson;
  final Value<int> rowid;
  const FraudPatternsCompanion({
    this.id = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FraudPatternsCompanion.insert({
    required String id,
    required String payloadJson,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        payloadJson = Value(payloadJson);
  static Insertable<FraudPattern> custom({
    Expression<String>? id,
    Expression<String>? payloadJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FraudPatternsCompanion copyWith(
      {Value<String>? id, Value<String>? payloadJson, Value<int>? rowid}) {
    return FraudPatternsCompanion(
      id: id ?? this.id,
      payloadJson: payloadJson ?? this.payloadJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FraudPatternsCompanion(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FieldOfWeekTable extends FieldOfWeek
    with TableInfo<$FieldOfWeekTable, FieldOfWeekData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FieldOfWeekTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, payloadJson];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'field_of_week';
  @override
  VerificationContext validateIntegrity(Insertable<FieldOfWeekData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FieldOfWeekData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FieldOfWeekData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
    );
  }

  @override
  $FieldOfWeekTable createAlias(String alias) {
    return $FieldOfWeekTable(attachedDatabase, alias);
  }
}

class FieldOfWeekData extends DataClass implements Insertable<FieldOfWeekData> {
  final String id;
  final String payloadJson;
  const FieldOfWeekData({required this.id, required this.payloadJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload_json'] = Variable<String>(payloadJson);
    return map;
  }

  FieldOfWeekCompanion toCompanion(bool nullToAbsent) {
    return FieldOfWeekCompanion(
      id: Value(id),
      payloadJson: Value(payloadJson),
    );
  }

  factory FieldOfWeekData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FieldOfWeekData(
      id: serializer.fromJson<String>(json['id']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payloadJson': serializer.toJson<String>(payloadJson),
    };
  }

  FieldOfWeekData copyWith({String? id, String? payloadJson}) =>
      FieldOfWeekData(
        id: id ?? this.id,
        payloadJson: payloadJson ?? this.payloadJson,
      );
  FieldOfWeekData copyWithCompanion(FieldOfWeekCompanion data) {
    return FieldOfWeekData(
      id: data.id.present ? data.id.value : this.id,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FieldOfWeekData(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payloadJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FieldOfWeekData &&
          other.id == this.id &&
          other.payloadJson == this.payloadJson);
}

class FieldOfWeekCompanion extends UpdateCompanion<FieldOfWeekData> {
  final Value<String> id;
  final Value<String> payloadJson;
  final Value<int> rowid;
  const FieldOfWeekCompanion({
    this.id = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FieldOfWeekCompanion.insert({
    required String id,
    required String payloadJson,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        payloadJson = Value(payloadJson);
  static Insertable<FieldOfWeekData> custom({
    Expression<String>? id,
    Expression<String>? payloadJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FieldOfWeekCompanion copyWith(
      {Value<String>? id, Value<String>? payloadJson, Value<int>? rowid}) {
    return FieldOfWeekCompanion(
      id: id ?? this.id,
      payloadJson: payloadJson ?? this.payloadJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FieldOfWeekCompanion(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StoriesTable extends Stories with TableInfo<$StoriesTable, Story> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, payloadJson];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stories';
  @override
  VerificationContext validateIntegrity(Insertable<Story> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Story map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Story(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
    );
  }

  @override
  $StoriesTable createAlias(String alias) {
    return $StoriesTable(attachedDatabase, alias);
  }
}

class Story extends DataClass implements Insertable<Story> {
  final String id;
  final String payloadJson;
  const Story({required this.id, required this.payloadJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload_json'] = Variable<String>(payloadJson);
    return map;
  }

  StoriesCompanion toCompanion(bool nullToAbsent) {
    return StoriesCompanion(
      id: Value(id),
      payloadJson: Value(payloadJson),
    );
  }

  factory Story.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Story(
      id: serializer.fromJson<String>(json['id']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payloadJson': serializer.toJson<String>(payloadJson),
    };
  }

  Story copyWith({String? id, String? payloadJson}) => Story(
        id: id ?? this.id,
        payloadJson: payloadJson ?? this.payloadJson,
      );
  Story copyWithCompanion(StoriesCompanion data) {
    return Story(
      id: data.id.present ? data.id.value : this.id,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Story(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payloadJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Story &&
          other.id == this.id &&
          other.payloadJson == this.payloadJson);
}

class StoriesCompanion extends UpdateCompanion<Story> {
  final Value<String> id;
  final Value<String> payloadJson;
  final Value<int> rowid;
  const StoriesCompanion({
    this.id = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StoriesCompanion.insert({
    required String id,
    required String payloadJson,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        payloadJson = Value(payloadJson);
  static Insertable<Story> custom({
    Expression<String>? id,
    Expression<String>? payloadJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StoriesCompanion copyWith(
      {Value<String>? id, Value<String>? payloadJson, Value<int>? rowid}) {
    return StoriesCompanion(
      id: id ?? this.id,
      payloadJson: payloadJson ?? this.payloadJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StoriesCompanion(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProfilesTable extends Profiles with TableInfo<$ProfilesTable, Profile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _colorValueMeta =
      const VerificationMeta('colorValue');
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
      'color_value', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _stageIdMeta =
      const VerificationMeta('stageId');
  @override
  late final GeneratedColumn<String> stageId = GeneratedColumn<String>(
      'stage_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _stateCodeMeta =
      const VerificationMeta('stateCode');
  @override
  late final GeneratedColumn<String> stateCode = GeneratedColumn<String>(
      'state_code', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, colorValue, stageId, stateCode, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(Insertable<Profile> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color_value')) {
      context.handle(
          _colorValueMeta,
          colorValue.isAcceptableOrUnknown(
              data['color_value']!, _colorValueMeta));
    } else if (isInserting) {
      context.missing(_colorValueMeta);
    }
    if (data.containsKey('stage_id')) {
      context.handle(_stageIdMeta,
          stageId.isAcceptableOrUnknown(data['stage_id']!, _stageIdMeta));
    }
    if (data.containsKey('state_code')) {
      context.handle(_stateCodeMeta,
          stateCode.isAcceptableOrUnknown(data['state_code']!, _stateCodeMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Profile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Profile(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      colorValue: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}color_value'])!,
      stageId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}stage_id']),
      stateCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}state_code']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $ProfilesTable createAlias(String alias) {
    return $ProfilesTable(attachedDatabase, alias);
  }
}

class Profile extends DataClass implements Insertable<Profile> {
  final String id;
  final String name;
  final int colorValue;
  final String? stageId;
  final String? stateCode;
  final int createdAt;
  const Profile(
      {required this.id,
      required this.name,
      required this.colorValue,
      this.stageId,
      this.stateCode,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['color_value'] = Variable<int>(colorValue);
    if (!nullToAbsent || stageId != null) {
      map['stage_id'] = Variable<String>(stageId);
    }
    if (!nullToAbsent || stateCode != null) {
      map['state_code'] = Variable<String>(stateCode);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  ProfilesCompanion toCompanion(bool nullToAbsent) {
    return ProfilesCompanion(
      id: Value(id),
      name: Value(name),
      colorValue: Value(colorValue),
      stageId: stageId == null && nullToAbsent
          ? const Value.absent()
          : Value(stageId),
      stateCode: stateCode == null && nullToAbsent
          ? const Value.absent()
          : Value(stateCode),
      createdAt: Value(createdAt),
    );
  }

  factory Profile.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Profile(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      stageId: serializer.fromJson<String?>(json['stageId']),
      stateCode: serializer.fromJson<String?>(json['stateCode']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'colorValue': serializer.toJson<int>(colorValue),
      'stageId': serializer.toJson<String?>(stageId),
      'stateCode': serializer.toJson<String?>(stateCode),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  Profile copyWith(
          {String? id,
          String? name,
          int? colorValue,
          Value<String?> stageId = const Value.absent(),
          Value<String?> stateCode = const Value.absent(),
          int? createdAt}) =>
      Profile(
        id: id ?? this.id,
        name: name ?? this.name,
        colorValue: colorValue ?? this.colorValue,
        stageId: stageId.present ? stageId.value : this.stageId,
        stateCode: stateCode.present ? stateCode.value : this.stateCode,
        createdAt: createdAt ?? this.createdAt,
      );
  Profile copyWithCompanion(ProfilesCompanion data) {
    return Profile(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      colorValue:
          data.colorValue.present ? data.colorValue.value : this.colorValue,
      stageId: data.stageId.present ? data.stageId.value : this.stageId,
      stateCode: data.stateCode.present ? data.stateCode.value : this.stateCode,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Profile(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('stageId: $stageId, ')
          ..write('stateCode: $stateCode, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, colorValue, stageId, stateCode, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Profile &&
          other.id == this.id &&
          other.name == this.name &&
          other.colorValue == this.colorValue &&
          other.stageId == this.stageId &&
          other.stateCode == this.stateCode &&
          other.createdAt == this.createdAt);
}

class ProfilesCompanion extends UpdateCompanion<Profile> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> colorValue;
  final Value<String?> stageId;
  final Value<String?> stateCode;
  final Value<int> createdAt;
  final Value<int> rowid;
  const ProfilesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.stageId = const Value.absent(),
    this.stateCode = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilesCompanion.insert({
    required String id,
    required String name,
    required int colorValue,
    this.stageId = const Value.absent(),
    this.stateCode = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        colorValue = Value(colorValue),
        createdAt = Value(createdAt);
  static Insertable<Profile> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? colorValue,
    Expression<String>? stageId,
    Expression<String>? stateCode,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (colorValue != null) 'color_value': colorValue,
      if (stageId != null) 'stage_id': stageId,
      if (stateCode != null) 'state_code': stateCode,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilesCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<int>? colorValue,
      Value<String?>? stageId,
      Value<String?>? stateCode,
      Value<int>? createdAt,
      Value<int>? rowid}) {
    return ProfilesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      stageId: stageId ?? this.stageId,
      stateCode: stateCode ?? this.stateCode,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (stageId.present) {
      map['stage_id'] = Variable<String>(stageId.value);
    }
    if (stateCode.present) {
      map['state_code'] = Variable<String>(stateCode.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('stageId: $stageId, ')
          ..write('stateCode: $stateCode, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MyPathsTable extends MyPaths with TableInfo<$MyPathsTable, MyPath> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MyPathsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _slotMeta = const VerificationMeta('slot');
  @override
  late final GeneratedColumn<String> slot = GeneratedColumn<String>(
      'slot', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _careerIdMeta =
      const VerificationMeta('careerId');
  @override
  late final GeneratedColumn<String> careerId = GeneratedColumn<String>(
      'career_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _courseIdMeta =
      const VerificationMeta('courseId');
  @override
  late final GeneratedColumn<String> courseId = GeneratedColumn<String>(
      'course_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _savedAtMeta =
      const VerificationMeta('savedAt');
  @override
  late final GeneratedColumn<int> savedAt = GeneratedColumn<int>(
      'saved_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [profileId, slot, careerId, courseId, savedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'my_paths';
  @override
  VerificationContext validateIntegrity(Insertable<MyPath> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('slot')) {
      context.handle(
          _slotMeta, slot.isAcceptableOrUnknown(data['slot']!, _slotMeta));
    } else if (isInserting) {
      context.missing(_slotMeta);
    }
    if (data.containsKey('career_id')) {
      context.handle(_careerIdMeta,
          careerId.isAcceptableOrUnknown(data['career_id']!, _careerIdMeta));
    } else if (isInserting) {
      context.missing(_careerIdMeta);
    }
    if (data.containsKey('course_id')) {
      context.handle(_courseIdMeta,
          courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta));
    } else if (isInserting) {
      context.missing(_courseIdMeta);
    }
    if (data.containsKey('saved_at')) {
      context.handle(_savedAtMeta,
          savedAt.isAcceptableOrUnknown(data['saved_at']!, _savedAtMeta));
    } else if (isInserting) {
      context.missing(_savedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profileId, slot};
  @override
  MyPath map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MyPath(
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_id'])!,
      slot: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}slot'])!,
      careerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}career_id'])!,
      courseId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}course_id'])!,
      savedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}saved_at'])!,
    );
  }

  @override
  $MyPathsTable createAlias(String alias) {
    return $MyPathsTable(attachedDatabase, alias);
  }
}

class MyPath extends DataClass implements Insertable<MyPath> {
  final String profileId;
  final String slot;
  final String careerId;
  final String courseId;
  final int savedAt;
  const MyPath(
      {required this.profileId,
      required this.slot,
      required this.careerId,
      required this.courseId,
      required this.savedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['slot'] = Variable<String>(slot);
    map['career_id'] = Variable<String>(careerId);
    map['course_id'] = Variable<String>(courseId);
    map['saved_at'] = Variable<int>(savedAt);
    return map;
  }

  MyPathsCompanion toCompanion(bool nullToAbsent) {
    return MyPathsCompanion(
      profileId: Value(profileId),
      slot: Value(slot),
      careerId: Value(careerId),
      courseId: Value(courseId),
      savedAt: Value(savedAt),
    );
  }

  factory MyPath.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MyPath(
      profileId: serializer.fromJson<String>(json['profileId']),
      slot: serializer.fromJson<String>(json['slot']),
      careerId: serializer.fromJson<String>(json['careerId']),
      courseId: serializer.fromJson<String>(json['courseId']),
      savedAt: serializer.fromJson<int>(json['savedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<String>(profileId),
      'slot': serializer.toJson<String>(slot),
      'careerId': serializer.toJson<String>(careerId),
      'courseId': serializer.toJson<String>(courseId),
      'savedAt': serializer.toJson<int>(savedAt),
    };
  }

  MyPath copyWith(
          {String? profileId,
          String? slot,
          String? careerId,
          String? courseId,
          int? savedAt}) =>
      MyPath(
        profileId: profileId ?? this.profileId,
        slot: slot ?? this.slot,
        careerId: careerId ?? this.careerId,
        courseId: courseId ?? this.courseId,
        savedAt: savedAt ?? this.savedAt,
      );
  MyPath copyWithCompanion(MyPathsCompanion data) {
    return MyPath(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      slot: data.slot.present ? data.slot.value : this.slot,
      careerId: data.careerId.present ? data.careerId.value : this.careerId,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MyPath(')
          ..write('profileId: $profileId, ')
          ..write('slot: $slot, ')
          ..write('careerId: $careerId, ')
          ..write('courseId: $courseId, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(profileId, slot, careerId, courseId, savedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MyPath &&
          other.profileId == this.profileId &&
          other.slot == this.slot &&
          other.careerId == this.careerId &&
          other.courseId == this.courseId &&
          other.savedAt == this.savedAt);
}

class MyPathsCompanion extends UpdateCompanion<MyPath> {
  final Value<String> profileId;
  final Value<String> slot;
  final Value<String> careerId;
  final Value<String> courseId;
  final Value<int> savedAt;
  final Value<int> rowid;
  const MyPathsCompanion({
    this.profileId = const Value.absent(),
    this.slot = const Value.absent(),
    this.careerId = const Value.absent(),
    this.courseId = const Value.absent(),
    this.savedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MyPathsCompanion.insert({
    required String profileId,
    required String slot,
    required String careerId,
    required String courseId,
    required int savedAt,
    this.rowid = const Value.absent(),
  })  : profileId = Value(profileId),
        slot = Value(slot),
        careerId = Value(careerId),
        courseId = Value(courseId),
        savedAt = Value(savedAt);
  static Insertable<MyPath> custom({
    Expression<String>? profileId,
    Expression<String>? slot,
    Expression<String>? careerId,
    Expression<String>? courseId,
    Expression<int>? savedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (slot != null) 'slot': slot,
      if (careerId != null) 'career_id': careerId,
      if (courseId != null) 'course_id': courseId,
      if (savedAt != null) 'saved_at': savedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MyPathsCompanion copyWith(
      {Value<String>? profileId,
      Value<String>? slot,
      Value<String>? careerId,
      Value<String>? courseId,
      Value<int>? savedAt,
      Value<int>? rowid}) {
    return MyPathsCompanion(
      profileId: profileId ?? this.profileId,
      slot: slot ?? this.slot,
      careerId: careerId ?? this.careerId,
      courseId: courseId ?? this.courseId,
      savedAt: savedAt ?? this.savedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (slot.present) {
      map['slot'] = Variable<String>(slot.value);
    }
    if (careerId.present) {
      map['career_id'] = Variable<String>(careerId.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<String>(courseId.value);
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<int>(savedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MyPathsCompanion(')
          ..write('profileId: $profileId, ')
          ..write('slot: $slot, ')
          ..write('careerId: $careerId, ')
          ..write('courseId: $courseId, ')
          ..write('savedAt: $savedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StepProgressTable extends StepProgress
    with TableInfo<$StepProgressTable, StepProgressData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StepProgressTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nodeIdMeta = const VerificationMeta('nodeId');
  @override
  late final GeneratedColumn<String> nodeId = GeneratedColumn<String>(
      'node_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _doneMeta = const VerificationMeta('done');
  @override
  late final GeneratedColumn<bool> done = GeneratedColumn<bool>(
      'done', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("done" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _doneAtMeta = const VerificationMeta('doneAt');
  @override
  late final GeneratedColumn<int> doneAt = GeneratedColumn<int>(
      'done_at', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [profileId, nodeId, done, doneAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'step_progress';
  @override
  VerificationContext validateIntegrity(Insertable<StepProgressData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('node_id')) {
      context.handle(_nodeIdMeta,
          nodeId.isAcceptableOrUnknown(data['node_id']!, _nodeIdMeta));
    } else if (isInserting) {
      context.missing(_nodeIdMeta);
    }
    if (data.containsKey('done')) {
      context.handle(
          _doneMeta, done.isAcceptableOrUnknown(data['done']!, _doneMeta));
    }
    if (data.containsKey('done_at')) {
      context.handle(_doneAtMeta,
          doneAt.isAcceptableOrUnknown(data['done_at']!, _doneAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profileId, nodeId};
  @override
  StepProgressData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StepProgressData(
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_id'])!,
      nodeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}node_id'])!,
      done: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}done'])!,
      doneAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}done_at']),
    );
  }

  @override
  $StepProgressTable createAlias(String alias) {
    return $StepProgressTable(attachedDatabase, alias);
  }
}

class StepProgressData extends DataClass
    implements Insertable<StepProgressData> {
  final String profileId;
  final String nodeId;
  final bool done;
  final int? doneAt;
  const StepProgressData(
      {required this.profileId,
      required this.nodeId,
      required this.done,
      this.doneAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['node_id'] = Variable<String>(nodeId);
    map['done'] = Variable<bool>(done);
    if (!nullToAbsent || doneAt != null) {
      map['done_at'] = Variable<int>(doneAt);
    }
    return map;
  }

  StepProgressCompanion toCompanion(bool nullToAbsent) {
    return StepProgressCompanion(
      profileId: Value(profileId),
      nodeId: Value(nodeId),
      done: Value(done),
      doneAt:
          doneAt == null && nullToAbsent ? const Value.absent() : Value(doneAt),
    );
  }

  factory StepProgressData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StepProgressData(
      profileId: serializer.fromJson<String>(json['profileId']),
      nodeId: serializer.fromJson<String>(json['nodeId']),
      done: serializer.fromJson<bool>(json['done']),
      doneAt: serializer.fromJson<int?>(json['doneAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<String>(profileId),
      'nodeId': serializer.toJson<String>(nodeId),
      'done': serializer.toJson<bool>(done),
      'doneAt': serializer.toJson<int?>(doneAt),
    };
  }

  StepProgressData copyWith(
          {String? profileId,
          String? nodeId,
          bool? done,
          Value<int?> doneAt = const Value.absent()}) =>
      StepProgressData(
        profileId: profileId ?? this.profileId,
        nodeId: nodeId ?? this.nodeId,
        done: done ?? this.done,
        doneAt: doneAt.present ? doneAt.value : this.doneAt,
      );
  StepProgressData copyWithCompanion(StepProgressCompanion data) {
    return StepProgressData(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      nodeId: data.nodeId.present ? data.nodeId.value : this.nodeId,
      done: data.done.present ? data.done.value : this.done,
      doneAt: data.doneAt.present ? data.doneAt.value : this.doneAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StepProgressData(')
          ..write('profileId: $profileId, ')
          ..write('nodeId: $nodeId, ')
          ..write('done: $done, ')
          ..write('doneAt: $doneAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(profileId, nodeId, done, doneAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StepProgressData &&
          other.profileId == this.profileId &&
          other.nodeId == this.nodeId &&
          other.done == this.done &&
          other.doneAt == this.doneAt);
}

class StepProgressCompanion extends UpdateCompanion<StepProgressData> {
  final Value<String> profileId;
  final Value<String> nodeId;
  final Value<bool> done;
  final Value<int?> doneAt;
  final Value<int> rowid;
  const StepProgressCompanion({
    this.profileId = const Value.absent(),
    this.nodeId = const Value.absent(),
    this.done = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StepProgressCompanion.insert({
    required String profileId,
    required String nodeId,
    this.done = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : profileId = Value(profileId),
        nodeId = Value(nodeId);
  static Insertable<StepProgressData> custom({
    Expression<String>? profileId,
    Expression<String>? nodeId,
    Expression<bool>? done,
    Expression<int>? doneAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (nodeId != null) 'node_id': nodeId,
      if (done != null) 'done': done,
      if (doneAt != null) 'done_at': doneAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StepProgressCompanion copyWith(
      {Value<String>? profileId,
      Value<String>? nodeId,
      Value<bool>? done,
      Value<int?>? doneAt,
      Value<int>? rowid}) {
    return StepProgressCompanion(
      profileId: profileId ?? this.profileId,
      nodeId: nodeId ?? this.nodeId,
      done: done ?? this.done,
      doneAt: doneAt ?? this.doneAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (nodeId.present) {
      map['node_id'] = Variable<String>(nodeId.value);
    }
    if (done.present) {
      map['done'] = Variable<bool>(done.value);
    }
    if (doneAt.present) {
      map['done_at'] = Variable<int>(doneAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StepProgressCompanion(')
          ..write('profileId: $profileId, ')
          ..write('nodeId: $nodeId, ')
          ..write('done: $done, ')
          ..write('doneAt: $doneAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CheckinsTable extends Checkins with TableInfo<$CheckinsTable, Checkin> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CheckinsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _answerMeta = const VerificationMeta('answer');
  @override
  late final GeneratedColumn<String> answer = GeneratedColumn<String>(
      'answer', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<int> at = GeneratedColumn<int>(
      'at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, profileId, answer, at];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'checkins';
  @override
  VerificationContext validateIntegrity(Insertable<Checkin> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('answer')) {
      context.handle(_answerMeta,
          answer.isAcceptableOrUnknown(data['answer']!, _answerMeta));
    } else if (isInserting) {
      context.missing(_answerMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Checkin map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Checkin(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_id'])!,
      answer: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}answer'])!,
      at: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}at'])!,
    );
  }

  @override
  $CheckinsTable createAlias(String alias) {
    return $CheckinsTable(attachedDatabase, alias);
  }
}

class Checkin extends DataClass implements Insertable<Checkin> {
  final int id;
  final String profileId;
  final String answer;
  final int at;
  const Checkin(
      {required this.id,
      required this.profileId,
      required this.answer,
      required this.at});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['answer'] = Variable<String>(answer);
    map['at'] = Variable<int>(at);
    return map;
  }

  CheckinsCompanion toCompanion(bool nullToAbsent) {
    return CheckinsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      answer: Value(answer),
      at: Value(at),
    );
  }

  factory Checkin.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Checkin(
      id: serializer.fromJson<int>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      answer: serializer.fromJson<String>(json['answer']),
      at: serializer.fromJson<int>(json['at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'profileId': serializer.toJson<String>(profileId),
      'answer': serializer.toJson<String>(answer),
      'at': serializer.toJson<int>(at),
    };
  }

  Checkin copyWith({int? id, String? profileId, String? answer, int? at}) =>
      Checkin(
        id: id ?? this.id,
        profileId: profileId ?? this.profileId,
        answer: answer ?? this.answer,
        at: at ?? this.at,
      );
  Checkin copyWithCompanion(CheckinsCompanion data) {
    return Checkin(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      answer: data.answer.present ? data.answer.value : this.answer,
      at: data.at.present ? data.at.value : this.at,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Checkin(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('answer: $answer, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, profileId, answer, at);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Checkin &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.answer == this.answer &&
          other.at == this.at);
}

class CheckinsCompanion extends UpdateCompanion<Checkin> {
  final Value<int> id;
  final Value<String> profileId;
  final Value<String> answer;
  final Value<int> at;
  const CheckinsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.answer = const Value.absent(),
    this.at = const Value.absent(),
  });
  CheckinsCompanion.insert({
    this.id = const Value.absent(),
    required String profileId,
    required String answer,
    required int at,
  })  : profileId = Value(profileId),
        answer = Value(answer),
        at = Value(at);
  static Insertable<Checkin> custom({
    Expression<int>? id,
    Expression<String>? profileId,
    Expression<String>? answer,
    Expression<int>? at,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (answer != null) 'answer': answer,
      if (at != null) 'at': at,
    });
  }

  CheckinsCompanion copyWith(
      {Value<int>? id,
      Value<String>? profileId,
      Value<String>? answer,
      Value<int>? at}) {
    return CheckinsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      answer: answer ?? this.answer,
      at: at ?? this.at,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (answer.present) {
      map['answer'] = Variable<String>(answer.value);
    }
    if (at.present) {
      map['at'] = Variable<int>(at.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CheckinsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('answer: $answer, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }
}

class $QuizResultsTable extends QuizResults
    with TableInfo<$QuizResultsTable, QuizResult> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuizResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _suggestedJsonMeta =
      const VerificationMeta('suggestedJson');
  @override
  late final GeneratedColumn<String> suggestedJson = GeneratedColumn<String>(
      'suggested_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<int> at = GeneratedColumn<int>(
      'at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, profileId, suggestedJson, at];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quiz_results';
  @override
  VerificationContext validateIntegrity(Insertable<QuizResult> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('suggested_json')) {
      context.handle(
          _suggestedJsonMeta,
          suggestedJson.isAcceptableOrUnknown(
              data['suggested_json']!, _suggestedJsonMeta));
    } else if (isInserting) {
      context.missing(_suggestedJsonMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuizResult map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuizResult(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_id'])!,
      suggestedJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}suggested_json'])!,
      at: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}at'])!,
    );
  }

  @override
  $QuizResultsTable createAlias(String alias) {
    return $QuizResultsTable(attachedDatabase, alias);
  }
}

class QuizResult extends DataClass implements Insertable<QuizResult> {
  final int id;
  final String profileId;
  final String suggestedJson;
  final int at;
  const QuizResult(
      {required this.id,
      required this.profileId,
      required this.suggestedJson,
      required this.at});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['suggested_json'] = Variable<String>(suggestedJson);
    map['at'] = Variable<int>(at);
    return map;
  }

  QuizResultsCompanion toCompanion(bool nullToAbsent) {
    return QuizResultsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      suggestedJson: Value(suggestedJson),
      at: Value(at),
    );
  }

  factory QuizResult.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuizResult(
      id: serializer.fromJson<int>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      suggestedJson: serializer.fromJson<String>(json['suggestedJson']),
      at: serializer.fromJson<int>(json['at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'profileId': serializer.toJson<String>(profileId),
      'suggestedJson': serializer.toJson<String>(suggestedJson),
      'at': serializer.toJson<int>(at),
    };
  }

  QuizResult copyWith(
          {int? id, String? profileId, String? suggestedJson, int? at}) =>
      QuizResult(
        id: id ?? this.id,
        profileId: profileId ?? this.profileId,
        suggestedJson: suggestedJson ?? this.suggestedJson,
        at: at ?? this.at,
      );
  QuizResult copyWithCompanion(QuizResultsCompanion data) {
    return QuizResult(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      suggestedJson: data.suggestedJson.present
          ? data.suggestedJson.value
          : this.suggestedJson,
      at: data.at.present ? data.at.value : this.at,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuizResult(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('suggestedJson: $suggestedJson, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, profileId, suggestedJson, at);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuizResult &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.suggestedJson == this.suggestedJson &&
          other.at == this.at);
}

class QuizResultsCompanion extends UpdateCompanion<QuizResult> {
  final Value<int> id;
  final Value<String> profileId;
  final Value<String> suggestedJson;
  final Value<int> at;
  const QuizResultsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.suggestedJson = const Value.absent(),
    this.at = const Value.absent(),
  });
  QuizResultsCompanion.insert({
    this.id = const Value.absent(),
    required String profileId,
    required String suggestedJson,
    required int at,
  })  : profileId = Value(profileId),
        suggestedJson = Value(suggestedJson),
        at = Value(at);
  static Insertable<QuizResult> custom({
    Expression<int>? id,
    Expression<String>? profileId,
    Expression<String>? suggestedJson,
    Expression<int>? at,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (suggestedJson != null) 'suggested_json': suggestedJson,
      if (at != null) 'at': at,
    });
  }

  QuizResultsCompanion copyWith(
      {Value<int>? id,
      Value<String>? profileId,
      Value<String>? suggestedJson,
      Value<int>? at}) {
    return QuizResultsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      suggestedJson: suggestedJson ?? this.suggestedJson,
      at: at ?? this.at,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (suggestedJson.present) {
      map['suggested_json'] = Variable<String>(suggestedJson.value);
    }
    if (at.present) {
      map['at'] = Variable<int>(at.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuizResultsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('suggestedJson: $suggestedJson, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }
}

class $DocumentsTable extends Documents
    with TableInfo<$DocumentsTable, Document> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _docIdMeta = const VerificationMeta('docId');
  @override
  late final GeneratedColumn<String> docId = GeneratedColumn<String>(
      'doc_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _doneMeta = const VerificationMeta('done');
  @override
  late final GeneratedColumn<bool> done = GeneratedColumn<bool>(
      'done', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("done" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [profileId, docId, done];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'documents';
  @override
  VerificationContext validateIntegrity(Insertable<Document> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('doc_id')) {
      context.handle(
          _docIdMeta, docId.isAcceptableOrUnknown(data['doc_id']!, _docIdMeta));
    } else if (isInserting) {
      context.missing(_docIdMeta);
    }
    if (data.containsKey('done')) {
      context.handle(
          _doneMeta, done.isAcceptableOrUnknown(data['done']!, _doneMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profileId, docId};
  @override
  Document map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Document(
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_id'])!,
      docId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}doc_id'])!,
      done: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}done'])!,
    );
  }

  @override
  $DocumentsTable createAlias(String alias) {
    return $DocumentsTable(attachedDatabase, alias);
  }
}

class Document extends DataClass implements Insertable<Document> {
  final String profileId;
  final String docId;
  final bool done;
  const Document(
      {required this.profileId, required this.docId, required this.done});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['doc_id'] = Variable<String>(docId);
    map['done'] = Variable<bool>(done);
    return map;
  }

  DocumentsCompanion toCompanion(bool nullToAbsent) {
    return DocumentsCompanion(
      profileId: Value(profileId),
      docId: Value(docId),
      done: Value(done),
    );
  }

  factory Document.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Document(
      profileId: serializer.fromJson<String>(json['profileId']),
      docId: serializer.fromJson<String>(json['docId']),
      done: serializer.fromJson<bool>(json['done']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<String>(profileId),
      'docId': serializer.toJson<String>(docId),
      'done': serializer.toJson<bool>(done),
    };
  }

  Document copyWith({String? profileId, String? docId, bool? done}) => Document(
        profileId: profileId ?? this.profileId,
        docId: docId ?? this.docId,
        done: done ?? this.done,
      );
  Document copyWithCompanion(DocumentsCompanion data) {
    return Document(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      docId: data.docId.present ? data.docId.value : this.docId,
      done: data.done.present ? data.done.value : this.done,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Document(')
          ..write('profileId: $profileId, ')
          ..write('docId: $docId, ')
          ..write('done: $done')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(profileId, docId, done);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Document &&
          other.profileId == this.profileId &&
          other.docId == this.docId &&
          other.done == this.done);
}

class DocumentsCompanion extends UpdateCompanion<Document> {
  final Value<String> profileId;
  final Value<String> docId;
  final Value<bool> done;
  final Value<int> rowid;
  const DocumentsCompanion({
    this.profileId = const Value.absent(),
    this.docId = const Value.absent(),
    this.done = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DocumentsCompanion.insert({
    required String profileId,
    required String docId,
    this.done = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : profileId = Value(profileId),
        docId = Value(docId);
  static Insertable<Document> custom({
    Expression<String>? profileId,
    Expression<String>? docId,
    Expression<bool>? done,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (docId != null) 'doc_id': docId,
      if (done != null) 'done': done,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DocumentsCompanion copyWith(
      {Value<String>? profileId,
      Value<String>? docId,
      Value<bool>? done,
      Value<int>? rowid}) {
    return DocumentsCompanion(
      profileId: profileId ?? this.profileId,
      docId: docId ?? this.docId,
      done: done ?? this.done,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (docId.present) {
      map['doc_id'] = Variable<String>(docId.value);
    }
    if (done.present) {
      map['done'] = Variable<bool>(done.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentsCompanion(')
          ..write('profileId: $profileId, ')
          ..write('docId: $docId, ')
          ..write('done: $done, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings with TableInfo<$SettingsTable, Setting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(Insertable<Setting> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  Setting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setting(
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class Setting extends DataClass implements Insertable<Setting> {
  final String key;
  final String value;
  const Setting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      key: Value(key),
      value: Value(value),
    );
  }

  factory Setting.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  Setting copyWith({String? key, String? value}) => Setting(
        key: key ?? this.key,
        value: value ?? this.value,
      );
  Setting copyWithCompanion(SettingsCompanion data) {
    return Setting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Setting && other.key == this.key && other.value == this.value);
}

class SettingsCompanion extends UpdateCompanion<Setting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  })  : key = Value(key),
        value = Value(value);
  static Insertable<Setting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith(
      {Value<String>? key, Value<String>? value, Value<int>? rowid}) {
    return SettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReportOutboxTable extends ReportOutbox
    with TableInfo<$ReportOutboxTable, ReportOutboxData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReportOutboxTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nodeIdMeta = const VerificationMeta('nodeId');
  @override
  late final GeneratedColumn<String> nodeId = GeneratedColumn<String>(
      'node_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _messageMeta =
      const VerificationMeta('message');
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
      'message', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _sentMeta = const VerificationMeta('sent');
  @override
  late final GeneratedColumn<bool> sent = GeneratedColumn<bool>(
      'sent', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("sent" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [id, nodeId, message, createdAt, sent];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'report_outbox';
  @override
  VerificationContext validateIntegrity(Insertable<ReportOutboxData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('node_id')) {
      context.handle(_nodeIdMeta,
          nodeId.isAcceptableOrUnknown(data['node_id']!, _nodeIdMeta));
    } else if (isInserting) {
      context.missing(_nodeIdMeta);
    }
    if (data.containsKey('message')) {
      context.handle(_messageMeta,
          message.isAcceptableOrUnknown(data['message']!, _messageMeta));
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('sent')) {
      context.handle(
          _sentMeta, sent.isAcceptableOrUnknown(data['sent']!, _sentMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReportOutboxData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReportOutboxData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nodeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}node_id'])!,
      message: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}message'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
      sent: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}sent'])!,
    );
  }

  @override
  $ReportOutboxTable createAlias(String alias) {
    return $ReportOutboxTable(attachedDatabase, alias);
  }
}

class ReportOutboxData extends DataClass
    implements Insertable<ReportOutboxData> {
  final int id;
  final String nodeId;
  final String message;
  final int createdAt;
  final bool sent;
  const ReportOutboxData(
      {required this.id,
      required this.nodeId,
      required this.message,
      required this.createdAt,
      required this.sent});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['node_id'] = Variable<String>(nodeId);
    map['message'] = Variable<String>(message);
    map['created_at'] = Variable<int>(createdAt);
    map['sent'] = Variable<bool>(sent);
    return map;
  }

  ReportOutboxCompanion toCompanion(bool nullToAbsent) {
    return ReportOutboxCompanion(
      id: Value(id),
      nodeId: Value(nodeId),
      message: Value(message),
      createdAt: Value(createdAt),
      sent: Value(sent),
    );
  }

  factory ReportOutboxData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReportOutboxData(
      id: serializer.fromJson<int>(json['id']),
      nodeId: serializer.fromJson<String>(json['nodeId']),
      message: serializer.fromJson<String>(json['message']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      sent: serializer.fromJson<bool>(json['sent']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nodeId': serializer.toJson<String>(nodeId),
      'message': serializer.toJson<String>(message),
      'createdAt': serializer.toJson<int>(createdAt),
      'sent': serializer.toJson<bool>(sent),
    };
  }

  ReportOutboxData copyWith(
          {int? id,
          String? nodeId,
          String? message,
          int? createdAt,
          bool? sent}) =>
      ReportOutboxData(
        id: id ?? this.id,
        nodeId: nodeId ?? this.nodeId,
        message: message ?? this.message,
        createdAt: createdAt ?? this.createdAt,
        sent: sent ?? this.sent,
      );
  ReportOutboxData copyWithCompanion(ReportOutboxCompanion data) {
    return ReportOutboxData(
      id: data.id.present ? data.id.value : this.id,
      nodeId: data.nodeId.present ? data.nodeId.value : this.nodeId,
      message: data.message.present ? data.message.value : this.message,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      sent: data.sent.present ? data.sent.value : this.sent,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReportOutboxData(')
          ..write('id: $id, ')
          ..write('nodeId: $nodeId, ')
          ..write('message: $message, ')
          ..write('createdAt: $createdAt, ')
          ..write('sent: $sent')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nodeId, message, createdAt, sent);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReportOutboxData &&
          other.id == this.id &&
          other.nodeId == this.nodeId &&
          other.message == this.message &&
          other.createdAt == this.createdAt &&
          other.sent == this.sent);
}

class ReportOutboxCompanion extends UpdateCompanion<ReportOutboxData> {
  final Value<int> id;
  final Value<String> nodeId;
  final Value<String> message;
  final Value<int> createdAt;
  final Value<bool> sent;
  const ReportOutboxCompanion({
    this.id = const Value.absent(),
    this.nodeId = const Value.absent(),
    this.message = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.sent = const Value.absent(),
  });
  ReportOutboxCompanion.insert({
    this.id = const Value.absent(),
    required String nodeId,
    required String message,
    required int createdAt,
    this.sent = const Value.absent(),
  })  : nodeId = Value(nodeId),
        message = Value(message),
        createdAt = Value(createdAt);
  static Insertable<ReportOutboxData> custom({
    Expression<int>? id,
    Expression<String>? nodeId,
    Expression<String>? message,
    Expression<int>? createdAt,
    Expression<bool>? sent,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nodeId != null) 'node_id': nodeId,
      if (message != null) 'message': message,
      if (createdAt != null) 'created_at': createdAt,
      if (sent != null) 'sent': sent,
    });
  }

  ReportOutboxCompanion copyWith(
      {Value<int>? id,
      Value<String>? nodeId,
      Value<String>? message,
      Value<int>? createdAt,
      Value<bool>? sent}) {
    return ReportOutboxCompanion(
      id: id ?? this.id,
      nodeId: nodeId ?? this.nodeId,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      sent: sent ?? this.sent,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nodeId.present) {
      map['node_id'] = Variable<String>(nodeId.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (sent.present) {
      map['sent'] = Variable<bool>(sent.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReportOutboxCompanion(')
          ..write('id: $id, ')
          ..write('nodeId: $nodeId, ')
          ..write('message: $message, ')
          ..write('createdAt: $createdAt, ')
          ..write('sent: $sent')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $NodesTable nodes = $NodesTable(this);
  late final $EdgesTable edges = $EdgesTable(this);
  late final $ExamCalendarTable examCalendar = $ExamCalendarTable(this);
  late final $ScholarshipsTable scholarships = $ScholarshipsTable(this);
  late final $GlossaryTable glossary = $GlossaryTable(this);
  late final $FraudPatternsTable fraudPatterns = $FraudPatternsTable(this);
  late final $FieldOfWeekTable fieldOfWeek = $FieldOfWeekTable(this);
  late final $StoriesTable stories = $StoriesTable(this);
  late final $ProfilesTable profiles = $ProfilesTable(this);
  late final $MyPathsTable myPaths = $MyPathsTable(this);
  late final $StepProgressTable stepProgress = $StepProgressTable(this);
  late final $CheckinsTable checkins = $CheckinsTable(this);
  late final $QuizResultsTable quizResults = $QuizResultsTable(this);
  late final $DocumentsTable documents = $DocumentsTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final $ReportOutboxTable reportOutbox = $ReportOutboxTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        nodes,
        edges,
        examCalendar,
        scholarships,
        glossary,
        fraudPatterns,
        fieldOfWeek,
        stories,
        profiles,
        myPaths,
        stepProgress,
        checkins,
        quizResults,
        documents,
        settings,
        reportOutbox
      ];
}

typedef $$NodesTableCreateCompanionBuilder = NodesCompanion Function({
  required String id,
  required String type,
  Value<String?> nameHi,
  Value<String?> nameEn,
  Value<String?> oneLineHi,
  Value<String?> descHi,
  Value<String?> duration,
  required String payloadJson,
  required String status,
  Value<int> rowid,
});
typedef $$NodesTableUpdateCompanionBuilder = NodesCompanion Function({
  Value<String> id,
  Value<String> type,
  Value<String?> nameHi,
  Value<String?> nameEn,
  Value<String?> oneLineHi,
  Value<String?> descHi,
  Value<String?> duration,
  Value<String> payloadJson,
  Value<String> status,
  Value<int> rowid,
});

class $$NodesTableFilterComposer extends Composer<_$AppDatabase, $NodesTable> {
  $$NodesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nameHi => $composableBuilder(
      column: $table.nameHi, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nameEn => $composableBuilder(
      column: $table.nameEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get oneLineHi => $composableBuilder(
      column: $table.oneLineHi, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descHi => $composableBuilder(
      column: $table.descHi, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get duration => $composableBuilder(
      column: $table.duration, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));
}

class $$NodesTableOrderingComposer
    extends Composer<_$AppDatabase, $NodesTable> {
  $$NodesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nameHi => $composableBuilder(
      column: $table.nameHi, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nameEn => $composableBuilder(
      column: $table.nameEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get oneLineHi => $composableBuilder(
      column: $table.oneLineHi, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descHi => $composableBuilder(
      column: $table.descHi, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get duration => $composableBuilder(
      column: $table.duration, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));
}

class $$NodesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NodesTable> {
  $$NodesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get nameHi =>
      $composableBuilder(column: $table.nameHi, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get oneLineHi =>
      $composableBuilder(column: $table.oneLineHi, builder: (column) => column);

  GeneratedColumn<String> get descHi =>
      $composableBuilder(column: $table.descHi, builder: (column) => column);

  GeneratedColumn<String> get duration =>
      $composableBuilder(column: $table.duration, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$NodesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NodesTable,
    Node,
    $$NodesTableFilterComposer,
    $$NodesTableOrderingComposer,
    $$NodesTableAnnotationComposer,
    $$NodesTableCreateCompanionBuilder,
    $$NodesTableUpdateCompanionBuilder,
    (Node, BaseReferences<_$AppDatabase, $NodesTable, Node>),
    Node,
    PrefetchHooks Function()> {
  $$NodesTableTableManager(_$AppDatabase db, $NodesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NodesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NodesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NodesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String?> nameHi = const Value.absent(),
            Value<String?> nameEn = const Value.absent(),
            Value<String?> oneLineHi = const Value.absent(),
            Value<String?> descHi = const Value.absent(),
            Value<String?> duration = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              NodesCompanion(
            id: id,
            type: type,
            nameHi: nameHi,
            nameEn: nameEn,
            oneLineHi: oneLineHi,
            descHi: descHi,
            duration: duration,
            payloadJson: payloadJson,
            status: status,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String type,
            Value<String?> nameHi = const Value.absent(),
            Value<String?> nameEn = const Value.absent(),
            Value<String?> oneLineHi = const Value.absent(),
            Value<String?> descHi = const Value.absent(),
            Value<String?> duration = const Value.absent(),
            required String payloadJson,
            required String status,
            Value<int> rowid = const Value.absent(),
          }) =>
              NodesCompanion.insert(
            id: id,
            type: type,
            nameHi: nameHi,
            nameEn: nameEn,
            oneLineHi: oneLineHi,
            descHi: descHi,
            duration: duration,
            payloadJson: payloadJson,
            status: status,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$NodesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $NodesTable,
    Node,
    $$NodesTableFilterComposer,
    $$NodesTableOrderingComposer,
    $$NodesTableAnnotationComposer,
    $$NodesTableCreateCompanionBuilder,
    $$NodesTableUpdateCompanionBuilder,
    (Node, BaseReferences<_$AppDatabase, $NodesTable, Node>),
    Node,
    PrefetchHooks Function()>;
typedef $$EdgesTableCreateCompanionBuilder = EdgesCompanion Function({
  Value<int> id,
  required String fromId,
  required String toId,
  required String kind,
});
typedef $$EdgesTableUpdateCompanionBuilder = EdgesCompanion Function({
  Value<int> id,
  Value<String> fromId,
  Value<String> toId,
  Value<String> kind,
});

class $$EdgesTableFilterComposer extends Composer<_$AppDatabase, $EdgesTable> {
  $$EdgesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fromId => $composableBuilder(
      column: $table.fromId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get toId => $composableBuilder(
      column: $table.toId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnFilters(column));
}

class $$EdgesTableOrderingComposer
    extends Composer<_$AppDatabase, $EdgesTable> {
  $$EdgesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fromId => $composableBuilder(
      column: $table.fromId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get toId => $composableBuilder(
      column: $table.toId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnOrderings(column));
}

class $$EdgesTableAnnotationComposer
    extends Composer<_$AppDatabase, $EdgesTable> {
  $$EdgesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fromId =>
      $composableBuilder(column: $table.fromId, builder: (column) => column);

  GeneratedColumn<String> get toId =>
      $composableBuilder(column: $table.toId, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);
}

class $$EdgesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $EdgesTable,
    Edge,
    $$EdgesTableFilterComposer,
    $$EdgesTableOrderingComposer,
    $$EdgesTableAnnotationComposer,
    $$EdgesTableCreateCompanionBuilder,
    $$EdgesTableUpdateCompanionBuilder,
    (Edge, BaseReferences<_$AppDatabase, $EdgesTable, Edge>),
    Edge,
    PrefetchHooks Function()> {
  $$EdgesTableTableManager(_$AppDatabase db, $EdgesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EdgesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EdgesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EdgesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> fromId = const Value.absent(),
            Value<String> toId = const Value.absent(),
            Value<String> kind = const Value.absent(),
          }) =>
              EdgesCompanion(
            id: id,
            fromId: fromId,
            toId: toId,
            kind: kind,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String fromId,
            required String toId,
            required String kind,
          }) =>
              EdgesCompanion.insert(
            id: id,
            fromId: fromId,
            toId: toId,
            kind: kind,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$EdgesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $EdgesTable,
    Edge,
    $$EdgesTableFilterComposer,
    $$EdgesTableOrderingComposer,
    $$EdgesTableAnnotationComposer,
    $$EdgesTableCreateCompanionBuilder,
    $$EdgesTableUpdateCompanionBuilder,
    (Edge, BaseReferences<_$AppDatabase, $EdgesTable, Edge>),
    Edge,
    PrefetchHooks Function()>;
typedef $$ExamCalendarTableCreateCompanionBuilder = ExamCalendarCompanion
    Function({
  required String id,
  required String payloadJson,
  Value<int> rowid,
});
typedef $$ExamCalendarTableUpdateCompanionBuilder = ExamCalendarCompanion
    Function({
  Value<String> id,
  Value<String> payloadJson,
  Value<int> rowid,
});

class $$ExamCalendarTableFilterComposer
    extends Composer<_$AppDatabase, $ExamCalendarTable> {
  $$ExamCalendarTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));
}

class $$ExamCalendarTableOrderingComposer
    extends Composer<_$AppDatabase, $ExamCalendarTable> {
  $$ExamCalendarTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));
}

class $$ExamCalendarTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExamCalendarTable> {
  $$ExamCalendarTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);
}

class $$ExamCalendarTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ExamCalendarTable,
    ExamCalendarData,
    $$ExamCalendarTableFilterComposer,
    $$ExamCalendarTableOrderingComposer,
    $$ExamCalendarTableAnnotationComposer,
    $$ExamCalendarTableCreateCompanionBuilder,
    $$ExamCalendarTableUpdateCompanionBuilder,
    (
      ExamCalendarData,
      BaseReferences<_$AppDatabase, $ExamCalendarTable, ExamCalendarData>
    ),
    ExamCalendarData,
    PrefetchHooks Function()> {
  $$ExamCalendarTableTableManager(_$AppDatabase db, $ExamCalendarTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExamCalendarTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExamCalendarTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExamCalendarTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ExamCalendarCompanion(
            id: id,
            payloadJson: payloadJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String payloadJson,
            Value<int> rowid = const Value.absent(),
          }) =>
              ExamCalendarCompanion.insert(
            id: id,
            payloadJson: payloadJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ExamCalendarTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ExamCalendarTable,
    ExamCalendarData,
    $$ExamCalendarTableFilterComposer,
    $$ExamCalendarTableOrderingComposer,
    $$ExamCalendarTableAnnotationComposer,
    $$ExamCalendarTableCreateCompanionBuilder,
    $$ExamCalendarTableUpdateCompanionBuilder,
    (
      ExamCalendarData,
      BaseReferences<_$AppDatabase, $ExamCalendarTable, ExamCalendarData>
    ),
    ExamCalendarData,
    PrefetchHooks Function()>;
typedef $$ScholarshipsTableCreateCompanionBuilder = ScholarshipsCompanion
    Function({
  required String id,
  required String payloadJson,
  Value<int> rowid,
});
typedef $$ScholarshipsTableUpdateCompanionBuilder = ScholarshipsCompanion
    Function({
  Value<String> id,
  Value<String> payloadJson,
  Value<int> rowid,
});

class $$ScholarshipsTableFilterComposer
    extends Composer<_$AppDatabase, $ScholarshipsTable> {
  $$ScholarshipsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));
}

class $$ScholarshipsTableOrderingComposer
    extends Composer<_$AppDatabase, $ScholarshipsTable> {
  $$ScholarshipsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));
}

class $$ScholarshipsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScholarshipsTable> {
  $$ScholarshipsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);
}

class $$ScholarshipsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ScholarshipsTable,
    Scholarship,
    $$ScholarshipsTableFilterComposer,
    $$ScholarshipsTableOrderingComposer,
    $$ScholarshipsTableAnnotationComposer,
    $$ScholarshipsTableCreateCompanionBuilder,
    $$ScholarshipsTableUpdateCompanionBuilder,
    (
      Scholarship,
      BaseReferences<_$AppDatabase, $ScholarshipsTable, Scholarship>
    ),
    Scholarship,
    PrefetchHooks Function()> {
  $$ScholarshipsTableTableManager(_$AppDatabase db, $ScholarshipsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScholarshipsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ScholarshipsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ScholarshipsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ScholarshipsCompanion(
            id: id,
            payloadJson: payloadJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String payloadJson,
            Value<int> rowid = const Value.absent(),
          }) =>
              ScholarshipsCompanion.insert(
            id: id,
            payloadJson: payloadJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ScholarshipsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ScholarshipsTable,
    Scholarship,
    $$ScholarshipsTableFilterComposer,
    $$ScholarshipsTableOrderingComposer,
    $$ScholarshipsTableAnnotationComposer,
    $$ScholarshipsTableCreateCompanionBuilder,
    $$ScholarshipsTableUpdateCompanionBuilder,
    (
      Scholarship,
      BaseReferences<_$AppDatabase, $ScholarshipsTable, Scholarship>
    ),
    Scholarship,
    PrefetchHooks Function()>;
typedef $$GlossaryTableCreateCompanionBuilder = GlossaryCompanion Function({
  required String id,
  required String payloadJson,
  Value<int> rowid,
});
typedef $$GlossaryTableUpdateCompanionBuilder = GlossaryCompanion Function({
  Value<String> id,
  Value<String> payloadJson,
  Value<int> rowid,
});

class $$GlossaryTableFilterComposer
    extends Composer<_$AppDatabase, $GlossaryTable> {
  $$GlossaryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));
}

class $$GlossaryTableOrderingComposer
    extends Composer<_$AppDatabase, $GlossaryTable> {
  $$GlossaryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));
}

class $$GlossaryTableAnnotationComposer
    extends Composer<_$AppDatabase, $GlossaryTable> {
  $$GlossaryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);
}

class $$GlossaryTableTableManager extends RootTableManager<
    _$AppDatabase,
    $GlossaryTable,
    GlossaryData,
    $$GlossaryTableFilterComposer,
    $$GlossaryTableOrderingComposer,
    $$GlossaryTableAnnotationComposer,
    $$GlossaryTableCreateCompanionBuilder,
    $$GlossaryTableUpdateCompanionBuilder,
    (GlossaryData, BaseReferences<_$AppDatabase, $GlossaryTable, GlossaryData>),
    GlossaryData,
    PrefetchHooks Function()> {
  $$GlossaryTableTableManager(_$AppDatabase db, $GlossaryTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GlossaryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GlossaryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GlossaryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              GlossaryCompanion(
            id: id,
            payloadJson: payloadJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String payloadJson,
            Value<int> rowid = const Value.absent(),
          }) =>
              GlossaryCompanion.insert(
            id: id,
            payloadJson: payloadJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$GlossaryTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $GlossaryTable,
    GlossaryData,
    $$GlossaryTableFilterComposer,
    $$GlossaryTableOrderingComposer,
    $$GlossaryTableAnnotationComposer,
    $$GlossaryTableCreateCompanionBuilder,
    $$GlossaryTableUpdateCompanionBuilder,
    (GlossaryData, BaseReferences<_$AppDatabase, $GlossaryTable, GlossaryData>),
    GlossaryData,
    PrefetchHooks Function()>;
typedef $$FraudPatternsTableCreateCompanionBuilder = FraudPatternsCompanion
    Function({
  required String id,
  required String payloadJson,
  Value<int> rowid,
});
typedef $$FraudPatternsTableUpdateCompanionBuilder = FraudPatternsCompanion
    Function({
  Value<String> id,
  Value<String> payloadJson,
  Value<int> rowid,
});

class $$FraudPatternsTableFilterComposer
    extends Composer<_$AppDatabase, $FraudPatternsTable> {
  $$FraudPatternsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));
}

class $$FraudPatternsTableOrderingComposer
    extends Composer<_$AppDatabase, $FraudPatternsTable> {
  $$FraudPatternsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));
}

class $$FraudPatternsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FraudPatternsTable> {
  $$FraudPatternsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);
}

class $$FraudPatternsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FraudPatternsTable,
    FraudPattern,
    $$FraudPatternsTableFilterComposer,
    $$FraudPatternsTableOrderingComposer,
    $$FraudPatternsTableAnnotationComposer,
    $$FraudPatternsTableCreateCompanionBuilder,
    $$FraudPatternsTableUpdateCompanionBuilder,
    (
      FraudPattern,
      BaseReferences<_$AppDatabase, $FraudPatternsTable, FraudPattern>
    ),
    FraudPattern,
    PrefetchHooks Function()> {
  $$FraudPatternsTableTableManager(_$AppDatabase db, $FraudPatternsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FraudPatternsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FraudPatternsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FraudPatternsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FraudPatternsCompanion(
            id: id,
            payloadJson: payloadJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String payloadJson,
            Value<int> rowid = const Value.absent(),
          }) =>
              FraudPatternsCompanion.insert(
            id: id,
            payloadJson: payloadJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FraudPatternsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FraudPatternsTable,
    FraudPattern,
    $$FraudPatternsTableFilterComposer,
    $$FraudPatternsTableOrderingComposer,
    $$FraudPatternsTableAnnotationComposer,
    $$FraudPatternsTableCreateCompanionBuilder,
    $$FraudPatternsTableUpdateCompanionBuilder,
    (
      FraudPattern,
      BaseReferences<_$AppDatabase, $FraudPatternsTable, FraudPattern>
    ),
    FraudPattern,
    PrefetchHooks Function()>;
typedef $$FieldOfWeekTableCreateCompanionBuilder = FieldOfWeekCompanion
    Function({
  required String id,
  required String payloadJson,
  Value<int> rowid,
});
typedef $$FieldOfWeekTableUpdateCompanionBuilder = FieldOfWeekCompanion
    Function({
  Value<String> id,
  Value<String> payloadJson,
  Value<int> rowid,
});

class $$FieldOfWeekTableFilterComposer
    extends Composer<_$AppDatabase, $FieldOfWeekTable> {
  $$FieldOfWeekTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));
}

class $$FieldOfWeekTableOrderingComposer
    extends Composer<_$AppDatabase, $FieldOfWeekTable> {
  $$FieldOfWeekTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));
}

class $$FieldOfWeekTableAnnotationComposer
    extends Composer<_$AppDatabase, $FieldOfWeekTable> {
  $$FieldOfWeekTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);
}

class $$FieldOfWeekTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FieldOfWeekTable,
    FieldOfWeekData,
    $$FieldOfWeekTableFilterComposer,
    $$FieldOfWeekTableOrderingComposer,
    $$FieldOfWeekTableAnnotationComposer,
    $$FieldOfWeekTableCreateCompanionBuilder,
    $$FieldOfWeekTableUpdateCompanionBuilder,
    (
      FieldOfWeekData,
      BaseReferences<_$AppDatabase, $FieldOfWeekTable, FieldOfWeekData>
    ),
    FieldOfWeekData,
    PrefetchHooks Function()> {
  $$FieldOfWeekTableTableManager(_$AppDatabase db, $FieldOfWeekTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FieldOfWeekTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FieldOfWeekTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FieldOfWeekTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FieldOfWeekCompanion(
            id: id,
            payloadJson: payloadJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String payloadJson,
            Value<int> rowid = const Value.absent(),
          }) =>
              FieldOfWeekCompanion.insert(
            id: id,
            payloadJson: payloadJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FieldOfWeekTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FieldOfWeekTable,
    FieldOfWeekData,
    $$FieldOfWeekTableFilterComposer,
    $$FieldOfWeekTableOrderingComposer,
    $$FieldOfWeekTableAnnotationComposer,
    $$FieldOfWeekTableCreateCompanionBuilder,
    $$FieldOfWeekTableUpdateCompanionBuilder,
    (
      FieldOfWeekData,
      BaseReferences<_$AppDatabase, $FieldOfWeekTable, FieldOfWeekData>
    ),
    FieldOfWeekData,
    PrefetchHooks Function()>;
typedef $$StoriesTableCreateCompanionBuilder = StoriesCompanion Function({
  required String id,
  required String payloadJson,
  Value<int> rowid,
});
typedef $$StoriesTableUpdateCompanionBuilder = StoriesCompanion Function({
  Value<String> id,
  Value<String> payloadJson,
  Value<int> rowid,
});

class $$StoriesTableFilterComposer
    extends Composer<_$AppDatabase, $StoriesTable> {
  $$StoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));
}

class $$StoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $StoriesTable> {
  $$StoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));
}

class $$StoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $StoriesTable> {
  $$StoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);
}

class $$StoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $StoriesTable,
    Story,
    $$StoriesTableFilterComposer,
    $$StoriesTableOrderingComposer,
    $$StoriesTableAnnotationComposer,
    $$StoriesTableCreateCompanionBuilder,
    $$StoriesTableUpdateCompanionBuilder,
    (Story, BaseReferences<_$AppDatabase, $StoriesTable, Story>),
    Story,
    PrefetchHooks Function()> {
  $$StoriesTableTableManager(_$AppDatabase db, $StoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              StoriesCompanion(
            id: id,
            payloadJson: payloadJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String payloadJson,
            Value<int> rowid = const Value.absent(),
          }) =>
              StoriesCompanion.insert(
            id: id,
            payloadJson: payloadJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$StoriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $StoriesTable,
    Story,
    $$StoriesTableFilterComposer,
    $$StoriesTableOrderingComposer,
    $$StoriesTableAnnotationComposer,
    $$StoriesTableCreateCompanionBuilder,
    $$StoriesTableUpdateCompanionBuilder,
    (Story, BaseReferences<_$AppDatabase, $StoriesTable, Story>),
    Story,
    PrefetchHooks Function()>;
typedef $$ProfilesTableCreateCompanionBuilder = ProfilesCompanion Function({
  required String id,
  required String name,
  required int colorValue,
  Value<String?> stageId,
  Value<String?> stateCode,
  required int createdAt,
  Value<int> rowid,
});
typedef $$ProfilesTableUpdateCompanionBuilder = ProfilesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<int> colorValue,
  Value<String?> stageId,
  Value<String?> stateCode,
  Value<int> createdAt,
  Value<int> rowid,
});

class $$ProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get colorValue => $composableBuilder(
      column: $table.colorValue, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get stageId => $composableBuilder(
      column: $table.stageId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get stateCode => $composableBuilder(
      column: $table.stateCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$ProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get colorValue => $composableBuilder(
      column: $table.colorValue, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get stageId => $composableBuilder(
      column: $table.stageId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get stateCode => $composableBuilder(
      column: $table.stateCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$ProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get colorValue => $composableBuilder(
      column: $table.colorValue, builder: (column) => column);

  GeneratedColumn<String> get stageId =>
      $composableBuilder(column: $table.stageId, builder: (column) => column);

  GeneratedColumn<String> get stateCode =>
      $composableBuilder(column: $table.stateCode, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ProfilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ProfilesTable,
    Profile,
    $$ProfilesTableFilterComposer,
    $$ProfilesTableOrderingComposer,
    $$ProfilesTableAnnotationComposer,
    $$ProfilesTableCreateCompanionBuilder,
    $$ProfilesTableUpdateCompanionBuilder,
    (Profile, BaseReferences<_$AppDatabase, $ProfilesTable, Profile>),
    Profile,
    PrefetchHooks Function()> {
  $$ProfilesTableTableManager(_$AppDatabase db, $ProfilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> colorValue = const Value.absent(),
            Value<String?> stageId = const Value.absent(),
            Value<String?> stateCode = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProfilesCompanion(
            id: id,
            name: name,
            colorValue: colorValue,
            stageId: stageId,
            stateCode: stateCode,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required int colorValue,
            Value<String?> stageId = const Value.absent(),
            Value<String?> stateCode = const Value.absent(),
            required int createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              ProfilesCompanion.insert(
            id: id,
            name: name,
            colorValue: colorValue,
            stageId: stageId,
            stateCode: stateCode,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ProfilesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ProfilesTable,
    Profile,
    $$ProfilesTableFilterComposer,
    $$ProfilesTableOrderingComposer,
    $$ProfilesTableAnnotationComposer,
    $$ProfilesTableCreateCompanionBuilder,
    $$ProfilesTableUpdateCompanionBuilder,
    (Profile, BaseReferences<_$AppDatabase, $ProfilesTable, Profile>),
    Profile,
    PrefetchHooks Function()>;
typedef $$MyPathsTableCreateCompanionBuilder = MyPathsCompanion Function({
  required String profileId,
  required String slot,
  required String careerId,
  required String courseId,
  required int savedAt,
  Value<int> rowid,
});
typedef $$MyPathsTableUpdateCompanionBuilder = MyPathsCompanion Function({
  Value<String> profileId,
  Value<String> slot,
  Value<String> careerId,
  Value<String> courseId,
  Value<int> savedAt,
  Value<int> rowid,
});

class $$MyPathsTableFilterComposer
    extends Composer<_$AppDatabase, $MyPathsTable> {
  $$MyPathsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get slot => $composableBuilder(
      column: $table.slot, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get careerId => $composableBuilder(
      column: $table.careerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get courseId => $composableBuilder(
      column: $table.courseId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get savedAt => $composableBuilder(
      column: $table.savedAt, builder: (column) => ColumnFilters(column));
}

class $$MyPathsTableOrderingComposer
    extends Composer<_$AppDatabase, $MyPathsTable> {
  $$MyPathsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get slot => $composableBuilder(
      column: $table.slot, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get careerId => $composableBuilder(
      column: $table.careerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get courseId => $composableBuilder(
      column: $table.courseId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get savedAt => $composableBuilder(
      column: $table.savedAt, builder: (column) => ColumnOrderings(column));
}

class $$MyPathsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MyPathsTable> {
  $$MyPathsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<String> get slot =>
      $composableBuilder(column: $table.slot, builder: (column) => column);

  GeneratedColumn<String> get careerId =>
      $composableBuilder(column: $table.careerId, builder: (column) => column);

  GeneratedColumn<String> get courseId =>
      $composableBuilder(column: $table.courseId, builder: (column) => column);

  GeneratedColumn<int> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);
}

class $$MyPathsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MyPathsTable,
    MyPath,
    $$MyPathsTableFilterComposer,
    $$MyPathsTableOrderingComposer,
    $$MyPathsTableAnnotationComposer,
    $$MyPathsTableCreateCompanionBuilder,
    $$MyPathsTableUpdateCompanionBuilder,
    (MyPath, BaseReferences<_$AppDatabase, $MyPathsTable, MyPath>),
    MyPath,
    PrefetchHooks Function()> {
  $$MyPathsTableTableManager(_$AppDatabase db, $MyPathsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MyPathsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MyPathsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MyPathsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> profileId = const Value.absent(),
            Value<String> slot = const Value.absent(),
            Value<String> careerId = const Value.absent(),
            Value<String> courseId = const Value.absent(),
            Value<int> savedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MyPathsCompanion(
            profileId: profileId,
            slot: slot,
            careerId: careerId,
            courseId: courseId,
            savedAt: savedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String profileId,
            required String slot,
            required String careerId,
            required String courseId,
            required int savedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              MyPathsCompanion.insert(
            profileId: profileId,
            slot: slot,
            careerId: careerId,
            courseId: courseId,
            savedAt: savedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$MyPathsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MyPathsTable,
    MyPath,
    $$MyPathsTableFilterComposer,
    $$MyPathsTableOrderingComposer,
    $$MyPathsTableAnnotationComposer,
    $$MyPathsTableCreateCompanionBuilder,
    $$MyPathsTableUpdateCompanionBuilder,
    (MyPath, BaseReferences<_$AppDatabase, $MyPathsTable, MyPath>),
    MyPath,
    PrefetchHooks Function()>;
typedef $$StepProgressTableCreateCompanionBuilder = StepProgressCompanion
    Function({
  required String profileId,
  required String nodeId,
  Value<bool> done,
  Value<int?> doneAt,
  Value<int> rowid,
});
typedef $$StepProgressTableUpdateCompanionBuilder = StepProgressCompanion
    Function({
  Value<String> profileId,
  Value<String> nodeId,
  Value<bool> done,
  Value<int?> doneAt,
  Value<int> rowid,
});

class $$StepProgressTableFilterComposer
    extends Composer<_$AppDatabase, $StepProgressTable> {
  $$StepProgressTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nodeId => $composableBuilder(
      column: $table.nodeId, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get done => $composableBuilder(
      column: $table.done, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get doneAt => $composableBuilder(
      column: $table.doneAt, builder: (column) => ColumnFilters(column));
}

class $$StepProgressTableOrderingComposer
    extends Composer<_$AppDatabase, $StepProgressTable> {
  $$StepProgressTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nodeId => $composableBuilder(
      column: $table.nodeId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get done => $composableBuilder(
      column: $table.done, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get doneAt => $composableBuilder(
      column: $table.doneAt, builder: (column) => ColumnOrderings(column));
}

class $$StepProgressTableAnnotationComposer
    extends Composer<_$AppDatabase, $StepProgressTable> {
  $$StepProgressTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<String> get nodeId =>
      $composableBuilder(column: $table.nodeId, builder: (column) => column);

  GeneratedColumn<bool> get done =>
      $composableBuilder(column: $table.done, builder: (column) => column);

  GeneratedColumn<int> get doneAt =>
      $composableBuilder(column: $table.doneAt, builder: (column) => column);
}

class $$StepProgressTableTableManager extends RootTableManager<
    _$AppDatabase,
    $StepProgressTable,
    StepProgressData,
    $$StepProgressTableFilterComposer,
    $$StepProgressTableOrderingComposer,
    $$StepProgressTableAnnotationComposer,
    $$StepProgressTableCreateCompanionBuilder,
    $$StepProgressTableUpdateCompanionBuilder,
    (
      StepProgressData,
      BaseReferences<_$AppDatabase, $StepProgressTable, StepProgressData>
    ),
    StepProgressData,
    PrefetchHooks Function()> {
  $$StepProgressTableTableManager(_$AppDatabase db, $StepProgressTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StepProgressTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StepProgressTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StepProgressTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> profileId = const Value.absent(),
            Value<String> nodeId = const Value.absent(),
            Value<bool> done = const Value.absent(),
            Value<int?> doneAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              StepProgressCompanion(
            profileId: profileId,
            nodeId: nodeId,
            done: done,
            doneAt: doneAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String profileId,
            required String nodeId,
            Value<bool> done = const Value.absent(),
            Value<int?> doneAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              StepProgressCompanion.insert(
            profileId: profileId,
            nodeId: nodeId,
            done: done,
            doneAt: doneAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$StepProgressTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $StepProgressTable,
    StepProgressData,
    $$StepProgressTableFilterComposer,
    $$StepProgressTableOrderingComposer,
    $$StepProgressTableAnnotationComposer,
    $$StepProgressTableCreateCompanionBuilder,
    $$StepProgressTableUpdateCompanionBuilder,
    (
      StepProgressData,
      BaseReferences<_$AppDatabase, $StepProgressTable, StepProgressData>
    ),
    StepProgressData,
    PrefetchHooks Function()>;
typedef $$CheckinsTableCreateCompanionBuilder = CheckinsCompanion Function({
  Value<int> id,
  required String profileId,
  required String answer,
  required int at,
});
typedef $$CheckinsTableUpdateCompanionBuilder = CheckinsCompanion Function({
  Value<int> id,
  Value<String> profileId,
  Value<String> answer,
  Value<int> at,
});

class $$CheckinsTableFilterComposer
    extends Composer<_$AppDatabase, $CheckinsTable> {
  $$CheckinsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get answer => $composableBuilder(
      column: $table.answer, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get at => $composableBuilder(
      column: $table.at, builder: (column) => ColumnFilters(column));
}

class $$CheckinsTableOrderingComposer
    extends Composer<_$AppDatabase, $CheckinsTable> {
  $$CheckinsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get answer => $composableBuilder(
      column: $table.answer, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get at => $composableBuilder(
      column: $table.at, builder: (column) => ColumnOrderings(column));
}

class $$CheckinsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CheckinsTable> {
  $$CheckinsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<String> get answer =>
      $composableBuilder(column: $table.answer, builder: (column) => column);

  GeneratedColumn<int> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);
}

class $$CheckinsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CheckinsTable,
    Checkin,
    $$CheckinsTableFilterComposer,
    $$CheckinsTableOrderingComposer,
    $$CheckinsTableAnnotationComposer,
    $$CheckinsTableCreateCompanionBuilder,
    $$CheckinsTableUpdateCompanionBuilder,
    (Checkin, BaseReferences<_$AppDatabase, $CheckinsTable, Checkin>),
    Checkin,
    PrefetchHooks Function()> {
  $$CheckinsTableTableManager(_$AppDatabase db, $CheckinsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CheckinsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CheckinsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CheckinsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> profileId = const Value.absent(),
            Value<String> answer = const Value.absent(),
            Value<int> at = const Value.absent(),
          }) =>
              CheckinsCompanion(
            id: id,
            profileId: profileId,
            answer: answer,
            at: at,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String profileId,
            required String answer,
            required int at,
          }) =>
              CheckinsCompanion.insert(
            id: id,
            profileId: profileId,
            answer: answer,
            at: at,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CheckinsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CheckinsTable,
    Checkin,
    $$CheckinsTableFilterComposer,
    $$CheckinsTableOrderingComposer,
    $$CheckinsTableAnnotationComposer,
    $$CheckinsTableCreateCompanionBuilder,
    $$CheckinsTableUpdateCompanionBuilder,
    (Checkin, BaseReferences<_$AppDatabase, $CheckinsTable, Checkin>),
    Checkin,
    PrefetchHooks Function()>;
typedef $$QuizResultsTableCreateCompanionBuilder = QuizResultsCompanion
    Function({
  Value<int> id,
  required String profileId,
  required String suggestedJson,
  required int at,
});
typedef $$QuizResultsTableUpdateCompanionBuilder = QuizResultsCompanion
    Function({
  Value<int> id,
  Value<String> profileId,
  Value<String> suggestedJson,
  Value<int> at,
});

class $$QuizResultsTableFilterComposer
    extends Composer<_$AppDatabase, $QuizResultsTable> {
  $$QuizResultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get suggestedJson => $composableBuilder(
      column: $table.suggestedJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get at => $composableBuilder(
      column: $table.at, builder: (column) => ColumnFilters(column));
}

class $$QuizResultsTableOrderingComposer
    extends Composer<_$AppDatabase, $QuizResultsTable> {
  $$QuizResultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get suggestedJson => $composableBuilder(
      column: $table.suggestedJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get at => $composableBuilder(
      column: $table.at, builder: (column) => ColumnOrderings(column));
}

class $$QuizResultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $QuizResultsTable> {
  $$QuizResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<String> get suggestedJson => $composableBuilder(
      column: $table.suggestedJson, builder: (column) => column);

  GeneratedColumn<int> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);
}

class $$QuizResultsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $QuizResultsTable,
    QuizResult,
    $$QuizResultsTableFilterComposer,
    $$QuizResultsTableOrderingComposer,
    $$QuizResultsTableAnnotationComposer,
    $$QuizResultsTableCreateCompanionBuilder,
    $$QuizResultsTableUpdateCompanionBuilder,
    (QuizResult, BaseReferences<_$AppDatabase, $QuizResultsTable, QuizResult>),
    QuizResult,
    PrefetchHooks Function()> {
  $$QuizResultsTableTableManager(_$AppDatabase db, $QuizResultsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuizResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuizResultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuizResultsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> profileId = const Value.absent(),
            Value<String> suggestedJson = const Value.absent(),
            Value<int> at = const Value.absent(),
          }) =>
              QuizResultsCompanion(
            id: id,
            profileId: profileId,
            suggestedJson: suggestedJson,
            at: at,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String profileId,
            required String suggestedJson,
            required int at,
          }) =>
              QuizResultsCompanion.insert(
            id: id,
            profileId: profileId,
            suggestedJson: suggestedJson,
            at: at,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$QuizResultsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $QuizResultsTable,
    QuizResult,
    $$QuizResultsTableFilterComposer,
    $$QuizResultsTableOrderingComposer,
    $$QuizResultsTableAnnotationComposer,
    $$QuizResultsTableCreateCompanionBuilder,
    $$QuizResultsTableUpdateCompanionBuilder,
    (QuizResult, BaseReferences<_$AppDatabase, $QuizResultsTable, QuizResult>),
    QuizResult,
    PrefetchHooks Function()>;
typedef $$DocumentsTableCreateCompanionBuilder = DocumentsCompanion Function({
  required String profileId,
  required String docId,
  Value<bool> done,
  Value<int> rowid,
});
typedef $$DocumentsTableUpdateCompanionBuilder = DocumentsCompanion Function({
  Value<String> profileId,
  Value<String> docId,
  Value<bool> done,
  Value<int> rowid,
});

class $$DocumentsTableFilterComposer
    extends Composer<_$AppDatabase, $DocumentsTable> {
  $$DocumentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get docId => $composableBuilder(
      column: $table.docId, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get done => $composableBuilder(
      column: $table.done, builder: (column) => ColumnFilters(column));
}

class $$DocumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $DocumentsTable> {
  $$DocumentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get docId => $composableBuilder(
      column: $table.docId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get done => $composableBuilder(
      column: $table.done, builder: (column) => ColumnOrderings(column));
}

class $$DocumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DocumentsTable> {
  $$DocumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<String> get docId =>
      $composableBuilder(column: $table.docId, builder: (column) => column);

  GeneratedColumn<bool> get done =>
      $composableBuilder(column: $table.done, builder: (column) => column);
}

class $$DocumentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DocumentsTable,
    Document,
    $$DocumentsTableFilterComposer,
    $$DocumentsTableOrderingComposer,
    $$DocumentsTableAnnotationComposer,
    $$DocumentsTableCreateCompanionBuilder,
    $$DocumentsTableUpdateCompanionBuilder,
    (Document, BaseReferences<_$AppDatabase, $DocumentsTable, Document>),
    Document,
    PrefetchHooks Function()> {
  $$DocumentsTableTableManager(_$AppDatabase db, $DocumentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DocumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> profileId = const Value.absent(),
            Value<String> docId = const Value.absent(),
            Value<bool> done = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DocumentsCompanion(
            profileId: profileId,
            docId: docId,
            done: done,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String profileId,
            required String docId,
            Value<bool> done = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DocumentsCompanion.insert(
            profileId: profileId,
            docId: docId,
            done: done,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DocumentsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DocumentsTable,
    Document,
    $$DocumentsTableFilterComposer,
    $$DocumentsTableOrderingComposer,
    $$DocumentsTableAnnotationComposer,
    $$DocumentsTableCreateCompanionBuilder,
    $$DocumentsTableUpdateCompanionBuilder,
    (Document, BaseReferences<_$AppDatabase, $DocumentsTable, Document>),
    Document,
    PrefetchHooks Function()>;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SettingsTable,
    Setting,
    $$SettingsTableFilterComposer,
    $$SettingsTableOrderingComposer,
    $$SettingsTableAnnotationComposer,
    $$SettingsTableCreateCompanionBuilder,
    $$SettingsTableUpdateCompanionBuilder,
    (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
    Setting,
    PrefetchHooks Function()> {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SettingsCompanion(
            key: key,
            value: value,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) =>
              SettingsCompanion.insert(
            key: key,
            value: value,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SettingsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SettingsTable,
    Setting,
    $$SettingsTableFilterComposer,
    $$SettingsTableOrderingComposer,
    $$SettingsTableAnnotationComposer,
    $$SettingsTableCreateCompanionBuilder,
    $$SettingsTableUpdateCompanionBuilder,
    (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
    Setting,
    PrefetchHooks Function()>;
typedef $$ReportOutboxTableCreateCompanionBuilder = ReportOutboxCompanion
    Function({
  Value<int> id,
  required String nodeId,
  required String message,
  required int createdAt,
  Value<bool> sent,
});
typedef $$ReportOutboxTableUpdateCompanionBuilder = ReportOutboxCompanion
    Function({
  Value<int> id,
  Value<String> nodeId,
  Value<String> message,
  Value<int> createdAt,
  Value<bool> sent,
});

class $$ReportOutboxTableFilterComposer
    extends Composer<_$AppDatabase, $ReportOutboxTable> {
  $$ReportOutboxTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nodeId => $composableBuilder(
      column: $table.nodeId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get message => $composableBuilder(
      column: $table.message, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get sent => $composableBuilder(
      column: $table.sent, builder: (column) => ColumnFilters(column));
}

class $$ReportOutboxTableOrderingComposer
    extends Composer<_$AppDatabase, $ReportOutboxTable> {
  $$ReportOutboxTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nodeId => $composableBuilder(
      column: $table.nodeId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get message => $composableBuilder(
      column: $table.message, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get sent => $composableBuilder(
      column: $table.sent, builder: (column) => ColumnOrderings(column));
}

class $$ReportOutboxTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReportOutboxTable> {
  $$ReportOutboxTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nodeId =>
      $composableBuilder(column: $table.nodeId, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get sent =>
      $composableBuilder(column: $table.sent, builder: (column) => column);
}

class $$ReportOutboxTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ReportOutboxTable,
    ReportOutboxData,
    $$ReportOutboxTableFilterComposer,
    $$ReportOutboxTableOrderingComposer,
    $$ReportOutboxTableAnnotationComposer,
    $$ReportOutboxTableCreateCompanionBuilder,
    $$ReportOutboxTableUpdateCompanionBuilder,
    (
      ReportOutboxData,
      BaseReferences<_$AppDatabase, $ReportOutboxTable, ReportOutboxData>
    ),
    ReportOutboxData,
    PrefetchHooks Function()> {
  $$ReportOutboxTableTableManager(_$AppDatabase db, $ReportOutboxTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReportOutboxTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReportOutboxTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReportOutboxTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> nodeId = const Value.absent(),
            Value<String> message = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<bool> sent = const Value.absent(),
          }) =>
              ReportOutboxCompanion(
            id: id,
            nodeId: nodeId,
            message: message,
            createdAt: createdAt,
            sent: sent,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String nodeId,
            required String message,
            required int createdAt,
            Value<bool> sent = const Value.absent(),
          }) =>
              ReportOutboxCompanion.insert(
            id: id,
            nodeId: nodeId,
            message: message,
            createdAt: createdAt,
            sent: sent,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ReportOutboxTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ReportOutboxTable,
    ReportOutboxData,
    $$ReportOutboxTableFilterComposer,
    $$ReportOutboxTableOrderingComposer,
    $$ReportOutboxTableAnnotationComposer,
    $$ReportOutboxTableCreateCompanionBuilder,
    $$ReportOutboxTableUpdateCompanionBuilder,
    (
      ReportOutboxData,
      BaseReferences<_$AppDatabase, $ReportOutboxTable, ReportOutboxData>
    ),
    ReportOutboxData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$NodesTableTableManager get nodes =>
      $$NodesTableTableManager(_db, _db.nodes);
  $$EdgesTableTableManager get edges =>
      $$EdgesTableTableManager(_db, _db.edges);
  $$ExamCalendarTableTableManager get examCalendar =>
      $$ExamCalendarTableTableManager(_db, _db.examCalendar);
  $$ScholarshipsTableTableManager get scholarships =>
      $$ScholarshipsTableTableManager(_db, _db.scholarships);
  $$GlossaryTableTableManager get glossary =>
      $$GlossaryTableTableManager(_db, _db.glossary);
  $$FraudPatternsTableTableManager get fraudPatterns =>
      $$FraudPatternsTableTableManager(_db, _db.fraudPatterns);
  $$FieldOfWeekTableTableManager get fieldOfWeek =>
      $$FieldOfWeekTableTableManager(_db, _db.fieldOfWeek);
  $$StoriesTableTableManager get stories =>
      $$StoriesTableTableManager(_db, _db.stories);
  $$ProfilesTableTableManager get profiles =>
      $$ProfilesTableTableManager(_db, _db.profiles);
  $$MyPathsTableTableManager get myPaths =>
      $$MyPathsTableTableManager(_db, _db.myPaths);
  $$StepProgressTableTableManager get stepProgress =>
      $$StepProgressTableTableManager(_db, _db.stepProgress);
  $$CheckinsTableTableManager get checkins =>
      $$CheckinsTableTableManager(_db, _db.checkins);
  $$QuizResultsTableTableManager get quizResults =>
      $$QuizResultsTableTableManager(_db, _db.quizResults);
  $$DocumentsTableTableManager get documents =>
      $$DocumentsTableTableManager(_db, _db.documents);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
  $$ReportOutboxTableTableManager get reportOutbox =>
      $$ReportOutboxTableTableManager(_db, _db.reportOutbox);
}
