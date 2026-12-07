// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CatalogProductsTable extends CatalogProducts
    with TableInfo<$CatalogProductsTable, CatalogProduct> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatalogProductsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _normalizedNameMeta = const VerificationMeta(
    'normalizedName',
  );
  @override
  late final GeneratedColumn<String> normalizedName = GeneratedColumn<String>(
    'normalized_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _normalizedCodeMeta = const VerificationMeta(
    'normalizedCode',
  );
  @override
  late final GeneratedColumn<String> normalizedCode = GeneratedColumn<String>(
    'normalized_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _baseUnitCodeMeta = const VerificationMeta(
    'baseUnitCode',
  );
  @override
  late final GeneratedColumn<String> baseUnitCode = GeneratedColumn<String>(
    'base_unit_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _defaultPurchasePriceMinorMeta =
      const VerificationMeta('defaultPurchasePriceMinor');
  @override
  late final GeneratedColumn<int> defaultPurchasePriceMinor =
      GeneratedColumn<int>(
        'default_purchase_price_minor',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
    id,
    code,
    name,
    normalizedName,
    normalizedCode,
    baseUnitCode,
    defaultPurchasePriceMinor,
    active,
    createdAtEpoch,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catalog_products';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatalogProduct> instance, {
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
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('normalized_name')) {
      context.handle(
        _normalizedNameMeta,
        normalizedName.isAcceptableOrUnknown(
          data['normalized_name']!,
          _normalizedNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedNameMeta);
    }
    if (data.containsKey('normalized_code')) {
      context.handle(
        _normalizedCodeMeta,
        normalizedCode.isAcceptableOrUnknown(
          data['normalized_code']!,
          _normalizedCodeMeta,
        ),
      );
    }
    if (data.containsKey('base_unit_code')) {
      context.handle(
        _baseUnitCodeMeta,
        baseUnitCode.isAcceptableOrUnknown(
          data['base_unit_code']!,
          _baseUnitCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_baseUnitCodeMeta);
    }
    if (data.containsKey('default_purchase_price_minor')) {
      context.handle(
        _defaultPurchasePriceMinorMeta,
        defaultPurchasePriceMinor.isAcceptableOrUnknown(
          data['default_purchase_price_minor']!,
          _defaultPurchasePriceMinorMeta,
        ),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CatalogProduct map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatalogProduct(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      normalizedName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_name'],
      )!,
      normalizedCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_code'],
      )!,
      baseUnitCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}base_unit_code'],
      )!,
      defaultPurchasePriceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_purchase_price_minor'],
      ),
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      createdAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch'],
      )!,
    );
  }

  @override
  $CatalogProductsTable createAlias(String alias) {
    return $CatalogProductsTable(attachedDatabase, alias);
  }
}

class CatalogProduct extends DataClass implements Insertable<CatalogProduct> {
  final int id;
  final String code;
  final String name;
  final String normalizedName;
  final String normalizedCode;
  final String baseUnitCode;
  final int? defaultPurchasePriceMinor;
  final bool active;
  final int createdAtEpoch;
  const CatalogProduct({
    required this.id,
    required this.code,
    required this.name,
    required this.normalizedName,
    required this.normalizedCode,
    required this.baseUnitCode,
    this.defaultPurchasePriceMinor,
    required this.active,
    required this.createdAtEpoch,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    map['normalized_name'] = Variable<String>(normalizedName);
    map['normalized_code'] = Variable<String>(normalizedCode);
    map['base_unit_code'] = Variable<String>(baseUnitCode);
    if (!nullToAbsent || defaultPurchasePriceMinor != null) {
      map['default_purchase_price_minor'] = Variable<int>(
        defaultPurchasePriceMinor,
      );
    }
    map['active'] = Variable<bool>(active);
    map['created_at_epoch'] = Variable<int>(createdAtEpoch);
    return map;
  }

  CatalogProductsCompanion toCompanion(bool nullToAbsent) {
    return CatalogProductsCompanion(
      id: Value(id),
      code: Value(code),
      name: Value(name),
      normalizedName: Value(normalizedName),
      normalizedCode: Value(normalizedCode),
      baseUnitCode: Value(baseUnitCode),
      defaultPurchasePriceMinor:
          defaultPurchasePriceMinor == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultPurchasePriceMinor),
      active: Value(active),
      createdAtEpoch: Value(createdAtEpoch),
    );
  }

  factory CatalogProduct.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatalogProduct(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      normalizedName: serializer.fromJson<String>(json['normalizedName']),
      normalizedCode: serializer.fromJson<String>(json['normalizedCode']),
      baseUnitCode: serializer.fromJson<String>(json['baseUnitCode']),
      defaultPurchasePriceMinor: serializer.fromJson<int?>(
        json['defaultPurchasePriceMinor'],
      ),
      active: serializer.fromJson<bool>(json['active']),
      createdAtEpoch: serializer.fromJson<int>(json['createdAtEpoch']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'normalizedName': serializer.toJson<String>(normalizedName),
      'normalizedCode': serializer.toJson<String>(normalizedCode),
      'baseUnitCode': serializer.toJson<String>(baseUnitCode),
      'defaultPurchasePriceMinor': serializer.toJson<int?>(
        defaultPurchasePriceMinor,
      ),
      'active': serializer.toJson<bool>(active),
      'createdAtEpoch': serializer.toJson<int>(createdAtEpoch),
    };
  }

