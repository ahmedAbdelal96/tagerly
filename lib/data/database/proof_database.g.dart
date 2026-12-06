// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'proof_database.dart';

// ignore_for_file: type=lint
class $ProofItemsTable extends ProofItems
    with TableInfo<$ProofItemsTable, ProofItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProofItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _stockMilliMeta = const VerificationMeta(
    'stockMilli',
  );
  @override
  late final GeneratedColumn<int> stockMilli = GeneratedColumn<int>(
    'stock_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _balanceMinorMeta = const VerificationMeta(
    'balanceMinor',
  );
  @override
  late final GeneratedColumn<int> balanceMinor = GeneratedColumn<int>(
    'balance_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [id, code, stockMilli, balanceMinor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'proof_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProofItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('stock_milli')) {
      context.handle(
        _stockMilliMeta,
        stockMilli.isAcceptableOrUnknown(data['stock_milli']!, _stockMilliMeta),
      );
    }
    if (data.containsKey('balance_minor')) {
      context.handle(
        _balanceMinorMeta,
        balanceMinor.isAcceptableOrUnknown(
          data['balance_minor']!,
          _balanceMinorMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProofItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProofItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      stockMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stock_milli'],
      )!,
      balanceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}balance_minor'],
      )!,
    );
  }

  @override
  $ProofItemsTable createAlias(String alias) {
    return $ProofItemsTable(attachedDatabase, alias);
  }
}

class ProofItem extends DataClass implements Insertable<ProofItem> {
  final int id;
  final String code;
  final int stockMilli;
  final int balanceMinor;
  const ProofItem({
    required this.id,
    required this.code,
    required this.stockMilli,
    required this.balanceMinor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['stock_milli'] = Variable<int>(stockMilli);
    map['balance_minor'] = Variable<int>(balanceMinor);
    return map;
  }

  ProofItemsCompanion toCompanion(bool nullToAbsent) {
    return ProofItemsCompanion(
      id: Value(id),
      code: Value(code),
      stockMilli: Value(stockMilli),
      balanceMinor: Value(balanceMinor),
    );
  }

  factory ProofItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProofItem(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      stockMilli: serializer.fromJson<int>(json['stockMilli']),
      balanceMinor: serializer.fromJson<int>(json['balanceMinor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'stockMilli': serializer.toJson<int>(stockMilli),
      'balanceMinor': serializer.toJson<int>(balanceMinor),
    };
  }

  ProofItem copyWith({
    int? id,
    String? code,
    int? stockMilli,
    int? balanceMinor,
  }) => ProofItem(
    id: id ?? this.id,
    code: code ?? this.code,
    stockMilli: stockMilli ?? this.stockMilli,
    balanceMinor: balanceMinor ?? this.balanceMinor,
  );
  ProofItem copyWithCompanion(ProofItemsCompanion data) {
    return ProofItem(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      stockMilli: data.stockMilli.present
          ? data.stockMilli.value
          : this.stockMilli,
      balanceMinor: data.balanceMinor.present
          ? data.balanceMinor.value
          : this.balanceMinor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProofItem(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('stockMilli: $stockMilli, ')
          ..write('balanceMinor: $balanceMinor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, code, stockMilli, balanceMinor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProofItem &&
          other.id == this.id &&
          other.code == this.code &&
          other.stockMilli == this.stockMilli &&
          other.balanceMinor == this.balanceMinor);
}

class ProofItemsCompanion extends UpdateCompanion<ProofItem> {
  final Value<int> id;
  final Value<String> code;
  final Value<int> stockMilli;
  final Value<int> balanceMinor;
  const ProofItemsCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.stockMilli = const Value.absent(),
    this.balanceMinor = const Value.absent(),
  });
  ProofItemsCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    this.stockMilli = const Value.absent(),
    this.balanceMinor = const Value.absent(),
  }) : code = Value(code);
  static Insertable<ProofItem> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<int>? stockMilli,
    Expression<int>? balanceMinor,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (stockMilli != null) 'stock_milli': stockMilli,
      if (balanceMinor != null) 'balance_minor': balanceMinor,
    });
  }

  ProofItemsCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<int>? stockMilli,
    Value<int>? balanceMinor,
  }) {
    return ProofItemsCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      stockMilli: stockMilli ?? this.stockMilli,
      balanceMinor: balanceMinor ?? this.balanceMinor,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (stockMilli.present) {
      map['stock_milli'] = Variable<int>(stockMilli.value);
    }
    if (balanceMinor.present) {
      map['balance_minor'] = Variable<int>(balanceMinor.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProofItemsCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('stockMilli: $stockMilli, ')
          ..write('balanceMinor: $balanceMinor')
          ..write(')'))
        .toString();
  }
}

class $ProofOperationsTable extends ProofOperations
    with TableInfo<$ProofOperationsTable, ProofOperation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProofOperationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _operationIdMeta = const VerificationMeta(
    'operationId',
  );
  @override
  late final GeneratedColumn<String> operationId = GeneratedColumn<String>(
    'operation_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadHashMeta = const VerificationMeta(
    'payloadHash',
  );
  @override
  late final GeneratedColumn<String> payloadHash = GeneratedColumn<String>(
    'payload_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resultCodeMeta = const VerificationMeta(
    'resultCode',
  );
  @override
  late final GeneratedColumn<String> resultCode = GeneratedColumn<String>(
    'result_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtEpochMeta = const VerificationMeta(
    'createdAtEpoch',
  );
  @override
  late final GeneratedColumn<int> createdAtEpoch = GeneratedColumn<int>(
    'created_at_epoch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    operationId,
    payloadHash,
    resultCode,
    createdAtEpoch,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'proof_operations';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProofOperation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('operation_id')) {
      context.handle(
        _operationIdMeta,
        operationId.isAcceptableOrUnknown(
          data['operation_id']!,
          _operationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_operationIdMeta);
    }
    if (data.containsKey('payload_hash')) {
      context.handle(
        _payloadHashMeta,
        payloadHash.isAcceptableOrUnknown(
          data['payload_hash']!,
          _payloadHashMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadHashMeta);
    }
    if (data.containsKey('result_code')) {
      context.handle(
        _resultCodeMeta,
        resultCode.isAcceptableOrUnknown(data['result_code']!, _resultCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_resultCodeMeta);
    }
    if (data.containsKey('created_at_epoch')) {
      context.handle(
        _createdAtEpochMeta,
        createdAtEpoch.isAcceptableOrUnknown(
          data['created_at_epoch']!,
          _createdAtEpochMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtEpochMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {operationId};
  @override
  ProofOperation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProofOperation(
      operationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_id'],
      )!,
      payloadHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_hash'],
      )!,
      resultCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}result_code'],
      )!,
      createdAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch'],
      )!,
    );
  }

  @override
  $ProofOperationsTable createAlias(String alias) {
    return $ProofOperationsTable(attachedDatabase, alias);
  }
}