  CatalogProduct copyWith({
    int? id,
    String? code,
    String? name,
    String? normalizedName,
    String? normalizedCode,
    String? baseUnitCode,
    Value<int?> defaultPurchasePriceMinor = const Value.absent(),
    bool? active,
    int? createdAtEpoch,
  }) => CatalogProduct(
    id: id ?? this.id,
    code: code ?? this.code,
    name: name ?? this.name,
    normalizedName: normalizedName ?? this.normalizedName,
    normalizedCode: normalizedCode ?? this.normalizedCode,
    baseUnitCode: baseUnitCode ?? this.baseUnitCode,
    defaultPurchasePriceMinor: defaultPurchasePriceMinor.present
        ? defaultPurchasePriceMinor.value
        : this.defaultPurchasePriceMinor,
    active: active ?? this.active,
    createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
  );
  CatalogProduct copyWithCompanion(CatalogProductsCompanion data) {
    return CatalogProduct(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      normalizedName: data.normalizedName.present
          ? data.normalizedName.value
          : this.normalizedName,
      normalizedCode: data.normalizedCode.present
          ? data.normalizedCode.value
          : this.normalizedCode,
      baseUnitCode: data.baseUnitCode.present
          ? data.baseUnitCode.value
          : this.baseUnitCode,
      defaultPurchasePriceMinor: data.defaultPurchasePriceMinor.present
          ? data.defaultPurchasePriceMinor.value
          : this.defaultPurchasePriceMinor,
      active: data.active.present ? data.active.value : this.active,
      createdAtEpoch: data.createdAtEpoch.present
          ? data.createdAtEpoch.value
          : this.createdAtEpoch,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatalogProduct(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('normalizedCode: $normalizedCode, ')
          ..write('baseUnitCode: $baseUnitCode, ')
          ..write('defaultPurchasePriceMinor: $defaultPurchasePriceMinor, ')
          ..write('active: $active, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    code,
    name,
    normalizedName,
    normalizedCode,
    baseUnitCode,
    defaultPurchasePriceMinor,
    active,
    createdAtEpoch,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatalogProduct &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.normalizedName == this.normalizedName &&
          other.normalizedCode == this.normalizedCode &&
          other.baseUnitCode == this.baseUnitCode &&
          other.defaultPurchasePriceMinor == this.defaultPurchasePriceMinor &&
          other.active == this.active &&
          other.createdAtEpoch == this.createdAtEpoch);
}

class CatalogProductsCompanion extends UpdateCompanion<CatalogProduct> {
  final Value<int> id;
  final Value<String> code;
  final Value<String> name;
  final Value<String> normalizedName;
  final Value<String> normalizedCode;
  final Value<String> baseUnitCode;
  final Value<int?> defaultPurchasePriceMinor;
  final Value<bool> active;
  final Value<int> createdAtEpoch;
  const CatalogProductsCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.normalizedName = const Value.absent(),
    this.normalizedCode = const Value.absent(),
    this.baseUnitCode = const Value.absent(),
    this.defaultPurchasePriceMinor = const Value.absent(),
    this.active = const Value.absent(),
    this.createdAtEpoch = const Value.absent(),
  });
  CatalogProductsCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required String name,
    required String normalizedName,
    this.normalizedCode = const Value.absent(),
    required String baseUnitCode,
    this.defaultPurchasePriceMinor = const Value.absent(),
    this.active = const Value.absent(),
    required int createdAtEpoch,
  }) : code = Value(code),
       name = Value(name),
       normalizedName = Value(normalizedName),
       baseUnitCode = Value(baseUnitCode),
       createdAtEpoch = Value(createdAtEpoch);
  static Insertable<CatalogProduct> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? normalizedName,
    Expression<String>? normalizedCode,
    Expression<String>? baseUnitCode,
    Expression<int>? defaultPurchasePriceMinor,
    Expression<bool>? active,
    Expression<int>? createdAtEpoch,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (normalizedName != null) 'normalized_name': normalizedName,
      if (normalizedCode != null) 'normalized_code': normalizedCode,
      if (baseUnitCode != null) 'base_unit_code': baseUnitCode,
      if (defaultPurchasePriceMinor != null)
        'default_purchase_price_minor': defaultPurchasePriceMinor,
      if (active != null) 'active': active,
      if (createdAtEpoch != null) 'created_at_epoch': createdAtEpoch,
    });
  }

  CatalogProductsCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<String>? name,
    Value<String>? normalizedName,
    Value<String>? normalizedCode,
    Value<String>? baseUnitCode,
    Value<int?>? defaultPurchasePriceMinor,
    Value<bool>? active,
    Value<int>? createdAtEpoch,
  }) {
    return CatalogProductsCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      normalizedName: normalizedName ?? this.normalizedName,
      normalizedCode: normalizedCode ?? this.normalizedCode,
      baseUnitCode: baseUnitCode ?? this.baseUnitCode,
      defaultPurchasePriceMinor:
          defaultPurchasePriceMinor ?? this.defaultPurchasePriceMinor,
      active: active ?? this.active,
      createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (normalizedName.present) {
      map['normalized_name'] = Variable<String>(normalizedName.value);
    }
    if (normalizedCode.present) {
      map['normalized_code'] = Variable<String>(normalizedCode.value);
    }
    if (baseUnitCode.present) {
      map['base_unit_code'] = Variable<String>(baseUnitCode.value);
    }
    if (defaultPurchasePriceMinor.present) {
      map['default_purchase_price_minor'] = Variable<int>(
        defaultPurchasePriceMinor.value,
      );
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (createdAtEpoch.present) {
      map['created_at_epoch'] = Variable<int>(createdAtEpoch.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CatalogProductsCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('normalizedCode: $normalizedCode, ')
          ..write('baseUnitCode: $baseUnitCode, ')
          ..write('defaultPurchasePriceMinor: $defaultPurchasePriceMinor, ')
          ..write('active: $active, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }
}

class $ProductUnitsTable extends ProductUnits
    with TableInfo<$ProductUnitsTable, ProductUnit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductUnitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES catalog_products (id)',
    ),
  );
  static const VerificationMeta _unitCodeMeta = const VerificationMeta(
    'unitCode',
  );
  @override
  late final GeneratedColumn<String> unitCode = GeneratedColumn<String>(
    'unit_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conversionNumeratorMeta =
      const VerificationMeta('conversionNumerator');
  @override
  late final GeneratedColumn<int> conversionNumerator = GeneratedColumn<int>(
    'conversion_numerator',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conversionDenominatorMeta =
      const VerificationMeta('conversionDenominator');
  @override
  late final GeneratedColumn<int> conversionDenominator = GeneratedColumn<int>(
    'conversion_denominator',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isBaseMeta = const VerificationMeta('isBase');
  @override
  late final GeneratedColumn<bool> isBase = GeneratedColumn<bool>(
    'is_base',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_base" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    productId,
    unitCode,
    conversionNumerator,
    conversionDenominator,
    isBase,
    active,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'product_units';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductUnit> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('unit_code')) {
      context.handle(
        _unitCodeMeta,
        unitCode.isAcceptableOrUnknown(data['unit_code']!, _unitCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_unitCodeMeta);
    }
    if (data.containsKey('conversion_numerator')) {
      context.handle(
        _conversionNumeratorMeta,
        conversionNumerator.isAcceptableOrUnknown(
          data['conversion_numerator']!,
          _conversionNumeratorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_conversionNumeratorMeta);
    }
    if (data.containsKey('conversion_denominator')) {
      context.handle(
        _conversionDenominatorMeta,
        conversionDenominator.isAcceptableOrUnknown(
          data['conversion_denominator']!,
          _conversionDenominatorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_conversionDenominatorMeta);
    }
    if (data.containsKey('is_base')) {
      context.handle(
        _isBaseMeta,
        isBase.isAcceptableOrUnknown(data['is_base']!, _isBaseMeta),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {productId, unitCode};
  @override
  ProductUnit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductUnit(
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      unitCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_code'],
      )!,
      conversionNumerator: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}conversion_numerator'],
      )!,
      conversionDenominator: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}conversion_denominator'],
      )!,
      isBase: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_base'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
    );
  }

  @override
  $ProductUnitsTable createAlias(String alias) {
    return $ProductUnitsTable(attachedDatabase, alias);
  }
}

class ProductUnit extends DataClass implements Insertable<ProductUnit> {
  final int productId;
  final String unitCode;
  final int conversionNumerator;
  final int conversionDenominator;
  final bool isBase;
  final bool active;
  const ProductUnit({
    required this.productId,
    required this.unitCode,
    required this.conversionNumerator,
    required this.conversionDenominator,
    required this.isBase,
    required this.active,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['product_id'] = Variable<int>(productId);
    map['unit_code'] = Variable<String>(unitCode);
    map['conversion_numerator'] = Variable<int>(conversionNumerator);
    map['conversion_denominator'] = Variable<int>(conversionDenominator);
    map['is_base'] = Variable<bool>(isBase);
    map['active'] = Variable<bool>(active);
    return map;
  }

  ProductUnitsCompanion toCompanion(bool nullToAbsent) {
    return ProductUnitsCompanion(
      productId: Value(productId),
      unitCode: Value(unitCode),
      conversionNumerator: Value(conversionNumerator),
      conversionDenominator: Value(conversionDenominator),
      isBase: Value(isBase),
      active: Value(active),
    );
  }

  factory ProductUnit.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductUnit(
      productId: serializer.fromJson<int>(json['productId']),
      unitCode: serializer.fromJson<String>(json['unitCode']),
      conversionNumerator: serializer.fromJson<int>(
        json['conversionNumerator'],
      ),
      conversionDenominator: serializer.fromJson<int>(
        json['conversionDenominator'],
      ),
      isBase: serializer.fromJson<bool>(json['isBase']),
      active: serializer.fromJson<bool>(json['active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'productId': serializer.toJson<int>(productId),
      'unitCode': serializer.toJson<String>(unitCode),
      'conversionNumerator': serializer.toJson<int>(conversionNumerator),
      'conversionDenominator': serializer.toJson<int>(conversionDenominator),
      'isBase': serializer.toJson<bool>(isBase),
      'active': serializer.toJson<bool>(active),
    };
  }

  ProductUnit copyWith({
    int? productId,
    String? unitCode,
    int? conversionNumerator,
    int? conversionDenominator,
    bool? isBase,
    bool? active,
  }) => ProductUnit(
    productId: productId ?? this.productId,
    unitCode: unitCode ?? this.unitCode,
    conversionNumerator: conversionNumerator ?? this.conversionNumerator,
    conversionDenominator: conversionDenominator ?? this.conversionDenominator,
    isBase: isBase ?? this.isBase,
    active: active ?? this.active,
  );
  ProductUnit copyWithCompanion(ProductUnitsCompanion data) {
    return ProductUnit(
      productId: data.productId.present ? data.productId.value : this.productId,
      unitCode: data.unitCode.present ? data.unitCode.value : this.unitCode,
      conversionNumerator: data.conversionNumerator.present
          ? data.conversionNumerator.value
          : this.conversionNumerator,
      conversionDenominator: data.conversionDenominator.present
          ? data.conversionDenominator.value
          : this.conversionDenominator,
      isBase: data.isBase.present ? data.isBase.value : this.isBase,
      active: data.active.present ? data.active.value : this.active,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductUnit(')
          ..write('productId: $productId, ')
          ..write('unitCode: $unitCode, ')
          ..write('conversionNumerator: $conversionNumerator, ')
          ..write('conversionDenominator: $conversionDenominator, ')
          ..write('isBase: $isBase, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    productId,
    unitCode,
    conversionNumerator,
    conversionDenominator,
    isBase,
    active,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductUnit &&
          other.productId == this.productId &&
          other.unitCode == this.unitCode &&
          other.conversionNumerator == this.conversionNumerator &&
          other.conversionDenominator == this.conversionDenominator &&
          other.isBase == this.isBase &&
          other.active == this.active);
}

class ProductUnitsCompanion extends UpdateCompanion<ProductUnit> {
  final Value<int> productId;
  final Value<String> unitCode;
  final Value<int> conversionNumerator;
  final Value<int> conversionDenominator;
  final Value<bool> isBase;
  final Value<bool> active;
  final Value<int> rowid;
  const ProductUnitsCompanion({
    this.productId = const Value.absent(),
    this.unitCode = const Value.absent(),
    this.conversionNumerator = const Value.absent(),
    this.conversionDenominator = const Value.absent(),
    this.isBase = const Value.absent(),
    this.active = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductUnitsCompanion.insert({
    required int productId,
    required String unitCode,
    required int conversionNumerator,
    required int conversionDenominator,
    this.isBase = const Value.absent(),
    this.active = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : productId = Value(productId),
       unitCode = Value(unitCode),
       conversionNumerator = Value(conversionNumerator),
       conversionDenominator = Value(conversionDenominator);
  static Insertable<ProductUnit> custom({
    Expression<int>? productId,
    Expression<String>? unitCode,
    Expression<int>? conversionNumerator,
    Expression<int>? conversionDenominator,
    Expression<bool>? isBase,
    Expression<bool>? active,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (productId != null) 'product_id': productId,
      if (unitCode != null) 'unit_code': unitCode,
      if (conversionNumerator != null)
        'conversion_numerator': conversionNumerator,
      if (conversionDenominator != null)
        'conversion_denominator': conversionDenominator,
      if (isBase != null) 'is_base': isBase,
      if (active != null) 'active': active,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductUnitsCompanion copyWith({
    Value<int>? productId,
    Value<String>? unitCode,
    Value<int>? conversionNumerator,
    Value<int>? conversionDenominator,
    Value<bool>? isBase,
    Value<bool>? active,
    Value<int>? rowid,
  }) {
    return ProductUnitsCompanion(
      productId: productId ?? this.productId,
      unitCode: unitCode ?? this.unitCode,
      conversionNumerator: conversionNumerator ?? this.conversionNumerator,
      conversionDenominator:
          conversionDenominator ?? this.conversionDenominator,
      isBase: isBase ?? this.isBase,
      active: active ?? this.active,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (unitCode.present) {
      map['unit_code'] = Variable<String>(unitCode.value);
    }
    if (conversionNumerator.present) {
      map['conversion_numerator'] = Variable<int>(conversionNumerator.value);
    }
    if (conversionDenominator.present) {
      map['conversion_denominator'] = Variable<int>(
        conversionDenominator.value,
      );
    }
    if (isBase.present) {
      map['is_base'] = Variable<bool>(isBase.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductUnitsCompanion(')
          ..write('productId: $productId, ')
          ..write('unitCode: $unitCode, ')
          ..write('conversionNumerator: $conversionNumerator, ')
          ..write('conversionDenominator: $conversionDenominator, ')
          ..write('isBase: $isBase, ')
          ..write('active: $active, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CatalogPartiesTable extends CatalogParties
    with TableInfo<$CatalogPartiesTable, CatalogParty> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatalogPartiesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _normalizedNameMeta = const VerificationMeta(
    'normalizedName',
  );
  @override
  late final GeneratedColumn<String> normalizedName = GeneratedColumn<String>(
    'normalized_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _normalizedCodeMeta = const VerificationMeta(
    'normalizedCode',
  );
  @override
  late final GeneratedColumn<String> normalizedCode = GeneratedColumn<String>(
    'normalized_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
    id,
    code,
    name,
    normalizedName,
    normalizedCode,
    kind,
    phone,
    address,
    active,
    createdAtEpoch,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catalog_parties';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatalogParty> instance, {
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
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('normalized_name')) {
      context.handle(
        _normalizedNameMeta,
        normalizedName.isAcceptableOrUnknown(
          data['normalized_name']!,
          _normalizedNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedNameMeta);
    }
    if (data.containsKey('normalized_code')) {
      context.handle(
        _normalizedCodeMeta,
        normalizedCode.isAcceptableOrUnknown(
          data['normalized_code']!,
          _normalizedCodeMeta,
        ),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CatalogParty map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatalogParty(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      normalizedName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_name'],
      )!,
      normalizedCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_code'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      createdAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch'],
      )!,
    );
  }

  @override
  $CatalogPartiesTable createAlias(String alias) {
    return $CatalogPartiesTable(attachedDatabase, alias);
  }
}

class CatalogParty extends DataClass implements Insertable<CatalogParty> {
  final int id;
  final String code;
  final String name;
  final String normalizedName;
  final String normalizedCode;
  final String kind;
  final String? phone;
  final String? address;
  final bool active;
  final int createdAtEpoch;
  const CatalogParty({
    required this.id,
    required this.code,
    required this.name,
    required this.normalizedName,
    required this.normalizedCode,
    required this.kind,
    this.phone,
    this.address,
    required this.active,
    required this.createdAtEpoch,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    map['normalized_name'] = Variable<String>(normalizedName);
    map['normalized_code'] = Variable<String>(normalizedCode);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    map['active'] = Variable<bool>(active);
    map['created_at_epoch'] = Variable<int>(createdAtEpoch);
    return map;
  }

  CatalogPartiesCompanion toCompanion(bool nullToAbsent) {
    return CatalogPartiesCompanion(
      id: Value(id),
      code: Value(code),
      name: Value(name),
      normalizedName: Value(normalizedName),
      normalizedCode: Value(normalizedCode),
      kind: Value(kind),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      active: Value(active),
      createdAtEpoch: Value(createdAtEpoch),
    );
  }

  factory CatalogParty.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatalogParty(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      normalizedName: serializer.fromJson<String>(json['normalizedName']),
      normalizedCode: serializer.fromJson<String>(json['normalizedCode']),
      kind: serializer.fromJson<String>(json['kind']),
      phone: serializer.fromJson<String?>(json['phone']),
      address: serializer.fromJson<String?>(json['address']),
      active: serializer.fromJson<bool>(json['active']),
      createdAtEpoch: serializer.fromJson<int>(json['createdAtEpoch']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'normalizedName': serializer.toJson<String>(normalizedName),
      'normalizedCode': serializer.toJson<String>(normalizedCode),
      'kind': serializer.toJson<String>(kind),
      'phone': serializer.toJson<String?>(phone),
      'address': serializer.toJson<String?>(address),
      'active': serializer.toJson<bool>(active),
      'createdAtEpoch': serializer.toJson<int>(createdAtEpoch),
    };
  }

  CatalogParty copyWith({
    int? id,
    String? code,
    String? name,
    String? normalizedName,
    String? normalizedCode,
    String? kind,
    Value<String?> phone = const Value.absent(),
    Value<String?> address = const Value.absent(),
    bool? active,
    int? createdAtEpoch,
  }) => CatalogParty(
    id: id ?? this.id,
    code: code ?? this.code,
    name: name ?? this.name,
    normalizedName: normalizedName ?? this.normalizedName,
    normalizedCode: normalizedCode ?? this.normalizedCode,
    kind: kind ?? this.kind,
    phone: phone.present ? phone.value : this.phone,
    address: address.present ? address.value : this.address,
    active: active ?? this.active,
    createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
  );
  CatalogParty copyWithCompanion(CatalogPartiesCompanion data) {
    return CatalogParty(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      normalizedName: data.normalizedName.present
          ? data.normalizedName.value
          : this.normalizedName,
      normalizedCode: data.normalizedCode.present
          ? data.normalizedCode.value
          : this.normalizedCode,
      kind: data.kind.present ? data.kind.value : this.kind,
      phone: data.phone.present ? data.phone.value : this.phone,
      address: data.address.present ? data.address.value : this.address,
      active: data.active.present ? data.active.value : this.active,
      createdAtEpoch: data.createdAtEpoch.present
          ? data.createdAtEpoch.value
          : this.createdAtEpoch,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatalogParty(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('normalizedCode: $normalizedCode, ')
          ..write('kind: $kind, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('active: $active, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    code,
    name,
    normalizedName,
    normalizedCode,
    kind,
    phone,
    address,
    active,
    createdAtEpoch,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatalogParty &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.normalizedName == this.normalizedName &&
          other.normalizedCode == this.normalizedCode &&
          other.kind == this.kind &&
          other.phone == this.phone &&
          other.address == this.address &&
          other.active == this.active &&
          other.createdAtEpoch == this.createdAtEpoch);
}

class CatalogPartiesCompanion extends UpdateCompanion<CatalogParty> {
  final Value<int> id;
  final Value<String> code;
  final Value<String> name;
  final Value<String> normalizedName;
  final Value<String> normalizedCode;
  final Value<String> kind;
  final Value<String?> phone;
  final Value<String?> address;
  final Value<bool> active;
  final Value<int> createdAtEpoch;
  const CatalogPartiesCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.normalizedName = const Value.absent(),
    this.normalizedCode = const Value.absent(),
    this.kind = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.active = const Value.absent(),
    this.createdAtEpoch = const Value.absent(),
  });
  CatalogPartiesCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required String name,
    required String normalizedName,
    this.normalizedCode = const Value.absent(),
    required String kind,
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.active = const Value.absent(),
    required int createdAtEpoch,
  }) : code = Value(code),
       name = Value(name),
       normalizedName = Value(normalizedName),
       kind = Value(kind),
       createdAtEpoch = Value(createdAtEpoch);
  static Insertable<CatalogParty> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? normalizedName,
    Expression<String>? normalizedCode,
    Expression<String>? kind,
    Expression<String>? phone,
    Expression<String>? address,
    Expression<bool>? active,
    Expression<int>? createdAtEpoch,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (normalizedName != null) 'normalized_name': normalizedName,
      if (normalizedCode != null) 'normalized_code': normalizedCode,
      if (kind != null) 'kind': kind,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
      if (active != null) 'active': active,
      if (createdAtEpoch != null) 'created_at_epoch': createdAtEpoch,
    });
  }

  CatalogPartiesCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<String>? name,
    Value<String>? normalizedName,
    Value<String>? normalizedCode,
    Value<String>? kind,
    Value<String?>? phone,
    Value<String?>? address,
    Value<bool>? active,
    Value<int>? createdAtEpoch,
  }) {
    return CatalogPartiesCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      normalizedName: normalizedName ?? this.normalizedName,
      normalizedCode: normalizedCode ?? this.normalizedCode,
      kind: kind ?? this.kind,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      active: active ?? this.active,
      createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (normalizedName.present) {
      map['normalized_name'] = Variable<String>(normalizedName.value);
    }
    if (normalizedCode.present) {
      map['normalized_code'] = Variable<String>(normalizedCode.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (createdAtEpoch.present) {
      map['created_at_epoch'] = Variable<int>(createdAtEpoch.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CatalogPartiesCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('normalizedCode: $normalizedCode, ')
          ..write('kind: $kind, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('active: $active, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }
}

class $CatalogStockLocationsTable extends CatalogStockLocations
    with TableInfo<$CatalogStockLocationsTable, CatalogStockLocation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatalogStockLocationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDefaultMeta = const VerificationMeta(
    'isDefault',
  );
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
    'is_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [id, code, name, isDefault, active];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catalog_stock_locations';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatalogStockLocation> instance, {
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
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CatalogStockLocation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatalogStockLocation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_default'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
    );
  }

  @override
  $CatalogStockLocationsTable createAlias(String alias) {
    return $CatalogStockLocationsTable(attachedDatabase, alias);
  }
}

class CatalogStockLocation extends DataClass
    implements Insertable<CatalogStockLocation> {
  final int id;
  final String code;
  final String name;
  final bool isDefault;
  final bool active;
  const CatalogStockLocation({
    required this.id,
    required this.code,
    required this.name,
    required this.isDefault,
    required this.active,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    map['is_default'] = Variable<bool>(isDefault);
    map['active'] = Variable<bool>(active);
    return map;
  }

  CatalogStockLocationsCompanion toCompanion(bool nullToAbsent) {
    return CatalogStockLocationsCompanion(
      id: Value(id),
      code: Value(code),
      name: Value(name),
      isDefault: Value(isDefault),
      active: Value(active),
    );
  }

  factory CatalogStockLocation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatalogStockLocation(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
      active: serializer.fromJson<bool>(json['active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'isDefault': serializer.toJson<bool>(isDefault),
      'active': serializer.toJson<bool>(active),
    };
  }

  CatalogStockLocation copyWith({
    int? id,
    String? code,
    String? name,
    bool? isDefault,
    bool? active,
  }) => CatalogStockLocation(
    id: id ?? this.id,
    code: code ?? this.code,
    name: name ?? this.name,
    isDefault: isDefault ?? this.isDefault,
    active: active ?? this.active,
  );
  CatalogStockLocation copyWithCompanion(CatalogStockLocationsCompanion data) {
    return CatalogStockLocation(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      active: data.active.present ? data.active.value : this.active,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatalogStockLocation(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('isDefault: $isDefault, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, code, name, isDefault, active);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatalogStockLocation &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.isDefault == this.isDefault &&
          other.active == this.active);
}

class CatalogStockLocationsCompanion
    extends UpdateCompanion<CatalogStockLocation> {
  final Value<int> id;
  final Value<String> code;
  final Value<String> name;
  final Value<bool> isDefault;
  final Value<bool> active;
  const CatalogStockLocationsCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.active = const Value.absent(),
  });
  CatalogStockLocationsCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required String name,
    this.isDefault = const Value.absent(),
    this.active = const Value.absent(),
  }) : code = Value(code),
       name = Value(name);
  static Insertable<CatalogStockLocation> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<bool>? isDefault,
    Expression<bool>? active,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (isDefault != null) 'is_default': isDefault,
      if (active != null) 'active': active,
    });
  }

  CatalogStockLocationsCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<String>? name,
    Value<bool>? isDefault,
    Value<bool>? active,
  }) {
    return CatalogStockLocationsCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      isDefault: isDefault ?? this.isDefault,
      active: active ?? this.active,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CatalogStockLocationsCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('isDefault: $isDefault, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }
}

class $StockBalancesTable extends StockBalances
    with TableInfo<$StockBalancesTable, StockBalance> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StockBalancesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES catalog_products (id)',
    ),
  );
  static const VerificationMeta _locationIdMeta = const VerificationMeta(
    'locationId',
  );
  @override
  late final GeneratedColumn<int> locationId = GeneratedColumn<int>(
    'location_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES catalog_stock_locations (id)',
    ),
  );
  static const VerificationMeta _quantityMilliMeta = const VerificationMeta(
    'quantityMilli',
  );
  @override
  late final GeneratedColumn<int> quantityMilli = GeneratedColumn<int>(
    'quantity_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _carryingCostMinorMeta = const VerificationMeta(
    'carryingCostMinor',
  );
  @override
  late final GeneratedColumn<int> carryingCostMinor = GeneratedColumn<int>(
    'carrying_cost_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceSequenceMeta = const VerificationMeta(
    'sourceSequence',
  );
  @override
  late final GeneratedColumn<int> sourceSequence = GeneratedColumn<int>(
    'source_sequence',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    productId,
    locationId,
    quantityMilli,
    carryingCostMinor,
    sourceSequence,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stock_balances';
  @override
  VerificationContext validateIntegrity(
    Insertable<StockBalance> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('location_id')) {
      context.handle(
        _locationIdMeta,
        locationId.isAcceptableOrUnknown(data['location_id']!, _locationIdMeta),
      );
    } else if (isInserting) {
      context.missing(_locationIdMeta);
    }
    if (data.containsKey('quantity_milli')) {
      context.handle(
        _quantityMilliMeta,
        quantityMilli.isAcceptableOrUnknown(
          data['quantity_milli']!,
          _quantityMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_quantityMilliMeta);
    }
    if (data.containsKey('carrying_cost_minor')) {
      context.handle(
        _carryingCostMinorMeta,
        carryingCostMinor.isAcceptableOrUnknown(
          data['carrying_cost_minor']!,
          _carryingCostMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_carryingCostMinorMeta);
    }
    if (data.containsKey('source_sequence')) {
      context.handle(
        _sourceSequenceMeta,
        sourceSequence.isAcceptableOrUnknown(
          data['source_sequence']!,
          _sourceSequenceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceSequenceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {productId, locationId};
  @override
  StockBalance map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StockBalance(
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      locationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}location_id'],
      )!,
      quantityMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity_milli'],
      )!,
      carryingCostMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}carrying_cost_minor'],
      )!,
      sourceSequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_sequence'],
      )!,
    );
  }

  @override
  $StockBalancesTable createAlias(String alias) {
    return $StockBalancesTable(attachedDatabase, alias);
  }
}

class StockBalance extends DataClass implements Insertable<StockBalance> {
  final int productId;
  final int locationId;
  final int quantityMilli;
  final int carryingCostMinor;
  final int sourceSequence;
  const StockBalance({
    required this.productId,
    required this.locationId,
    required this.quantityMilli,
    required this.carryingCostMinor,
    required this.sourceSequence,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['product_id'] = Variable<int>(productId);
    map['location_id'] = Variable<int>(locationId);
    map['quantity_milli'] = Variable<int>(quantityMilli);
    map['carrying_cost_minor'] = Variable<int>(carryingCostMinor);
    map['source_sequence'] = Variable<int>(sourceSequence);
    return map;
  }

  StockBalancesCompanion toCompanion(bool nullToAbsent) {
    return StockBalancesCompanion(
      productId: Value(productId),
      locationId: Value(locationId),
      quantityMilli: Value(quantityMilli),
      carryingCostMinor: Value(carryingCostMinor),
      sourceSequence: Value(sourceSequence),
    );
  }

  factory StockBalance.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StockBalance(
      productId: serializer.fromJson<int>(json['productId']),
      locationId: serializer.fromJson<int>(json['locationId']),
      quantityMilli: serializer.fromJson<int>(json['quantityMilli']),
      carryingCostMinor: serializer.fromJson<int>(json['carryingCostMinor']),
      sourceSequence: serializer.fromJson<int>(json['sourceSequence']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'productId': serializer.toJson<int>(productId),
      'locationId': serializer.toJson<int>(locationId),
      'quantityMilli': serializer.toJson<int>(quantityMilli),
      'carryingCostMinor': serializer.toJson<int>(carryingCostMinor),
      'sourceSequence': serializer.toJson<int>(sourceSequence),
    };
  }

  StockBalance copyWith({
    int? productId,
    int? locationId,
    int? quantityMilli,
    int? carryingCostMinor,
    int? sourceSequence,
  }) => StockBalance(
    productId: productId ?? this.productId,
    locationId: locationId ?? this.locationId,
    quantityMilli: quantityMilli ?? this.quantityMilli,
    carryingCostMinor: carryingCostMinor ?? this.carryingCostMinor,
    sourceSequence: sourceSequence ?? this.sourceSequence,
  );
  StockBalance copyWithCompanion(StockBalancesCompanion data) {
    return StockBalance(
      productId: data.productId.present ? data.productId.value : this.productId,
      locationId: data.locationId.present
          ? data.locationId.value
          : this.locationId,
      quantityMilli: data.quantityMilli.present
          ? data.quantityMilli.value
          : this.quantityMilli,
      carryingCostMinor: data.carryingCostMinor.present
          ? data.carryingCostMinor.value
          : this.carryingCostMinor,
      sourceSequence: data.sourceSequence.present
          ? data.sourceSequence.value
          : this.sourceSequence,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StockBalance(')
          ..write('productId: $productId, ')
          ..write('locationId: $locationId, ')
          ..write('quantityMilli: $quantityMilli, ')
          ..write('carryingCostMinor: $carryingCostMinor, ')
          ..write('sourceSequence: $sourceSequence')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    productId,
    locationId,
    quantityMilli,
    carryingCostMinor,
    sourceSequence,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StockBalance &&
          other.productId == this.productId &&
          other.locationId == this.locationId &&
          other.quantityMilli == this.quantityMilli &&
          other.carryingCostMinor == this.carryingCostMinor &&
          other.sourceSequence == this.sourceSequence);
}

class StockBalancesCompanion extends UpdateCompanion<StockBalance> {
  final Value<int> productId;
  final Value<int> locationId;
  final Value<int> quantityMilli;
  final Value<int> carryingCostMinor;
  final Value<int> sourceSequence;
  final Value<int> rowid;
  const StockBalancesCompanion({
    this.productId = const Value.absent(),
    this.locationId = const Value.absent(),
    this.quantityMilli = const Value.absent(),
    this.carryingCostMinor = const Value.absent(),
    this.sourceSequence = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StockBalancesCompanion.insert({
    required int productId,
    required int locationId,
    required int quantityMilli,
    required int carryingCostMinor,
    required int sourceSequence,
    this.rowid = const Value.absent(),
  }) : productId = Value(productId),
       locationId = Value(locationId),
       quantityMilli = Value(quantityMilli),
       carryingCostMinor = Value(carryingCostMinor),
       sourceSequence = Value(sourceSequence);
  static Insertable<StockBalance> custom({
    Expression<int>? productId,
    Expression<int>? locationId,
    Expression<int>? quantityMilli,
    Expression<int>? carryingCostMinor,
    Expression<int>? sourceSequence,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (productId != null) 'product_id': productId,
      if (locationId != null) 'location_id': locationId,
      if (quantityMilli != null) 'quantity_milli': quantityMilli,
      if (carryingCostMinor != null) 'carrying_cost_minor': carryingCostMinor,
      if (sourceSequence != null) 'source_sequence': sourceSequence,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StockBalancesCompanion copyWith({
    Value<int>? productId,
    Value<int>? locationId,
    Value<int>? quantityMilli,
    Value<int>? carryingCostMinor,
    Value<int>? sourceSequence,
    Value<int>? rowid,
  }) {
    return StockBalancesCompanion(
      productId: productId ?? this.productId,
      locationId: locationId ?? this.locationId,
      quantityMilli: quantityMilli ?? this.quantityMilli,
      carryingCostMinor: carryingCostMinor ?? this.carryingCostMinor,
      sourceSequence: sourceSequence ?? this.sourceSequence,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (locationId.present) {
      map['location_id'] = Variable<int>(locationId.value);
    }
    if (quantityMilli.present) {
      map['quantity_milli'] = Variable<int>(quantityMilli.value);
    }
    if (carryingCostMinor.present) {
      map['carrying_cost_minor'] = Variable<int>(carryingCostMinor.value);
    }
    if (sourceSequence.present) {
      map['source_sequence'] = Variable<int>(sourceSequence.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StockBalancesCompanion(')
          ..write('productId: $productId, ')
          ..write('locationId: $locationId, ')
          ..write('quantityMilli: $quantityMilli, ')
          ..write('carryingCostMinor: $carryingCostMinor, ')
          ..write('sourceSequence: $sourceSequence, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PartyBalancesTable extends PartyBalances
    with TableInfo<$PartyBalancesTable, PartyBalance> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PartyBalancesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _partyIdMeta = const VerificationMeta(
    'partyId',
  );
  @override
  late final GeneratedColumn<int> partyId = GeneratedColumn<int>(
    'party_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES catalog_parties (id)',
    ),
  );
  static const VerificationMeta _receivableMinorMeta = const VerificationMeta(
    'receivableMinor',
  );
  @override
  late final GeneratedColumn<int> receivableMinor = GeneratedColumn<int>(
    'receivable_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _payableMinorMeta = const VerificationMeta(
    'payableMinor',
  );
  @override
  late final GeneratedColumn<int> payableMinor = GeneratedColumn<int>(
    'payable_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _creditMinorMeta = const VerificationMeta(
    'creditMinor',
  );
  @override
  late final GeneratedColumn<int> creditMinor = GeneratedColumn<int>(
    'credit_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sourceSequenceMeta = const VerificationMeta(
    'sourceSequence',
  );
  @override
  late final GeneratedColumn<int> sourceSequence = GeneratedColumn<int>(
    'source_sequence',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    partyId,
    receivableMinor,
    payableMinor,
    creditMinor,
    sourceSequence,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'party_balances';
  @override
  VerificationContext validateIntegrity(
    Insertable<PartyBalance> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('party_id')) {
      context.handle(
        _partyIdMeta,
        partyId.isAcceptableOrUnknown(data['party_id']!, _partyIdMeta),
      );
    }
    if (data.containsKey('receivable_minor')) {
      context.handle(
        _receivableMinorMeta,
        receivableMinor.isAcceptableOrUnknown(
          data['receivable_minor']!,
          _receivableMinorMeta,
        ),
      );
    }
    if (data.containsKey('payable_minor')) {
      context.handle(
        _payableMinorMeta,
        payableMinor.isAcceptableOrUnknown(
          data['payable_minor']!,
          _payableMinorMeta,
        ),
      );
    }
    if (data.containsKey('credit_minor')) {
      context.handle(
        _creditMinorMeta,
        creditMinor.isAcceptableOrUnknown(
          data['credit_minor']!,
          _creditMinorMeta,
        ),
      );
    }
    if (data.containsKey('source_sequence')) {
      context.handle(
        _sourceSequenceMeta,
        sourceSequence.isAcceptableOrUnknown(
          data['source_sequence']!,
          _sourceSequenceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceSequenceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {partyId};
  @override
  PartyBalance map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PartyBalance(
      partyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}party_id'],
      )!,
      receivableMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}receivable_minor'],
      )!,
      payableMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}payable_minor'],
      )!,
      creditMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}credit_minor'],
      )!,
      sourceSequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_sequence'],
      )!,
    );
  }

  @override
  $PartyBalancesTable createAlias(String alias) {
    return $PartyBalancesTable(attachedDatabase, alias);
  }
}

class PartyBalance extends DataClass implements Insertable<PartyBalance> {
  final int partyId;
  final int receivableMinor;
  final int payableMinor;
  final int creditMinor;
  final int sourceSequence;
  const PartyBalance({
    required this.partyId,
    required this.receivableMinor,
    required this.payableMinor,
    required this.creditMinor,
    required this.sourceSequence,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['party_id'] = Variable<int>(partyId);
    map['receivable_minor'] = Variable<int>(receivableMinor);
    map['payable_minor'] = Variable<int>(payableMinor);
    map['credit_minor'] = Variable<int>(creditMinor);
    map['source_sequence'] = Variable<int>(sourceSequence);
    return map;
  }

  PartyBalancesCompanion toCompanion(bool nullToAbsent) {
    return PartyBalancesCompanion(
      partyId: Value(partyId),
      receivableMinor: Value(receivableMinor),
      payableMinor: Value(payableMinor),
      creditMinor: Value(creditMinor),
      sourceSequence: Value(sourceSequence),
    );
  }

  factory PartyBalance.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PartyBalance(
      partyId: serializer.fromJson<int>(json['partyId']),
      receivableMinor: serializer.fromJson<int>(json['receivableMinor']),
      payableMinor: serializer.fromJson<int>(json['payableMinor']),
      creditMinor: serializer.fromJson<int>(json['creditMinor']),
      sourceSequence: serializer.fromJson<int>(json['sourceSequence']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'partyId': serializer.toJson<int>(partyId),
      'receivableMinor': serializer.toJson<int>(receivableMinor),
      'payableMinor': serializer.toJson<int>(payableMinor),
      'creditMinor': serializer.toJson<int>(creditMinor),
      'sourceSequence': serializer.toJson<int>(sourceSequence),
    };
  }

  PartyBalance copyWith({
    int? partyId,
    int? receivableMinor,
    int? payableMinor,
    int? creditMinor,
    int? sourceSequence,
  }) => PartyBalance(
    partyId: partyId ?? this.partyId,
    receivableMinor: receivableMinor ?? this.receivableMinor,
    payableMinor: payableMinor ?? this.payableMinor,
    creditMinor: creditMinor ?? this.creditMinor,
    sourceSequence: sourceSequence ?? this.sourceSequence,
  );
  PartyBalance copyWithCompanion(PartyBalancesCompanion data) {
    return PartyBalance(
      partyId: data.partyId.present ? data.partyId.value : this.partyId,
      receivableMinor: data.receivableMinor.present
          ? data.receivableMinor.value
          : this.receivableMinor,
      payableMinor: data.payableMinor.present
          ? data.payableMinor.value
          : this.payableMinor,
      creditMinor: data.creditMinor.present
          ? data.creditMinor.value
          : this.creditMinor,
      sourceSequence: data.sourceSequence.present
          ? data.sourceSequence.value
          : this.sourceSequence,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PartyBalance(')
          ..write('partyId: $partyId, ')
          ..write('receivableMinor: $receivableMinor, ')
          ..write('payableMinor: $payableMinor, ')
          ..write('creditMinor: $creditMinor, ')
          ..write('sourceSequence: $sourceSequence')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    partyId,
    receivableMinor,
    payableMinor,
    creditMinor,
    sourceSequence,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PartyBalance &&
          other.partyId == this.partyId &&
          other.receivableMinor == this.receivableMinor &&
          other.payableMinor == this.payableMinor &&
          other.creditMinor == this.creditMinor &&
          other.sourceSequence == this.sourceSequence);
}

class PartyBalancesCompanion extends UpdateCompanion<PartyBalance> {
  final Value<int> partyId;
  final Value<int> receivableMinor;
  final Value<int> payableMinor;
  final Value<int> creditMinor;
  final Value<int> sourceSequence;
  const PartyBalancesCompanion({
    this.partyId = const Value.absent(),
    this.receivableMinor = const Value.absent(),
    this.payableMinor = const Value.absent(),
    this.creditMinor = const Value.absent(),
    this.sourceSequence = const Value.absent(),
  });
  PartyBalancesCompanion.insert({
    this.partyId = const Value.absent(),
    this.receivableMinor = const Value.absent(),
    this.payableMinor = const Value.absent(),
    this.creditMinor = const Value.absent(),
    required int sourceSequence,
  }) : sourceSequence = Value(sourceSequence);
  static Insertable<PartyBalance> custom({
    Expression<int>? partyId,
    Expression<int>? receivableMinor,
    Expression<int>? payableMinor,
    Expression<int>? creditMinor,
    Expression<int>? sourceSequence,
  }) {
    return RawValuesInsertable({
      if (partyId != null) 'party_id': partyId,
      if (receivableMinor != null) 'receivable_minor': receivableMinor,
      if (payableMinor != null) 'payable_minor': payableMinor,
      if (creditMinor != null) 'credit_minor': creditMinor,
      if (sourceSequence != null) 'source_sequence': sourceSequence,
    });
  }

  PartyBalancesCompanion copyWith({
    Value<int>? partyId,
    Value<int>? receivableMinor,
    Value<int>? payableMinor,
    Value<int>? creditMinor,
    Value<int>? sourceSequence,
  }) {
    return PartyBalancesCompanion(
      partyId: partyId ?? this.partyId,
      receivableMinor: receivableMinor ?? this.receivableMinor,
      payableMinor: payableMinor ?? this.payableMinor,
      creditMinor: creditMinor ?? this.creditMinor,
      sourceSequence: sourceSequence ?? this.sourceSequence,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (partyId.present) {
      map['party_id'] = Variable<int>(partyId.value);
    }
    if (receivableMinor.present) {
      map['receivable_minor'] = Variable<int>(receivableMinor.value);
    }
    if (payableMinor.present) {
      map['payable_minor'] = Variable<int>(payableMinor.value);
    }
    if (creditMinor.present) {
      map['credit_minor'] = Variable<int>(creditMinor.value);
    }
    if (sourceSequence.present) {
      map['source_sequence'] = Variable<int>(sourceSequence.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PartyBalancesCompanion(')
          ..write('partyId: $partyId, ')
          ..write('receivableMinor: $receivableMinor, ')
          ..write('payableMinor: $payableMinor, ')
          ..write('creditMinor: $creditMinor, ')
          ..write('sourceSequence: $sourceSequence')
          ..write(')'))
        .toString();
  }
}

class $DocumentSummariesTable extends DocumentSummaries
    with TableInfo<$DocumentSummariesTable, DocumentSummary> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentSummariesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _externalIdMeta = const VerificationMeta(
    'externalId',
  );
  @override
  late final GeneratedColumn<String> externalId = GeneratedColumn<String>(
    'external_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _documentTypeMeta = const VerificationMeta(
    'documentType',
  );
  @override
  late final GeneratedColumn<String> documentType = GeneratedColumn<String>(
    'document_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _effectiveAtEpochMeta = const VerificationMeta(
    'effectiveAtEpoch',
  );
  @override
  late final GeneratedColumn<int> effectiveAtEpoch = GeneratedColumn<int>(
    'effective_at_epoch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _postingSequenceMeta = const VerificationMeta(
    'postingSequence',
  );
  @override
  late final GeneratedColumn<int> postingSequence = GeneratedColumn<int>(
    'posting_sequence',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partyIdMeta = const VerificationMeta(
    'partyId',
  );
  @override
  late final GeneratedColumn<int> partyId = GeneratedColumn<int>(
    'party_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES catalog_parties (id)',
    ),
  );
  static const VerificationMeta _totalMinorMeta = const VerificationMeta(
    'totalMinor',
  );
  @override
  late final GeneratedColumn<int> totalMinor = GeneratedColumn<int>(
    'total_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    externalId,
    documentType,
    businessDate,
    effectiveAtEpoch,
    postingSequence,
    partyId,
    totalMinor,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'document_summaries';
  @override
  VerificationContext validateIntegrity(
    Insertable<DocumentSummary> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('external_id')) {
      context.handle(
        _externalIdMeta,
        externalId.isAcceptableOrUnknown(data['external_id']!, _externalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_externalIdMeta);
    }
    if (data.containsKey('document_type')) {
      context.handle(
        _documentTypeMeta,
        documentType.isAcceptableOrUnknown(
          data['document_type']!,
          _documentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_documentTypeMeta);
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
    if (data.containsKey('effective_at_epoch')) {
      context.handle(
        _effectiveAtEpochMeta,
        effectiveAtEpoch.isAcceptableOrUnknown(
          data['effective_at_epoch']!,
          _effectiveAtEpochMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveAtEpochMeta);
    }
    if (data.containsKey('posting_sequence')) {
      context.handle(
        _postingSequenceMeta,
        postingSequence.isAcceptableOrUnknown(
          data['posting_sequence']!,
          _postingSequenceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_postingSequenceMeta);
    }
    if (data.containsKey('party_id')) {
      context.handle(
        _partyIdMeta,
        partyId.isAcceptableOrUnknown(data['party_id']!, _partyIdMeta),
      );
    }
    if (data.containsKey('total_minor')) {
      context.handle(
        _totalMinorMeta,
        totalMinor.isAcceptableOrUnknown(data['total_minor']!, _totalMinorMeta),
      );
    } else if (isInserting) {
      context.missing(_totalMinorMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DocumentSummary map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DocumentSummary(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      externalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}external_id'],
      )!,
      documentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document_type'],
      )!,
      businessDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}business_date'],
      )!,
      effectiveAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}effective_at_epoch'],
      )!,
      postingSequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}posting_sequence'],
      )!,
      partyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}party_id'],
      ),
      totalMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_minor'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $DocumentSummariesTable createAlias(String alias) {
    return $DocumentSummariesTable(attachedDatabase, alias);
  }
}

class DocumentSummary extends DataClass implements Insertable<DocumentSummary> {
  final int id;
  final String externalId;
  final String documentType;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postingSequence;
  final int? partyId;
  final int totalMinor;
  final String status;
  const DocumentSummary({
    required this.id,
    required this.externalId,
    required this.documentType,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postingSequence,
    this.partyId,
    required this.totalMinor,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['external_id'] = Variable<String>(externalId);
    map['document_type'] = Variable<String>(documentType);
    map['business_date'] = Variable<int>(businessDate);
    map['effective_at_epoch'] = Variable<int>(effectiveAtEpoch);
    map['posting_sequence'] = Variable<int>(postingSequence);
    if (!nullToAbsent || partyId != null) {
      map['party_id'] = Variable<int>(partyId);
    }
    map['total_minor'] = Variable<int>(totalMinor);
    map['status'] = Variable<String>(status);
    return map;
  }

  DocumentSummariesCompanion toCompanion(bool nullToAbsent) {
    return DocumentSummariesCompanion(
      id: Value(id),
      externalId: Value(externalId),
      documentType: Value(documentType),
      businessDate: Value(businessDate),
      effectiveAtEpoch: Value(effectiveAtEpoch),
      postingSequence: Value(postingSequence),
      partyId: partyId == null && nullToAbsent
          ? const Value.absent()
          : Value(partyId),
      totalMinor: Value(totalMinor),
      status: Value(status),
    );
  }

  factory DocumentSummary.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DocumentSummary(
      id: serializer.fromJson<int>(json['id']),
      externalId: serializer.fromJson<String>(json['externalId']),
      documentType: serializer.fromJson<String>(json['documentType']),
      businessDate: serializer.fromJson<int>(json['businessDate']),
      effectiveAtEpoch: serializer.fromJson<int>(json['effectiveAtEpoch']),
      postingSequence: serializer.fromJson<int>(json['postingSequence']),
      partyId: serializer.fromJson<int?>(json['partyId']),
      totalMinor: serializer.fromJson<int>(json['totalMinor']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'externalId': serializer.toJson<String>(externalId),
      'documentType': serializer.toJson<String>(documentType),
      'businessDate': serializer.toJson<int>(businessDate),
      'effectiveAtEpoch': serializer.toJson<int>(effectiveAtEpoch),
      'postingSequence': serializer.toJson<int>(postingSequence),
      'partyId': serializer.toJson<int?>(partyId),
      'totalMinor': serializer.toJson<int>(totalMinor),
      'status': serializer.toJson<String>(status),
    };
  }

  DocumentSummary copyWith({
    int? id,
    String? externalId,
    String? documentType,
    int? businessDate,
    int? effectiveAtEpoch,
    int? postingSequence,
    Value<int?> partyId = const Value.absent(),
    int? totalMinor,
    String? status,
  }) => DocumentSummary(
    id: id ?? this.id,
    externalId: externalId ?? this.externalId,
    documentType: documentType ?? this.documentType,
    businessDate: businessDate ?? this.businessDate,
    effectiveAtEpoch: effectiveAtEpoch ?? this.effectiveAtEpoch,
    postingSequence: postingSequence ?? this.postingSequence,
    partyId: partyId.present ? partyId.value : this.partyId,
    totalMinor: totalMinor ?? this.totalMinor,
    status: status ?? this.status,
  );
  DocumentSummary copyWithCompanion(DocumentSummariesCompanion data) {
    return DocumentSummary(
      id: data.id.present ? data.id.value : this.id,
      externalId: data.externalId.present
          ? data.externalId.value
          : this.externalId,
      documentType: data.documentType.present
          ? data.documentType.value
          : this.documentType,
      businessDate: data.businessDate.present
          ? data.businessDate.value
          : this.businessDate,
      effectiveAtEpoch: data.effectiveAtEpoch.present
          ? data.effectiveAtEpoch.value
          : this.effectiveAtEpoch,
      postingSequence: data.postingSequence.present
          ? data.postingSequence.value
          : this.postingSequence,
      partyId: data.partyId.present ? data.partyId.value : this.partyId,
      totalMinor: data.totalMinor.present
          ? data.totalMinor.value
          : this.totalMinor,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DocumentSummary(')
          ..write('id: $id, ')
          ..write('externalId: $externalId, ')
          ..write('documentType: $documentType, ')
          ..write('businessDate: $businessDate, ')
          ..write('effectiveAtEpoch: $effectiveAtEpoch, ')
          ..write('postingSequence: $postingSequence, ')
          ..write('partyId: $partyId, ')
          ..write('totalMinor: $totalMinor, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    externalId,
    documentType,
    businessDate,
    effectiveAtEpoch,
    postingSequence,
    partyId,
    totalMinor,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DocumentSummary &&
          other.id == this.id &&
          other.externalId == this.externalId &&
          other.documentType == this.documentType &&
          other.businessDate == this.businessDate &&
          other.effectiveAtEpoch == this.effectiveAtEpoch &&
          other.postingSequence == this.postingSequence &&
          other.partyId == this.partyId &&
          other.totalMinor == this.totalMinor &&
          other.status == this.status);
}

class DocumentSummariesCompanion extends UpdateCompanion<DocumentSummary> {
  final Value<int> id;
  final Value<String> externalId;
  final Value<String> documentType;
  final Value<int> businessDate;
  final Value<int> effectiveAtEpoch;
  final Value<int> postingSequence;
  final Value<int?> partyId;
  final Value<int> totalMinor;
  final Value<String> status;
  const DocumentSummariesCompanion({
    this.id = const Value.absent(),
    this.externalId = const Value.absent(),
    this.documentType = const Value.absent(),
    this.businessDate = const Value.absent(),
    this.effectiveAtEpoch = const Value.absent(),
    this.postingSequence = const Value.absent(),
    this.partyId = const Value.absent(),
    this.totalMinor = const Value.absent(),
    this.status = const Value.absent(),
  });
  DocumentSummariesCompanion.insert({
    this.id = const Value.absent(),
    required String externalId,
    required String documentType,
    required int businessDate,
    required int effectiveAtEpoch,
    required int postingSequence,
    this.partyId = const Value.absent(),
    required int totalMinor,
    required String status,
  }) : externalId = Value(externalId),
       documentType = Value(documentType),
       businessDate = Value(businessDate),
       effectiveAtEpoch = Value(effectiveAtEpoch),
       postingSequence = Value(postingSequence),
       totalMinor = Value(totalMinor),
       status = Value(status);
  static Insertable<DocumentSummary> custom({
    Expression<int>? id,
    Expression<String>? externalId,
    Expression<String>? documentType,
    Expression<int>? businessDate,
    Expression<int>? effectiveAtEpoch,
    Expression<int>? postingSequence,
    Expression<int>? partyId,
    Expression<int>? totalMinor,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (externalId != null) 'external_id': externalId,
      if (documentType != null) 'document_type': documentType,
      if (businessDate != null) 'business_date': businessDate,
      if (effectiveAtEpoch != null) 'effective_at_epoch': effectiveAtEpoch,
      if (postingSequence != null) 'posting_sequence': postingSequence,
      if (partyId != null) 'party_id': partyId,
      if (totalMinor != null) 'total_minor': totalMinor,
      if (status != null) 'status': status,
    });
  }

  DocumentSummariesCompanion copyWith({
    Value<int>? id,
    Value<String>? externalId,
    Value<String>? documentType,
    Value<int>? businessDate,
    Value<int>? effectiveAtEpoch,
    Value<int>? postingSequence,
    Value<int?>? partyId,
    Value<int>? totalMinor,
    Value<String>? status,
  }) {
    return DocumentSummariesCompanion(
      id: id ?? this.id,
      externalId: externalId ?? this.externalId,
      documentType: documentType ?? this.documentType,
      businessDate: businessDate ?? this.businessDate,
      effectiveAtEpoch: effectiveAtEpoch ?? this.effectiveAtEpoch,
      postingSequence: postingSequence ?? this.postingSequence,
      partyId: partyId ?? this.partyId,
      totalMinor: totalMinor ?? this.totalMinor,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (externalId.present) {
      map['external_id'] = Variable<String>(externalId.value);
    }
    if (documentType.present) {
      map['document_type'] = Variable<String>(documentType.value);
    }
    if (businessDate.present) {
      map['business_date'] = Variable<int>(businessDate.value);
    }
    if (effectiveAtEpoch.present) {
      map['effective_at_epoch'] = Variable<int>(effectiveAtEpoch.value);
    }
    if (postingSequence.present) {
      map['posting_sequence'] = Variable<int>(postingSequence.value);
    }
    if (partyId.present) {
      map['party_id'] = Variable<int>(partyId.value);
    }
    if (totalMinor.present) {
      map['total_minor'] = Variable<int>(totalMinor.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentSummariesCompanion(')
          ..write('id: $id, ')
          ..write('externalId: $externalId, ')
          ..write('documentType: $documentType, ')
          ..write('businessDate: $businessDate, ')
          ..write('effectiveAtEpoch: $effectiveAtEpoch, ')
          ..write('postingSequence: $postingSequence, ')
          ..write('partyId: $partyId, ')
          ..write('totalMinor: $totalMinor, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $OperationReceiptsTable extends OperationReceipts
    with TableInfo<$OperationReceiptsTable, OperationReceipt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OperationReceiptsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _resultCountMeta = const VerificationMeta(
    'resultCount',
  );
  @override
  late final GeneratedColumn<int> resultCount = GeneratedColumn<int>(
    'result_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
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
  static const VerificationMeta _committedAtEpochMeta = const VerificationMeta(
    'committedAtEpoch',
  );
  @override
  late final GeneratedColumn<int> committedAtEpoch = GeneratedColumn<int>(
    'committed_at_epoch',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    operationId,
    payloadHash,
    resultCode,
    resultCount,
    status,
    createdAtEpoch,
    committedAtEpoch,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'operation_receipts';
  @override
  VerificationContext validateIntegrity(
    Insertable<OperationReceipt> instance, {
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
    if (data.containsKey('result_count')) {
      context.handle(
        _resultCountMeta,
        resultCount.isAcceptableOrUnknown(
          data['result_count']!,
          _resultCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_resultCountMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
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
    if (data.containsKey('committed_at_epoch')) {
      context.handle(
        _committedAtEpochMeta,
        committedAtEpoch.isAcceptableOrUnknown(
          data['committed_at_epoch']!,
          _committedAtEpochMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {operationId};
  @override
  OperationReceipt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OperationReceipt(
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
      resultCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}result_count'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch'],
      )!,
      committedAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}committed_at_epoch'],
      ),
    );
  }

  @override
  $OperationReceiptsTable createAlias(String alias) {
    return $OperationReceiptsTable(attachedDatabase, alias);
  }
}

class OperationReceipt extends DataClass
    implements Insertable<OperationReceipt> {
  final String operationId;
  final String payloadHash;
  final String resultCode;
  final int resultCount;
  final String status;
  final int createdAtEpoch;
  final int? committedAtEpoch;
  const OperationReceipt({
    required this.operationId,
    required this.payloadHash,
    required this.resultCode,
    required this.resultCount,
    required this.status,
    required this.createdAtEpoch,
    this.committedAtEpoch,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['operation_id'] = Variable<String>(operationId);
    map['payload_hash'] = Variable<String>(payloadHash);
    map['result_code'] = Variable<String>(resultCode);
    map['result_count'] = Variable<int>(resultCount);
    map['status'] = Variable<String>(status);
    map['created_at_epoch'] = Variable<int>(createdAtEpoch);
    if (!nullToAbsent || committedAtEpoch != null) {
      map['committed_at_epoch'] = Variable<int>(committedAtEpoch);
    }
    return map;
  }

  OperationReceiptsCompanion toCompanion(bool nullToAbsent) {
    return OperationReceiptsCompanion(
      operationId: Value(operationId),
      payloadHash: Value(payloadHash),
      resultCode: Value(resultCode),
      resultCount: Value(resultCount),
      status: Value(status),
      createdAtEpoch: Value(createdAtEpoch),
      committedAtEpoch: committedAtEpoch == null && nullToAbsent
          ? const Value.absent()
          : Value(committedAtEpoch),
    );
  }

  factory OperationReceipt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OperationReceipt(
      operationId: serializer.fromJson<String>(json['operationId']),
      payloadHash: serializer.fromJson<String>(json['payloadHash']),
      resultCode: serializer.fromJson<String>(json['resultCode']),
      resultCount: serializer.fromJson<int>(json['resultCount']),
      status: serializer.fromJson<String>(json['status']),
      createdAtEpoch: serializer.fromJson<int>(json['createdAtEpoch']),
      committedAtEpoch: serializer.fromJson<int?>(json['committedAtEpoch']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'operationId': serializer.toJson<String>(operationId),
      'payloadHash': serializer.toJson<String>(payloadHash),
      'resultCode': serializer.toJson<String>(resultCode),
      'resultCount': serializer.toJson<int>(resultCount),
      'status': serializer.toJson<String>(status),
      'createdAtEpoch': serializer.toJson<int>(createdAtEpoch),
      'committedAtEpoch': serializer.toJson<int?>(committedAtEpoch),
    };
  }

  OperationReceipt copyWith({
    String? operationId,
    String? payloadHash,
    String? resultCode,
    int? resultCount,
    String? status,
    int? createdAtEpoch,
    Value<int?> committedAtEpoch = const Value.absent(),
  }) => OperationReceipt(
    operationId: operationId ?? this.operationId,
    payloadHash: payloadHash ?? this.payloadHash,
    resultCode: resultCode ?? this.resultCode,
    resultCount: resultCount ?? this.resultCount,
    status: status ?? this.status,
    createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
    committedAtEpoch: committedAtEpoch.present
        ? committedAtEpoch.value
        : this.committedAtEpoch,
  );
  OperationReceipt copyWithCompanion(OperationReceiptsCompanion data) {
    return OperationReceipt(
      operationId: data.operationId.present
          ? data.operationId.value
          : this.operationId,
      payloadHash: data.payloadHash.present
          ? data.payloadHash.value
          : this.payloadHash,
      resultCode: data.resultCode.present
          ? data.resultCode.value
          : this.resultCode,
      resultCount: data.resultCount.present
          ? data.resultCount.value
          : this.resultCount,
      status: data.status.present ? data.status.value : this.status,
      createdAtEpoch: data.createdAtEpoch.present
          ? data.createdAtEpoch.value
          : this.createdAtEpoch,
      committedAtEpoch: data.committedAtEpoch.present
          ? data.committedAtEpoch.value
          : this.committedAtEpoch,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OperationReceipt(')
          ..write('operationId: $operationId, ')
          ..write('payloadHash: $payloadHash, ')
          ..write('resultCode: $resultCode, ')
          ..write('resultCount: $resultCount, ')
          ..write('status: $status, ')
          ..write('createdAtEpoch: $createdAtEpoch, ')
          ..write('committedAtEpoch: $committedAtEpoch')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    operationId,
    payloadHash,
    resultCode,
    resultCount,
    status,
    createdAtEpoch,
    committedAtEpoch,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OperationReceipt &&
          other.operationId == this.operationId &&
          other.payloadHash == this.payloadHash &&
          other.resultCode == this.resultCode &&
          other.resultCount == this.resultCount &&
          other.status == this.status &&
          other.createdAtEpoch == this.createdAtEpoch &&
          other.committedAtEpoch == this.committedAtEpoch);
}

class OperationReceiptsCompanion extends UpdateCompanion<OperationReceipt> {
  final Value<String> operationId;
  final Value<String> payloadHash;
  final Value<String> resultCode;
  final Value<int> resultCount;
  final Value<String> status;
  final Value<int> createdAtEpoch;
  final Value<int?> committedAtEpoch;
  final Value<int> rowid;
  const OperationReceiptsCompanion({
    this.operationId = const Value.absent(),
    this.payloadHash = const Value.absent(),
    this.resultCode = const Value.absent(),
    this.resultCount = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAtEpoch = const Value.absent(),
    this.committedAtEpoch = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OperationReceiptsCompanion.insert({
    required String operationId,
    required String payloadHash,
    required String resultCode,
    required int resultCount,
    required String status,
    required int createdAtEpoch,
    this.committedAtEpoch = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : operationId = Value(operationId),
       payloadHash = Value(payloadHash),
       resultCode = Value(resultCode),
       resultCount = Value(resultCount),
       status = Value(status),
       createdAtEpoch = Value(createdAtEpoch);
  static Insertable<OperationReceipt> custom({
    Expression<String>? operationId,
    Expression<String>? payloadHash,
    Expression<String>? resultCode,
    Expression<int>? resultCount,
    Expression<String>? status,
    Expression<int>? createdAtEpoch,
    Expression<int>? committedAtEpoch,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (operationId != null) 'operation_id': operationId,
      if (payloadHash != null) 'payload_hash': payloadHash,
      if (resultCode != null) 'result_code': resultCode,
      if (resultCount != null) 'result_count': resultCount,
      if (status != null) 'status': status,
      if (createdAtEpoch != null) 'created_at_epoch': createdAtEpoch,
      if (committedAtEpoch != null) 'committed_at_epoch': committedAtEpoch,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OperationReceiptsCompanion copyWith({
    Value<String>? operationId,
    Value<String>? payloadHash,
    Value<String>? resultCode,
    Value<int>? resultCount,
    Value<String>? status,
    Value<int>? createdAtEpoch,
    Value<int?>? committedAtEpoch,
    Value<int>? rowid,
  }) {
    return OperationReceiptsCompanion(
      operationId: operationId ?? this.operationId,
      payloadHash: payloadHash ?? this.payloadHash,
      resultCode: resultCode ?? this.resultCode,
      resultCount: resultCount ?? this.resultCount,
      status: status ?? this.status,
      createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
      committedAtEpoch: committedAtEpoch ?? this.committedAtEpoch,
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
    if (resultCount.present) {
      map['result_count'] = Variable<int>(resultCount.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAtEpoch.present) {
      map['created_at_epoch'] = Variable<int>(createdAtEpoch.value);
    }
    if (committedAtEpoch.present) {
      map['committed_at_epoch'] = Variable<int>(committedAtEpoch.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OperationReceiptsCompanion(')
          ..write('operationId: $operationId, ')
          ..write('payloadHash: $payloadHash, ')
          ..write('resultCode: $resultCode, ')
          ..write('resultCount: $resultCount, ')
          ..write('status: $status, ')
          ..write('createdAtEpoch: $createdAtEpoch, ')
          ..write('committedAtEpoch: $committedAtEpoch, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PurchasePriceEventsTable extends PurchasePriceEvents
    with TableInfo<$PurchasePriceEventsTable, PurchasePriceEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PurchasePriceEventsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES catalog_products (id)',
    ),
  );
  static const VerificationMeta _sourceOperationIdMeta = const VerificationMeta(
    'sourceOperationId',
  );
  @override
  late final GeneratedColumn<String> sourceOperationId =
      GeneratedColumn<String>(
        'source_operation_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES operation_receipts (operation_id)',
        ),
      );
  static const VerificationMeta _sourceLineIdMeta = const VerificationMeta(
    'sourceLineId',
  );
  @override
  late final GeneratedColumn<String> sourceLineId = GeneratedColumn<String>(
    'source_line_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _unitCodeMeta = const VerificationMeta(
    'unitCode',
  );
  @override
  late final GeneratedColumn<String> unitCode = GeneratedColumn<String>(
    'unit_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conversionNumeratorMeta =
      const VerificationMeta('conversionNumerator');
  @override
  late final GeneratedColumn<int> conversionNumerator = GeneratedColumn<int>(
    'conversion_numerator',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _conversionDenominatorMeta =
      const VerificationMeta('conversionDenominator');
  @override
  late final GeneratedColumn<int> conversionDenominator = GeneratedColumn<int>(
    'conversion_denominator',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _baseUnitPriceNumeratorMinorMeta =
      const VerificationMeta('baseUnitPriceNumeratorMinor');
  @override
  late final GeneratedColumn<int> baseUnitPriceNumeratorMinor =
      GeneratedColumn<int>(
        'base_unit_price_numerator_minor',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _baseUnitPriceDenominatorMeta =
      const VerificationMeta('baseUnitPriceDenominator');
  @override
  late final GeneratedColumn<int> baseUnitPriceDenominator =
      GeneratedColumn<int>(
        'base_unit_price_denominator',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(1),
      );
  static const VerificationMeta _isCommercialMeta = const VerificationMeta(
    'isCommercial',
  );
  @override
  late final GeneratedColumn<bool> isCommercial = GeneratedColumn<bool>(
    'is_commercial',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_commercial" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _actualUnitPriceMinorMeta =
      const VerificationMeta('actualUnitPriceMinor');
  @override
  late final GeneratedColumn<int> actualUnitPriceMinor = GeneratedColumn<int>(
    'actual_unit_price_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lineNetAmountMinorMeta =
      const VerificationMeta('lineNetAmountMinor');
  @override
  late final GeneratedColumn<int> lineNetAmountMinor = GeneratedColumn<int>(
    'line_net_amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _receivedQuantityMilliMeta =
      const VerificationMeta('receivedQuantityMilli');
  @override
  late final GeneratedColumn<int> receivedQuantityMilli = GeneratedColumn<int>(
    'received_quantity_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _effectiveAtEpochMeta = const VerificationMeta(
    'effectiveAtEpoch',
  );
  @override
  late final GeneratedColumn<int> effectiveAtEpoch = GeneratedColumn<int>(
    'effective_at_epoch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _postingSequenceMeta = const VerificationMeta(
    'postingSequence',
  );
  @override
  late final GeneratedColumn<int> postingSequence = GeneratedColumn<int>(
    'posting_sequence',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _postedAtEpochMeta = const VerificationMeta(
    'postedAtEpoch',
  );
  @override
  late final GeneratedColumn<int> postedAtEpoch = GeneratedColumn<int>(
    'posted_at_epoch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reversedAtEpochMeta = const VerificationMeta(
    'reversedAtEpoch',
  );
  @override
  late final GeneratedColumn<int> reversedAtEpoch = GeneratedColumn<int>(
    'reversed_at_epoch',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    productId,
    sourceOperationId,
    sourceLineId,
    unitCode,
    currencyCode,
    conversionNumerator,
    conversionDenominator,
    baseUnitPriceNumeratorMinor,
    baseUnitPriceDenominator,
    isCommercial,
    actualUnitPriceMinor,
    lineNetAmountMinor,
    receivedQuantityMilli,
    businessDate,
    effectiveAtEpoch,
    postingSequence,
    postedAtEpoch,
    reversedAtEpoch,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'purchase_price_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<PurchasePriceEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('source_operation_id')) {
      context.handle(
        _sourceOperationIdMeta,
        sourceOperationId.isAcceptableOrUnknown(
          data['source_operation_id']!,
          _sourceOperationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceOperationIdMeta);
    }
    if (data.containsKey('source_line_id')) {
      context.handle(
        _sourceLineIdMeta,
        sourceLineId.isAcceptableOrUnknown(
          data['source_line_id']!,
          _sourceLineIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceLineIdMeta);
    }
    if (data.containsKey('unit_code')) {
      context.handle(
        _unitCodeMeta,
        unitCode.isAcceptableOrUnknown(data['unit_code']!, _unitCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_unitCodeMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('conversion_numerator')) {
      context.handle(
        _conversionNumeratorMeta,
        conversionNumerator.isAcceptableOrUnknown(
          data['conversion_numerator']!,
          _conversionNumeratorMeta,
        ),
      );
    }
    if (data.containsKey('conversion_denominator')) {
      context.handle(
        _conversionDenominatorMeta,
        conversionDenominator.isAcceptableOrUnknown(
          data['conversion_denominator']!,
          _conversionDenominatorMeta,
        ),
      );
    }
    if (data.containsKey('base_unit_price_numerator_minor')) {
      context.handle(
        _baseUnitPriceNumeratorMinorMeta,
        baseUnitPriceNumeratorMinor.isAcceptableOrUnknown(
          data['base_unit_price_numerator_minor']!,
          _baseUnitPriceNumeratorMinorMeta,
        ),
      );
    }
    if (data.containsKey('base_unit_price_denominator')) {
      context.handle(
        _baseUnitPriceDenominatorMeta,
        baseUnitPriceDenominator.isAcceptableOrUnknown(
          data['base_unit_price_denominator']!,
          _baseUnitPriceDenominatorMeta,
        ),
      );
    }
    if (data.containsKey('is_commercial')) {
      context.handle(
        _isCommercialMeta,
        isCommercial.isAcceptableOrUnknown(
          data['is_commercial']!,
          _isCommercialMeta,
        ),
      );
    }
    if (data.containsKey('actual_unit_price_minor')) {
      context.handle(
        _actualUnitPriceMinorMeta,
        actualUnitPriceMinor.isAcceptableOrUnknown(
          data['actual_unit_price_minor']!,
          _actualUnitPriceMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualUnitPriceMinorMeta);
    }
    if (data.containsKey('line_net_amount_minor')) {
      context.handle(
        _lineNetAmountMinorMeta,
        lineNetAmountMinor.isAcceptableOrUnknown(
          data['line_net_amount_minor']!,
          _lineNetAmountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lineNetAmountMinorMeta);
    }
    if (data.containsKey('received_quantity_milli')) {
      context.handle(
        _receivedQuantityMilliMeta,
        receivedQuantityMilli.isAcceptableOrUnknown(
          data['received_quantity_milli']!,
          _receivedQuantityMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_receivedQuantityMilliMeta);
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
    if (data.containsKey('effective_at_epoch')) {
      context.handle(
        _effectiveAtEpochMeta,
        effectiveAtEpoch.isAcceptableOrUnknown(
          data['effective_at_epoch']!,
          _effectiveAtEpochMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveAtEpochMeta);
    }
    if (data.containsKey('posting_sequence')) {
      context.handle(
        _postingSequenceMeta,
        postingSequence.isAcceptableOrUnknown(
          data['posting_sequence']!,
          _postingSequenceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_postingSequenceMeta);
    }
    if (data.containsKey('posted_at_epoch')) {
      context.handle(
        _postedAtEpochMeta,
        postedAtEpoch.isAcceptableOrUnknown(
          data['posted_at_epoch']!,
          _postedAtEpochMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_postedAtEpochMeta);
    }
    if (data.containsKey('reversed_at_epoch')) {
      context.handle(
        _reversedAtEpochMeta,
        reversedAtEpoch.isAcceptableOrUnknown(
          data['reversed_at_epoch']!,
          _reversedAtEpochMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PurchasePriceEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PurchasePriceEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      sourceOperationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_operation_id'],
      )!,
      sourceLineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_line_id'],
      )!,
      unitCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_code'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      conversionNumerator: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}conversion_numerator'],
      )!,
      conversionDenominator: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}conversion_denominator'],
      )!,
      baseUnitPriceNumeratorMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_unit_price_numerator_minor'],
      )!,
      baseUnitPriceDenominator: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_unit_price_denominator'],
      )!,
      isCommercial: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_commercial'],
      )!,
      actualUnitPriceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actual_unit_price_minor'],
      )!,
      lineNetAmountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}line_net_amount_minor'],
      )!,
      receivedQuantityMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}received_quantity_milli'],
      )!,
      businessDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}business_date'],
      )!,
      effectiveAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}effective_at_epoch'],
      )!,
      postingSequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}posting_sequence'],
      )!,
      postedAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}posted_at_epoch'],
      )!,
      reversedAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reversed_at_epoch'],
      ),
    );
  }

  @override
  $PurchasePriceEventsTable createAlias(String alias) {
    return $PurchasePriceEventsTable(attachedDatabase, alias);
  }
}

class PurchasePriceEvent extends DataClass
    implements Insertable<PurchasePriceEvent> {
  final int id;
  final int productId;
  final String sourceOperationId;
  final String sourceLineId;
  final String unitCode;
  final String currencyCode;
  final int conversionNumerator;
  final int conversionDenominator;
  final int baseUnitPriceNumeratorMinor;
  final int baseUnitPriceDenominator;
  final bool isCommercial;
  final int actualUnitPriceMinor;
  final int lineNetAmountMinor;
  final int receivedQuantityMilli;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postingSequence;
  final int postedAtEpoch;
  final int? reversedAtEpoch;
  const PurchasePriceEvent({
    required this.id,
    required this.productId,
    required this.sourceOperationId,
    required this.sourceLineId,
    required this.unitCode,
    required this.currencyCode,
    required this.conversionNumerator,
    required this.conversionDenominator,
    required this.baseUnitPriceNumeratorMinor,
    required this.baseUnitPriceDenominator,
    required this.isCommercial,
    required this.actualUnitPriceMinor,
    required this.lineNetAmountMinor,
    required this.receivedQuantityMilli,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postingSequence,
    required this.postedAtEpoch,
    this.reversedAtEpoch,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['product_id'] = Variable<int>(productId);
    map['source_operation_id'] = Variable<String>(sourceOperationId);
    map['source_line_id'] = Variable<String>(sourceLineId);
    map['unit_code'] = Variable<String>(unitCode);
    map['currency_code'] = Variable<String>(currencyCode);
    map['conversion_numerator'] = Variable<int>(conversionNumerator);
    map['conversion_denominator'] = Variable<int>(conversionDenominator);
    map['base_unit_price_numerator_minor'] = Variable<int>(
      baseUnitPriceNumeratorMinor,
    );
    map['base_unit_price_denominator'] = Variable<int>(
      baseUnitPriceDenominator,
    );
    map['is_commercial'] = Variable<bool>(isCommercial);
    map['actual_unit_price_minor'] = Variable<int>(actualUnitPriceMinor);
    map['line_net_amount_minor'] = Variable<int>(lineNetAmountMinor);
    map['received_quantity_milli'] = Variable<int>(receivedQuantityMilli);
    map['business_date'] = Variable<int>(businessDate);
    map['effective_at_epoch'] = Variable<int>(effectiveAtEpoch);
    map['posting_sequence'] = Variable<int>(postingSequence);
    map['posted_at_epoch'] = Variable<int>(postedAtEpoch);
    if (!nullToAbsent || reversedAtEpoch != null) {
      map['reversed_at_epoch'] = Variable<int>(reversedAtEpoch);
    }
    return map;
  }

  PurchasePriceEventsCompanion toCompanion(bool nullToAbsent) {
    return PurchasePriceEventsCompanion(
      id: Value(id),
      productId: Value(productId),
      sourceOperationId: Value(sourceOperationId),
      sourceLineId: Value(sourceLineId),
      unitCode: Value(unitCode),
      currencyCode: Value(currencyCode),
      conversionNumerator: Value(conversionNumerator),
      conversionDenominator: Value(conversionDenominator),
      baseUnitPriceNumeratorMinor: Value(baseUnitPriceNumeratorMinor),
      baseUnitPriceDenominator: Value(baseUnitPriceDenominator),
      isCommercial: Value(isCommercial),
      actualUnitPriceMinor: Value(actualUnitPriceMinor),
      lineNetAmountMinor: Value(lineNetAmountMinor),
      receivedQuantityMilli: Value(receivedQuantityMilli),
      businessDate: Value(businessDate),
      effectiveAtEpoch: Value(effectiveAtEpoch),
      postingSequence: Value(postingSequence),
      postedAtEpoch: Value(postedAtEpoch),
      reversedAtEpoch: reversedAtEpoch == null && nullToAbsent
          ? const Value.absent()
          : Value(reversedAtEpoch),
    );
  }

  factory PurchasePriceEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PurchasePriceEvent(
      id: serializer.fromJson<int>(json['id']),
      productId: serializer.fromJson<int>(json['productId']),
      sourceOperationId: serializer.fromJson<String>(json['sourceOperationId']),
      sourceLineId: serializer.fromJson<String>(json['sourceLineId']),
      unitCode: serializer.fromJson<String>(json['unitCode']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      conversionNumerator: serializer.fromJson<int>(
        json['conversionNumerator'],
      ),
      conversionDenominator: serializer.fromJson<int>(
        json['conversionDenominator'],
      ),
      baseUnitPriceNumeratorMinor: serializer.fromJson<int>(
        json['baseUnitPriceNumeratorMinor'],
      ),
      baseUnitPriceDenominator: serializer.fromJson<int>(
        json['baseUnitPriceDenominator'],
      ),
      isCommercial: serializer.fromJson<bool>(json['isCommercial']),
      actualUnitPriceMinor: serializer.fromJson<int>(
        json['actualUnitPriceMinor'],
      ),
      lineNetAmountMinor: serializer.fromJson<int>(json['lineNetAmountMinor']),
      receivedQuantityMilli: serializer.fromJson<int>(
        json['receivedQuantityMilli'],
      ),
      businessDate: serializer.fromJson<int>(json['businessDate']),
      effectiveAtEpoch: serializer.fromJson<int>(json['effectiveAtEpoch']),
      postingSequence: serializer.fromJson<int>(json['postingSequence']),
      postedAtEpoch: serializer.fromJson<int>(json['postedAtEpoch']),
      reversedAtEpoch: serializer.fromJson<int?>(json['reversedAtEpoch']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'productId': serializer.toJson<int>(productId),
      'sourceOperationId': serializer.toJson<String>(sourceOperationId),
      'sourceLineId': serializer.toJson<String>(sourceLineId),
      'unitCode': serializer.toJson<String>(unitCode),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'conversionNumerator': serializer.toJson<int>(conversionNumerator),
      'conversionDenominator': serializer.toJson<int>(conversionDenominator),
      'baseUnitPriceNumeratorMinor': serializer.toJson<int>(
        baseUnitPriceNumeratorMinor,
      ),
      'baseUnitPriceDenominator': serializer.toJson<int>(
        baseUnitPriceDenominator,
      ),
      'isCommercial': serializer.toJson<bool>(isCommercial),
      'actualUnitPriceMinor': serializer.toJson<int>(actualUnitPriceMinor),
      'lineNetAmountMinor': serializer.toJson<int>(lineNetAmountMinor),
      'receivedQuantityMilli': serializer.toJson<int>(receivedQuantityMilli),
      'businessDate': serializer.toJson<int>(businessDate),
      'effectiveAtEpoch': serializer.toJson<int>(effectiveAtEpoch),
      'postingSequence': serializer.toJson<int>(postingSequence),
      'postedAtEpoch': serializer.toJson<int>(postedAtEpoch),
      'reversedAtEpoch': serializer.toJson<int?>(reversedAtEpoch),
    };
  }

  PurchasePriceEvent copyWith({
    int? id,
    int? productId,
    String? sourceOperationId,
    String? sourceLineId,
    String? unitCode,
    String? currencyCode,
    int? conversionNumerator,
    int? conversionDenominator,
    int? baseUnitPriceNumeratorMinor,
    int? baseUnitPriceDenominator,
    bool? isCommercial,
    int? actualUnitPriceMinor,
    int? lineNetAmountMinor,
    int? receivedQuantityMilli,
    int? businessDate,
    int? effectiveAtEpoch,
    int? postingSequence,
    int? postedAtEpoch,
    Value<int?> reversedAtEpoch = const Value.absent(),
  }) => PurchasePriceEvent(
    id: id ?? this.id,
    productId: productId ?? this.productId,
    sourceOperationId: sourceOperationId ?? this.sourceOperationId,
    sourceLineId: sourceLineId ?? this.sourceLineId,
    unitCode: unitCode ?? this.unitCode,
    currencyCode: currencyCode ?? this.currencyCode,
    conversionNumerator: conversionNumerator ?? this.conversionNumerator,
    conversionDenominator: conversionDenominator ?? this.conversionDenominator,
    baseUnitPriceNumeratorMinor:
        baseUnitPriceNumeratorMinor ?? this.baseUnitPriceNumeratorMinor,
    baseUnitPriceDenominator:
        baseUnitPriceDenominator ?? this.baseUnitPriceDenominator,
    isCommercial: isCommercial ?? this.isCommercial,
    actualUnitPriceMinor: actualUnitPriceMinor ?? this.actualUnitPriceMinor,
    lineNetAmountMinor: lineNetAmountMinor ?? this.lineNetAmountMinor,
    receivedQuantityMilli: receivedQuantityMilli ?? this.receivedQuantityMilli,
    businessDate: businessDate ?? this.businessDate,
    effectiveAtEpoch: effectiveAtEpoch ?? this.effectiveAtEpoch,
    postingSequence: postingSequence ?? this.postingSequence,
    postedAtEpoch: postedAtEpoch ?? this.postedAtEpoch,
    reversedAtEpoch: reversedAtEpoch.present
        ? reversedAtEpoch.value
        : this.reversedAtEpoch,
  );
  PurchasePriceEvent copyWithCompanion(PurchasePriceEventsCompanion data) {
    return PurchasePriceEvent(
      id: data.id.present ? data.id.value : this.id,
      productId: data.productId.present ? data.productId.value : this.productId,
      sourceOperationId: data.sourceOperationId.present
          ? data.sourceOperationId.value
          : this.sourceOperationId,
      sourceLineId: data.sourceLineId.present
          ? data.sourceLineId.value
          : this.sourceLineId,
      unitCode: data.unitCode.present ? data.unitCode.value : this.unitCode,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      conversionNumerator: data.conversionNumerator.present
          ? data.conversionNumerator.value
          : this.conversionNumerator,
      conversionDenominator: data.conversionDenominator.present
          ? data.conversionDenominator.value
          : this.conversionDenominator,
      baseUnitPriceNumeratorMinor: data.baseUnitPriceNumeratorMinor.present
          ? data.baseUnitPriceNumeratorMinor.value
          : this.baseUnitPriceNumeratorMinor,
      baseUnitPriceDenominator: data.baseUnitPriceDenominator.present
          ? data.baseUnitPriceDenominator.value
          : this.baseUnitPriceDenominator,
      isCommercial: data.isCommercial.present
          ? data.isCommercial.value
          : this.isCommercial,
      actualUnitPriceMinor: data.actualUnitPriceMinor.present
          ? data.actualUnitPriceMinor.value
          : this.actualUnitPriceMinor,
      lineNetAmountMinor: data.lineNetAmountMinor.present
          ? data.lineNetAmountMinor.value
          : this.lineNetAmountMinor,
      receivedQuantityMilli: data.receivedQuantityMilli.present
          ? data.receivedQuantityMilli.value
          : this.receivedQuantityMilli,
      businessDate: data.businessDate.present
          ? data.businessDate.value
          : this.businessDate,
      effectiveAtEpoch: data.effectiveAtEpoch.present
          ? data.effectiveAtEpoch.value
          : this.effectiveAtEpoch,
      postingSequence: data.postingSequence.present
          ? data.postingSequence.value
          : this.postingSequence,
      postedAtEpoch: data.postedAtEpoch.present
          ? data.postedAtEpoch.value
          : this.postedAtEpoch,
      reversedAtEpoch: data.reversedAtEpoch.present
          ? data.reversedAtEpoch.value
          : this.reversedAtEpoch,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PurchasePriceEvent(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('sourceOperationId: $sourceOperationId, ')
          ..write('sourceLineId: $sourceLineId, ')
          ..write('unitCode: $unitCode, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('conversionNumerator: $conversionNumerator, ')
          ..write('conversionDenominator: $conversionDenominator, ')
          ..write('baseUnitPriceNumeratorMinor: $baseUnitPriceNumeratorMinor, ')
          ..write('baseUnitPriceDenominator: $baseUnitPriceDenominator, ')
          ..write('isCommercial: $isCommercial, ')
          ..write('actualUnitPriceMinor: $actualUnitPriceMinor, ')
          ..write('lineNetAmountMinor: $lineNetAmountMinor, ')
          ..write('receivedQuantityMilli: $receivedQuantityMilli, ')
          ..write('businessDate: $businessDate, ')
          ..write('effectiveAtEpoch: $effectiveAtEpoch, ')
          ..write('postingSequence: $postingSequence, ')
          ..write('postedAtEpoch: $postedAtEpoch, ')
          ..write('reversedAtEpoch: $reversedAtEpoch')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    productId,
    sourceOperationId,
    sourceLineId,
    unitCode,
    currencyCode,
    conversionNumerator,
    conversionDenominator,
    baseUnitPriceNumeratorMinor,
    baseUnitPriceDenominator,
    isCommercial,
    actualUnitPriceMinor,
    lineNetAmountMinor,
    receivedQuantityMilli,
    businessDate,
    effectiveAtEpoch,
    postingSequence,
    postedAtEpoch,
    reversedAtEpoch,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PurchasePriceEvent &&
          other.id == this.id &&
          other.productId == this.productId &&
          other.sourceOperationId == this.sourceOperationId &&
          other.sourceLineId == this.sourceLineId &&
          other.unitCode == this.unitCode &&
          other.currencyCode == this.currencyCode &&
          other.conversionNumerator == this.conversionNumerator &&
          other.conversionDenominator == this.conversionDenominator &&
          other.baseUnitPriceNumeratorMinor ==
              this.baseUnitPriceNumeratorMinor &&
          other.baseUnitPriceDenominator == this.baseUnitPriceDenominator &&
          other.isCommercial == this.isCommercial &&
          other.actualUnitPriceMinor == this.actualUnitPriceMinor &&
          other.lineNetAmountMinor == this.lineNetAmountMinor &&
          other.receivedQuantityMilli == this.receivedQuantityMilli &&
          other.businessDate == this.businessDate &&
          other.effectiveAtEpoch == this.effectiveAtEpoch &&
          other.postingSequence == this.postingSequence &&
          other.postedAtEpoch == this.postedAtEpoch &&
          other.reversedAtEpoch == this.reversedAtEpoch);
}

class PurchasePriceEventsCompanion extends UpdateCompanion<PurchasePriceEvent> {
  final Value<int> id;
  final Value<int> productId;
  final Value<String> sourceOperationId;
  final Value<String> sourceLineId;
  final Value<String> unitCode;
  final Value<String> currencyCode;
  final Value<int> conversionNumerator;
  final Value<int> conversionDenominator;
  final Value<int> baseUnitPriceNumeratorMinor;
  final Value<int> baseUnitPriceDenominator;
  final Value<bool> isCommercial;
  final Value<int> actualUnitPriceMinor;
  final Value<int> lineNetAmountMinor;
  final Value<int> receivedQuantityMilli;
  final Value<int> businessDate;
  final Value<int> effectiveAtEpoch;
  final Value<int> postingSequence;
  final Value<int> postedAtEpoch;
  final Value<int?> reversedAtEpoch;
  const PurchasePriceEventsCompanion({
    this.id = const Value.absent(),
    this.productId = const Value.absent(),
    this.sourceOperationId = const Value.absent(),
    this.sourceLineId = const Value.absent(),
    this.unitCode = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.conversionNumerator = const Value.absent(),
    this.conversionDenominator = const Value.absent(),
    this.baseUnitPriceNumeratorMinor = const Value.absent(),
    this.baseUnitPriceDenominator = const Value.absent(),
    this.isCommercial = const Value.absent(),
    this.actualUnitPriceMinor = const Value.absent(),
    this.lineNetAmountMinor = const Value.absent(),
    this.receivedQuantityMilli = const Value.absent(),
    this.businessDate = const Value.absent(),
    this.effectiveAtEpoch = const Value.absent(),
    this.postingSequence = const Value.absent(),
    this.postedAtEpoch = const Value.absent(),
    this.reversedAtEpoch = const Value.absent(),
  });
  PurchasePriceEventsCompanion.insert({
    this.id = const Value.absent(),
    required int productId,
    required String sourceOperationId,
    required String sourceLineId,
    required String unitCode,
    required String currencyCode,
    this.conversionNumerator = const Value.absent(),
    this.conversionDenominator = const Value.absent(),
    this.baseUnitPriceNumeratorMinor = const Value.absent(),
    this.baseUnitPriceDenominator = const Value.absent(),
    this.isCommercial = const Value.absent(),
    required int actualUnitPriceMinor,
    required int lineNetAmountMinor,
    required int receivedQuantityMilli,
    required int businessDate,
    required int effectiveAtEpoch,
    required int postingSequence,
    required int postedAtEpoch,
    this.reversedAtEpoch = const Value.absent(),
  }) : productId = Value(productId),
       sourceOperationId = Value(sourceOperationId),
       sourceLineId = Value(sourceLineId),
       unitCode = Value(unitCode),
       currencyCode = Value(currencyCode),
       actualUnitPriceMinor = Value(actualUnitPriceMinor),
       lineNetAmountMinor = Value(lineNetAmountMinor),
       receivedQuantityMilli = Value(receivedQuantityMilli),
       businessDate = Value(businessDate),
       effectiveAtEpoch = Value(effectiveAtEpoch),
       postingSequence = Value(postingSequence),
       postedAtEpoch = Value(postedAtEpoch);
  static Insertable<PurchasePriceEvent> custom({
    Expression<int>? id,
    Expression<int>? productId,
    Expression<String>? sourceOperationId,
    Expression<String>? sourceLineId,
    Expression<String>? unitCode,
    Expression<String>? currencyCode,
    Expression<int>? conversionNumerator,
    Expression<int>? conversionDenominator,
    Expression<int>? baseUnitPriceNumeratorMinor,
    Expression<int>? baseUnitPriceDenominator,
    Expression<bool>? isCommercial,
    Expression<int>? actualUnitPriceMinor,
    Expression<int>? lineNetAmountMinor,
    Expression<int>? receivedQuantityMilli,
    Expression<int>? businessDate,
    Expression<int>? effectiveAtEpoch,
    Expression<int>? postingSequence,
    Expression<int>? postedAtEpoch,
    Expression<int>? reversedAtEpoch,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (productId != null) 'product_id': productId,
      if (sourceOperationId != null) 'source_operation_id': sourceOperationId,
      if (sourceLineId != null) 'source_line_id': sourceLineId,
      if (unitCode != null) 'unit_code': unitCode,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (conversionNumerator != null)
        'conversion_numerator': conversionNumerator,
      if (conversionDenominator != null)
        'conversion_denominator': conversionDenominator,
      if (baseUnitPriceNumeratorMinor != null)
        'base_unit_price_numerator_minor': baseUnitPriceNumeratorMinor,
      if (baseUnitPriceDenominator != null)
        'base_unit_price_denominator': baseUnitPriceDenominator,
      if (isCommercial != null) 'is_commercial': isCommercial,
      if (actualUnitPriceMinor != null)
        'actual_unit_price_minor': actualUnitPriceMinor,
      if (lineNetAmountMinor != null)
        'line_net_amount_minor': lineNetAmountMinor,
      if (receivedQuantityMilli != null)
        'received_quantity_milli': receivedQuantityMilli,
      if (businessDate != null) 'business_date': businessDate,
      if (effectiveAtEpoch != null) 'effective_at_epoch': effectiveAtEpoch,
      if (postingSequence != null) 'posting_sequence': postingSequence,
      if (postedAtEpoch != null) 'posted_at_epoch': postedAtEpoch,
      if (reversedAtEpoch != null) 'reversed_at_epoch': reversedAtEpoch,
    });
  }

  PurchasePriceEventsCompanion copyWith({
    Value<int>? id,
    Value<int>? productId,
    Value<String>? sourceOperationId,
    Value<String>? sourceLineId,
    Value<String>? unitCode,
    Value<String>? currencyCode,
    Value<int>? conversionNumerator,
    Value<int>? conversionDenominator,
    Value<int>? baseUnitPriceNumeratorMinor,
    Value<int>? baseUnitPriceDenominator,
    Value<bool>? isCommercial,
    Value<int>? actualUnitPriceMinor,
    Value<int>? lineNetAmountMinor,
    Value<int>? receivedQuantityMilli,
    Value<int>? businessDate,
    Value<int>? effectiveAtEpoch,
    Value<int>? postingSequence,
    Value<int>? postedAtEpoch,
    Value<int?>? reversedAtEpoch,
  }) {
    return PurchasePriceEventsCompanion(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      sourceOperationId: sourceOperationId ?? this.sourceOperationId,
      sourceLineId: sourceLineId ?? this.sourceLineId,
      unitCode: unitCode ?? this.unitCode,
      currencyCode: currencyCode ?? this.currencyCode,
      conversionNumerator: conversionNumerator ?? this.conversionNumerator,
      conversionDenominator:
          conversionDenominator ?? this.conversionDenominator,
      baseUnitPriceNumeratorMinor:
          baseUnitPriceNumeratorMinor ?? this.baseUnitPriceNumeratorMinor,
      baseUnitPriceDenominator:
          baseUnitPriceDenominator ?? this.baseUnitPriceDenominator,
      isCommercial: isCommercial ?? this.isCommercial,
      actualUnitPriceMinor: actualUnitPriceMinor ?? this.actualUnitPriceMinor,
      lineNetAmountMinor: lineNetAmountMinor ?? this.lineNetAmountMinor,
      receivedQuantityMilli:
          receivedQuantityMilli ?? this.receivedQuantityMilli,
      businessDate: businessDate ?? this.businessDate,
      effectiveAtEpoch: effectiveAtEpoch ?? this.effectiveAtEpoch,
      postingSequence: postingSequence ?? this.postingSequence,
      postedAtEpoch: postedAtEpoch ?? this.postedAtEpoch,
      reversedAtEpoch: reversedAtEpoch ?? this.reversedAtEpoch,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (sourceOperationId.present) {
      map['source_operation_id'] = Variable<String>(sourceOperationId.value);
    }
    if (sourceLineId.present) {
      map['source_line_id'] = Variable<String>(sourceLineId.value);
    }
    if (unitCode.present) {
      map['unit_code'] = Variable<String>(unitCode.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (conversionNumerator.present) {
      map['conversion_numerator'] = Variable<int>(conversionNumerator.value);
    }
    if (conversionDenominator.present) {
      map['conversion_denominator'] = Variable<int>(
        conversionDenominator.value,
      );
    }
    if (baseUnitPriceNumeratorMinor.present) {
      map['base_unit_price_numerator_minor'] = Variable<int>(
        baseUnitPriceNumeratorMinor.value,
      );
    }
    if (baseUnitPriceDenominator.present) {
      map['base_unit_price_denominator'] = Variable<int>(
        baseUnitPriceDenominator.value,
      );
    }
    if (isCommercial.present) {
      map['is_commercial'] = Variable<bool>(isCommercial.value);
    }
    if (actualUnitPriceMinor.present) {
      map['actual_unit_price_minor'] = Variable<int>(
        actualUnitPriceMinor.value,
      );
    }
    if (lineNetAmountMinor.present) {
      map['line_net_amount_minor'] = Variable<int>(lineNetAmountMinor.value);
    }
    if (receivedQuantityMilli.present) {
      map['received_quantity_milli'] = Variable<int>(
        receivedQuantityMilli.value,
      );
    }
    if (businessDate.present) {
      map['business_date'] = Variable<int>(businessDate.value);
    }
    if (effectiveAtEpoch.present) {
      map['effective_at_epoch'] = Variable<int>(effectiveAtEpoch.value);
    }
    if (postingSequence.present) {
      map['posting_sequence'] = Variable<int>(postingSequence.value);
    }
    if (postedAtEpoch.present) {
      map['posted_at_epoch'] = Variable<int>(postedAtEpoch.value);
    }
    if (reversedAtEpoch.present) {
      map['reversed_at_epoch'] = Variable<int>(reversedAtEpoch.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PurchasePriceEventsCompanion(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('sourceOperationId: $sourceOperationId, ')
          ..write('sourceLineId: $sourceLineId, ')
          ..write('unitCode: $unitCode, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('conversionNumerator: $conversionNumerator, ')
          ..write('conversionDenominator: $conversionDenominator, ')
          ..write('baseUnitPriceNumeratorMinor: $baseUnitPriceNumeratorMinor, ')
          ..write('baseUnitPriceDenominator: $baseUnitPriceDenominator, ')
          ..write('isCommercial: $isCommercial, ')
          ..write('actualUnitPriceMinor: $actualUnitPriceMinor, ')
          ..write('lineNetAmountMinor: $lineNetAmountMinor, ')
          ..write('receivedQuantityMilli: $receivedQuantityMilli, ')
          ..write('businessDate: $businessDate, ')
          ..write('effectiveAtEpoch: $effectiveAtEpoch, ')
          ..write('postingSequence: $postingSequence, ')
          ..write('postedAtEpoch: $postedAtEpoch, ')
          ..write('reversedAtEpoch: $reversedAtEpoch')
          ..write(')'))
        .toString();
  }
}

class $PurchasePriceReversalsTable extends PurchasePriceReversals
    with TableInfo<$PurchasePriceReversalsTable, PurchasePriceReversal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PurchasePriceReversalsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sourceEventIdMeta = const VerificationMeta(
    'sourceEventId',
  );
  @override
  late final GeneratedColumn<int> sourceEventId = GeneratedColumn<int>(
    'source_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES purchase_price_events (id)',
    ),
  );
  static const VerificationMeta _reversedAtEpochMeta = const VerificationMeta(
    'reversedAtEpoch',
  );
  @override
  late final GeneratedColumn<int> reversedAtEpoch = GeneratedColumn<int>(
    'reversed_at_epoch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sourceEventId,
    reversedAtEpoch,
    reason,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'purchase_price_reversals';
  @override
  VerificationContext validateIntegrity(
    Insertable<PurchasePriceReversal> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('source_event_id')) {
      context.handle(
        _sourceEventIdMeta,
        sourceEventId.isAcceptableOrUnknown(
          data['source_event_id']!,
          _sourceEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceEventIdMeta);
    }
    if (data.containsKey('reversed_at_epoch')) {
      context.handle(
        _reversedAtEpochMeta,
        reversedAtEpoch.isAcceptableOrUnknown(
          data['reversed_at_epoch']!,
          _reversedAtEpochMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reversedAtEpochMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PurchasePriceReversal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PurchasePriceReversal(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sourceEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_event_id'],
      )!,
      reversedAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reversed_at_epoch'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
    );
  }

  @override
  $PurchasePriceReversalsTable createAlias(String alias) {
    return $PurchasePriceReversalsTable(attachedDatabase, alias);
  }
}

class PurchasePriceReversal extends DataClass
    implements Insertable<PurchasePriceReversal> {
  final int id;
  final int sourceEventId;
  final int reversedAtEpoch;
  final String reason;
  const PurchasePriceReversal({
    required this.id,
    required this.sourceEventId,
    required this.reversedAtEpoch,
    required this.reason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['source_event_id'] = Variable<int>(sourceEventId);
    map['reversed_at_epoch'] = Variable<int>(reversedAtEpoch);
    map['reason'] = Variable<String>(reason);
    return map;
  }

  PurchasePriceReversalsCompanion toCompanion(bool nullToAbsent) {
    return PurchasePriceReversalsCompanion(
      id: Value(id),
      sourceEventId: Value(sourceEventId),
      reversedAtEpoch: Value(reversedAtEpoch),
      reason: Value(reason),
    );
  }

  factory PurchasePriceReversal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PurchasePriceReversal(
      id: serializer.fromJson<int>(json['id']),
      sourceEventId: serializer.fromJson<int>(json['sourceEventId']),
      reversedAtEpoch: serializer.fromJson<int>(json['reversedAtEpoch']),
      reason: serializer.fromJson<String>(json['reason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sourceEventId': serializer.toJson<int>(sourceEventId),
      'reversedAtEpoch': serializer.toJson<int>(reversedAtEpoch),
      'reason': serializer.toJson<String>(reason),
    };
  }

  PurchasePriceReversal copyWith({
    int? id,
    int? sourceEventId,
    int? reversedAtEpoch,
    String? reason,
  }) => PurchasePriceReversal(
    id: id ?? this.id,
    sourceEventId: sourceEventId ?? this.sourceEventId,
    reversedAtEpoch: reversedAtEpoch ?? this.reversedAtEpoch,
    reason: reason ?? this.reason,
  );
  PurchasePriceReversal copyWithCompanion(
    PurchasePriceReversalsCompanion data,
  ) {
    return PurchasePriceReversal(
      id: data.id.present ? data.id.value : this.id,
      sourceEventId: data.sourceEventId.present
          ? data.sourceEventId.value
          : this.sourceEventId,
      reversedAtEpoch: data.reversedAtEpoch.present
          ? data.reversedAtEpoch.value
          : this.reversedAtEpoch,
      reason: data.reason.present ? data.reason.value : this.reason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PurchasePriceReversal(')
          ..write('id: $id, ')
          ..write('sourceEventId: $sourceEventId, ')
          ..write('reversedAtEpoch: $reversedAtEpoch, ')
          ..write('reason: $reason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, sourceEventId, reversedAtEpoch, reason);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PurchasePriceReversal &&
          other.id == this.id &&
          other.sourceEventId == this.sourceEventId &&
          other.reversedAtEpoch == this.reversedAtEpoch &&
          other.reason == this.reason);
}

class PurchasePriceReversalsCompanion
    extends UpdateCompanion<PurchasePriceReversal> {
  final Value<int> id;
  final Value<int> sourceEventId;
  final Value<int> reversedAtEpoch;
  final Value<String> reason;
  const PurchasePriceReversalsCompanion({
    this.id = const Value.absent(),
    this.sourceEventId = const Value.absent(),
    this.reversedAtEpoch = const Value.absent(),
    this.reason = const Value.absent(),
  });
  PurchasePriceReversalsCompanion.insert({
    this.id = const Value.absent(),
    required int sourceEventId,
    required int reversedAtEpoch,
    this.reason = const Value.absent(),
  }) : sourceEventId = Value(sourceEventId),
       reversedAtEpoch = Value(reversedAtEpoch);
  static Insertable<PurchasePriceReversal> custom({
    Expression<int>? id,
    Expression<int>? sourceEventId,
    Expression<int>? reversedAtEpoch,
    Expression<String>? reason,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sourceEventId != null) 'source_event_id': sourceEventId,
      if (reversedAtEpoch != null) 'reversed_at_epoch': reversedAtEpoch,
      if (reason != null) 'reason': reason,
    });
  }

  PurchasePriceReversalsCompanion copyWith({
    Value<int>? id,
    Value<int>? sourceEventId,
    Value<int>? reversedAtEpoch,
    Value<String>? reason,
  }) {
    return PurchasePriceReversalsCompanion(
      id: id ?? this.id,
      sourceEventId: sourceEventId ?? this.sourceEventId,
      reversedAtEpoch: reversedAtEpoch ?? this.reversedAtEpoch,
      reason: reason ?? this.reason,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sourceEventId.present) {
      map['source_event_id'] = Variable<int>(sourceEventId.value);
    }
    if (reversedAtEpoch.present) {
      map['reversed_at_epoch'] = Variable<int>(reversedAtEpoch.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PurchasePriceReversalsCompanion(')
          ..write('id: $id, ')
          ..write('sourceEventId: $sourceEventId, ')
          ..write('reversedAtEpoch: $reversedAtEpoch, ')
          ..write('reason: $reason')
          ..write(')'))
        .toString();
  }
}

class $LatestProductPurchasePricesTable extends LatestProductPurchasePrices
    with
        TableInfo<
          $LatestProductPurchasePricesTable,
          LatestProductPurchasePrice
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LatestProductPurchasePricesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES catalog_products (id)',
    ),
  );
  static const VerificationMeta _sourceEventIdMeta = const VerificationMeta(
    'sourceEventId',
  );
  @override
  late final GeneratedColumn<int> sourceEventId = GeneratedColumn<int>(
    'source_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES purchase_price_events (id)',
    ),
  );
  static const VerificationMeta _sourceLineIdMeta = const VerificationMeta(
    'sourceLineId',
  );
  @override
  late final GeneratedColumn<String> sourceLineId = GeneratedColumn<String>(
    'source_line_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitCodeMeta = const VerificationMeta(
    'unitCode',
  );
  @override
  late final GeneratedColumn<String> unitCode = GeneratedColumn<String>(
    'unit_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conversionNumeratorMeta =
      const VerificationMeta('conversionNumerator');
  @override
  late final GeneratedColumn<int> conversionNumerator = GeneratedColumn<int>(
    'conversion_numerator',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _conversionDenominatorMeta =
      const VerificationMeta('conversionDenominator');
  @override
  late final GeneratedColumn<int> conversionDenominator = GeneratedColumn<int>(
    'conversion_denominator',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _baseUnitPriceNumeratorMinorMeta =
      const VerificationMeta('baseUnitPriceNumeratorMinor');
  @override
  late final GeneratedColumn<int> baseUnitPriceNumeratorMinor =
      GeneratedColumn<int>(
        'base_unit_price_numerator_minor',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _baseUnitPriceDenominatorMeta =
      const VerificationMeta('baseUnitPriceDenominator');
  @override
  late final GeneratedColumn<int> baseUnitPriceDenominator =
      GeneratedColumn<int>(
        'base_unit_price_denominator',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(1),
      );
  static const VerificationMeta _isCommercialMeta = const VerificationMeta(
    'isCommercial',
  );
  @override
  late final GeneratedColumn<bool> isCommercial = GeneratedColumn<bool>(
    'is_commercial',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_commercial" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _actualUnitPriceMinorMeta =
      const VerificationMeta('actualUnitPriceMinor');
  @override
  late final GeneratedColumn<int> actualUnitPriceMinor = GeneratedColumn<int>(
    'actual_unit_price_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lineNetAmountMinorMeta =
      const VerificationMeta('lineNetAmountMinor');
  @override
  late final GeneratedColumn<int> lineNetAmountMinor = GeneratedColumn<int>(
    'line_net_amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _receivedQuantityMilliMeta =
      const VerificationMeta('receivedQuantityMilli');
  @override
  late final GeneratedColumn<int> receivedQuantityMilli = GeneratedColumn<int>(
    'received_quantity_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _effectiveAtEpochMeta = const VerificationMeta(
    'effectiveAtEpoch',
  );
  @override
  late final GeneratedColumn<int> effectiveAtEpoch = GeneratedColumn<int>(
    'effective_at_epoch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _postingSequenceMeta = const VerificationMeta(
    'postingSequence',
  );
  @override
  late final GeneratedColumn<int> postingSequence = GeneratedColumn<int>(
    'posting_sequence',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    productId,
    sourceEventId,
    sourceLineId,
    unitCode,
    currencyCode,
    conversionNumerator,
    conversionDenominator,
    baseUnitPriceNumeratorMinor,
    baseUnitPriceDenominator,
    isCommercial,
    actualUnitPriceMinor,
    lineNetAmountMinor,
    receivedQuantityMilli,
    businessDate,
    effectiveAtEpoch,
    postingSequence,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'latest_product_purchase_prices';
  @override
  VerificationContext validateIntegrity(
    Insertable<LatestProductPurchasePrice> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    }
    if (data.containsKey('source_event_id')) {
      context.handle(
        _sourceEventIdMeta,
        sourceEventId.isAcceptableOrUnknown(
          data['source_event_id']!,
          _sourceEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceEventIdMeta);
    }
    if (data.containsKey('source_line_id')) {
      context.handle(
        _sourceLineIdMeta,
        sourceLineId.isAcceptableOrUnknown(
          data['source_line_id']!,
          _sourceLineIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceLineIdMeta);
    }
    if (data.containsKey('unit_code')) {
      context.handle(
        _unitCodeMeta,
        unitCode.isAcceptableOrUnknown(data['unit_code']!, _unitCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_unitCodeMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('conversion_numerator')) {
      context.handle(
        _conversionNumeratorMeta,
        conversionNumerator.isAcceptableOrUnknown(
          data['conversion_numerator']!,
          _conversionNumeratorMeta,
        ),
      );
    }
    if (data.containsKey('conversion_denominator')) {
      context.handle(
        _conversionDenominatorMeta,
        conversionDenominator.isAcceptableOrUnknown(
          data['conversion_denominator']!,
          _conversionDenominatorMeta,
        ),
      );
    }
    if (data.containsKey('base_unit_price_numerator_minor')) {
      context.handle(
        _baseUnitPriceNumeratorMinorMeta,
        baseUnitPriceNumeratorMinor.isAcceptableOrUnknown(
          data['base_unit_price_numerator_minor']!,
          _baseUnitPriceNumeratorMinorMeta,
        ),
      );
    }
    if (data.containsKey('base_unit_price_denominator')) {
      context.handle(
        _baseUnitPriceDenominatorMeta,
        baseUnitPriceDenominator.isAcceptableOrUnknown(
          data['base_unit_price_denominator']!,
          _baseUnitPriceDenominatorMeta,
        ),
      );
    }
    if (data.containsKey('is_commercial')) {
      context.handle(
        _isCommercialMeta,
        isCommercial.isAcceptableOrUnknown(
          data['is_commercial']!,
          _isCommercialMeta,
        ),
      );
    }
    if (data.containsKey('actual_unit_price_minor')) {
      context.handle(
        _actualUnitPriceMinorMeta,
        actualUnitPriceMinor.isAcceptableOrUnknown(
          data['actual_unit_price_minor']!,
          _actualUnitPriceMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualUnitPriceMinorMeta);
    }
    if (data.containsKey('line_net_amount_minor')) {
      context.handle(
        _lineNetAmountMinorMeta,
        lineNetAmountMinor.isAcceptableOrUnknown(
          data['line_net_amount_minor']!,
          _lineNetAmountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lineNetAmountMinorMeta);
    }
    if (data.containsKey('received_quantity_milli')) {
      context.handle(
        _receivedQuantityMilliMeta,
        receivedQuantityMilli.isAcceptableOrUnknown(
          data['received_quantity_milli']!,
          _receivedQuantityMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_receivedQuantityMilliMeta);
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
    if (data.containsKey('effective_at_epoch')) {
      context.handle(
        _effectiveAtEpochMeta,
        effectiveAtEpoch.isAcceptableOrUnknown(
          data['effective_at_epoch']!,
          _effectiveAtEpochMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveAtEpochMeta);
    }
    if (data.containsKey('posting_sequence')) {
      context.handle(
        _postingSequenceMeta,
        postingSequence.isAcceptableOrUnknown(
          data['posting_sequence']!,
          _postingSequenceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_postingSequenceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {productId};
  @override
  LatestProductPurchasePrice map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LatestProductPurchasePrice(
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      sourceEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_event_id'],
      )!,
      sourceLineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_line_id'],
      )!,
      unitCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_code'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      conversionNumerator: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}conversion_numerator'],
      )!,
      conversionDenominator: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}conversion_denominator'],
      )!,
      baseUnitPriceNumeratorMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_unit_price_numerator_minor'],
      )!,
      baseUnitPriceDenominator: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_unit_price_denominator'],
      )!,
      isCommercial: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_commercial'],
      )!,
      actualUnitPriceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actual_unit_price_minor'],
      )!,
      lineNetAmountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}line_net_amount_minor'],
      )!,
      receivedQuantityMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}received_quantity_milli'],
      )!,
      businessDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}business_date'],
      )!,
      effectiveAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}effective_at_epoch'],
      )!,
      postingSequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}posting_sequence'],
      )!,
    );
  }

  @override
  $LatestProductPurchasePricesTable createAlias(String alias) {
    return $LatestProductPurchasePricesTable(attachedDatabase, alias);
  }
}

class LatestProductPurchasePrice extends DataClass
    implements Insertable<LatestProductPurchasePrice> {
  final int productId;
  final int sourceEventId;
  final String sourceLineId;
  final String unitCode;
  final String currencyCode;
  final int conversionNumerator;
  final int conversionDenominator;
  final int baseUnitPriceNumeratorMinor;
  final int baseUnitPriceDenominator;
  final bool isCommercial;
  final int actualUnitPriceMinor;
  final int lineNetAmountMinor;
  final int receivedQuantityMilli;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postingSequence;
  const LatestProductPurchasePrice({
    required this.productId,
    required this.sourceEventId,
    required this.sourceLineId,
    required this.unitCode,
    required this.currencyCode,
    required this.conversionNumerator,
    required this.conversionDenominator,
    required this.baseUnitPriceNumeratorMinor,
    required this.baseUnitPriceDenominator,
    required this.isCommercial,
    required this.actualUnitPriceMinor,
    required this.lineNetAmountMinor,
    required this.receivedQuantityMilli,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postingSequence,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['product_id'] = Variable<int>(productId);
    map['source_event_id'] = Variable<int>(sourceEventId);
    map['source_line_id'] = Variable<String>(sourceLineId);
    map['unit_code'] = Variable<String>(unitCode);
    map['currency_code'] = Variable<String>(currencyCode);
    map['conversion_numerator'] = Variable<int>(conversionNumerator);
    map['conversion_denominator'] = Variable<int>(conversionDenominator);
    map['base_unit_price_numerator_minor'] = Variable<int>(
      baseUnitPriceNumeratorMinor,
    );
    map['base_unit_price_denominator'] = Variable<int>(
      baseUnitPriceDenominator,
    );
    map['is_commercial'] = Variable<bool>(isCommercial);
    map['actual_unit_price_minor'] = Variable<int>(actualUnitPriceMinor);
    map['line_net_amount_minor'] = Variable<int>(lineNetAmountMinor);
    map['received_quantity_milli'] = Variable<int>(receivedQuantityMilli);
    map['business_date'] = Variable<int>(businessDate);
    map['effective_at_epoch'] = Variable<int>(effectiveAtEpoch);
    map['posting_sequence'] = Variable<int>(postingSequence);
    return map;
  }

  LatestProductPurchasePricesCompanion toCompanion(bool nullToAbsent) {
    return LatestProductPurchasePricesCompanion(
      productId: Value(productId),
      sourceEventId: Value(sourceEventId),
      sourceLineId: Value(sourceLineId),
      unitCode: Value(unitCode),
      currencyCode: Value(currencyCode),
      conversionNumerator: Value(conversionNumerator),
      conversionDenominator: Value(conversionDenominator),
      baseUnitPriceNumeratorMinor: Value(baseUnitPriceNumeratorMinor),
      baseUnitPriceDenominator: Value(baseUnitPriceDenominator),
      isCommercial: Value(isCommercial),
      actualUnitPriceMinor: Value(actualUnitPriceMinor),
      lineNetAmountMinor: Value(lineNetAmountMinor),
      receivedQuantityMilli: Value(receivedQuantityMilli),
      businessDate: Value(businessDate),
      effectiveAtEpoch: Value(effectiveAtEpoch),
      postingSequence: Value(postingSequence),
    );
  }

  factory LatestProductPurchasePrice.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LatestProductPurchasePrice(
      productId: serializer.fromJson<int>(json['productId']),
      sourceEventId: serializer.fromJson<int>(json['sourceEventId']),
      sourceLineId: serializer.fromJson<String>(json['sourceLineId']),
      unitCode: serializer.fromJson<String>(json['unitCode']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      conversionNumerator: serializer.fromJson<int>(
        json['conversionNumerator'],
      ),
      conversionDenominator: serializer.fromJson<int>(
        json['conversionDenominator'],
      ),
      baseUnitPriceNumeratorMinor: serializer.fromJson<int>(
        json['baseUnitPriceNumeratorMinor'],
      ),
      baseUnitPriceDenominator: serializer.fromJson<int>(
        json['baseUnitPriceDenominator'],
      ),
      isCommercial: serializer.fromJson<bool>(json['isCommercial']),
      actualUnitPriceMinor: serializer.fromJson<int>(
        json['actualUnitPriceMinor'],
      ),
      lineNetAmountMinor: serializer.fromJson<int>(json['lineNetAmountMinor']),
      receivedQuantityMilli: serializer.fromJson<int>(
        json['receivedQuantityMilli'],
      ),
      businessDate: serializer.fromJson<int>(json['businessDate']),
      effectiveAtEpoch: serializer.fromJson<int>(json['effectiveAtEpoch']),
      postingSequence: serializer.fromJson<int>(json['postingSequence']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'productId': serializer.toJson<int>(productId),
      'sourceEventId': serializer.toJson<int>(sourceEventId),
      'sourceLineId': serializer.toJson<String>(sourceLineId),
      'unitCode': serializer.toJson<String>(unitCode),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'conversionNumerator': serializer.toJson<int>(conversionNumerator),
      'conversionDenominator': serializer.toJson<int>(conversionDenominator),
      'baseUnitPriceNumeratorMinor': serializer.toJson<int>(
        baseUnitPriceNumeratorMinor,
      ),
      'baseUnitPriceDenominator': serializer.toJson<int>(
        baseUnitPriceDenominator,
      ),
      'isCommercial': serializer.toJson<bool>(isCommercial),
      'actualUnitPriceMinor': serializer.toJson<int>(actualUnitPriceMinor),
      'lineNetAmountMinor': serializer.toJson<int>(lineNetAmountMinor),
      'receivedQuantityMilli': serializer.toJson<int>(receivedQuantityMilli),
      'businessDate': serializer.toJson<int>(businessDate),
      'effectiveAtEpoch': serializer.toJson<int>(effectiveAtEpoch),
      'postingSequence': serializer.toJson<int>(postingSequence),
    };
  }

  LatestProductPurchasePrice copyWith({
    int? productId,
    int? sourceEventId,
    String? sourceLineId,
    String? unitCode,
    String? currencyCode,
    int? conversionNumerator,
    int? conversionDenominator,
    int? baseUnitPriceNumeratorMinor,
    int? baseUnitPriceDenominator,
    bool? isCommercial,
    int? actualUnitPriceMinor,
    int? lineNetAmountMinor,
    int? receivedQuantityMilli,
    int? businessDate,
    int? effectiveAtEpoch,
    int? postingSequence,
  }) => LatestProductPurchasePrice(
    productId: productId ?? this.productId,
    sourceEventId: sourceEventId ?? this.sourceEventId,
    sourceLineId: sourceLineId ?? this.sourceLineId,
    unitCode: unitCode ?? this.unitCode,
    currencyCode: currencyCode ?? this.currencyCode,
    conversionNumerator: conversionNumerator ?? this.conversionNumerator,
    conversionDenominator: conversionDenominator ?? this.conversionDenominator,
    baseUnitPriceNumeratorMinor:
        baseUnitPriceNumeratorMinor ?? this.baseUnitPriceNumeratorMinor,
    baseUnitPriceDenominator:
        baseUnitPriceDenominator ?? this.baseUnitPriceDenominator,
    isCommercial: isCommercial ?? this.isCommercial,
    actualUnitPriceMinor: actualUnitPriceMinor ?? this.actualUnitPriceMinor,
    lineNetAmountMinor: lineNetAmountMinor ?? this.lineNetAmountMinor,
    receivedQuantityMilli: receivedQuantityMilli ?? this.receivedQuantityMilli,
    businessDate: businessDate ?? this.businessDate,
    effectiveAtEpoch: effectiveAtEpoch ?? this.effectiveAtEpoch,
    postingSequence: postingSequence ?? this.postingSequence,
  );
  LatestProductPurchasePrice copyWithCompanion(
    LatestProductPurchasePricesCompanion data,
  ) {
    return LatestProductPurchasePrice(
      productId: data.productId.present ? data.productId.value : this.productId,
      sourceEventId: data.sourceEventId.present
          ? data.sourceEventId.value
          : this.sourceEventId,
      sourceLineId: data.sourceLineId.present
          ? data.sourceLineId.value
          : this.sourceLineId,
      unitCode: data.unitCode.present ? data.unitCode.value : this.unitCode,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      conversionNumerator: data.conversionNumerator.present
          ? data.conversionNumerator.value
          : this.conversionNumerator,
      conversionDenominator: data.conversionDenominator.present
          ? data.conversionDenominator.value
          : this.conversionDenominator,
      baseUnitPriceNumeratorMinor: data.baseUnitPriceNumeratorMinor.present
          ? data.baseUnitPriceNumeratorMinor.value
          : this.baseUnitPriceNumeratorMinor,
      baseUnitPriceDenominator: data.baseUnitPriceDenominator.present
          ? data.baseUnitPriceDenominator.value
          : this.baseUnitPriceDenominator,
      isCommercial: data.isCommercial.present
          ? data.isCommercial.value
          : this.isCommercial,
      actualUnitPriceMinor: data.actualUnitPriceMinor.present
          ? data.actualUnitPriceMinor.value
          : this.actualUnitPriceMinor,
      lineNetAmountMinor: data.lineNetAmountMinor.present
          ? data.lineNetAmountMinor.value
          : this.lineNetAmountMinor,
      receivedQuantityMilli: data.receivedQuantityMilli.present
          ? data.receivedQuantityMilli.value
          : this.receivedQuantityMilli,
      businessDate: data.businessDate.present
          ? data.businessDate.value
          : this.businessDate,
      effectiveAtEpoch: data.effectiveAtEpoch.present
          ? data.effectiveAtEpoch.value
          : this.effectiveAtEpoch,
      postingSequence: data.postingSequence.present
          ? data.postingSequence.value
          : this.postingSequence,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LatestProductPurchasePrice(')
          ..write('productId: $productId, ')
          ..write('sourceEventId: $sourceEventId, ')
          ..write('sourceLineId: $sourceLineId, ')
          ..write('unitCode: $unitCode, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('conversionNumerator: $conversionNumerator, ')
          ..write('conversionDenominator: $conversionDenominator, ')
          ..write('baseUnitPriceNumeratorMinor: $baseUnitPriceNumeratorMinor, ')
          ..write('baseUnitPriceDenominator: $baseUnitPriceDenominator, ')
          ..write('isCommercial: $isCommercial, ')
          ..write('actualUnitPriceMinor: $actualUnitPriceMinor, ')
          ..write('lineNetAmountMinor: $lineNetAmountMinor, ')
          ..write('receivedQuantityMilli: $receivedQuantityMilli, ')
          ..write('businessDate: $businessDate, ')
          ..write('effectiveAtEpoch: $effectiveAtEpoch, ')
          ..write('postingSequence: $postingSequence')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    productId,
    sourceEventId,
    sourceLineId,
    unitCode,
    currencyCode,
    conversionNumerator,
    conversionDenominator,
    baseUnitPriceNumeratorMinor,
    baseUnitPriceDenominator,
    isCommercial,
    actualUnitPriceMinor,
    lineNetAmountMinor,
    receivedQuantityMilli,
    businessDate,
    effectiveAtEpoch,
    postingSequence,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LatestProductPurchasePrice &&
          other.productId == this.productId &&
          other.sourceEventId == this.sourceEventId &&
          other.sourceLineId == this.sourceLineId &&
          other.unitCode == this.unitCode &&
          other.currencyCode == this.currencyCode &&
          other.conversionNumerator == this.conversionNumerator &&
          other.conversionDenominator == this.conversionDenominator &&
          other.baseUnitPriceNumeratorMinor ==
              this.baseUnitPriceNumeratorMinor &&
          other.baseUnitPriceDenominator == this.baseUnitPriceDenominator &&
          other.isCommercial == this.isCommercial &&
          other.actualUnitPriceMinor == this.actualUnitPriceMinor &&
          other.lineNetAmountMinor == this.lineNetAmountMinor &&
          other.receivedQuantityMilli == this.receivedQuantityMilli &&
          other.businessDate == this.businessDate &&
          other.effectiveAtEpoch == this.effectiveAtEpoch &&
          other.postingSequence == this.postingSequence);
}

class LatestProductPurchasePricesCompanion
    extends UpdateCompanion<LatestProductPurchasePrice> {
  final Value<int> productId;
  final Value<int> sourceEventId;
  final Value<String> sourceLineId;
  final Value<String> unitCode;
  final Value<String> currencyCode;
  final Value<int> conversionNumerator;
  final Value<int> conversionDenominator;
  final Value<int> baseUnitPriceNumeratorMinor;
  final Value<int> baseUnitPriceDenominator;
  final Value<bool> isCommercial;
  final Value<int> actualUnitPriceMinor;
  final Value<int> lineNetAmountMinor;
  final Value<int> receivedQuantityMilli;
  final Value<int> businessDate;
  final Value<int> effectiveAtEpoch;
  final Value<int> postingSequence;
  const LatestProductPurchasePricesCompanion({
    this.productId = const Value.absent(),
    this.sourceEventId = const Value.absent(),
    this.sourceLineId = const Value.absent(),
    this.unitCode = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.conversionNumerator = const Value.absent(),
    this.conversionDenominator = const Value.absent(),
    this.baseUnitPriceNumeratorMinor = const Value.absent(),
    this.baseUnitPriceDenominator = const Value.absent(),
    this.isCommercial = const Value.absent(),
    this.actualUnitPriceMinor = const Value.absent(),
    this.lineNetAmountMinor = const Value.absent(),
    this.receivedQuantityMilli = const Value.absent(),
    this.businessDate = const Value.absent(),
    this.effectiveAtEpoch = const Value.absent(),
    this.postingSequence = const Value.absent(),
  });
  LatestProductPurchasePricesCompanion.insert({
    this.productId = const Value.absent(),
    required int sourceEventId,
    required String sourceLineId,
    required String unitCode,
    required String currencyCode,
    this.conversionNumerator = const Value.absent(),
    this.conversionDenominator = const Value.absent(),
    this.baseUnitPriceNumeratorMinor = const Value.absent(),
    this.baseUnitPriceDenominator = const Value.absent(),
    this.isCommercial = const Value.absent(),
    required int actualUnitPriceMinor,
    required int lineNetAmountMinor,
    required int receivedQuantityMilli,
    required int businessDate,
    required int effectiveAtEpoch,
    required int postingSequence,
  }) : sourceEventId = Value(sourceEventId),
       sourceLineId = Value(sourceLineId),
       unitCode = Value(unitCode),
       currencyCode = Value(currencyCode),
       actualUnitPriceMinor = Value(actualUnitPriceMinor),
       lineNetAmountMinor = Value(lineNetAmountMinor),
       receivedQuantityMilli = Value(receivedQuantityMilli),
       businessDate = Value(businessDate),
       effectiveAtEpoch = Value(effectiveAtEpoch),
       postingSequence = Value(postingSequence);
  static Insertable<LatestProductPurchasePrice> custom({
    Expression<int>? productId,
    Expression<int>? sourceEventId,
    Expression<String>? sourceLineId,
    Expression<String>? unitCode,
    Expression<String>? currencyCode,
    Expression<int>? conversionNumerator,
    Expression<int>? conversionDenominator,
    Expression<int>? baseUnitPriceNumeratorMinor,
    Expression<int>? baseUnitPriceDenominator,
    Expression<bool>? isCommercial,
    Expression<int>? actualUnitPriceMinor,
    Expression<int>? lineNetAmountMinor,
    Expression<int>? receivedQuantityMilli,
    Expression<int>? businessDate,
    Expression<int>? effectiveAtEpoch,
    Expression<int>? postingSequence,
  }) {
    return RawValuesInsertable({
      if (productId != null) 'product_id': productId,
      if (sourceEventId != null) 'source_event_id': sourceEventId,
      if (sourceLineId != null) 'source_line_id': sourceLineId,
      if (unitCode != null) 'unit_code': unitCode,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (conversionNumerator != null)
        'conversion_numerator': conversionNumerator,
      if (conversionDenominator != null)
        'conversion_denominator': conversionDenominator,
      if (baseUnitPriceNumeratorMinor != null)
        'base_unit_price_numerator_minor': baseUnitPriceNumeratorMinor,
      if (baseUnitPriceDenominator != null)
        'base_unit_price_denominator': baseUnitPriceDenominator,
      if (isCommercial != null) 'is_commercial': isCommercial,
      if (actualUnitPriceMinor != null)
        'actual_unit_price_minor': actualUnitPriceMinor,
      if (lineNetAmountMinor != null)
        'line_net_amount_minor': lineNetAmountMinor,
      if (receivedQuantityMilli != null)
        'received_quantity_milli': receivedQuantityMilli,
      if (businessDate != null) 'business_date': businessDate,
      if (effectiveAtEpoch != null) 'effective_at_epoch': effectiveAtEpoch,
      if (postingSequence != null) 'posting_sequence': postingSequence,
    });
  }

  LatestProductPurchasePricesCompanion copyWith({
    Value<int>? productId,
    Value<int>? sourceEventId,
    Value<String>? sourceLineId,
    Value<String>? unitCode,
    Value<String>? currencyCode,
    Value<int>? conversionNumerator,
    Value<int>? conversionDenominator,
    Value<int>? baseUnitPriceNumeratorMinor,
    Value<int>? baseUnitPriceDenominator,
    Value<bool>? isCommercial,
    Value<int>? actualUnitPriceMinor,
    Value<int>? lineNetAmountMinor,
    Value<int>? receivedQuantityMilli,
    Value<int>? businessDate,
    Value<int>? effectiveAtEpoch,
    Value<int>? postingSequence,
  }) {
    return LatestProductPurchasePricesCompanion(
      productId: productId ?? this.productId,
      sourceEventId: sourceEventId ?? this.sourceEventId,
      sourceLineId: sourceLineId ?? this.sourceLineId,
      unitCode: unitCode ?? this.unitCode,
      currencyCode: currencyCode ?? this.currencyCode,
      conversionNumerator: conversionNumerator ?? this.conversionNumerator,
      conversionDenominator:
          conversionDenominator ?? this.conversionDenominator,
      baseUnitPriceNumeratorMinor:
          baseUnitPriceNumeratorMinor ?? this.baseUnitPriceNumeratorMinor,
      baseUnitPriceDenominator:
          baseUnitPriceDenominator ?? this.baseUnitPriceDenominator,
      isCommercial: isCommercial ?? this.isCommercial,
      actualUnitPriceMinor: actualUnitPriceMinor ?? this.actualUnitPriceMinor,
      lineNetAmountMinor: lineNetAmountMinor ?? this.lineNetAmountMinor,
      receivedQuantityMilli:
          receivedQuantityMilli ?? this.receivedQuantityMilli,
      businessDate: businessDate ?? this.businessDate,
      effectiveAtEpoch: effectiveAtEpoch ?? this.effectiveAtEpoch,
      postingSequence: postingSequence ?? this.postingSequence,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (sourceEventId.present) {
      map['source_event_id'] = Variable<int>(sourceEventId.value);
    }
    if (sourceLineId.present) {
      map['source_line_id'] = Variable<String>(sourceLineId.value);
    }
    if (unitCode.present) {
      map['unit_code'] = Variable<String>(unitCode.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (conversionNumerator.present) {
      map['conversion_numerator'] = Variable<int>(conversionNumerator.value);
    }
    if (conversionDenominator.present) {
      map['conversion_denominator'] = Variable<int>(
        conversionDenominator.value,
      );
    }
    if (baseUnitPriceNumeratorMinor.present) {
      map['base_unit_price_numerator_minor'] = Variable<int>(
        baseUnitPriceNumeratorMinor.value,
      );
    }
    if (baseUnitPriceDenominator.present) {
      map['base_unit_price_denominator'] = Variable<int>(
        baseUnitPriceDenominator.value,
      );
    }
    if (isCommercial.present) {
      map['is_commercial'] = Variable<bool>(isCommercial.value);
    }
    if (actualUnitPriceMinor.present) {
      map['actual_unit_price_minor'] = Variable<int>(
        actualUnitPriceMinor.value,
      );
    }
    if (lineNetAmountMinor.present) {
      map['line_net_amount_minor'] = Variable<int>(lineNetAmountMinor.value);
    }
    if (receivedQuantityMilli.present) {
      map['received_quantity_milli'] = Variable<int>(
        receivedQuantityMilli.value,
      );
    }
    if (businessDate.present) {
      map['business_date'] = Variable<int>(businessDate.value);
    }
    if (effectiveAtEpoch.present) {
      map['effective_at_epoch'] = Variable<int>(effectiveAtEpoch.value);
    }
    if (postingSequence.present) {
      map['posting_sequence'] = Variable<int>(postingSequence.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LatestProductPurchasePricesCompanion(')
          ..write('productId: $productId, ')
          ..write('sourceEventId: $sourceEventId, ')
          ..write('sourceLineId: $sourceLineId, ')
          ..write('unitCode: $unitCode, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('conversionNumerator: $conversionNumerator, ')
          ..write('conversionDenominator: $conversionDenominator, ')
          ..write('baseUnitPriceNumeratorMinor: $baseUnitPriceNumeratorMinor, ')
          ..write('baseUnitPriceDenominator: $baseUnitPriceDenominator, ')
          ..write('isCommercial: $isCommercial, ')
          ..write('actualUnitPriceMinor: $actualUnitPriceMinor, ')
          ..write('lineNetAmountMinor: $lineNetAmountMinor, ')
          ..write('receivedQuantityMilli: $receivedQuantityMilli, ')
          ..write('businessDate: $businessDate, ')
          ..write('effectiveAtEpoch: $effectiveAtEpoch, ')
          ..write('postingSequence: $postingSequence')
          ..write(')'))
        .toString();
  }
}

class $PriceListsTable extends PriceLists
    with TableInfo<$PriceListsTable, PriceList> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PriceListsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
    id,
    code,
    name,
    kind,
    currencyCode,
    active,
    createdAtEpoch,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'price_lists';
  @override
  VerificationContext validateIntegrity(
    Insertable<PriceList> instance, {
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
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PriceList map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PriceList(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      createdAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch'],
      )!,
    );
  }

  @override
  $PriceListsTable createAlias(String alias) {
    return $PriceListsTable(attachedDatabase, alias);
  }
}

class PriceList extends DataClass implements Insertable<PriceList> {
  final int id;
  final String code;
  final String name;
  final String kind;
  final String currencyCode;
  final bool active;
  final int createdAtEpoch;
  const PriceList({
    required this.id,
    required this.code,
    required this.name,
    required this.kind,
    required this.currencyCode,
    required this.active,
    required this.createdAtEpoch,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    map['kind'] = Variable<String>(kind);
    map['currency_code'] = Variable<String>(currencyCode);
    map['active'] = Variable<bool>(active);
    map['created_at_epoch'] = Variable<int>(createdAtEpoch);
    return map;
  }

  PriceListsCompanion toCompanion(bool nullToAbsent) {
    return PriceListsCompanion(
      id: Value(id),
      code: Value(code),
      name: Value(name),
      kind: Value(kind),
      currencyCode: Value(currencyCode),
      active: Value(active),
      createdAtEpoch: Value(createdAtEpoch),
    );
  }

  factory PriceList.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PriceList(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      kind: serializer.fromJson<String>(json['kind']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      active: serializer.fromJson<bool>(json['active']),
      createdAtEpoch: serializer.fromJson<int>(json['createdAtEpoch']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'kind': serializer.toJson<String>(kind),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'active': serializer.toJson<bool>(active),
      'createdAtEpoch': serializer.toJson<int>(createdAtEpoch),
    };
  }

  PriceList copyWith({
    int? id,
    String? code,
    String? name,
    String? kind,
    String? currencyCode,
    bool? active,
    int? createdAtEpoch,
  }) => PriceList(
    id: id ?? this.id,
    code: code ?? this.code,
    name: name ?? this.name,
    kind: kind ?? this.kind,
    currencyCode: currencyCode ?? this.currencyCode,
    active: active ?? this.active,
    createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
  );
  PriceList copyWithCompanion(PriceListsCompanion data) {
    return PriceList(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      kind: data.kind.present ? data.kind.value : this.kind,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      active: data.active.present ? data.active.value : this.active,
      createdAtEpoch: data.createdAtEpoch.present
          ? data.createdAtEpoch.value
          : this.createdAtEpoch,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PriceList(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('active: $active, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, code, name, kind, currencyCode, active, createdAtEpoch);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PriceList &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.kind == this.kind &&
          other.currencyCode == this.currencyCode &&
          other.active == this.active &&
          other.createdAtEpoch == this.createdAtEpoch);
}

class PriceListsCompanion extends UpdateCompanion<PriceList> {
  final Value<int> id;
  final Value<String> code;
  final Value<String> name;
  final Value<String> kind;
  final Value<String> currencyCode;
  final Value<bool> active;
  final Value<int> createdAtEpoch;
  const PriceListsCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.kind = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.active = const Value.absent(),
    this.createdAtEpoch = const Value.absent(),
  });
  PriceListsCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required String name,
    required String kind,
    required String currencyCode,
    this.active = const Value.absent(),
    required int createdAtEpoch,
  }) : code = Value(code),
       name = Value(name),
       kind = Value(kind),
       currencyCode = Value(currencyCode),
       createdAtEpoch = Value(createdAtEpoch);
  static Insertable<PriceList> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? kind,
    Expression<String>? currencyCode,
    Expression<bool>? active,
    Expression<int>? createdAtEpoch,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (kind != null) 'kind': kind,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (active != null) 'active': active,
      if (createdAtEpoch != null) 'created_at_epoch': createdAtEpoch,
    });
  }

  PriceListsCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<String>? name,
    Value<String>? kind,
    Value<String>? currencyCode,
    Value<bool>? active,
    Value<int>? createdAtEpoch,
  }) {
    return PriceListsCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      kind: kind ?? this.kind,
      currencyCode: currencyCode ?? this.currencyCode,
      active: active ?? this.active,
      createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (createdAtEpoch.present) {
      map['created_at_epoch'] = Variable<int>(createdAtEpoch.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PriceListsCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('active: $active, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }
}

class $PriceListEntriesTable extends PriceListEntries
    with TableInfo<$PriceListEntriesTable, PriceListEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PriceListEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _priceListIdMeta = const VerificationMeta(
    'priceListId',
  );
  @override
  late final GeneratedColumn<int> priceListId = GeneratedColumn<int>(
    'price_list_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES price_lists (id)',
    ),
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES catalog_products (id)',
    ),
  );
  static const VerificationMeta _unitCodeMeta = const VerificationMeta(
    'unitCode',
  );
  @override
  late final GeneratedColumn<String> unitCode = GeneratedColumn<String>(
    'unit_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceMinorMeta = const VerificationMeta(
    'priceMinor',
  );
  @override
  late final GeneratedColumn<int> priceMinor = GeneratedColumn<int>(
    'price_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
    id,
    priceListId,
    productId,
    unitCode,
    priceMinor,
    active,
    createdAtEpoch,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'price_list_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<PriceListEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('price_list_id')) {
      context.handle(
        _priceListIdMeta,
        priceListId.isAcceptableOrUnknown(
          data['price_list_id']!,
          _priceListIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_priceListIdMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('unit_code')) {
      context.handle(
        _unitCodeMeta,
        unitCode.isAcceptableOrUnknown(data['unit_code']!, _unitCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_unitCodeMeta);
    }
    if (data.containsKey('price_minor')) {
      context.handle(
        _priceMinorMeta,
        priceMinor.isAcceptableOrUnknown(data['price_minor']!, _priceMinorMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMinorMeta);
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PriceListEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PriceListEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      priceListId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_list_id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      unitCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_code'],
      )!,
      priceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_minor'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      createdAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch'],
      )!,
    );
  }

  @override
  $PriceListEntriesTable createAlias(String alias) {
    return $PriceListEntriesTable(attachedDatabase, alias);
  }
}

class PriceListEntry extends DataClass implements Insertable<PriceListEntry> {
  final int id;
  final int priceListId;
  final int productId;
  final String unitCode;
  final int priceMinor;
  final bool active;
  final int createdAtEpoch;
  const PriceListEntry({
    required this.id,
    required this.priceListId,
    required this.productId,
    required this.unitCode,
    required this.priceMinor,
    required this.active,
    required this.createdAtEpoch,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['price_list_id'] = Variable<int>(priceListId);
    map['product_id'] = Variable<int>(productId);
    map['unit_code'] = Variable<String>(unitCode);
    map['price_minor'] = Variable<int>(priceMinor);
    map['active'] = Variable<bool>(active);
    map['created_at_epoch'] = Variable<int>(createdAtEpoch);
    return map;
  }

  PriceListEntriesCompanion toCompanion(bool nullToAbsent) {
    return PriceListEntriesCompanion(
      id: Value(id),
      priceListId: Value(priceListId),
      productId: Value(productId),
      unitCode: Value(unitCode),
      priceMinor: Value(priceMinor),
      active: Value(active),
      createdAtEpoch: Value(createdAtEpoch),
    );
  }

  factory PriceListEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PriceListEntry(
      id: serializer.fromJson<int>(json['id']),
      priceListId: serializer.fromJson<int>(json['priceListId']),
      productId: serializer.fromJson<int>(json['productId']),
      unitCode: serializer.fromJson<String>(json['unitCode']),
      priceMinor: serializer.fromJson<int>(json['priceMinor']),
      active: serializer.fromJson<bool>(json['active']),
      createdAtEpoch: serializer.fromJson<int>(json['createdAtEpoch']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'priceListId': serializer.toJson<int>(priceListId),
      'productId': serializer.toJson<int>(productId),
      'unitCode': serializer.toJson<String>(unitCode),
      'priceMinor': serializer.toJson<int>(priceMinor),
      'active': serializer.toJson<bool>(active),
      'createdAtEpoch': serializer.toJson<int>(createdAtEpoch),
    };
  }

  PriceListEntry copyWith({
    int? id,
    int? priceListId,
    int? productId,
    String? unitCode,
    int? priceMinor,
    bool? active,
    int? createdAtEpoch,
  }) => PriceListEntry(
    id: id ?? this.id,
    priceListId: priceListId ?? this.priceListId,
    productId: productId ?? this.productId,
    unitCode: unitCode ?? this.unitCode,
    priceMinor: priceMinor ?? this.priceMinor,
    active: active ?? this.active,
    createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
  );
  PriceListEntry copyWithCompanion(PriceListEntriesCompanion data) {
    return PriceListEntry(
      id: data.id.present ? data.id.value : this.id,
      priceListId: data.priceListId.present
          ? data.priceListId.value
          : this.priceListId,
      productId: data.productId.present ? data.productId.value : this.productId,
      unitCode: data.unitCode.present ? data.unitCode.value : this.unitCode,
      priceMinor: data.priceMinor.present
          ? data.priceMinor.value
          : this.priceMinor,
      active: data.active.present ? data.active.value : this.active,
      createdAtEpoch: data.createdAtEpoch.present
          ? data.createdAtEpoch.value
          : this.createdAtEpoch,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PriceListEntry(')
          ..write('id: $id, ')
          ..write('priceListId: $priceListId, ')
          ..write('productId: $productId, ')
          ..write('unitCode: $unitCode, ')
          ..write('priceMinor: $priceMinor, ')
          ..write('active: $active, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    priceListId,
    productId,
    unitCode,
    priceMinor,
    active,
    createdAtEpoch,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PriceListEntry &&
          other.id == this.id &&
          other.priceListId == this.priceListId &&
          other.productId == this.productId &&
          other.unitCode == this.unitCode &&
          other.priceMinor == this.priceMinor &&
          other.active == this.active &&
          other.createdAtEpoch == this.createdAtEpoch);
}

class PriceListEntriesCompanion extends UpdateCompanion<PriceListEntry> {
  final Value<int> id;
  final Value<int> priceListId;
  final Value<int> productId;
  final Value<String> unitCode;
  final Value<int> priceMinor;
  final Value<bool> active;
  final Value<int> createdAtEpoch;
  const PriceListEntriesCompanion({
    this.id = const Value.absent(),
    this.priceListId = const Value.absent(),
    this.productId = const Value.absent(),
    this.unitCode = const Value.absent(),
    this.priceMinor = const Value.absent(),
    this.active = const Value.absent(),
    this.createdAtEpoch = const Value.absent(),
  });
  PriceListEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int priceListId,
    required int productId,
    required String unitCode,
    required int priceMinor,
    this.active = const Value.absent(),
    required int createdAtEpoch,
  }) : priceListId = Value(priceListId),
       productId = Value(productId),
       unitCode = Value(unitCode),
       priceMinor = Value(priceMinor),
       createdAtEpoch = Value(createdAtEpoch);
  static Insertable<PriceListEntry> custom({
    Expression<int>? id,
    Expression<int>? priceListId,
    Expression<int>? productId,
    Expression<String>? unitCode,
    Expression<int>? priceMinor,
    Expression<bool>? active,
    Expression<int>? createdAtEpoch,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (priceListId != null) 'price_list_id': priceListId,
      if (productId != null) 'product_id': productId,
      if (unitCode != null) 'unit_code': unitCode,
      if (priceMinor != null) 'price_minor': priceMinor,
      if (active != null) 'active': active,
      if (createdAtEpoch != null) 'created_at_epoch': createdAtEpoch,
    });
  }

  PriceListEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? priceListId,
    Value<int>? productId,
    Value<String>? unitCode,
    Value<int>? priceMinor,
    Value<bool>? active,
    Value<int>? createdAtEpoch,
  }) {
    return PriceListEntriesCompanion(
      id: id ?? this.id,
      priceListId: priceListId ?? this.priceListId,
      productId: productId ?? this.productId,
      unitCode: unitCode ?? this.unitCode,
      priceMinor: priceMinor ?? this.priceMinor,
      active: active ?? this.active,
      createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (priceListId.present) {
      map['price_list_id'] = Variable<int>(priceListId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (unitCode.present) {
      map['unit_code'] = Variable<String>(unitCode.value);
    }
    if (priceMinor.present) {
      map['price_minor'] = Variable<int>(priceMinor.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (createdAtEpoch.present) {
      map['created_at_epoch'] = Variable<int>(createdAtEpoch.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PriceListEntriesCompanion(')
          ..write('id: $id, ')
          ..write('priceListId: $priceListId, ')
          ..write('productId: $productId, ')
          ..write('unitCode: $unitCode, ')
          ..write('priceMinor: $priceMinor, ')
          ..write('active: $active, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CatalogProductsTable catalogProducts = $CatalogProductsTable(
    this,
  );
  late final $ProductUnitsTable productUnits = $ProductUnitsTable(this);
  late final $CatalogPartiesTable catalogParties = $CatalogPartiesTable(this);
  late final $CatalogStockLocationsTable catalogStockLocations =
      $CatalogStockLocationsTable(this);
  late final $StockBalancesTable stockBalances = $StockBalancesTable(this);
  late final $PartyBalancesTable partyBalances = $PartyBalancesTable(this);
  late final $DocumentSummariesTable documentSummaries =
      $DocumentSummariesTable(this);
  late final $OperationReceiptsTable operationReceipts =
      $OperationReceiptsTable(this);
  late final $PurchasePriceEventsTable purchasePriceEvents =
      $PurchasePriceEventsTable(this);
  late final $PurchasePriceReversalsTable purchasePriceReversals =
      $PurchasePriceReversalsTable(this);
  late final $LatestProductPurchasePricesTable latestProductPurchasePrices =
      $LatestProductPurchasePricesTable(this);
  late final $PriceListsTable priceLists = $PriceListsTable(this);
  late final $PriceListEntriesTable priceListEntries = $PriceListEntriesTable(
    this,
  );
  late final Index idxCatalogProductsSearch = Index(
    'idx_catalog_products_search',
    'CREATE INDEX idx_catalog_products_search ON catalog_products (normalized_name, id)',
  );
  late final Index idxCatalogProductsCodeSearch = Index(
    'idx_catalog_products_code_search',
    'CREATE INDEX idx_catalog_products_code_search ON catalog_products (normalized_code, id)',
  );
  late final Index idxCatalogPartiesSearch = Index(
    'idx_catalog_parties_search',
    'CREATE INDEX idx_catalog_parties_search ON catalog_parties (normalized_name, id)',
  );
  late final Index idxCatalogPartiesCodeSearch = Index(
    'idx_catalog_parties_code_search',
    'CREATE INDEX idx_catalog_parties_code_search ON catalog_parties (normalized_code, id)',
  );
  late final Index idxDocumentHistoryOrder = Index(
    'idx_document_history_order',
    'CREATE INDEX idx_document_history_order ON document_summaries (effective_at_epoch, posting_sequence, id)',
  );
  late final Index idxDocumentPartyHistory = Index(
    'idx_document_party_history',
    'CREATE INDEX idx_document_party_history ON document_summaries (party_id, effective_at_epoch, posting_sequence, id)',
  );
  late final Index idxPurchasePriceProductOrder = Index(
    'idx_purchase_price_product_order',
    'CREATE INDEX idx_purchase_price_product_order ON purchase_price_events (product_id, effective_at_epoch, posting_sequence, id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    catalogProducts,
    productUnits,
    catalogParties,
    catalogStockLocations,
    stockBalances,
    partyBalances,
    documentSummaries,
    operationReceipts,
    purchasePriceEvents,
    purchasePriceReversals,
    latestProductPurchasePrices,
    priceLists,
    priceListEntries,
    idxCatalogProductsSearch,
    idxCatalogProductsCodeSearch,
    idxCatalogPartiesSearch,
    idxCatalogPartiesCodeSearch,
    idxDocumentHistoryOrder,
    idxDocumentPartyHistory,
    idxPurchasePriceProductOrder,
  ];
}

typedef $$CatalogProductsTableCreateCompanionBuilder =
    CatalogProductsCompanion Function({
      Value<int> id,
      required String code,
      required String name,
      required String normalizedName,
      Value<String> normalizedCode,
      required String baseUnitCode,
      Value<int?> defaultPurchasePriceMinor,
      Value<bool> active,
      required int createdAtEpoch,
    });
typedef $$CatalogProductsTableUpdateCompanionBuilder =
    CatalogProductsCompanion Function({
      Value<int> id,
      Value<String> code,
      Value<String> name,
      Value<String> normalizedName,
      Value<String> normalizedCode,
      Value<String> baseUnitCode,
      Value<int?> defaultPurchasePriceMinor,
      Value<bool> active,
      Value<int> createdAtEpoch,
    });

final class $$CatalogProductsTableReferences
    extends
        BaseReferences<_$AppDatabase, $CatalogProductsTable, CatalogProduct> {
  $$CatalogProductsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ProductUnitsTable, List<ProductUnit>>
  _productUnitsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.productUnits,
    aliasName: 'catalog_products__id__product_units__product_id',
  );

  $$ProductUnitsTableProcessedTableManager get productUnitsRefs {
    final manager = $$ProductUnitsTableTableManager(
      $_db,
      $_db.productUnits,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_productUnitsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$StockBalancesTable, List<StockBalance>>
  _stockBalancesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.stockBalances,
    aliasName: 'catalog_products__id__stock_balances__product_id',
  );

  $$StockBalancesTableProcessedTableManager get stockBalancesRefs {
    final manager = $$StockBalancesTableTableManager(
      $_db,
      $_db.stockBalances,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_stockBalancesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $PurchasePriceEventsTable,
    List<PurchasePriceEvent>
  >
  _purchasePriceEventsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.purchasePriceEvents,
        aliasName: 'catalog_products__id__purchase_price_events__product_id',
      );

  $$PurchasePriceEventsTableProcessedTableManager get purchasePriceEventsRefs {
    final manager = $$PurchasePriceEventsTableTableManager(
      $_db,
      $_db.purchasePriceEvents,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _purchasePriceEventsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $LatestProductPurchasePricesTable,
    List<LatestProductPurchasePrice>
  >
  _latestProductPurchasePricesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.latestProductPurchasePrices,
        aliasName:
            'catalog_products__id__latest_product_purchase_prices__product_id',
      );

  $$LatestProductPurchasePricesTableProcessedTableManager
  get latestProductPurchasePricesRefs {
    final manager = $$LatestProductPurchasePricesTableTableManager(
      $_db,
      $_db.latestProductPurchasePrices,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _latestProductPurchasePricesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PriceListEntriesTable, List<PriceListEntry>>
  _priceListEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.priceListEntries,
    aliasName: 'catalog_products__id__price_list_entries__product_id',
  );

  $$PriceListEntriesTableProcessedTableManager get priceListEntriesRefs {
    final manager = $$PriceListEntriesTableTableManager(
      $_db,
      $_db.priceListEntries,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _priceListEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CatalogProductsTableFilterComposer
    extends Composer<_$AppDatabase, $CatalogProductsTable> {
  $$CatalogProductsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedCode => $composableBuilder(
    column: $table.normalizedCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get baseUnitCode => $composableBuilder(
    column: $table.baseUnitCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultPurchasePriceMinor => $composableBuilder(
    column: $table.defaultPurchasePriceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> productUnitsRefs(
    Expression<bool> Function($$ProductUnitsTableFilterComposer f) f,
  ) {
    final $$ProductUnitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productUnits,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductUnitsTableFilterComposer(
            $db: $db,
            $table: $db.productUnits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> stockBalancesRefs(
    Expression<bool> Function($$StockBalancesTableFilterComposer f) f,
  ) {
    final $$StockBalancesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stockBalances,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StockBalancesTableFilterComposer(
            $db: $db,
            $table: $db.stockBalances,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> purchasePriceEventsRefs(
    Expression<bool> Function($$PurchasePriceEventsTableFilterComposer f) f,
  ) {
    final $$PurchasePriceEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchasePriceEvents,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasePriceEventsTableFilterComposer(
            $db: $db,
            $table: $db.purchasePriceEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> latestProductPurchasePricesRefs(
    Expression<bool> Function(
      $$LatestProductPurchasePricesTableFilterComposer f,
    )
    f,
  ) {
    final $$LatestProductPurchasePricesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.latestProductPurchasePrices,
          getReferencedColumn: (t) => t.productId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LatestProductPurchasePricesTableFilterComposer(
                $db: $db,
                $table: $db.latestProductPurchasePrices,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> priceListEntriesRefs(
    Expression<bool> Function($$PriceListEntriesTableFilterComposer f) f,
  ) {
    final $$PriceListEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.priceListEntries,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceListEntriesTableFilterComposer(
            $db: $db,
            $table: $db.priceListEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CatalogProductsTableOrderingComposer
    extends Composer<_$AppDatabase, $CatalogProductsTable> {
  $$CatalogProductsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedCode => $composableBuilder(
    column: $table.normalizedCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get baseUnitCode => $composableBuilder(
    column: $table.baseUnitCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultPurchasePriceMinor => $composableBuilder(
    column: $table.defaultPurchasePriceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CatalogProductsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CatalogProductsTable> {
  $$CatalogProductsTableAnnotationComposer({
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

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get normalizedCode => $composableBuilder(
    column: $table.normalizedCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get baseUnitCode => $composableBuilder(
    column: $table.baseUnitCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultPurchasePriceMinor => $composableBuilder(
    column: $table.defaultPurchasePriceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => column,
  );

  Expression<T> productUnitsRefs<T extends Object>(
    Expression<T> Function($$ProductUnitsTableAnnotationComposer a) f,
  ) {
    final $$ProductUnitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productUnits,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductUnitsTableAnnotationComposer(
            $db: $db,
            $table: $db.productUnits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> stockBalancesRefs<T extends Object>(
    Expression<T> Function($$StockBalancesTableAnnotationComposer a) f,
  ) {
    final $$StockBalancesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stockBalances,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StockBalancesTableAnnotationComposer(
            $db: $db,
            $table: $db.stockBalances,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> purchasePriceEventsRefs<T extends Object>(
    Expression<T> Function($$PurchasePriceEventsTableAnnotationComposer a) f,
  ) {
    final $$PurchasePriceEventsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.purchasePriceEvents,
          getReferencedColumn: (t) => t.productId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchasePriceEventsTableAnnotationComposer(
                $db: $db,
                $table: $db.purchasePriceEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> latestProductPurchasePricesRefs<T extends Object>(
    Expression<T> Function(
      $$LatestProductPurchasePricesTableAnnotationComposer a,
    )
    f,
  ) {
    final $$LatestProductPurchasePricesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.latestProductPurchasePrices,
          getReferencedColumn: (t) => t.productId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LatestProductPurchasePricesTableAnnotationComposer(
                $db: $db,
                $table: $db.latestProductPurchasePrices,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> priceListEntriesRefs<T extends Object>(
    Expression<T> Function($$PriceListEntriesTableAnnotationComposer a) f,
  ) {
    final $$PriceListEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.priceListEntries,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceListEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.priceListEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CatalogProductsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CatalogProductsTable,
          CatalogProduct,
          $$CatalogProductsTableFilterComposer,
          $$CatalogProductsTableOrderingComposer,
          $$CatalogProductsTableAnnotationComposer,
          $$CatalogProductsTableCreateCompanionBuilder,
          $$CatalogProductsTableUpdateCompanionBuilder,
          (CatalogProduct, $$CatalogProductsTableReferences),
          CatalogProduct,
          PrefetchHooks Function({
            bool productUnitsRefs,
            bool stockBalancesRefs,
            bool purchasePriceEventsRefs,
            bool latestProductPurchasePricesRefs,
            bool priceListEntriesRefs,
          })
        > {
  $$CatalogProductsTableTableManager(
    _$AppDatabase db,
    $CatalogProductsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatalogProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatalogProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatalogProductsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> normalizedName = const Value.absent(),
                Value<String> normalizedCode = const Value.absent(),
                Value<String> baseUnitCode = const Value.absent(),
                Value<int?> defaultPurchasePriceMinor = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> createdAtEpoch = const Value.absent(),
              }) => CatalogProductsCompanion(
                id: id,
                code: code,
                name: name,
                normalizedName: normalizedName,
                normalizedCode: normalizedCode,
                baseUnitCode: baseUnitCode,
                defaultPurchasePriceMinor: defaultPurchasePriceMinor,
                active: active,
                createdAtEpoch: createdAtEpoch,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                required String name,
                required String normalizedName,
                Value<String> normalizedCode = const Value.absent(),
                required String baseUnitCode,
                Value<int?> defaultPurchasePriceMinor = const Value.absent(),
                Value<bool> active = const Value.absent(),
                required int createdAtEpoch,
              }) => CatalogProductsCompanion.insert(
                id: id,
                code: code,
                name: name,
                normalizedName: normalizedName,
                normalizedCode: normalizedCode,
                baseUnitCode: baseUnitCode,
                defaultPurchasePriceMinor: defaultPurchasePriceMinor,
                active: active,
                createdAtEpoch: createdAtEpoch,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatalogProductsTable, CatalogProduct>(table),
                  $$CatalogProductsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                productUnitsRefs = false,
                stockBalancesRefs = false,
                purchasePriceEventsRefs = false,
                latestProductPurchasePricesRefs = false,
                priceListEntriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (productUnitsRefs) db.productUnits,
                    if (stockBalancesRefs) db.stockBalances,
                    if (purchasePriceEventsRefs) db.purchasePriceEvents,
                    if (latestProductPurchasePricesRefs)
                      db.latestProductPurchasePrices,
                    if (priceListEntriesRefs) db.priceListEntries,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (productUnitsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogProduct,
                          $CatalogProductsTable,
                          ProductUnit,
                          $ProductUnitsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatalogProductsTableReferences
                              ._productUnitsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).productUnitsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                      if (stockBalancesRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogProduct,
                          $CatalogProductsTable,
                          StockBalance,
                          $StockBalancesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatalogProductsTableReferences
                              ._stockBalancesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).stockBalancesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                      if (purchasePriceEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogProduct,
                          $CatalogProductsTable,
                          PurchasePriceEvent,
                          $PurchasePriceEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatalogProductsTableReferences
                              ._purchasePriceEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).purchasePriceEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                      if (latestProductPurchasePricesRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogProduct,
                          $CatalogProductsTable,
                          LatestProductPurchasePrice,
                          $LatestProductPurchasePricesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatalogProductsTableReferences
                              ._latestProductPurchasePricesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).latestProductPurchasePricesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                      if (priceListEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogProduct,
                          $CatalogProductsTable,
                          PriceListEntry,
                          $PriceListEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatalogProductsTableReferences
                              ._priceListEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).priceListEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CatalogProductsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CatalogProductsTable,
      CatalogProduct,
      $$CatalogProductsTableFilterComposer,
      $$CatalogProductsTableOrderingComposer,
      $$CatalogProductsTableAnnotationComposer,
      $$CatalogProductsTableCreateCompanionBuilder,
      $$CatalogProductsTableUpdateCompanionBuilder,
      (CatalogProduct, $$CatalogProductsTableReferences),
      CatalogProduct,
      PrefetchHooks Function({
        bool productUnitsRefs,
        bool stockBalancesRefs,
        bool purchasePriceEventsRefs,
        bool latestProductPurchasePricesRefs,
        bool priceListEntriesRefs,
      })
    >;
typedef $$ProductUnitsTableCreateCompanionBuilder =
    ProductUnitsCompanion Function({
      required int productId,
      required String unitCode,
      required int conversionNumerator,
      required int conversionDenominator,
      Value<bool> isBase,
      Value<bool> active,
      Value<int> rowid,
    });
typedef $$ProductUnitsTableUpdateCompanionBuilder =
    ProductUnitsCompanion Function({
      Value<int> productId,
      Value<String> unitCode,
      Value<int> conversionNumerator,
      Value<int> conversionDenominator,
      Value<bool> isBase,
      Value<bool> active,
      Value<int> rowid,
    });

final class $$ProductUnitsTableReferences
    extends BaseReferences<_$AppDatabase, $ProductUnitsTable, ProductUnit> {
  $$ProductUnitsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CatalogProductsTable _productIdTable(_$AppDatabase db) => db
      .catalogProducts
      .createAlias('product_units__product_id__catalog_products__id');

  $$CatalogProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('product_id')!;

    final manager = $$CatalogProductsTableTableManager(
      $_db,
      $_db.catalogProducts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProductUnitsTableFilterComposer
    extends Composer<_$AppDatabase, $ProductUnitsTable> {
  $$ProductUnitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get unitCode => $composableBuilder(
    column: $table.unitCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get conversionNumerator => $composableBuilder(
    column: $table.conversionNumerator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get conversionDenominator => $composableBuilder(
    column: $table.conversionDenominator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isBase => $composableBuilder(
    column: $table.isBase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  $$CatalogProductsTableFilterComposer get productId {
    final $$CatalogProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.catalogProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogProductsTableFilterComposer(
            $db: $db,
            $table: $db.catalogProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductUnitsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductUnitsTable> {
  $$ProductUnitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get unitCode => $composableBuilder(
    column: $table.unitCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get conversionNumerator => $composableBuilder(
    column: $table.conversionNumerator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get conversionDenominator => $composableBuilder(
    column: $table.conversionDenominator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBase => $composableBuilder(
    column: $table.isBase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  $$CatalogProductsTableOrderingComposer get productId {
    final $$CatalogProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.catalogProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogProductsTableOrderingComposer(
            $db: $db,
            $table: $db.catalogProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductUnitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductUnitsTable> {
  $$ProductUnitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get unitCode =>
      $composableBuilder(column: $table.unitCode, builder: (column) => column);

  GeneratedColumn<int> get conversionNumerator => $composableBuilder(
    column: $table.conversionNumerator,
    builder: (column) => column,
  );

  GeneratedColumn<int> get conversionDenominator => $composableBuilder(
    column: $table.conversionDenominator,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isBase =>
      $composableBuilder(column: $table.isBase, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  $$CatalogProductsTableAnnotationComposer get productId {
    final $$CatalogProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.catalogProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.catalogProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductUnitsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductUnitsTable,
          ProductUnit,
          $$ProductUnitsTableFilterComposer,
          $$ProductUnitsTableOrderingComposer,
          $$ProductUnitsTableAnnotationComposer,
          $$ProductUnitsTableCreateCompanionBuilder,
          $$ProductUnitsTableUpdateCompanionBuilder,
          (ProductUnit, $$ProductUnitsTableReferences),
          ProductUnit,
          PrefetchHooks Function({bool productId})
        > {
  $$ProductUnitsTableTableManager(_$AppDatabase db, $ProductUnitsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductUnitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductUnitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductUnitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> productId = const Value.absent(),
                Value<String> unitCode = const Value.absent(),
                Value<int> conversionNumerator = const Value.absent(),
                Value<int> conversionDenominator = const Value.absent(),
                Value<bool> isBase = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductUnitsCompanion(
                productId: productId,
                unitCode: unitCode,
                conversionNumerator: conversionNumerator,
                conversionDenominator: conversionDenominator,
                isBase: isBase,
                active: active,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int productId,
                required String unitCode,
                required int conversionNumerator,
                required int conversionDenominator,
                Value<bool> isBase = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductUnitsCompanion.insert(
                productId: productId,
                unitCode: unitCode,
                conversionNumerator: conversionNumerator,
                conversionDenominator: conversionDenominator,
                isBase: isBase,
                active: active,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductUnitsTable, ProductUnit>(table),
                  $$ProductUnitsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productId = false}) {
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
                    if (productId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.productId,
                        referencedTable: $$ProductUnitsTableReferences
                            ._productIdTable(db),
                        referencedColumn: $$ProductUnitsTableReferences
                            ._productIdTable(db)
                            .id,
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

typedef $$ProductUnitsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductUnitsTable,
      ProductUnit,
      $$ProductUnitsTableFilterComposer,
      $$ProductUnitsTableOrderingComposer,
      $$ProductUnitsTableAnnotationComposer,
      $$ProductUnitsTableCreateCompanionBuilder,
      $$ProductUnitsTableUpdateCompanionBuilder,
      (ProductUnit, $$ProductUnitsTableReferences),
      ProductUnit,
      PrefetchHooks Function({bool productId})
    >;
typedef $$CatalogPartiesTableCreateCompanionBuilder =
    CatalogPartiesCompanion Function({
      Value<int> id,
      required String code,
      required String name,
      required String normalizedName,
      Value<String> normalizedCode,
      required String kind,
      Value<String?> phone,
      Value<String?> address,
      Value<bool> active,
      required int createdAtEpoch,
    });
typedef $$CatalogPartiesTableUpdateCompanionBuilder =
    CatalogPartiesCompanion Function({
      Value<int> id,
      Value<String> code,
      Value<String> name,
      Value<String> normalizedName,
      Value<String> normalizedCode,
      Value<String> kind,
      Value<String?> phone,
      Value<String?> address,
      Value<bool> active,
      Value<int> createdAtEpoch,
    });

final class $$CatalogPartiesTableReferences
    extends BaseReferences<_$AppDatabase, $CatalogPartiesTable, CatalogParty> {
  $$CatalogPartiesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$PartyBalancesTable, List<PartyBalance>>
  _partyBalancesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.partyBalances,
    aliasName: 'catalog_parties__id__party_balances__party_id',
  );

  $$PartyBalancesTableProcessedTableManager get partyBalancesRefs {
    final manager = $$PartyBalancesTableTableManager(
      $_db,
      $_db.partyBalances,
    ).filter((f) => f.partyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_partyBalancesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DocumentSummariesTable, List<DocumentSummary>>
  _documentSummariesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.documentSummaries,
        aliasName: 'catalog_parties__id__document_summaries__party_id',
      );

  $$DocumentSummariesTableProcessedTableManager get documentSummariesRefs {
    final manager = $$DocumentSummariesTableTableManager(
      $_db,
      $_db.documentSummaries,
    ).filter((f) => f.partyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _documentSummariesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CatalogPartiesTableFilterComposer
    extends Composer<_$AppDatabase, $CatalogPartiesTable> {
  $$CatalogPartiesTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedCode => $composableBuilder(
    column: $table.normalizedCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> partyBalancesRefs(
    Expression<bool> Function($$PartyBalancesTableFilterComposer f) f,
  ) {
    final $$PartyBalancesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.partyBalances,
      getReferencedColumn: (t) => t.partyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PartyBalancesTableFilterComposer(
            $db: $db,
            $table: $db.partyBalances,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> documentSummariesRefs(
    Expression<bool> Function($$DocumentSummariesTableFilterComposer f) f,
  ) {
    final $$DocumentSummariesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.documentSummaries,
      getReferencedColumn: (t) => t.partyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentSummariesTableFilterComposer(
            $db: $db,
            $table: $db.documentSummaries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CatalogPartiesTableOrderingComposer
    extends Composer<_$AppDatabase, $CatalogPartiesTable> {
  $$CatalogPartiesTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedCode => $composableBuilder(
    column: $table.normalizedCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CatalogPartiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CatalogPartiesTable> {
  $$CatalogPartiesTableAnnotationComposer({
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

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get normalizedCode => $composableBuilder(
    column: $table.normalizedCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => column,
  );

  Expression<T> partyBalancesRefs<T extends Object>(
    Expression<T> Function($$PartyBalancesTableAnnotationComposer a) f,
  ) {
    final $$PartyBalancesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.partyBalances,
      getReferencedColumn: (t) => t.partyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PartyBalancesTableAnnotationComposer(
            $db: $db,
            $table: $db.partyBalances,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> documentSummariesRefs<T extends Object>(
    Expression<T> Function($$DocumentSummariesTableAnnotationComposer a) f,
  ) {
    final $$DocumentSummariesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.documentSummaries,
          getReferencedColumn: (t) => t.partyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DocumentSummariesTableAnnotationComposer(
                $db: $db,
                $table: $db.documentSummaries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CatalogPartiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CatalogPartiesTable,
          CatalogParty,
          $$CatalogPartiesTableFilterComposer,
          $$CatalogPartiesTableOrderingComposer,
          $$CatalogPartiesTableAnnotationComposer,
          $$CatalogPartiesTableCreateCompanionBuilder,
          $$CatalogPartiesTableUpdateCompanionBuilder,
          (CatalogParty, $$CatalogPartiesTableReferences),
          CatalogParty,
          PrefetchHooks Function({
            bool partyBalancesRefs,
            bool documentSummariesRefs,
          })
        > {
  $$CatalogPartiesTableTableManager(
    _$AppDatabase db,
    $CatalogPartiesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatalogPartiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatalogPartiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatalogPartiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> normalizedName = const Value.absent(),
                Value<String> normalizedCode = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> createdAtEpoch = const Value.absent(),
              }) => CatalogPartiesCompanion(
                id: id,
                code: code,
                name: name,
                normalizedName: normalizedName,
                normalizedCode: normalizedCode,
                kind: kind,
                phone: phone,
                address: address,
                active: active,
                createdAtEpoch: createdAtEpoch,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                required String name,
                required String normalizedName,
                Value<String> normalizedCode = const Value.absent(),
                required String kind,
                Value<String?> phone = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<bool> active = const Value.absent(),
                required int createdAtEpoch,
              }) => CatalogPartiesCompanion.insert(
                id: id,
                code: code,
                name: name,
                normalizedName: normalizedName,
                normalizedCode: normalizedCode,
                kind: kind,
                phone: phone,
                address: address,
                active: active,
                createdAtEpoch: createdAtEpoch,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatalogPartiesTable, CatalogParty>(table),
                  $$CatalogPartiesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({partyBalancesRefs = false, documentSummariesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (partyBalancesRefs) db.partyBalances,
                    if (documentSummariesRefs) db.documentSummaries,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (partyBalancesRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogParty,
                          $CatalogPartiesTable,
                          PartyBalance,
                          $PartyBalancesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatalogPartiesTableReferences
                              ._partyBalancesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogPartiesTableReferences(
                                db,
                                table,
                                p0,
                              ).partyBalancesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'party_id',
                          typedResults: items,
                        ),
                      if (documentSummariesRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogParty,
                          $CatalogPartiesTable,
                          DocumentSummary,
                          $DocumentSummariesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatalogPartiesTableReferences
                              ._documentSummariesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogPartiesTableReferences(
                                db,
                                table,
                                p0,
                              ).documentSummariesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'party_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CatalogPartiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CatalogPartiesTable,
      CatalogParty,
      $$CatalogPartiesTableFilterComposer,
      $$CatalogPartiesTableOrderingComposer,
      $$CatalogPartiesTableAnnotationComposer,
      $$CatalogPartiesTableCreateCompanionBuilder,
      $$CatalogPartiesTableUpdateCompanionBuilder,
      (CatalogParty, $$CatalogPartiesTableReferences),
      CatalogParty,
      PrefetchHooks Function({
        bool partyBalancesRefs,
        bool documentSummariesRefs,
      })
    >;
typedef $$CatalogStockLocationsTableCreateCompanionBuilder =
    CatalogStockLocationsCompanion Function({
      Value<int> id,
      required String code,
      required String name,
      Value<bool> isDefault,
      Value<bool> active,
    });
typedef $$CatalogStockLocationsTableUpdateCompanionBuilder =
    CatalogStockLocationsCompanion Function({
      Value<int> id,
      Value<String> code,
      Value<String> name,
      Value<bool> isDefault,
      Value<bool> active,
    });

final class $$CatalogStockLocationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CatalogStockLocationsTable,
          CatalogStockLocation
        > {
  $$CatalogStockLocationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$StockBalancesTable, List<StockBalance>>
  _stockBalancesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.stockBalances,
    aliasName: 'catalog_stock_locations__id__stock_balances__location_id',
  );

  $$StockBalancesTableProcessedTableManager get stockBalancesRefs {
    final manager = $$StockBalancesTableTableManager(
      $_db,
      $_db.stockBalances,
    ).filter((f) => f.locationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_stockBalancesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CatalogStockLocationsTableFilterComposer
    extends Composer<_$AppDatabase, $CatalogStockLocationsTable> {
  $$CatalogStockLocationsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> stockBalancesRefs(
    Expression<bool> Function($$StockBalancesTableFilterComposer f) f,
  ) {
    final $$StockBalancesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stockBalances,
      getReferencedColumn: (t) => t.locationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StockBalancesTableFilterComposer(
            $db: $db,
            $table: $db.stockBalances,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CatalogStockLocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $CatalogStockLocationsTable> {
  $$CatalogStockLocationsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CatalogStockLocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CatalogStockLocationsTable> {
  $$CatalogStockLocationsTableAnnotationComposer({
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

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  Expression<T> stockBalancesRefs<T extends Object>(
    Expression<T> Function($$StockBalancesTableAnnotationComposer a) f,
  ) {
    final $$StockBalancesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stockBalances,
      getReferencedColumn: (t) => t.locationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StockBalancesTableAnnotationComposer(
            $db: $db,
            $table: $db.stockBalances,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CatalogStockLocationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CatalogStockLocationsTable,
          CatalogStockLocation,
          $$CatalogStockLocationsTableFilterComposer,
          $$CatalogStockLocationsTableOrderingComposer,
          $$CatalogStockLocationsTableAnnotationComposer,
          $$CatalogStockLocationsTableCreateCompanionBuilder,
          $$CatalogStockLocationsTableUpdateCompanionBuilder,
          (CatalogStockLocation, $$CatalogStockLocationsTableReferences),
          CatalogStockLocation,
          PrefetchHooks Function({bool stockBalancesRefs})
        > {
  $$CatalogStockLocationsTableTableManager(
    _$AppDatabase db,
    $CatalogStockLocationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatalogStockLocationsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CatalogStockLocationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CatalogStockLocationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => CatalogStockLocationsCompanion(
                id: id,
                code: code,
                name: name,
                isDefault: isDefault,
                active: active,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                required String name,
                Value<bool> isDefault = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => CatalogStockLocationsCompanion.insert(
                id: id,
                code: code,
                name: name,
                isDefault: isDefault,
                active: active,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $CatalogStockLocationsTable,
                    CatalogStockLocation
                  >(table),
                  $$CatalogStockLocationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({stockBalancesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (stockBalancesRefs) db.stockBalances,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (stockBalancesRefs)
                    await $_getPrefetchedDataByColumns<
                      CatalogStockLocation,
                      $CatalogStockLocationsTable,
                      StockBalance,
                      $StockBalancesTable
                    >(
                      currentTable: table,
                      referencedTable: $$CatalogStockLocationsTableReferences
                          ._stockBalancesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CatalogStockLocationsTableReferences(
                            db,
                            table,
                            p0,
                          ).stockBalancesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'location_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CatalogStockLocationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CatalogStockLocationsTable,
      CatalogStockLocation,
      $$CatalogStockLocationsTableFilterComposer,
      $$CatalogStockLocationsTableOrderingComposer,
      $$CatalogStockLocationsTableAnnotationComposer,
      $$CatalogStockLocationsTableCreateCompanionBuilder,
      $$CatalogStockLocationsTableUpdateCompanionBuilder,
      (CatalogStockLocation, $$CatalogStockLocationsTableReferences),
      CatalogStockLocation,
      PrefetchHooks Function({bool stockBalancesRefs})
    >;
typedef $$StockBalancesTableCreateCompanionBuilder =
    StockBalancesCompanion Function({
      required int productId,
      required int locationId,
      required int quantityMilli,
      required int carryingCostMinor,
      required int sourceSequence,
      Value<int> rowid,
    });
typedef $$StockBalancesTableUpdateCompanionBuilder =
    StockBalancesCompanion Function({
      Value<int> productId,
      Value<int> locationId,
      Value<int> quantityMilli,
      Value<int> carryingCostMinor,
      Value<int> sourceSequence,
      Value<int> rowid,
    });

final class $$StockBalancesTableReferences
    extends BaseReferences<_$AppDatabase, $StockBalancesTable, StockBalance> {
  $$StockBalancesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CatalogProductsTable _productIdTable(_$AppDatabase db) => db
      .catalogProducts
      .createAlias('stock_balances__product_id__catalog_products__id');

  $$CatalogProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('product_id')!;

    final manager = $$CatalogProductsTableTableManager(
      $_db,
      $_db.catalogProducts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CatalogStockLocationsTable _locationIdTable(_$AppDatabase db) => db
      .catalogStockLocations
      .createAlias('stock_balances__location_id__catalog_stock_locations__id');

  $$CatalogStockLocationsTableProcessedTableManager get locationId {
    final $_column = $_itemColumn<int>('location_id')!;

    final manager = $$CatalogStockLocationsTableTableManager(
      $_db,
      $_db.catalogStockLocations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_locationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StockBalancesTableFilterComposer
    extends Composer<_$AppDatabase, $StockBalancesTable> {
  $$StockBalancesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get carryingCostMinor => $composableBuilder(
    column: $table.carryingCostMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceSequence => $composableBuilder(
    column: $table.sourceSequence,
    builder: (column) => ColumnFilters(column),
  );

  $$CatalogProductsTableFilterComposer get productId {
    final $$CatalogProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.catalogProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogProductsTableFilterComposer(
            $db: $db,
            $table: $db.catalogProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CatalogStockLocationsTableFilterComposer get locationId {
    final $$CatalogStockLocationsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.locationId,
          referencedTable: $db.catalogStockLocations,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CatalogStockLocationsTableFilterComposer(
                $db: $db,
                $table: $db.catalogStockLocations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$StockBalancesTableOrderingComposer
    extends Composer<_$AppDatabase, $StockBalancesTable> {
  $$StockBalancesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get carryingCostMinor => $composableBuilder(
    column: $table.carryingCostMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceSequence => $composableBuilder(
    column: $table.sourceSequence,
    builder: (column) => ColumnOrderings(column),
  );

  $$CatalogProductsTableOrderingComposer get productId {
    final $$CatalogProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.catalogProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogProductsTableOrderingComposer(
            $db: $db,
            $table: $db.catalogProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CatalogStockLocationsTableOrderingComposer get locationId {
    final $$CatalogStockLocationsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.locationId,
          referencedTable: $db.catalogStockLocations,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CatalogStockLocationsTableOrderingComposer(
                $db: $db,
                $table: $db.catalogStockLocations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$StockBalancesTableAnnotationComposer
    extends Composer<_$AppDatabase, $StockBalancesTable> {
  $$StockBalancesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get carryingCostMinor => $composableBuilder(
    column: $table.carryingCostMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sourceSequence => $composableBuilder(
    column: $table.sourceSequence,
    builder: (column) => column,
  );

  $$CatalogProductsTableAnnotationComposer get productId {
    final $$CatalogProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.catalogProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.catalogProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CatalogStockLocationsTableAnnotationComposer get locationId {
    final $$CatalogStockLocationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.locationId,
          referencedTable: $db.catalogStockLocations,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CatalogStockLocationsTableAnnotationComposer(
                $db: $db,
                $table: $db.catalogStockLocations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$StockBalancesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StockBalancesTable,
          StockBalance,
          $$StockBalancesTableFilterComposer,
          $$StockBalancesTableOrderingComposer,
          $$StockBalancesTableAnnotationComposer,
          $$StockBalancesTableCreateCompanionBuilder,
          $$StockBalancesTableUpdateCompanionBuilder,
          (StockBalance, $$StockBalancesTableReferences),
          StockBalance,
          PrefetchHooks Function({bool productId, bool locationId})
        > {
  $$StockBalancesTableTableManager(_$AppDatabase db, $StockBalancesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StockBalancesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StockBalancesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StockBalancesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> productId = const Value.absent(),
                Value<int> locationId = const Value.absent(),
                Value<int> quantityMilli = const Value.absent(),
                Value<int> carryingCostMinor = const Value.absent(),
                Value<int> sourceSequence = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StockBalancesCompanion(
                productId: productId,
                locationId: locationId,
                quantityMilli: quantityMilli,
                carryingCostMinor: carryingCostMinor,
                sourceSequence: sourceSequence,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int productId,
                required int locationId,
                required int quantityMilli,
                required int carryingCostMinor,
                required int sourceSequence,
                Value<int> rowid = const Value.absent(),
              }) => StockBalancesCompanion.insert(
                productId: productId,
                locationId: locationId,
                quantityMilli: quantityMilli,
                carryingCostMinor: carryingCostMinor,
                sourceSequence: sourceSequence,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StockBalancesTable, StockBalance>(table),
                  $$StockBalancesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productId = false, locationId = false}) {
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
                    if (productId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.productId,
                        referencedTable: $$StockBalancesTableReferences
                            ._productIdTable(db),
                        referencedColumn: $$StockBalancesTableReferences
                            ._productIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (locationId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.locationId,
                        referencedTable: $$StockBalancesTableReferences
                            ._locationIdTable(db),
                        referencedColumn: $$StockBalancesTableReferences
                            ._locationIdTable(db)
                            .id,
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

typedef $$StockBalancesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StockBalancesTable,
      StockBalance,
      $$StockBalancesTableFilterComposer,
      $$StockBalancesTableOrderingComposer,
      $$StockBalancesTableAnnotationComposer,
      $$StockBalancesTableCreateCompanionBuilder,
      $$StockBalancesTableUpdateCompanionBuilder,
      (StockBalance, $$StockBalancesTableReferences),
      StockBalance,
      PrefetchHooks Function({bool productId, bool locationId})
    >;
typedef $$PartyBalancesTableCreateCompanionBuilder =
    PartyBalancesCompanion Function({
      Value<int> partyId,
      Value<int> receivableMinor,
      Value<int> payableMinor,
      Value<int> creditMinor,
      required int sourceSequence,
    });
typedef $$PartyBalancesTableUpdateCompanionBuilder =
    PartyBalancesCompanion Function({
      Value<int> partyId,
      Value<int> receivableMinor,
      Value<int> payableMinor,
      Value<int> creditMinor,
      Value<int> sourceSequence,
    });

final class $$PartyBalancesTableReferences
    extends BaseReferences<_$AppDatabase, $PartyBalancesTable, PartyBalance> {
  $$PartyBalancesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CatalogPartiesTable _partyIdTable(_$AppDatabase db) => db
      .catalogParties
      .createAlias('party_balances__party_id__catalog_parties__id');

  $$CatalogPartiesTableProcessedTableManager get partyId {
    final $_column = $_itemColumn<int>('party_id')!;

    final manager = $$CatalogPartiesTableTableManager(
      $_db,
      $_db.catalogParties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_partyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PartyBalancesTableFilterComposer
    extends Composer<_$AppDatabase, $PartyBalancesTable> {
  $$PartyBalancesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get receivableMinor => $composableBuilder(
    column: $table.receivableMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get payableMinor => $composableBuilder(
    column: $table.payableMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creditMinor => $composableBuilder(
    column: $table.creditMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceSequence => $composableBuilder(
    column: $table.sourceSequence,
    builder: (column) => ColumnFilters(column),
  );

  $$CatalogPartiesTableFilterComposer get partyId {
    final $$CatalogPartiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.partyId,
      referencedTable: $db.catalogParties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogPartiesTableFilterComposer(
            $db: $db,
            $table: $db.catalogParties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PartyBalancesTableOrderingComposer
    extends Composer<_$AppDatabase, $PartyBalancesTable> {
  $$PartyBalancesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get receivableMinor => $composableBuilder(
    column: $table.receivableMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get payableMinor => $composableBuilder(
    column: $table.payableMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creditMinor => $composableBuilder(
    column: $table.creditMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceSequence => $composableBuilder(
    column: $table.sourceSequence,
    builder: (column) => ColumnOrderings(column),
  );

  $$CatalogPartiesTableOrderingComposer get partyId {
    final $$CatalogPartiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.partyId,
      referencedTable: $db.catalogParties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogPartiesTableOrderingComposer(
            $db: $db,
            $table: $db.catalogParties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PartyBalancesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PartyBalancesTable> {
  $$PartyBalancesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get receivableMinor => $composableBuilder(
    column: $table.receivableMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get payableMinor => $composableBuilder(
    column: $table.payableMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get creditMinor => $composableBuilder(
    column: $table.creditMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sourceSequence => $composableBuilder(
    column: $table.sourceSequence,
    builder: (column) => column,
  );

  $$CatalogPartiesTableAnnotationComposer get partyId {
    final $$CatalogPartiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.partyId,
      referencedTable: $db.catalogParties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogPartiesTableAnnotationComposer(
            $db: $db,
            $table: $db.catalogParties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PartyBalancesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PartyBalancesTable,
          PartyBalance,
          $$PartyBalancesTableFilterComposer,
          $$PartyBalancesTableOrderingComposer,
          $$PartyBalancesTableAnnotationComposer,
          $$PartyBalancesTableCreateCompanionBuilder,
          $$PartyBalancesTableUpdateCompanionBuilder,
          (PartyBalance, $$PartyBalancesTableReferences),
          PartyBalance,
          PrefetchHooks Function({bool partyId})
        > {
  $$PartyBalancesTableTableManager(_$AppDatabase db, $PartyBalancesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PartyBalancesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PartyBalancesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PartyBalancesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> partyId = const Value.absent(),
                Value<int> receivableMinor = const Value.absent(),
                Value<int> payableMinor = const Value.absent(),
                Value<int> creditMinor = const Value.absent(),
                Value<int> sourceSequence = const Value.absent(),
              }) => PartyBalancesCompanion(
                partyId: partyId,
                receivableMinor: receivableMinor,
                payableMinor: payableMinor,
                creditMinor: creditMinor,
                sourceSequence: sourceSequence,
              ),
          createCompanionCallback:
              ({
                Value<int> partyId = const Value.absent(),
                Value<int> receivableMinor = const Value.absent(),
                Value<int> payableMinor = const Value.absent(),
                Value<int> creditMinor = const Value.absent(),
                required int sourceSequence,
              }) => PartyBalancesCompanion.insert(
                partyId: partyId,
                receivableMinor: receivableMinor,
                payableMinor: payableMinor,
                creditMinor: creditMinor,
                sourceSequence: sourceSequence,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PartyBalancesTable, PartyBalance>(table),
                  $$PartyBalancesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({partyId = false}) {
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
                    if (partyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.partyId,
                        referencedTable: $$PartyBalancesTableReferences
                            ._partyIdTable(db),
                        referencedColumn: $$PartyBalancesTableReferences
                            ._partyIdTable(db)
                            .id,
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

typedef $$PartyBalancesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PartyBalancesTable,
      PartyBalance,
      $$PartyBalancesTableFilterComposer,
      $$PartyBalancesTableOrderingComposer,
      $$PartyBalancesTableAnnotationComposer,
      $$PartyBalancesTableCreateCompanionBuilder,
      $$PartyBalancesTableUpdateCompanionBuilder,
      (PartyBalance, $$PartyBalancesTableReferences),
      PartyBalance,
      PrefetchHooks Function({bool partyId})
    >;
typedef $$DocumentSummariesTableCreateCompanionBuilder =
    DocumentSummariesCompanion Function({
      Value<int> id,
      required String externalId,
      required String documentType,
      required int businessDate,
      required int effectiveAtEpoch,
      required int postingSequence,
      Value<int?> partyId,
      required int totalMinor,
      required String status,
    });
typedef $$DocumentSummariesTableUpdateCompanionBuilder =
    DocumentSummariesCompanion Function({
      Value<int> id,
      Value<String> externalId,
      Value<String> documentType,
      Value<int> businessDate,
      Value<int> effectiveAtEpoch,
      Value<int> postingSequence,
      Value<int?> partyId,
      Value<int> totalMinor,
      Value<String> status,
    });

final class $$DocumentSummariesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $DocumentSummariesTable,
          DocumentSummary
        > {
  $$DocumentSummariesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CatalogPartiesTable _partyIdTable(_$AppDatabase db) => db
      .catalogParties
      .createAlias('document_summaries__party_id__catalog_parties__id');

  $$CatalogPartiesTableProcessedTableManager? get partyId {
    final $_column = $_itemColumn<int>('party_id');
    if ($_column == null) return null;
    final manager = $$CatalogPartiesTableTableManager(
      $_db,
      $_db.catalogParties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_partyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DocumentSummariesTableFilterComposer
    extends Composer<_$AppDatabase, $DocumentSummariesTable> {
  $$DocumentSummariesTableFilterComposer({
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

  ColumnFilters<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get documentType => $composableBuilder(
    column: $table.documentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get effectiveAtEpoch => $composableBuilder(
    column: $table.effectiveAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get postingSequence => $composableBuilder(
    column: $table.postingSequence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalMinor => $composableBuilder(
    column: $table.totalMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$CatalogPartiesTableFilterComposer get partyId {
    final $$CatalogPartiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.partyId,
      referencedTable: $db.catalogParties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogPartiesTableFilterComposer(
            $db: $db,
            $table: $db.catalogParties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DocumentSummariesTableOrderingComposer
    extends Composer<_$AppDatabase, $DocumentSummariesTable> {
  $$DocumentSummariesTableOrderingComposer({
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

  ColumnOrderings<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get documentType => $composableBuilder(
    column: $table.documentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get effectiveAtEpoch => $composableBuilder(
    column: $table.effectiveAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get postingSequence => $composableBuilder(
    column: $table.postingSequence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalMinor => $composableBuilder(
    column: $table.totalMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$CatalogPartiesTableOrderingComposer get partyId {
    final $$CatalogPartiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.partyId,
      referencedTable: $db.catalogParties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogPartiesTableOrderingComposer(
            $db: $db,
            $table: $db.catalogParties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DocumentSummariesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DocumentSummariesTable> {
  $$DocumentSummariesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get documentType => $composableBuilder(
    column: $table.documentType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get effectiveAtEpoch => $composableBuilder(
    column: $table.effectiveAtEpoch,
    builder: (column) => column,
  );

  GeneratedColumn<int> get postingSequence => $composableBuilder(
    column: $table.postingSequence,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalMinor => $composableBuilder(
    column: $table.totalMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$CatalogPartiesTableAnnotationComposer get partyId {
    final $$CatalogPartiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.partyId,
      referencedTable: $db.catalogParties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogPartiesTableAnnotationComposer(
            $db: $db,
            $table: $db.catalogParties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DocumentSummariesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DocumentSummariesTable,
          DocumentSummary,
          $$DocumentSummariesTableFilterComposer,
          $$DocumentSummariesTableOrderingComposer,
          $$DocumentSummariesTableAnnotationComposer,
          $$DocumentSummariesTableCreateCompanionBuilder,
          $$DocumentSummariesTableUpdateCompanionBuilder,
          (DocumentSummary, $$DocumentSummariesTableReferences),
          DocumentSummary,
          PrefetchHooks Function({bool partyId})
        > {
  $$DocumentSummariesTableTableManager(
    _$AppDatabase db,
    $DocumentSummariesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentSummariesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DocumentSummariesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DocumentSummariesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> externalId = const Value.absent(),
                Value<String> documentType = const Value.absent(),
                Value<int> businessDate = const Value.absent(),
                Value<int> effectiveAtEpoch = const Value.absent(),
                Value<int> postingSequence = const Value.absent(),
                Value<int?> partyId = const Value.absent(),
                Value<int> totalMinor = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => DocumentSummariesCompanion(
                id: id,
                externalId: externalId,
                documentType: documentType,
                businessDate: businessDate,
                effectiveAtEpoch: effectiveAtEpoch,
                postingSequence: postingSequence,
                partyId: partyId,
                totalMinor: totalMinor,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String externalId,
                required String documentType,
                required int businessDate,
                required int effectiveAtEpoch,
                required int postingSequence,
                Value<int?> partyId = const Value.absent(),
                required int totalMinor,
                required String status,
              }) => DocumentSummariesCompanion.insert(
                id: id,
                externalId: externalId,
                documentType: documentType,
                businessDate: businessDate,
                effectiveAtEpoch: effectiveAtEpoch,
                postingSequence: postingSequence,
                partyId: partyId,
                totalMinor: totalMinor,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DocumentSummariesTable, DocumentSummary>(table),
                  $$DocumentSummariesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({partyId = false}) {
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
                    if (partyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.partyId,
                        referencedTable: $$DocumentSummariesTableReferences
                            ._partyIdTable(db),
                        referencedColumn: $$DocumentSummariesTableReferences
                            ._partyIdTable(db)
                            .id,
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

typedef $$DocumentSummariesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DocumentSummariesTable,
      DocumentSummary,
      $$DocumentSummariesTableFilterComposer,
      $$DocumentSummariesTableOrderingComposer,
      $$DocumentSummariesTableAnnotationComposer,
      $$DocumentSummariesTableCreateCompanionBuilder,
      $$DocumentSummariesTableUpdateCompanionBuilder,
      (DocumentSummary, $$DocumentSummariesTableReferences),
      DocumentSummary,
      PrefetchHooks Function({bool partyId})
    >;
typedef $$OperationReceiptsTableCreateCompanionBuilder =
    OperationReceiptsCompanion Function({
      required String operationId,
      required String payloadHash,
      required String resultCode,
      required int resultCount,
      required String status,
      required int createdAtEpoch,
      Value<int?> committedAtEpoch,
      Value<int> rowid,
    });
typedef $$OperationReceiptsTableUpdateCompanionBuilder =
    OperationReceiptsCompanion Function({
      Value<String> operationId,
      Value<String> payloadHash,
      Value<String> resultCode,
      Value<int> resultCount,
      Value<String> status,
      Value<int> createdAtEpoch,
      Value<int?> committedAtEpoch,
      Value<int> rowid,
    });

final class $$OperationReceiptsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $OperationReceiptsTable,
          OperationReceipt
        > {
  $$OperationReceiptsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $PurchasePriceEventsTable,
    List<PurchasePriceEvent>
  >
  _purchasePriceEventsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.purchasePriceEvents,
        aliasName: 'operation_receipts__operation_id__purchase_price_events__source_operation_id',
      );

  $$PurchasePriceEventsTableProcessedTableManager get purchasePriceEventsRefs {
    final manager =
        $$PurchasePriceEventsTableTableManager(
          $_db,
          $_db.purchasePriceEvents,
        ).filter(
          (f) => f.sourceOperationId.operationId.sqlEquals(
            $_itemColumn<String>('operation_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _purchasePriceEventsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$OperationReceiptsTableFilterComposer
    extends Composer<_$AppDatabase, $OperationReceiptsTable> {
  $$OperationReceiptsTableFilterComposer({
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

  ColumnFilters<int> get resultCount => $composableBuilder(
    column: $table.resultCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get committedAtEpoch => $composableBuilder(
    column: $table.committedAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> purchasePriceEventsRefs(
    Expression<bool> Function($$PurchasePriceEventsTableFilterComposer f) f,
  ) {
    final $$PurchasePriceEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.operationId,
      referencedTable: $db.purchasePriceEvents,
      getReferencedColumn: (t) => t.sourceOperationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasePriceEventsTableFilterComposer(
            $db: $db,
            $table: $db.purchasePriceEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OperationReceiptsTableOrderingComposer
    extends Composer<_$AppDatabase, $OperationReceiptsTable> {
  $$OperationReceiptsTableOrderingComposer({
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

  ColumnOrderings<int> get resultCount => $composableBuilder(
    column: $table.resultCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get committedAtEpoch => $composableBuilder(
    column: $table.committedAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OperationReceiptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OperationReceiptsTable> {
  $$OperationReceiptsTableAnnotationComposer({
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

  GeneratedColumn<int> get resultCount => $composableBuilder(
    column: $table.resultCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => column,
  );

  GeneratedColumn<int> get committedAtEpoch => $composableBuilder(
    column: $table.committedAtEpoch,
    builder: (column) => column,
  );

  Expression<T> purchasePriceEventsRefs<T extends Object>(
    Expression<T> Function($$PurchasePriceEventsTableAnnotationComposer a) f,
  ) {
    final $$PurchasePriceEventsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.operationId,
          referencedTable: $db.purchasePriceEvents,
          getReferencedColumn: (t) => t.sourceOperationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchasePriceEventsTableAnnotationComposer(
                $db: $db,
                $table: $db.purchasePriceEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$OperationReceiptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OperationReceiptsTable,
          OperationReceipt,
          $$OperationReceiptsTableFilterComposer,
          $$OperationReceiptsTableOrderingComposer,
          $$OperationReceiptsTableAnnotationComposer,
          $$OperationReceiptsTableCreateCompanionBuilder,
          $$OperationReceiptsTableUpdateCompanionBuilder,
          (OperationReceipt, $$OperationReceiptsTableReferences),
          OperationReceipt,
          PrefetchHooks Function({bool purchasePriceEventsRefs})
        > {
  $$OperationReceiptsTableTableManager(
    _$AppDatabase db,
    $OperationReceiptsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OperationReceiptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OperationReceiptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OperationReceiptsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> operationId = const Value.absent(),
                Value<String> payloadHash = const Value.absent(),
                Value<String> resultCode = const Value.absent(),
                Value<int> resultCount = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> createdAtEpoch = const Value.absent(),
                Value<int?> committedAtEpoch = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OperationReceiptsCompanion(
                operationId: operationId,
                payloadHash: payloadHash,
                resultCode: resultCode,
                resultCount: resultCount,
                status: status,
                createdAtEpoch: createdAtEpoch,
                committedAtEpoch: committedAtEpoch,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String operationId,
                required String payloadHash,
                required String resultCode,
                required int resultCount,
                required String status,
                required int createdAtEpoch,
                Value<int?> committedAtEpoch = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OperationReceiptsCompanion.insert(
                operationId: operationId,
                payloadHash: payloadHash,
                resultCode: resultCode,
                resultCount: resultCount,
                status: status,
                createdAtEpoch: createdAtEpoch,
                committedAtEpoch: committedAtEpoch,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OperationReceiptsTable, OperationReceipt>(table),
                  $$OperationReceiptsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({purchasePriceEventsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (purchasePriceEventsRefs) db.purchasePriceEvents,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (purchasePriceEventsRefs)
                    await $_getPrefetchedDataByColumns<
                      OperationReceipt,
                      $OperationReceiptsTable,
                      PurchasePriceEvent,
                      $PurchasePriceEventsTable
                    >(
                      currentTable: table,
                      referencedTable: $$OperationReceiptsTableReferences
                          ._purchasePriceEventsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$OperationReceiptsTableReferences(
                            db,
                            table,
                            p0,
                          ).purchasePriceEventsRefs,
                      currentColumn: 'operation_id',
                      referencedColumn: 'source_operation_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$OperationReceiptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OperationReceiptsTable,
      OperationReceipt,
      $$OperationReceiptsTableFilterComposer,
      $$OperationReceiptsTableOrderingComposer,
      $$OperationReceiptsTableAnnotationComposer,
      $$OperationReceiptsTableCreateCompanionBuilder,
      $$OperationReceiptsTableUpdateCompanionBuilder,
      (OperationReceipt, $$OperationReceiptsTableReferences),
      OperationReceipt,
      PrefetchHooks Function({bool purchasePriceEventsRefs})
    >;
typedef $$PurchasePriceEventsTableCreateCompanionBuilder =
    PurchasePriceEventsCompanion Function({
      Value<int> id,
      required int productId,
      required String sourceOperationId,
      required String sourceLineId,
      required String unitCode,
      required String currencyCode,
      Value<int> conversionNumerator,
      Value<int> conversionDenominator,
      Value<int> baseUnitPriceNumeratorMinor,
      Value<int> baseUnitPriceDenominator,
      Value<bool> isCommercial,
      required int actualUnitPriceMinor,
      required int lineNetAmountMinor,
      required int receivedQuantityMilli,
      required int businessDate,
      required int effectiveAtEpoch,
      required int postingSequence,
      required int postedAtEpoch,
      Value<int?> reversedAtEpoch,
    });
typedef $$PurchasePriceEventsTableUpdateCompanionBuilder =
    PurchasePriceEventsCompanion Function({
      Value<int> id,
      Value<int> productId,
      Value<String> sourceOperationId,
      Value<String> sourceLineId,
      Value<String> unitCode,
      Value<String> currencyCode,
      Value<int> conversionNumerator,
      Value<int> conversionDenominator,
      Value<int> baseUnitPriceNumeratorMinor,
      Value<int> baseUnitPriceDenominator,
      Value<bool> isCommercial,
      Value<int> actualUnitPriceMinor,
      Value<int> lineNetAmountMinor,
      Value<int> receivedQuantityMilli,
      Value<int> businessDate,
      Value<int> effectiveAtEpoch,
      Value<int> postingSequence,
      Value<int> postedAtEpoch,
      Value<int?> reversedAtEpoch,
    });

final class $$PurchasePriceEventsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PurchasePriceEventsTable,
          PurchasePriceEvent
        > {
  $$PurchasePriceEventsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CatalogProductsTable _productIdTable(_$AppDatabase db) => db
      .catalogProducts
      .createAlias('purchase_price_events__product_id__catalog_products__id');

  $$CatalogProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('product_id')!;

    final manager = $$CatalogProductsTableTableManager(
      $_db,
      $_db.catalogProducts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $OperationReceiptsTable _sourceOperationIdTable(_$AppDatabase db) =>
      db.operationReceipts.createAlias(
        'purchase_price_events__source_operation_id__operation_receipts__operation_id',
      );

  $$OperationReceiptsTableProcessedTableManager get sourceOperationId {
    final $_column = $_itemColumn<String>('source_operation_id')!;

    final manager = $$OperationReceiptsTableTableManager(
      $_db,
      $_db.operationReceipts,
    ).filter((f) => f.operationId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceOperationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $PurchasePriceReversalsTable,
    List<PurchasePriceReversal>
  >
  _purchasePriceReversalsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.purchasePriceReversals,
    aliasName:
        'purchase_price_events__id__purchase_price_reversals__source_event_id',
  );

  $$PurchasePriceReversalsTableProcessedTableManager
  get purchasePriceReversalsRefs {
    final manager = $$PurchasePriceReversalsTableTableManager(
      $_db,
      $_db.purchasePriceReversals,
    ).filter((f) => f.sourceEventId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _purchasePriceReversalsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $LatestProductPurchasePricesTable,
    List<LatestProductPurchasePrice>
  >
  _latestProductPurchasePricesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.latestProductPurchasePrices,
        aliasName: 'purchase_price_events__id__latest_product_purchase_prices__source_event_id',
      );

  $$LatestProductPurchasePricesTableProcessedTableManager
  get latestProductPurchasePricesRefs {
    final manager = $$LatestProductPurchasePricesTableTableManager(
      $_db,
      $_db.latestProductPurchasePrices,
    ).filter((f) => f.sourceEventId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _latestProductPurchasePricesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PurchasePriceEventsTableFilterComposer
    extends Composer<_$AppDatabase, $PurchasePriceEventsTable> {
  $$PurchasePriceEventsTableFilterComposer({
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

  ColumnFilters<String> get sourceLineId => $composableBuilder(
    column: $table.sourceLineId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitCode => $composableBuilder(
    column: $table.unitCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get conversionNumerator => $composableBuilder(
    column: $table.conversionNumerator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get conversionDenominator => $composableBuilder(
    column: $table.conversionDenominator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseUnitPriceNumeratorMinor => $composableBuilder(
    column: $table.baseUnitPriceNumeratorMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseUnitPriceDenominator => $composableBuilder(
    column: $table.baseUnitPriceDenominator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCommercial => $composableBuilder(
    column: $table.isCommercial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualUnitPriceMinor => $composableBuilder(
    column: $table.actualUnitPriceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lineNetAmountMinor => $composableBuilder(
    column: $table.lineNetAmountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get receivedQuantityMilli => $composableBuilder(
    column: $table.receivedQuantityMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get effectiveAtEpoch => $composableBuilder(
    column: $table.effectiveAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get postingSequence => $composableBuilder(
    column: $table.postingSequence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get postedAtEpoch => $composableBuilder(
    column: $table.postedAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reversedAtEpoch => $composableBuilder(
    column: $table.reversedAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  $$CatalogProductsTableFilterComposer get productId {
    final $$CatalogProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.catalogProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogProductsTableFilterComposer(
            $db: $db,
            $table: $db.catalogProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OperationReceiptsTableFilterComposer get sourceOperationId {
    final $$OperationReceiptsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceOperationId,
      referencedTable: $db.operationReceipts,
      getReferencedColumn: (t) => t.operationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OperationReceiptsTableFilterComposer(
            $db: $db,
            $table: $db.operationReceipts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> purchasePriceReversalsRefs(
    Expression<bool> Function($$PurchasePriceReversalsTableFilterComposer f) f,
  ) {
    final $$PurchasePriceReversalsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.purchasePriceReversals,
          getReferencedColumn: (t) => t.sourceEventId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchasePriceReversalsTableFilterComposer(
                $db: $db,
                $table: $db.purchasePriceReversals,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> latestProductPurchasePricesRefs(
    Expression<bool> Function(
      $$LatestProductPurchasePricesTableFilterComposer f,
    )
    f,
  ) {
    final $$LatestProductPurchasePricesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.latestProductPurchasePrices,
          getReferencedColumn: (t) => t.sourceEventId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LatestProductPurchasePricesTableFilterComposer(
                $db: $db,
                $table: $db.latestProductPurchasePrices,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PurchasePriceEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $PurchasePriceEventsTable> {
  $$PurchasePriceEventsTableOrderingComposer({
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

  ColumnOrderings<String> get sourceLineId => $composableBuilder(
    column: $table.sourceLineId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitCode => $composableBuilder(
    column: $table.unitCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get conversionNumerator => $composableBuilder(
    column: $table.conversionNumerator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get conversionDenominator => $composableBuilder(
    column: $table.conversionDenominator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseUnitPriceNumeratorMinor => $composableBuilder(
    column: $table.baseUnitPriceNumeratorMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseUnitPriceDenominator => $composableBuilder(
    column: $table.baseUnitPriceDenominator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCommercial => $composableBuilder(
    column: $table.isCommercial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualUnitPriceMinor => $composableBuilder(
    column: $table.actualUnitPriceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lineNetAmountMinor => $composableBuilder(
    column: $table.lineNetAmountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get receivedQuantityMilli => $composableBuilder(
    column: $table.receivedQuantityMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get effectiveAtEpoch => $composableBuilder(
    column: $table.effectiveAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get postingSequence => $composableBuilder(
    column: $table.postingSequence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get postedAtEpoch => $composableBuilder(
    column: $table.postedAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reversedAtEpoch => $composableBuilder(
    column: $table.reversedAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  $$CatalogProductsTableOrderingComposer get productId {
    final $$CatalogProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.catalogProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogProductsTableOrderingComposer(
            $db: $db,
            $table: $db.catalogProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OperationReceiptsTableOrderingComposer get sourceOperationId {
    final $$OperationReceiptsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceOperationId,
      referencedTable: $db.operationReceipts,
      getReferencedColumn: (t) => t.operationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OperationReceiptsTableOrderingComposer(
            $db: $db,
            $table: $db.operationReceipts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PurchasePriceEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PurchasePriceEventsTable> {
  $$PurchasePriceEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sourceLineId => $composableBuilder(
    column: $table.sourceLineId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitCode =>
      $composableBuilder(column: $table.unitCode, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get conversionNumerator => $composableBuilder(
    column: $table.conversionNumerator,
    builder: (column) => column,
  );

  GeneratedColumn<int> get conversionDenominator => $composableBuilder(
    column: $table.conversionDenominator,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseUnitPriceNumeratorMinor => $composableBuilder(
    column: $table.baseUnitPriceNumeratorMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseUnitPriceDenominator => $composableBuilder(
    column: $table.baseUnitPriceDenominator,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCommercial => $composableBuilder(
    column: $table.isCommercial,
    builder: (column) => column,
  );

  GeneratedColumn<int> get actualUnitPriceMinor => $composableBuilder(
    column: $table.actualUnitPriceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lineNetAmountMinor => $composableBuilder(
    column: $table.lineNetAmountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get receivedQuantityMilli => $composableBuilder(
    column: $table.receivedQuantityMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get effectiveAtEpoch => $composableBuilder(
    column: $table.effectiveAtEpoch,
    builder: (column) => column,
  );

  GeneratedColumn<int> get postingSequence => $composableBuilder(
    column: $table.postingSequence,
    builder: (column) => column,
  );

  GeneratedColumn<int> get postedAtEpoch => $composableBuilder(
    column: $table.postedAtEpoch,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reversedAtEpoch => $composableBuilder(
    column: $table.reversedAtEpoch,
    builder: (column) => column,
  );

  $$CatalogProductsTableAnnotationComposer get productId {
    final $$CatalogProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.catalogProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.catalogProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OperationReceiptsTableAnnotationComposer get sourceOperationId {
    final $$OperationReceiptsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sourceOperationId,
          referencedTable: $db.operationReceipts,
          getReferencedColumn: (t) => t.operationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$OperationReceiptsTableAnnotationComposer(
                $db: $db,
                $table: $db.operationReceipts,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> purchasePriceReversalsRefs<T extends Object>(
    Expression<T> Function($$PurchasePriceReversalsTableAnnotationComposer a) f,
  ) {
    final $$PurchasePriceReversalsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.purchasePriceReversals,
          getReferencedColumn: (t) => t.sourceEventId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchasePriceReversalsTableAnnotationComposer(
                $db: $db,
                $table: $db.purchasePriceReversals,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> latestProductPurchasePricesRefs<T extends Object>(
    Expression<T> Function(
      $$LatestProductPurchasePricesTableAnnotationComposer a,
    )
    f,
  ) {
    final $$LatestProductPurchasePricesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.latestProductPurchasePrices,
          getReferencedColumn: (t) => t.sourceEventId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LatestProductPurchasePricesTableAnnotationComposer(
                $db: $db,
                $table: $db.latestProductPurchasePrices,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PurchasePriceEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PurchasePriceEventsTable,
          PurchasePriceEvent,
          $$PurchasePriceEventsTableFilterComposer,
          $$PurchasePriceEventsTableOrderingComposer,
          $$PurchasePriceEventsTableAnnotationComposer,
          $$PurchasePriceEventsTableCreateCompanionBuilder,
          $$PurchasePriceEventsTableUpdateCompanionBuilder,
          (PurchasePriceEvent, $$PurchasePriceEventsTableReferences),
          PurchasePriceEvent,
          PrefetchHooks Function({
            bool productId,
            bool sourceOperationId,
            bool purchasePriceReversalsRefs,
            bool latestProductPurchasePricesRefs,
          })
        > {
  $$PurchasePriceEventsTableTableManager(
    _$AppDatabase db,
    $PurchasePriceEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PurchasePriceEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PurchasePriceEventsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PurchasePriceEventsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<String> sourceOperationId = const Value.absent(),
                Value<String> sourceLineId = const Value.absent(),
                Value<String> unitCode = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<int> conversionNumerator = const Value.absent(),
                Value<int> conversionDenominator = const Value.absent(),
                Value<int> baseUnitPriceNumeratorMinor = const Value.absent(),
                Value<int> baseUnitPriceDenominator = const Value.absent(),
                Value<bool> isCommercial = const Value.absent(),
                Value<int> actualUnitPriceMinor = const Value.absent(),
                Value<int> lineNetAmountMinor = const Value.absent(),
                Value<int> receivedQuantityMilli = const Value.absent(),
                Value<int> businessDate = const Value.absent(),
                Value<int> effectiveAtEpoch = const Value.absent(),
                Value<int> postingSequence = const Value.absent(),
                Value<int> postedAtEpoch = const Value.absent(),
                Value<int?> reversedAtEpoch = const Value.absent(),
              }) => PurchasePriceEventsCompanion(
                id: id,
                productId: productId,
                sourceOperationId: sourceOperationId,
                sourceLineId: sourceLineId,
                unitCode: unitCode,
                currencyCode: currencyCode,
                conversionNumerator: conversionNumerator,
                conversionDenominator: conversionDenominator,
                baseUnitPriceNumeratorMinor: baseUnitPriceNumeratorMinor,
                baseUnitPriceDenominator: baseUnitPriceDenominator,
                isCommercial: isCommercial,
                actualUnitPriceMinor: actualUnitPriceMinor,
                lineNetAmountMinor: lineNetAmountMinor,
                receivedQuantityMilli: receivedQuantityMilli,
                businessDate: businessDate,
                effectiveAtEpoch: effectiveAtEpoch,
                postingSequence: postingSequence,
                postedAtEpoch: postedAtEpoch,
                reversedAtEpoch: reversedAtEpoch,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int productId,
                required String sourceOperationId,
                required String sourceLineId,
                required String unitCode,
                required String currencyCode,
                Value<int> conversionNumerator = const Value.absent(),
                Value<int> conversionDenominator = const Value.absent(),
                Value<int> baseUnitPriceNumeratorMinor = const Value.absent(),
                Value<int> baseUnitPriceDenominator = const Value.absent(),
                Value<bool> isCommercial = const Value.absent(),
                required int actualUnitPriceMinor,
                required int lineNetAmountMinor,
                required int receivedQuantityMilli,
                required int businessDate,
                required int effectiveAtEpoch,
                required int postingSequence,
                required int postedAtEpoch,
                Value<int?> reversedAtEpoch = const Value.absent(),
              }) => PurchasePriceEventsCompanion.insert(
                id: id,
                productId: productId,
                sourceOperationId: sourceOperationId,
                sourceLineId: sourceLineId,
                unitCode: unitCode,
                currencyCode: currencyCode,
                conversionNumerator: conversionNumerator,
                conversionDenominator: conversionDenominator,
                baseUnitPriceNumeratorMinor: baseUnitPriceNumeratorMinor,
                baseUnitPriceDenominator: baseUnitPriceDenominator,
                isCommercial: isCommercial,
                actualUnitPriceMinor: actualUnitPriceMinor,
                lineNetAmountMinor: lineNetAmountMinor,
                receivedQuantityMilli: receivedQuantityMilli,
                businessDate: businessDate,
                effectiveAtEpoch: effectiveAtEpoch,
                postingSequence: postingSequence,
                postedAtEpoch: postedAtEpoch,
                reversedAtEpoch: reversedAtEpoch,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PurchasePriceEventsTable, PurchasePriceEvent>(
                    table,
                  ),
                  $$PurchasePriceEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                productId = false,
                sourceOperationId = false,
                purchasePriceReversalsRefs = false,
                latestProductPurchasePricesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (purchasePriceReversalsRefs) db.purchasePriceReversals,
                    if (latestProductPurchasePricesRefs)
                      db.latestProductPurchasePrices,
                  ],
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
                        if (productId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.productId,
                            referencedTable:
                                $$PurchasePriceEventsTableReferences
                                    ._productIdTable(db),
                            referencedColumn:
                                $$PurchasePriceEventsTableReferences
                                    ._productIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (sourceOperationId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.sourceOperationId,
                            referencedTable:
                                $$PurchasePriceEventsTableReferences
                                    ._sourceOperationIdTable(db),
                            referencedColumn:
                                $$PurchasePriceEventsTableReferences
                                    ._sourceOperationIdTable(db)
                                    .operationId,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (purchasePriceReversalsRefs)
                        await $_getPrefetchedDataByColumns<
                          PurchasePriceEvent,
                          $PurchasePriceEventsTable,
                          PurchasePriceReversal,
                          $PurchasePriceReversalsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PurchasePriceEventsTableReferences
                              ._purchasePriceReversalsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PurchasePriceEventsTableReferences(
                                db,
                                table,
                                p0,
                              ).purchasePriceReversalsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'source_event_id',
                          typedResults: items,
                        ),
                      if (latestProductPurchasePricesRefs)
                        await $_getPrefetchedDataByColumns<
                          PurchasePriceEvent,
                          $PurchasePriceEventsTable,
                          LatestProductPurchasePrice,
                          $LatestProductPurchasePricesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PurchasePriceEventsTableReferences
                              ._latestProductPurchasePricesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PurchasePriceEventsTableReferences(
                                db,
                                table,
                                p0,
                              ).latestProductPurchasePricesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'source_event_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PurchasePriceEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PurchasePriceEventsTable,
      PurchasePriceEvent,
      $$PurchasePriceEventsTableFilterComposer,
      $$PurchasePriceEventsTableOrderingComposer,
      $$PurchasePriceEventsTableAnnotationComposer,
      $$PurchasePriceEventsTableCreateCompanionBuilder,
      $$PurchasePriceEventsTableUpdateCompanionBuilder,
      (PurchasePriceEvent, $$PurchasePriceEventsTableReferences),
      PurchasePriceEvent,
      PrefetchHooks Function({
        bool productId,
        bool sourceOperationId,
        bool purchasePriceReversalsRefs,
        bool latestProductPurchasePricesRefs,
      })
    >;
typedef $$PurchasePriceReversalsTableCreateCompanionBuilder =
    PurchasePriceReversalsCompanion Function({
      Value<int> id,
      required int sourceEventId,
      required int reversedAtEpoch,
      Value<String> reason,
    });
typedef $$PurchasePriceReversalsTableUpdateCompanionBuilder =
    PurchasePriceReversalsCompanion Function({
      Value<int> id,
      Value<int> sourceEventId,
      Value<int> reversedAtEpoch,
      Value<String> reason,
    });

final class $$PurchasePriceReversalsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PurchasePriceReversalsTable,
          PurchasePriceReversal
        > {
  $$PurchasePriceReversalsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PurchasePriceEventsTable _sourceEventIdTable(_$AppDatabase db) =>
      db.purchasePriceEvents.createAlias(
        'purchase_price_reversals__source_event_id__purchase_price_events__id',
      );

  $$PurchasePriceEventsTableProcessedTableManager get sourceEventId {
    final $_column = $_itemColumn<int>('source_event_id')!;

    final manager = $$PurchasePriceEventsTableTableManager(
      $_db,
      $_db.purchasePriceEvents,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceEventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PurchasePriceReversalsTableFilterComposer
    extends Composer<_$AppDatabase, $PurchasePriceReversalsTable> {
  $$PurchasePriceReversalsTableFilterComposer({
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

  ColumnFilters<int> get reversedAtEpoch => $composableBuilder(
    column: $table.reversedAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  $$PurchasePriceEventsTableFilterComposer get sourceEventId {
    final $$PurchasePriceEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceEventId,
      referencedTable: $db.purchasePriceEvents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasePriceEventsTableFilterComposer(
            $db: $db,
            $table: $db.purchasePriceEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PurchasePriceReversalsTableOrderingComposer
    extends Composer<_$AppDatabase, $PurchasePriceReversalsTable> {
  $$PurchasePriceReversalsTableOrderingComposer({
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

  ColumnOrderings<int> get reversedAtEpoch => $composableBuilder(
    column: $table.reversedAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  $$PurchasePriceEventsTableOrderingComposer get sourceEventId {
    final $$PurchasePriceEventsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sourceEventId,
          referencedTable: $db.purchasePriceEvents,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchasePriceEventsTableOrderingComposer(
                $db: $db,
                $table: $db.purchasePriceEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PurchasePriceReversalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PurchasePriceReversalsTable> {
  $$PurchasePriceReversalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get reversedAtEpoch => $composableBuilder(
    column: $table.reversedAtEpoch,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  $$PurchasePriceEventsTableAnnotationComposer get sourceEventId {
    final $$PurchasePriceEventsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sourceEventId,
          referencedTable: $db.purchasePriceEvents,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchasePriceEventsTableAnnotationComposer(
                $db: $db,
                $table: $db.purchasePriceEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PurchasePriceReversalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PurchasePriceReversalsTable,
          PurchasePriceReversal,
          $$PurchasePriceReversalsTableFilterComposer,
          $$PurchasePriceReversalsTableOrderingComposer,
          $$PurchasePriceReversalsTableAnnotationComposer,
          $$PurchasePriceReversalsTableCreateCompanionBuilder,
          $$PurchasePriceReversalsTableUpdateCompanionBuilder,
          (PurchasePriceReversal, $$PurchasePriceReversalsTableReferences),
          PurchasePriceReversal,
          PrefetchHooks Function({bool sourceEventId})
        > {
  $$PurchasePriceReversalsTableTableManager(
    _$AppDatabase db,
    $PurchasePriceReversalsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PurchasePriceReversalsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PurchasePriceReversalsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PurchasePriceReversalsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> sourceEventId = const Value.absent(),
                Value<int> reversedAtEpoch = const Value.absent(),
                Value<String> reason = const Value.absent(),
              }) => PurchasePriceReversalsCompanion(
                id: id,
                sourceEventId: sourceEventId,
                reversedAtEpoch: reversedAtEpoch,
                reason: reason,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int sourceEventId,
                required int reversedAtEpoch,
                Value<String> reason = const Value.absent(),
              }) => PurchasePriceReversalsCompanion.insert(
                id: id,
                sourceEventId: sourceEventId,
                reversedAtEpoch: reversedAtEpoch,
                reason: reason,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $PurchasePriceReversalsTable,
                    PurchasePriceReversal
                  >(table),
                  $$PurchasePriceReversalsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sourceEventId = false}) {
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
                    if (sourceEventId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sourceEventId,
                        referencedTable: $$PurchasePriceReversalsTableReferences
                            ._sourceEventIdTable(db),
                        referencedColumn:
                            $$PurchasePriceReversalsTableReferences
                                ._sourceEventIdTable(db)
                                .id,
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

typedef $$PurchasePriceReversalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PurchasePriceReversalsTable,
      PurchasePriceReversal,
      $$PurchasePriceReversalsTableFilterComposer,
      $$PurchasePriceReversalsTableOrderingComposer,
      $$PurchasePriceReversalsTableAnnotationComposer,
      $$PurchasePriceReversalsTableCreateCompanionBuilder,
      $$PurchasePriceReversalsTableUpdateCompanionBuilder,
      (PurchasePriceReversal, $$PurchasePriceReversalsTableReferences),
      PurchasePriceReversal,
      PrefetchHooks Function({bool sourceEventId})
    >;
typedef $$LatestProductPurchasePricesTableCreateCompanionBuilder =
    LatestProductPurchasePricesCompanion Function({
      Value<int> productId,
      required int sourceEventId,
      required String sourceLineId,
      required String unitCode,
      required String currencyCode,
      Value<int> conversionNumerator,
      Value<int> conversionDenominator,
      Value<int> baseUnitPriceNumeratorMinor,
      Value<int> baseUnitPriceDenominator,
      Value<bool> isCommercial,
      required int actualUnitPriceMinor,
      required int lineNetAmountMinor,
      required int receivedQuantityMilli,
      required int businessDate,
      required int effectiveAtEpoch,
      required int postingSequence,
    });
typedef $$LatestProductPurchasePricesTableUpdateCompanionBuilder =
    LatestProductPurchasePricesCompanion Function({
      Value<int> productId,
      Value<int> sourceEventId,
      Value<String> sourceLineId,
      Value<String> unitCode,
      Value<String> currencyCode,
      Value<int> conversionNumerator,
      Value<int> conversionDenominator,
      Value<int> baseUnitPriceNumeratorMinor,
      Value<int> baseUnitPriceDenominator,
      Value<bool> isCommercial,
      Value<int> actualUnitPriceMinor,
      Value<int> lineNetAmountMinor,
      Value<int> receivedQuantityMilli,
      Value<int> businessDate,
      Value<int> effectiveAtEpoch,
      Value<int> postingSequence,
    });

final class $$LatestProductPurchasePricesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LatestProductPurchasePricesTable,
          LatestProductPurchasePrice
        > {
  $$LatestProductPurchasePricesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CatalogProductsTable _productIdTable(_$AppDatabase db) =>
      db.catalogProducts.createAlias(
        'latest_product_purchase_prices__product_id__catalog_products__id',
      );

  $$CatalogProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('product_id')!;

    final manager = $$CatalogProductsTableTableManager(
      $_db,
      $_db.catalogProducts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PurchasePriceEventsTable _sourceEventIdTable(_$AppDatabase db) =>
      db.purchasePriceEvents.createAlias(
        'latest_product_purchase_prices__source_event_id__purchase_price_events__id',
      );

  $$PurchasePriceEventsTableProcessedTableManager get sourceEventId {
    final $_column = $_itemColumn<int>('source_event_id')!;

    final manager = $$PurchasePriceEventsTableTableManager(
      $_db,
      $_db.purchasePriceEvents,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceEventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LatestProductPurchasePricesTableFilterComposer
    extends Composer<_$AppDatabase, $LatestProductPurchasePricesTable> {
  $$LatestProductPurchasePricesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get sourceLineId => $composableBuilder(
    column: $table.sourceLineId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitCode => $composableBuilder(
    column: $table.unitCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get conversionNumerator => $composableBuilder(
    column: $table.conversionNumerator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get conversionDenominator => $composableBuilder(
    column: $table.conversionDenominator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseUnitPriceNumeratorMinor => $composableBuilder(
    column: $table.baseUnitPriceNumeratorMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseUnitPriceDenominator => $composableBuilder(
    column: $table.baseUnitPriceDenominator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCommercial => $composableBuilder(
    column: $table.isCommercial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualUnitPriceMinor => $composableBuilder(
    column: $table.actualUnitPriceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lineNetAmountMinor => $composableBuilder(
    column: $table.lineNetAmountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get receivedQuantityMilli => $composableBuilder(
    column: $table.receivedQuantityMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get effectiveAtEpoch => $composableBuilder(
    column: $table.effectiveAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get postingSequence => $composableBuilder(
    column: $table.postingSequence,
    builder: (column) => ColumnFilters(column),
  );

  $$CatalogProductsTableFilterComposer get productId {
    final $$CatalogProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.catalogProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogProductsTableFilterComposer(
            $db: $db,
            $table: $db.catalogProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchasePriceEventsTableFilterComposer get sourceEventId {
    final $$PurchasePriceEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceEventId,
      referencedTable: $db.purchasePriceEvents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasePriceEventsTableFilterComposer(
            $db: $db,
            $table: $db.purchasePriceEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LatestProductPurchasePricesTableOrderingComposer
    extends Composer<_$AppDatabase, $LatestProductPurchasePricesTable> {
  $$LatestProductPurchasePricesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get sourceLineId => $composableBuilder(
    column: $table.sourceLineId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitCode => $composableBuilder(
    column: $table.unitCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get conversionNumerator => $composableBuilder(
    column: $table.conversionNumerator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get conversionDenominator => $composableBuilder(
    column: $table.conversionDenominator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseUnitPriceNumeratorMinor => $composableBuilder(
    column: $table.baseUnitPriceNumeratorMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseUnitPriceDenominator => $composableBuilder(
    column: $table.baseUnitPriceDenominator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCommercial => $composableBuilder(
    column: $table.isCommercial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualUnitPriceMinor => $composableBuilder(
    column: $table.actualUnitPriceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lineNetAmountMinor => $composableBuilder(
    column: $table.lineNetAmountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get receivedQuantityMilli => $composableBuilder(
    column: $table.receivedQuantityMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get effectiveAtEpoch => $composableBuilder(
    column: $table.effectiveAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get postingSequence => $composableBuilder(
    column: $table.postingSequence,
    builder: (column) => ColumnOrderings(column),
  );

  $$CatalogProductsTableOrderingComposer get productId {
    final $$CatalogProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.catalogProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogProductsTableOrderingComposer(
            $db: $db,
            $table: $db.catalogProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchasePriceEventsTableOrderingComposer get sourceEventId {
    final $$PurchasePriceEventsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sourceEventId,
          referencedTable: $db.purchasePriceEvents,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchasePriceEventsTableOrderingComposer(
                $db: $db,
                $table: $db.purchasePriceEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$LatestProductPurchasePricesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LatestProductPurchasePricesTable> {
  $$LatestProductPurchasePricesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get sourceLineId => $composableBuilder(
    column: $table.sourceLineId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitCode =>
      $composableBuilder(column: $table.unitCode, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get conversionNumerator => $composableBuilder(
    column: $table.conversionNumerator,
    builder: (column) => column,
  );

  GeneratedColumn<int> get conversionDenominator => $composableBuilder(
    column: $table.conversionDenominator,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseUnitPriceNumeratorMinor => $composableBuilder(
    column: $table.baseUnitPriceNumeratorMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseUnitPriceDenominator => $composableBuilder(
    column: $table.baseUnitPriceDenominator,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCommercial => $composableBuilder(
    column: $table.isCommercial,
    builder: (column) => column,
  );

  GeneratedColumn<int> get actualUnitPriceMinor => $composableBuilder(
    column: $table.actualUnitPriceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lineNetAmountMinor => $composableBuilder(
    column: $table.lineNetAmountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get receivedQuantityMilli => $composableBuilder(
    column: $table.receivedQuantityMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get effectiveAtEpoch => $composableBuilder(
    column: $table.effectiveAtEpoch,
    builder: (column) => column,
  );

  GeneratedColumn<int> get postingSequence => $composableBuilder(
    column: $table.postingSequence,
    builder: (column) => column,
  );

  $$CatalogProductsTableAnnotationComposer get productId {
    final $$CatalogProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.catalogProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.catalogProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchasePriceEventsTableAnnotationComposer get sourceEventId {
    final $$PurchasePriceEventsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sourceEventId,
          referencedTable: $db.purchasePriceEvents,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PurchasePriceEventsTableAnnotationComposer(
                $db: $db,
                $table: $db.purchasePriceEvents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$LatestProductPurchasePricesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LatestProductPurchasePricesTable,
          LatestProductPurchasePrice,
          $$LatestProductPurchasePricesTableFilterComposer,
          $$LatestProductPurchasePricesTableOrderingComposer,
          $$LatestProductPurchasePricesTableAnnotationComposer,
          $$LatestProductPurchasePricesTableCreateCompanionBuilder,
          $$LatestProductPurchasePricesTableUpdateCompanionBuilder,
          (
            LatestProductPurchasePrice,
            $$LatestProductPurchasePricesTableReferences,
          ),
          LatestProductPurchasePrice,
          PrefetchHooks Function({bool productId, bool sourceEventId})
        > {
  $$LatestProductPurchasePricesTableTableManager(
    _$AppDatabase db,
    $LatestProductPurchasePricesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LatestProductPurchasePricesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$LatestProductPurchasePricesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LatestProductPurchasePricesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> productId = const Value.absent(),
                Value<int> sourceEventId = const Value.absent(),
                Value<String> sourceLineId = const Value.absent(),
                Value<String> unitCode = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<int> conversionNumerator = const Value.absent(),
                Value<int> conversionDenominator = const Value.absent(),
                Value<int> baseUnitPriceNumeratorMinor = const Value.absent(),
                Value<int> baseUnitPriceDenominator = const Value.absent(),
                Value<bool> isCommercial = const Value.absent(),
                Value<int> actualUnitPriceMinor = const Value.absent(),
                Value<int> lineNetAmountMinor = const Value.absent(),
                Value<int> receivedQuantityMilli = const Value.absent(),
                Value<int> businessDate = const Value.absent(),
                Value<int> effectiveAtEpoch = const Value.absent(),
                Value<int> postingSequence = const Value.absent(),
              }) => LatestProductPurchasePricesCompanion(
                productId: productId,
                sourceEventId: sourceEventId,
                sourceLineId: sourceLineId,
                unitCode: unitCode,
                currencyCode: currencyCode,
                conversionNumerator: conversionNumerator,
                conversionDenominator: conversionDenominator,
                baseUnitPriceNumeratorMinor: baseUnitPriceNumeratorMinor,
                baseUnitPriceDenominator: baseUnitPriceDenominator,
                isCommercial: isCommercial,
                actualUnitPriceMinor: actualUnitPriceMinor,
                lineNetAmountMinor: lineNetAmountMinor,
                receivedQuantityMilli: receivedQuantityMilli,
                businessDate: businessDate,
                effectiveAtEpoch: effectiveAtEpoch,
                postingSequence: postingSequence,
              ),
          createCompanionCallback:
              ({
                Value<int> productId = const Value.absent(),
                required int sourceEventId,
                required String sourceLineId,
                required String unitCode,
                required String currencyCode,
                Value<int> conversionNumerator = const Value.absent(),
                Value<int> conversionDenominator = const Value.absent(),
                Value<int> baseUnitPriceNumeratorMinor = const Value.absent(),
                Value<int> baseUnitPriceDenominator = const Value.absent(),
                Value<bool> isCommercial = const Value.absent(),
                required int actualUnitPriceMinor,
                required int lineNetAmountMinor,
                required int receivedQuantityMilli,
                required int businessDate,
                required int effectiveAtEpoch,
                required int postingSequence,
              }) => LatestProductPurchasePricesCompanion.insert(
                productId: productId,
                sourceEventId: sourceEventId,
                sourceLineId: sourceLineId,
                unitCode: unitCode,
                currencyCode: currencyCode,
                conversionNumerator: conversionNumerator,
                conversionDenominator: conversionDenominator,
                baseUnitPriceNumeratorMinor: baseUnitPriceNumeratorMinor,
                baseUnitPriceDenominator: baseUnitPriceDenominator,
                isCommercial: isCommercial,
                actualUnitPriceMinor: actualUnitPriceMinor,
                lineNetAmountMinor: lineNetAmountMinor,
                receivedQuantityMilli: receivedQuantityMilli,
                businessDate: businessDate,
                effectiveAtEpoch: effectiveAtEpoch,
                postingSequence: postingSequence,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $LatestProductPurchasePricesTable,
                    LatestProductPurchasePrice
                  >(table),
                  $$LatestProductPurchasePricesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productId = false, sourceEventId = false}) {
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
                    if (productId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.productId,
                        referencedTable:
                            $$LatestProductPurchasePricesTableReferences
                                ._productIdTable(db),
                        referencedColumn:
                            $$LatestProductPurchasePricesTableReferences
                                ._productIdTable(db)
                                .id,
                      ) as T;
                    }
                    if (sourceEventId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sourceEventId,
                        referencedTable:
                            $$LatestProductPurchasePricesTableReferences
                                ._sourceEventIdTable(db),
                        referencedColumn:
                            $$LatestProductPurchasePricesTableReferences
                                ._sourceEventIdTable(db)
                                .id,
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

typedef $$LatestProductPurchasePricesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LatestProductPurchasePricesTable,
      LatestProductPurchasePrice,
      $$LatestProductPurchasePricesTableFilterComposer,
      $$LatestProductPurchasePricesTableOrderingComposer,
      $$LatestProductPurchasePricesTableAnnotationComposer,
      $$LatestProductPurchasePricesTableCreateCompanionBuilder,
      $$LatestProductPurchasePricesTableUpdateCompanionBuilder,
      (
        LatestProductPurchasePrice,
        $$LatestProductPurchasePricesTableReferences,
      ),
      LatestProductPurchasePrice,
      PrefetchHooks Function({bool productId, bool sourceEventId})
    >;
typedef $$PriceListsTableCreateCompanionBuilder = PriceListsCompanion Function({
  Value<int> id,
  required String code,
  required String name,
  required String kind,
  required String currencyCode,
  Value<bool> active,
  required int createdAtEpoch,
});
typedef $$PriceListsTableUpdateCompanionBuilder = PriceListsCompanion Function({
  Value<int> id,
  Value<String> code,
  Value<String> name,
  Value<String> kind,
  Value<String> currencyCode,
  Value<bool> active,
  Value<int> createdAtEpoch,
});

final class $$PriceListsTableReferences
    extends BaseReferences<_$AppDatabase, $PriceListsTable, PriceList> {
  $$PriceListsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PriceListEntriesTable, List<PriceListEntry>>
  _priceListEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.priceListEntries,
    aliasName: 'price_lists__id__price_list_entries__price_list_id',
  );

  $$PriceListEntriesTableProcessedTableManager get priceListEntriesRefs {
    final manager = $$PriceListEntriesTableTableManager(
      $_db,
      $_db.priceListEntries,
    ).filter((f) => f.priceListId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _priceListEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PriceListsTableFilterComposer
    extends Composer<_$AppDatabase, $PriceListsTable> {
  $$PriceListsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> priceListEntriesRefs(
    Expression<bool> Function($$PriceListEntriesTableFilterComposer f) f,
  ) {
    final $$PriceListEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.priceListEntries,
      getReferencedColumn: (t) => t.priceListId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceListEntriesTableFilterComposer(
            $db: $db,
            $table: $db.priceListEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PriceListsTableOrderingComposer
    extends Composer<_$AppDatabase, $PriceListsTable> {
  $$PriceListsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PriceListsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PriceListsTable> {
  $$PriceListsTableAnnotationComposer({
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

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => column,
  );

  Expression<T> priceListEntriesRefs<T extends Object>(
    Expression<T> Function($$PriceListEntriesTableAnnotationComposer a) f,
  ) {
    final $$PriceListEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.priceListEntries,
      getReferencedColumn: (t) => t.priceListId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceListEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.priceListEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PriceListsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PriceListsTable,
          PriceList,
          $$PriceListsTableFilterComposer,
          $$PriceListsTableOrderingComposer,
          $$PriceListsTableAnnotationComposer,
          $$PriceListsTableCreateCompanionBuilder,
          $$PriceListsTableUpdateCompanionBuilder,
          (PriceList, $$PriceListsTableReferences),
          PriceList,
          PrefetchHooks Function({bool priceListEntriesRefs})
        > {
  $$PriceListsTableTableManager(_$AppDatabase db, $PriceListsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PriceListsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PriceListsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PriceListsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> createdAtEpoch = const Value.absent(),
              }) => PriceListsCompanion(
                id: id,
                code: code,
                name: name,
                kind: kind,
                currencyCode: currencyCode,
                active: active,
                createdAtEpoch: createdAtEpoch,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                required String name,
                required String kind,
                required String currencyCode,
                Value<bool> active = const Value.absent(),
                required int createdAtEpoch,
              }) => PriceListsCompanion.insert(
                id: id,
                code: code,
                name: name,
                kind: kind,
                currencyCode: currencyCode,
                active: active,
                createdAtEpoch: createdAtEpoch,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PriceListsTable, PriceList>(table),
                  $$PriceListsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({priceListEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (priceListEntriesRefs) db.priceListEntries,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (priceListEntriesRefs)
                    await $_getPrefetchedDataByColumns<
                      PriceList,
                      $PriceListsTable,
                      PriceListEntry,
                      $PriceListEntriesTable
                    >(
                      currentTable: table,
                      referencedTable: $$PriceListsTableReferences
                          ._priceListEntriesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PriceListsTableReferences(
                            db,
                            table,
                            p0,
                          ).priceListEntriesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'price_list_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PriceListsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PriceListsTable,
      PriceList,
      $$PriceListsTableFilterComposer,
      $$PriceListsTableOrderingComposer,
      $$PriceListsTableAnnotationComposer,
      $$PriceListsTableCreateCompanionBuilder,
      $$PriceListsTableUpdateCompanionBuilder,
      (PriceList, $$PriceListsTableReferences),
      PriceList,
      PrefetchHooks Function({bool priceListEntriesRefs})
    >;
typedef $$PriceListEntriesTableCreateCompanionBuilder =
    PriceListEntriesCompanion Function({
      Value<int> id,
      required int priceListId,
      required int productId,
      required String unitCode,
      required int priceMinor,
      Value<bool> active,
      required int createdAtEpoch,
    });
typedef $$PriceListEntriesTableUpdateCompanionBuilder =
    PriceListEntriesCompanion Function({
      Value<int> id,
      Value<int> priceListId,
      Value<int> productId,
      Value<String> unitCode,
      Value<int> priceMinor,
      Value<bool> active,
      Value<int> createdAtEpoch,
    });

final class $$PriceListEntriesTableReferences
    extends
        BaseReferences<_$AppDatabase, $PriceListEntriesTable, PriceListEntry> {
  $$PriceListEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PriceListsTable _priceListIdTable(_$AppDatabase db) => db.priceLists
      .createAlias('price_list_entries__price_list_id__price_lists__id');

  $$PriceListsTableProcessedTableManager get priceListId {
    final $_column = $_itemColumn<int>('price_list_id')!;

    final manager = $$PriceListsTableTableManager(
      $_db,
      $_db.priceLists,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_priceListIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CatalogProductsTable _productIdTable(_$AppDatabase db) => db
      .catalogProducts
      .createAlias('price_list_entries__product_id__catalog_products__id');

  $$CatalogProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('product_id')!;

    final manager = $$CatalogProductsTableTableManager(
      $_db,
      $_db.catalogProducts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PriceListEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $PriceListEntriesTable> {
  $$PriceListEntriesTableFilterComposer({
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

  ColumnFilters<String> get unitCode => $composableBuilder(
    column: $table.unitCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priceMinor => $composableBuilder(
    column: $table.priceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  $$PriceListsTableFilterComposer get priceListId {
    final $$PriceListsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.priceListId,
      referencedTable: $db.priceLists,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceListsTableFilterComposer(
            $db: $db,
            $table: $db.priceLists,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CatalogProductsTableFilterComposer get productId {
    final $$CatalogProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.catalogProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogProductsTableFilterComposer(
            $db: $db,
            $table: $db.catalogProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PriceListEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $PriceListEntriesTable> {
  $$PriceListEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get unitCode => $composableBuilder(
    column: $table.unitCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priceMinor => $composableBuilder(
    column: $table.priceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  $$PriceListsTableOrderingComposer get priceListId {
    final $$PriceListsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.priceListId,
      referencedTable: $db.priceLists,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceListsTableOrderingComposer(
            $db: $db,
            $table: $db.priceLists,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CatalogProductsTableOrderingComposer get productId {
    final $$CatalogProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.catalogProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogProductsTableOrderingComposer(
            $db: $db,
            $table: $db.catalogProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PriceListEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PriceListEntriesTable> {
  $$PriceListEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get unitCode =>
      $composableBuilder(column: $table.unitCode, builder: (column) => column);

  GeneratedColumn<int> get priceMinor => $composableBuilder(
    column: $table.priceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => column,
  );

  $$PriceListsTableAnnotationComposer get priceListId {
    final $$PriceListsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.priceListId,
      referencedTable: $db.priceLists,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceListsTableAnnotationComposer(
            $db: $db,
            $table: $db.priceLists,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CatalogProductsTableAnnotationComposer get productId {
    final $$CatalogProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.catalogProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.catalogProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PriceListEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PriceListEntriesTable,
          PriceListEntry,
          $$PriceListEntriesTableFilterComposer,
          $$PriceListEntriesTableOrderingComposer,
          $$PriceListEntriesTableAnnotationComposer,
          $$PriceListEntriesTableCreateCompanionBuilder,
          $$PriceListEntriesTableUpdateCompanionBuilder,
          (PriceListEntry, $$PriceListEntriesTableReferences),
          PriceListEntry,
          PrefetchHooks Function({bool priceListId, bool productId})
        > {
  $$PriceListEntriesTableTableManager(
    _$AppDatabase db,
    $PriceListEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PriceListEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PriceListEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PriceListEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> priceListId = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<String> unitCode = const Value.absent(),
                Value<int> priceMinor = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> createdAtEpoch = const Value.absent(),
              }) => PriceListEntriesCompanion(
                id: id,
                priceListId: priceListId,
                productId: productId,
                unitCode: unitCode,
                priceMinor: priceMinor,
                active: active,
                createdAtEpoch: createdAtEpoch,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int priceListId,
                required int productId,
                required String unitCode,
                required int priceMinor,
                Value<bool> active = const Value.absent(),
                required int createdAtEpoch,
              }) => PriceListEntriesCompanion.insert(
                id: id,
                priceListId: priceListId,
                productId: productId,
                unitCode: unitCode,
                priceMinor: priceMinor,
                active: active,
                createdAtEpoch: createdAtEpoch,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PriceListEntriesTable, PriceListEntry>(table),
                  $$PriceListEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({priceListId = false, productId = false}) {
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
                    if (priceListId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.priceListId,
                        referencedTable: $$PriceListEntriesTableReferences
                            ._priceListIdTable(db),
                        referencedColumn: $$PriceListEntriesTableReferences
                            ._priceListIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (productId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.productId,
                        referencedTable: $$PriceListEntriesTableReferences
                            ._productIdTable(db),
                        referencedColumn: $$PriceListEntriesTableReferences
                            ._productIdTable(db)
                            .id,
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

typedef $$PriceListEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PriceListEntriesTable,
      PriceListEntry,
      $$PriceListEntriesTableFilterComposer,
      $$PriceListEntriesTableOrderingComposer,
      $$PriceListEntriesTableAnnotationComposer,
      $$PriceListEntriesTableCreateCompanionBuilder,
      $$PriceListEntriesTableUpdateCompanionBuilder,
      (PriceListEntry, $$PriceListEntriesTableReferences),
      PriceListEntry,
      PrefetchHooks Function({bool priceListId, bool productId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CatalogProductsTableTableManager get catalogProducts =>
      $$CatalogProductsTableTableManager(_db, _db.catalogProducts);
  $$ProductUnitsTableTableManager get productUnits =>
      $$ProductUnitsTableTableManager(_db, _db.productUnits);
  $$CatalogPartiesTableTableManager get catalogParties =>
      $$CatalogPartiesTableTableManager(_db, _db.catalogParties);
  $$CatalogStockLocationsTableTableManager get catalogStockLocations =>
      $$CatalogStockLocationsTableTableManager(_db, _db.catalogStockLocations);
  $$StockBalancesTableTableManager get stockBalances =>
      $$StockBalancesTableTableManager(_db, _db.stockBalances);
  $$PartyBalancesTableTableManager get partyBalances =>
      $$PartyBalancesTableTableManager(_db, _db.partyBalances);
  $$DocumentSummariesTableTableManager get documentSummaries =>
      $$DocumentSummariesTableTableManager(_db, _db.documentSummaries);
  $$OperationReceiptsTableTableManager get operationReceipts =>
      $$OperationReceiptsTableTableManager(_db, _db.operationReceipts);
  $$PurchasePriceEventsTableTableManager get purchasePriceEvents =>
      $$PurchasePriceEventsTableTableManager(_db, _db.purchasePriceEvents);
  $$PurchasePriceReversalsTableTableManager get purchasePriceReversals =>
      $$PurchasePriceReversalsTableTableManager(
        _db,
        _db.purchasePriceReversals,
      );
  $$LatestProductPurchasePricesTableTableManager
  get latestProductPurchasePrices =>
      $$LatestProductPurchasePricesTableTableManager(
        _db,
        _db.latestProductPurchasePrices,
      );
  $$PriceListsTableTableManager get priceLists =>
      $$PriceListsTableTableManager(_db, _db.priceLists);
  $$PriceListEntriesTableTableManager get priceListEntries =>
      $$PriceListEntriesTableTableManager(_db, _db.priceListEntries);
}