class ProofOperation extends DataClass implements Insertable<ProofOperation> {
  final String operationId;
  final String payloadHash;
  final String resultCode;
  final int createdAtEpoch;
  const ProofOperation({
    required this.operationId,
    required this.payloadHash,
    required this.resultCode,
    required this.createdAtEpoch,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['operation_id'] = Variable<String>(operationId);
    map['payload_hash'] = Variable<String>(payloadHash);
    map['result_code'] = Variable<String>(resultCode);
    map['created_at_epoch'] = Variable<int>(createdAtEpoch);
    return map;
  }

  ProofOperationsCompanion toCompanion(bool nullToAbsent) {
    return ProofOperationsCompanion(
      operationId: Value(operationId),
      payloadHash: Value(payloadHash),
      resultCode: Value(resultCode),
      createdAtEpoch: Value(createdAtEpoch),
    );
  }

  factory ProofOperation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProofOperation(
      operationId: serializer.fromJson<String>(json['operationId']),
      payloadHash: serializer.fromJson<String>(json['payloadHash']),
      resultCode: serializer.fromJson<String>(json['resultCode']),
      createdAtEpoch: serializer.fromJson<int>(json['createdAtEpoch']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'operationId': serializer.toJson<String>(operationId),
      'payloadHash': serializer.toJson<String>(payloadHash),
      'resultCode': serializer.toJson<String>(resultCode),
      'createdAtEpoch': serializer.toJson<int>(createdAtEpoch),
    };
  }

  ProofOperation copyWith({
    String? operationId,
    String? payloadHash,
    String? resultCode,
    int? createdAtEpoch,
  }) => ProofOperation(
    operationId: operationId ?? this.operationId,
    payloadHash: payloadHash ?? this.payloadHash,
    resultCode: resultCode ?? this.resultCode,
    createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
  );
  ProofOperation copyWithCompanion(ProofOperationsCompanion data) {
    return ProofOperation(
      operationId: data.operationId.present
          ? data.operationId.value
          : this.operationId,
      payloadHash: data.payloadHash.present
          ? data.payloadHash.value
          : this.payloadHash,
      resultCode: data.resultCode.present
          ? data.resultCode.value
          : this.resultCode,
      createdAtEpoch: data.createdAtEpoch.present
          ? data.createdAtEpoch.value
          : this.createdAtEpoch,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProofOperation(')
          ..write('operationId: $operationId, ')
          ..write('payloadHash: $payloadHash, ')
          ..write('resultCode: $resultCode, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(operationId, payloadHash, resultCode, createdAtEpoch);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProofOperation &&
          other.operationId == this.operationId &&
          other.payloadHash == this.payloadHash &&
          other.resultCode == this.resultCode &&
          other.createdAtEpoch == this.createdAtEpoch);
}

class ProofOperationsCompanion extends UpdateCompanion<ProofOperation> {
  final Value<String> operationId;
  final Value<String> payloadHash;
  final Value<String> resultCode;
  final Value<int> createdAtEpoch;
  final Value<int> rowid;
  const ProofOperationsCompanion({
    this.operationId = const Value.absent(),
    this.payloadHash = const Value.absent(),
    this.resultCode = const Value.absent(),
    this.createdAtEpoch = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProofOperationsCompanion.insert({
    required String operationId,
    required String payloadHash,
    required String resultCode,
    required int createdAtEpoch,
    this.rowid = const Value.absent(),
  }) : operationId = Value(operationId),
       payloadHash = Value(payloadHash),
       resultCode = Value(resultCode),
       createdAtEpoch = Value(createdAtEpoch);
  static Insertable<ProofOperation> custom({
    Expression<String>? operationId,
    Expression<String>? payloadHash,
    Expression<String>? resultCode,
    Expression<int>? createdAtEpoch,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (operationId != null) 'operation_id': operationId,
      if (payloadHash != null) 'payload_hash': payloadHash,
      if (resultCode != null) 'result_code': resultCode,
      if (createdAtEpoch != null) 'created_at_epoch': createdAtEpoch,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProofOperationsCompanion copyWith({
    Value<String>? operationId,
    Value<String>? payloadHash,
    Value<String>? resultCode,
    Value<int>? createdAtEpoch,
    Value<int>? rowid,
  }) {
    return ProofOperationsCompanion(
      operationId: operationId ?? this.operationId,
      payloadHash: payloadHash ?? this.payloadHash,
      resultCode: resultCode ?? this.resultCode,
      createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (operationId.present) {
      map['operation_id'] = Variable<String>(operationId.value);
    }
    if (payloadHash.present) {
      map['payload_hash'] = Variable<String>(payloadHash.value);
    }
    if (resultCode.present) {
      map['result_code'] = Variable<String>(resultCode.value);
    }
    if (createdAtEpoch.present) {
      map['created_at_epoch'] = Variable<int>(createdAtEpoch.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProofOperationsCompanion(')
          ..write('operationId: $operationId, ')
          ..write('payloadHash: $payloadHash, ')
          ..write('resultCode: $resultCode, ')
          ..write('createdAtEpoch: $createdAtEpoch, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProofLedgerEntriesTable extends ProofLedgerEntries
    with TableInfo<$ProofLedgerEntriesTable, ProofLedgerEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProofLedgerEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES proof_items (id)',
    ),
  );
  static const VerificationMeta _operationIdMeta = const VerificationMeta(
    'operationId',
  );
  @override
  late final GeneratedColumn<String> operationId = GeneratedColumn<String>(
    'operation_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES proof_operations (operation_id)',
    ),
  );
  static const VerificationMeta _businessDateMeta = const VerificationMeta(
    'businessDate',
  );
  @override
  late final GeneratedColumn<int> businessDate = GeneratedColumn<int>(
    'business_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deltaMilliMeta = const VerificationMeta(
    'deltaMilli',
  );
  @override
  late final GeneratedColumn<int> deltaMilli = GeneratedColumn<int>(
    'delta_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    operationId,
    businessDate,
    deltaMilli,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'proof_ledger_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProofLedgerEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('operation_id')) {
      context.handle(
        _operationIdMeta,
        operationId.isAcceptableOrUnknown(
          data['operation_id']!,
          _operationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_operationIdMeta);
    }
    if (data.containsKey('business_date')) {
      context.handle(
        _businessDateMeta,
        businessDate.isAcceptableOrUnknown(
          data['business_date']!,
          _businessDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_businessDateMeta);
    }
    if (data.containsKey('delta_milli')) {
      context.handle(
        _deltaMilliMeta,
        deltaMilli.isAcceptableOrUnknown(data['delta_milli']!, _deltaMilliMeta),
      );
    } else if (isInserting) {
      context.missing(_deltaMilliMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProofLedgerEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProofLedgerEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}item_id'],
      )!,
      operationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_id'],
      )!,
      businessDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}business_date'],
      )!,
      deltaMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}delta_milli'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
    );
  }

  @override
  $ProofLedgerEntriesTable createAlias(String alias) {
    return $ProofLedgerEntriesTable(attachedDatabase, alias);
  }
}

class ProofLedgerEntry extends DataClass
    implements Insertable<ProofLedgerEntry> {
  final int id;
  final int itemId;
  final String operationId;
  final int businessDate;
  final int deltaMilli;
  final String note;
  const ProofLedgerEntry({
    required this.id,
    required this.itemId,
    required this.operationId,
    required this.businessDate,
    required this.deltaMilli,
    required this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['item_id'] = Variable<int>(itemId);
    map['operation_id'] = Variable<String>(operationId);
    map['business_date'] = Variable<int>(businessDate);
    map['delta_milli'] = Variable<int>(deltaMilli);
    map['note'] = Variable<String>(note);
    return map;
  }

  ProofLedgerEntriesCompanion toCompanion(bool nullToAbsent) {
    return ProofLedgerEntriesCompanion(
      id: Value(id),
      itemId: Value(itemId),
      operationId: Value(operationId),
      businessDate: Value(businessDate),
      deltaMilli: Value(deltaMilli),
      note: Value(note),
    );
  }

  factory ProofLedgerEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProofLedgerEntry(
      id: serializer.fromJson<int>(json['id']),
      itemId: serializer.fromJson<int>(json['itemId']),
      operationId: serializer.fromJson<String>(json['operationId']),
      businessDate: serializer.fromJson<int>(json['businessDate']),
      deltaMilli: serializer.fromJson<int>(json['deltaMilli']),
      note: serializer.fromJson<String>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'itemId': serializer.toJson<int>(itemId),
      'operationId': serializer.toJson<String>(operationId),
      'businessDate': serializer.toJson<int>(businessDate),
      'deltaMilli': serializer.toJson<int>(deltaMilli),
      'note': serializer.toJson<String>(note),
    };
  }

  ProofLedgerEntry copyWith({
    int? id,
    int? itemId,
    String? operationId,
    int? businessDate,
    int? deltaMilli,
    String? note,
  }) => ProofLedgerEntry(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    operationId: operationId ?? this.operationId,
    businessDate: businessDate ?? this.businessDate,
    deltaMilli: deltaMilli ?? this.deltaMilli,
    note: note ?? this.note,
  );
  ProofLedgerEntry copyWithCompanion(ProofLedgerEntriesCompanion data) {
    return ProofLedgerEntry(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      operationId: data.operationId.present
          ? data.operationId.value
          : this.operationId,
      businessDate: data.businessDate.present
          ? data.businessDate.value
          : this.businessDate,
      deltaMilli: data.deltaMilli.present
          ? data.deltaMilli.value
          : this.deltaMilli,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProofLedgerEntry(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('operationId: $operationId, ')
          ..write('businessDate: $businessDate, ')
          ..write('deltaMilli: $deltaMilli, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, itemId, operationId, businessDate, deltaMilli, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProofLedgerEntry &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.operationId == this.operationId &&
          other.businessDate == this.businessDate &&
          other.deltaMilli == this.deltaMilli &&
          other.note == this.note);
}

class ProofLedgerEntriesCompanion extends UpdateCompanion<ProofLedgerEntry> {
  final Value<int> id;
  final Value<int> itemId;
  final Value<String> operationId;
  final Value<int> businessDate;
  final Value<int> deltaMilli;
  final Value<String> note;
  const ProofLedgerEntriesCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.operationId = const Value.absent(),
    this.businessDate = const Value.absent(),
    this.deltaMilli = const Value.absent(),
    this.note = const Value.absent(),
  });
  ProofLedgerEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int itemId,
    required String operationId,
    required int businessDate,
    required int deltaMilli,
    this.note = const Value.absent(),
  }) : itemId = Value(itemId),
       operationId = Value(operationId),
       businessDate = Value(businessDate),
       deltaMilli = Value(deltaMilli);
  static Insertable<ProofLedgerEntry> custom({
    Expression<int>? id,
    Expression<int>? itemId,
    Expression<String>? operationId,
    Expression<int>? businessDate,
    Expression<int>? deltaMilli,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (operationId != null) 'operation_id': operationId,
      if (businessDate != null) 'business_date': businessDate,
      if (deltaMilli != null) 'delta_milli': deltaMilli,
      if (note != null) 'note': note,
    });
  }

  ProofLedgerEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? itemId,
    Value<String>? operationId,
    Value<int>? businessDate,
    Value<int>? deltaMilli,
    Value<String>? note,
  }) {
    return ProofLedgerEntriesCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      operationId: operationId ?? this.operationId,
      businessDate: businessDate ?? this.businessDate,
      deltaMilli: deltaMilli ?? this.deltaMilli,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (operationId.present) {
      map['operation_id'] = Variable<String>(operationId.value);
    }
    if (businessDate.present) {
      map['business_date'] = Variable<int>(businessDate.value);
    }
    if (deltaMilli.present) {
      map['delta_milli'] = Variable<int>(deltaMilli.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProofLedgerEntriesCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('operationId: $operationId, ')
          ..write('businessDate: $businessDate, ')
          ..write('deltaMilli: $deltaMilli, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

abstract class _$ProofDatabase extends GeneratedDatabase {
  _$ProofDatabase(QueryExecutor e) : super(e);
  $ProofDatabaseManager get managers => $ProofDatabaseManager(this);
  late final $ProofItemsTable proofItems = $ProofItemsTable(this);
  late final $ProofOperationsTable proofOperations = $ProofOperationsTable(
    this,
  );
  late final $ProofLedgerEntriesTable proofLedgerEntries =
      $ProofLedgerEntriesTable(this);
  late final Index idxProofLedgerDateId = Index(
    'idx_proof_ledger_date_id',
    'CREATE INDEX idx_proof_ledger_date_id ON proof_ledger_entries (business_date, id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    proofItems,
    proofOperations,
    proofLedgerEntries,
    idxProofLedgerDateId,
  ];
}

typedef $$ProofItemsTableCreateCompanionBuilder = ProofItemsCompanion Function({
  Value<int> id,
  required String code,
  Value<int> stockMilli,
  Value<int> balanceMinor,
});
typedef $$ProofItemsTableUpdateCompanionBuilder = ProofItemsCompanion Function({
  Value<int> id,
  Value<String> code,
  Value<int> stockMilli,
  Value<int> balanceMinor,
});

final class $$ProofItemsTableReferences
    extends BaseReferences<_$ProofDatabase, $ProofItemsTable, ProofItem> {
  $$ProofItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ProofLedgerEntriesTable, List<ProofLedgerEntry>>
  _proofLedgerEntriesRefsTable(_$ProofDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.proofLedgerEntries,
        aliasName: 'proof_items__id__proof_ledger_entries__item_id',
      );

  $$ProofLedgerEntriesTableProcessedTableManager get proofLedgerEntriesRefs {
    final manager = $$ProofLedgerEntriesTableTableManager(
      $_db,
      $_db.proofLedgerEntries,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _proofLedgerEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProofItemsTableFilterComposer
    extends Composer<_$ProofDatabase, $ProofItemsTable> {
  $$ProofItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stockMilli => $composableBuilder(
    column: $table.stockMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get balanceMinor => $composableBuilder(
    column: $table.balanceMinor,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> proofLedgerEntriesRefs(
    Expression<bool> Function($$ProofLedgerEntriesTableFilterComposer f) f,
  ) {
    final $$ProofLedgerEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.proofLedgerEntries,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProofLedgerEntriesTableFilterComposer(
            $db: $db,
            $table: $db.proofLedgerEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProofItemsTableOrderingComposer
    extends Composer<_$ProofDatabase, $ProofItemsTable> {
  $$ProofItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stockMilli => $composableBuilder(
    column: $table.stockMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get balanceMinor => $composableBuilder(
    column: $table.balanceMinor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProofItemsTableAnnotationComposer
    extends Composer<_$ProofDatabase, $ProofItemsTable> {
  $$ProofItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<int> get stockMilli => $composableBuilder(
    column: $table.stockMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get balanceMinor => $composableBuilder(
    column: $table.balanceMinor,
    builder: (column) => column,
  );

  Expression<T> proofLedgerEntriesRefs<T extends Object>(
    Expression<T> Function($$ProofLedgerEntriesTableAnnotationComposer a) f,
  ) {
    final $$ProofLedgerEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.proofLedgerEntries,
          getReferencedColumn: (t) => t.itemId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProofLedgerEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.proofLedgerEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ProofItemsTableTableManager
    extends
        RootTableManager<
          _$ProofDatabase,
          $ProofItemsTable,
          ProofItem,
          $$ProofItemsTableFilterComposer,
          $$ProofItemsTableOrderingComposer,
          $$ProofItemsTableAnnotationComposer,
          $$ProofItemsTableCreateCompanionBuilder,
          $$ProofItemsTableUpdateCompanionBuilder,
          (ProofItem, $$ProofItemsTableReferences),
          ProofItem,
          PrefetchHooks Function({bool proofLedgerEntriesRefs})
        > {
  $$ProofItemsTableTableManager(_$ProofDatabase db, $ProofItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProofItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProofItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProofItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<int> stockMilli = const Value.absent(),
                Value<int> balanceMinor = const Value.absent(),
              }) => ProofItemsCompanion(
                id: id,
                code: code,
                stockMilli: stockMilli,
                balanceMinor: balanceMinor,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                Value<int> stockMilli = const Value.absent(),
                Value<int> balanceMinor = const Value.absent(),
              }) => ProofItemsCompanion.insert(
                id: id,
                code: code,
                stockMilli: stockMilli,
                balanceMinor: balanceMinor,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProofItemsTable, ProofItem>(table),
                  $$ProofItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({proofLedgerEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (proofLedgerEntriesRefs) db.proofLedgerEntries,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (proofLedgerEntriesRefs)
                    await $_getPrefetchedDataByColumns<
                      ProofItem,
                      $ProofItemsTable,
                      ProofLedgerEntry,
                      $ProofLedgerEntriesTable
                    >(
                      currentTable: table,
                      referencedTable: $$ProofItemsTableReferences
                          ._proofLedgerEntriesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ProofItemsTableReferences(
                            db,
                            table,
                            p0,
                          ).proofLedgerEntriesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'item_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ProofItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$ProofDatabase,
      $ProofItemsTable,
      ProofItem,
      $$ProofItemsTableFilterComposer,
      $$ProofItemsTableOrderingComposer,
      $$ProofItemsTableAnnotationComposer,
      $$ProofItemsTableCreateCompanionBuilder,
      $$ProofItemsTableUpdateCompanionBuilder,
      (ProofItem, $$ProofItemsTableReferences),
      ProofItem,
      PrefetchHooks Function({bool proofLedgerEntriesRefs})
    >;
typedef $$ProofOperationsTableCreateCompanionBuilder =
    ProofOperationsCompanion Function({
      required String operationId,
      required String payloadHash,
      required String resultCode,
      required int createdAtEpoch,
      Value<int> rowid,
    });
typedef $$ProofOperationsTableUpdateCompanionBuilder =
    ProofOperationsCompanion Function({
      Value<String> operationId,
      Value<String> payloadHash,
      Value<String> resultCode,
      Value<int> createdAtEpoch,
      Value<int> rowid,
    });

final class $$ProofOperationsTableReferences
    extends
        BaseReferences<_$ProofDatabase, $ProofOperationsTable, ProofOperation> {
  $$ProofOperationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ProofLedgerEntriesTable, List<ProofLedgerEntry>>
  _proofLedgerEntriesRefsTable(
    _$ProofDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.proofLedgerEntries,
    aliasName:
        'proof_operations__operation_id__proof_ledger_entries__operation_id',
  );

  $$ProofLedgerEntriesTableProcessedTableManager get proofLedgerEntriesRefs {
    final manager =
        $$ProofLedgerEntriesTableTableManager(
          $_db,
          $_db.proofLedgerEntries,
        ).filter(
          (f) => f.operationId.operationId.sqlEquals(
            $_itemColumn<String>('operation_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _proofLedgerEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProofOperationsTableFilterComposer
    extends Composer<_$ProofDatabase, $ProofOperationsTable> {
  $$ProofOperationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadHash => $composableBuilder(
    column: $table.payloadHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resultCode => $composableBuilder(
    column: $table.resultCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> proofLedgerEntriesRefs(
    Expression<bool> Function($$ProofLedgerEntriesTableFilterComposer f) f,
  ) {
    final $$ProofLedgerEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.operationId,
      referencedTable: $db.proofLedgerEntries,
      getReferencedColumn: (t) => t.operationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProofLedgerEntriesTableFilterComposer(
            $db: $db,
            $table: $db.proofLedgerEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProofOperationsTableOrderingComposer
    extends Composer<_$ProofDatabase, $ProofOperationsTable> {
  $$ProofOperationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadHash => $composableBuilder(
    column: $table.payloadHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resultCode => $composableBuilder(
    column: $table.resultCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProofOperationsTableAnnotationComposer
    extends Composer<_$ProofDatabase, $ProofOperationsTable> {
  $$ProofOperationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadHash => $composableBuilder(
    column: $table.payloadHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get resultCode => $composableBuilder(
    column: $table.resultCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => column,
  );

  Expression<T> proofLedgerEntriesRefs<T extends Object>(
    Expression<T> Function($$ProofLedgerEntriesTableAnnotationComposer a) f,
  ) {
    final $$ProofLedgerEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.operationId,
          referencedTable: $db.proofLedgerEntries,
          getReferencedColumn: (t) => t.operationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProofLedgerEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.proofLedgerEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ProofOperationsTableTableManager
    extends
        RootTableManager<
          _$ProofDatabase,
          $ProofOperationsTable,
          ProofOperation,
          $$ProofOperationsTableFilterComposer,
          $$ProofOperationsTableOrderingComposer,
          $$ProofOperationsTableAnnotationComposer,
          $$ProofOperationsTableCreateCompanionBuilder,
          $$ProofOperationsTableUpdateCompanionBuilder,
          (ProofOperation, $$ProofOperationsTableReferences),
          ProofOperation,
          PrefetchHooks Function({bool proofLedgerEntriesRefs})
        > {
  $$ProofOperationsTableTableManager(
    _$ProofDatabase db,
    $ProofOperationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProofOperationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProofOperationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProofOperationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> operationId = const Value.absent(),
                Value<String> payloadHash = const Value.absent(),
                Value<String> resultCode = const Value.absent(),
                Value<int> createdAtEpoch = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProofOperationsCompanion(
                operationId: operationId,
                payloadHash: payloadHash,
                resultCode: resultCode,
                createdAtEpoch: createdAtEpoch,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String operationId,
                required String payloadHash,
                required String resultCode,
                required int createdAtEpoch,
                Value<int> rowid = const Value.absent(),
              }) => ProofOperationsCompanion.insert(
                operationId: operationId,
                payloadHash: payloadHash,
                resultCode: resultCode,
                createdAtEpoch: createdAtEpoch,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProofOperationsTable, ProofOperation>(table),
                  $$ProofOperationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({proofLedgerEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (proofLedgerEntriesRefs) db.proofLedgerEntries,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (proofLedgerEntriesRefs)
                    await $_getPrefetchedDataByColumns<
                      ProofOperation,
                      $ProofOperationsTable,
                      ProofLedgerEntry,
                      $ProofLedgerEntriesTable
                    >(
                      currentTable: table,
                      referencedTable: $$ProofOperationsTableReferences
                          ._proofLedgerEntriesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ProofOperationsTableReferences(
                            db,
                            table,
                            p0,
                          ).proofLedgerEntriesRefs,
                      currentColumn: 'operation_id',
                      referencedColumn: 'operation_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ProofOperationsTableProcessedTableManager =
    ProcessedTableManager<
      _$ProofDatabase,
      $ProofOperationsTable,
      ProofOperation,
      $$ProofOperationsTableFilterComposer,
      $$ProofOperationsTableOrderingComposer,
      $$ProofOperationsTableAnnotationComposer,
      $$ProofOperationsTableCreateCompanionBuilder,
      $$ProofOperationsTableUpdateCompanionBuilder,
      (ProofOperation, $$ProofOperationsTableReferences),
      ProofOperation,
      PrefetchHooks Function({bool proofLedgerEntriesRefs})
    >;
typedef $$ProofLedgerEntriesTableCreateCompanionBuilder =
    ProofLedgerEntriesCompanion Function({
      Value<int> id,
      required int itemId,
      required String operationId,
      required int businessDate,
      required int deltaMilli,
      Value<String> note,
    });
typedef $$ProofLedgerEntriesTableUpdateCompanionBuilder =
    ProofLedgerEntriesCompanion Function({
      Value<int> id,
      Value<int> itemId,
      Value<String> operationId,
      Value<int> businessDate,
      Value<int> deltaMilli,
      Value<String> note,
    });

final class $$ProofLedgerEntriesTableReferences
    extends
        BaseReferences<
          _$ProofDatabase,
          $ProofLedgerEntriesTable,
          ProofLedgerEntry
        > {
  $$ProofLedgerEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProofItemsTable _itemIdTable(_$ProofDatabase db) => db.proofItems
      .createAlias('proof_ledger_entries__item_id__proof_items__id');

  $$ProofItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<int>('item_id')!;

    final manager = $$ProofItemsTableTableManager(
      $_db,
      $_db.proofItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProofOperationsTable _operationIdTable(_$ProofDatabase db) =>
      db.proofOperations.createAlias(
        'proof_ledger_entries__operation_id__proof_operations__operation_id',
      );

  $$ProofOperationsTableProcessedTableManager get operationId {
    final $_column = $_itemColumn<String>('operation_id')!;

    final manager = $$ProofOperationsTableTableManager(
      $_db,
      $_db.proofOperations,
    ).filter((f) => f.operationId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_operationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProofLedgerEntriesTableFilterComposer
    extends Composer<_$ProofDatabase, $ProofLedgerEntriesTable> {
  $$ProofLedgerEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deltaMilli => $composableBuilder(
    column: $table.deltaMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$ProofItemsTableFilterComposer get itemId {
    final $$ProofItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.proofItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProofItemsTableFilterComposer(
            $db: $db,
            $table: $db.proofItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProofOperationsTableFilterComposer get operationId {
    final $$ProofOperationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.operationId,
      referencedTable: $db.proofOperations,
      getReferencedColumn: (t) => t.operationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProofOperationsTableFilterComposer(
            $db: $db,
            $table: $db.proofOperations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProofLedgerEntriesTableOrderingComposer
    extends Composer<_$ProofDatabase, $ProofLedgerEntriesTable> {
  $$ProofLedgerEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deltaMilli => $composableBuilder(
    column: $table.deltaMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProofItemsTableOrderingComposer get itemId {
    final $$ProofItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.proofItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProofItemsTableOrderingComposer(
            $db: $db,
            $table: $db.proofItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProofOperationsTableOrderingComposer get operationId {
    final $$ProofOperationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.operationId,
      referencedTable: $db.proofOperations,
      getReferencedColumn: (t) => t.operationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProofOperationsTableOrderingComposer(
            $db: $db,
            $table: $db.proofOperations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProofLedgerEntriesTableAnnotationComposer
    extends Composer<_$ProofDatabase, $ProofLedgerEntriesTable> {
  $$ProofLedgerEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deltaMilli => $composableBuilder(
    column: $table.deltaMilli,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$ProofItemsTableAnnotationComposer get itemId {
    final $$ProofItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.proofItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProofItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.proofItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProofOperationsTableAnnotationComposer get operationId {
    final $$ProofOperationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.operationId,
      referencedTable: $db.proofOperations,
      getReferencedColumn: (t) => t.operationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProofOperationsTableAnnotationComposer(
            $db: $db,
            $table: $db.proofOperations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProofLedgerEntriesTableTableManager
    extends
        RootTableManager<
          _$ProofDatabase,
          $ProofLedgerEntriesTable,
          ProofLedgerEntry,
          $$ProofLedgerEntriesTableFilterComposer,
          $$ProofLedgerEntriesTableOrderingComposer,
          $$ProofLedgerEntriesTableAnnotationComposer,
          $$ProofLedgerEntriesTableCreateCompanionBuilder,
          $$ProofLedgerEntriesTableUpdateCompanionBuilder,
          (ProofLedgerEntry, $$ProofLedgerEntriesTableReferences),
          ProofLedgerEntry,
          PrefetchHooks Function({bool itemId, bool operationId})
        > {
  $$ProofLedgerEntriesTableTableManager(
    _$ProofDatabase db,
    $ProofLedgerEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProofLedgerEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProofLedgerEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProofLedgerEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> itemId = const Value.absent(),
                Value<String> operationId = const Value.absent(),
                Value<int> businessDate = const Value.absent(),
                Value<int> deltaMilli = const Value.absent(),
                Value<String> note = const Value.absent(),
              }) => ProofLedgerEntriesCompanion(
                id: id,
                itemId: itemId,
                operationId: operationId,
                businessDate: businessDate,
                deltaMilli: deltaMilli,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int itemId,
                required String operationId,
                required int businessDate,
                required int deltaMilli,
                Value<String> note = const Value.absent(),
              }) => ProofLedgerEntriesCompanion.insert(
                id: id,
                itemId: itemId,
                operationId: operationId,
                businessDate: businessDate,
                deltaMilli: deltaMilli,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProofLedgerEntriesTable, ProofLedgerEntry>(
                    table,
                  ),
                  $$ProofLedgerEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({itemId = false, operationId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (itemId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.itemId,
                        referencedTable: $$ProofLedgerEntriesTableReferences
                            ._itemIdTable(db),
                        referencedColumn: $$ProofLedgerEntriesTableReferences
                            ._itemIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (operationId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.operationId,
                        referencedTable: $$ProofLedgerEntriesTableReferences
                            ._operationIdTable(db),
                        referencedColumn: $$ProofLedgerEntriesTableReferences
                            ._operationIdTable(db)
                            .operationId,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProofLedgerEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$ProofDatabase,
      $ProofLedgerEntriesTable,
      ProofLedgerEntry,
      $$ProofLedgerEntriesTableFilterComposer,
      $$ProofLedgerEntriesTableOrderingComposer,
      $$ProofLedgerEntriesTableAnnotationComposer,
      $$ProofLedgerEntriesTableCreateCompanionBuilder,
      $$ProofLedgerEntriesTableUpdateCompanionBuilder,
      (ProofLedgerEntry, $$ProofLedgerEntriesTableReferences),
      ProofLedgerEntry,
      PrefetchHooks Function({bool itemId, bool operationId})
    >;

class $ProofDatabaseManager {
  final _$ProofDatabase _db;
  $ProofDatabaseManager(this._db);
  $$ProofItemsTableTableManager get proofItems =>
      $$ProofItemsTableTableManager(_db, _db.proofItems);
  $$ProofOperationsTableTableManager get proofOperations =>
      $$ProofOperationsTableTableManager(_db, _db.proofOperations);
  $$ProofLedgerEntriesTableTableManager get proofLedgerEntries =>
      $$ProofLedgerEntriesTableTableManager(_db, _db.proofLedgerEntries);
}
