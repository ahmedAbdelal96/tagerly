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
  static const VerificationMeta _supplierAdvanceMinorMeta =
      const VerificationMeta('supplierAdvanceMinor');
  @override
  late final GeneratedColumn<int> supplierAdvanceMinor = GeneratedColumn<int>(
    'supplier_advance_minor',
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
    supplierAdvanceMinor,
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
    if (data.containsKey('supplier_advance_minor')) {
      context.handle(
        _supplierAdvanceMinorMeta,
        supplierAdvanceMinor.isAcceptableOrUnknown(
          data['supplier_advance_minor']!,
          _supplierAdvanceMinorMeta,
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
      supplierAdvanceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}supplier_advance_minor'],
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
  final int supplierAdvanceMinor;
  final int sourceSequence;
  const PartyBalance({
    required this.partyId,
    required this.receivableMinor,
    required this.payableMinor,
    required this.creditMinor,
    required this.supplierAdvanceMinor,
    required this.sourceSequence,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['party_id'] = Variable<int>(partyId);
    map['receivable_minor'] = Variable<int>(receivableMinor);
    map['payable_minor'] = Variable<int>(payableMinor);
    map['credit_minor'] = Variable<int>(creditMinor);
    map['supplier_advance_minor'] = Variable<int>(supplierAdvanceMinor);
    map['source_sequence'] = Variable<int>(sourceSequence);
    return map;
  }

  PartyBalancesCompanion toCompanion(bool nullToAbsent) {
    return PartyBalancesCompanion(
      partyId: Value(partyId),
      receivableMinor: Value(receivableMinor),
      payableMinor: Value(payableMinor),
      creditMinor: Value(creditMinor),
      supplierAdvanceMinor: Value(supplierAdvanceMinor),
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
      supplierAdvanceMinor: serializer.fromJson<int>(
        json['supplierAdvanceMinor'],
      ),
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
      'supplierAdvanceMinor': serializer.toJson<int>(supplierAdvanceMinor),
      'sourceSequence': serializer.toJson<int>(sourceSequence),
    };
  }

  PartyBalance copyWith({
    int? partyId,
    int? receivableMinor,
    int? payableMinor,
    int? creditMinor,
    int? supplierAdvanceMinor,
    int? sourceSequence,
  }) => PartyBalance(
    partyId: partyId ?? this.partyId,
    receivableMinor: receivableMinor ?? this.receivableMinor,
    payableMinor: payableMinor ?? this.payableMinor,
    creditMinor: creditMinor ?? this.creditMinor,
    supplierAdvanceMinor: supplierAdvanceMinor ?? this.supplierAdvanceMinor,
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
      supplierAdvanceMinor: data.supplierAdvanceMinor.present
          ? data.supplierAdvanceMinor.value
          : this.supplierAdvanceMinor,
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
          ..write('supplierAdvanceMinor: $supplierAdvanceMinor, ')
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
    supplierAdvanceMinor,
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
          other.supplierAdvanceMinor == this.supplierAdvanceMinor &&
          other.sourceSequence == this.sourceSequence);
}

class PartyBalancesCompanion extends UpdateCompanion<PartyBalance> {
  final Value<int> partyId;
  final Value<int> receivableMinor;
  final Value<int> payableMinor;
  final Value<int> creditMinor;
  final Value<int> supplierAdvanceMinor;
  final Value<int> sourceSequence;
  const PartyBalancesCompanion({
    this.partyId = const Value.absent(),
    this.receivableMinor = const Value.absent(),
    this.payableMinor = const Value.absent(),
    this.creditMinor = const Value.absent(),
    this.supplierAdvanceMinor = const Value.absent(),
    this.sourceSequence = const Value.absent(),
  });
  PartyBalancesCompanion.insert({
    this.partyId = const Value.absent(),
    this.receivableMinor = const Value.absent(),
    this.payableMinor = const Value.absent(),
    this.creditMinor = const Value.absent(),
    this.supplierAdvanceMinor = const Value.absent(),
    required int sourceSequence,
  }) : sourceSequence = Value(sourceSequence);
  static Insertable<PartyBalance> custom({
    Expression<int>? partyId,
    Expression<int>? receivableMinor,
    Expression<int>? payableMinor,
    Expression<int>? creditMinor,
    Expression<int>? supplierAdvanceMinor,
    Expression<int>? sourceSequence,
  }) {
    return RawValuesInsertable({
      if (partyId != null) 'party_id': partyId,
      if (receivableMinor != null) 'receivable_minor': receivableMinor,
      if (payableMinor != null) 'payable_minor': payableMinor,
      if (creditMinor != null) 'credit_minor': creditMinor,
      if (supplierAdvanceMinor != null)
        'supplier_advance_minor': supplierAdvanceMinor,
      if (sourceSequence != null) 'source_sequence': sourceSequence,
    });
  }

  PartyBalancesCompanion copyWith({
    Value<int>? partyId,
    Value<int>? receivableMinor,
    Value<int>? payableMinor,
    Value<int>? creditMinor,
    Value<int>? supplierAdvanceMinor,
    Value<int>? sourceSequence,
  }) {
    return PartyBalancesCompanion(
      partyId: partyId ?? this.partyId,
      receivableMinor: receivableMinor ?? this.receivableMinor,
      payableMinor: payableMinor ?? this.payableMinor,
      creditMinor: creditMinor ?? this.creditMinor,
      supplierAdvanceMinor: supplierAdvanceMinor ?? this.supplierAdvanceMinor,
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
    if (supplierAdvanceMinor.present) {
      map['supplier_advance_minor'] = Variable<int>(supplierAdvanceMinor.value);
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
          ..write('supplierAdvanceMinor: $supplierAdvanceMinor, ')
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
  static const VerificationMeta _resultDocumentIdMeta = const VerificationMeta(
    'resultDocumentId',
  );
  @override
  late final GeneratedColumn<int> resultDocumentId = GeneratedColumn<int>(
    'result_document_id',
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
    resultDocumentId,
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
    if (data.containsKey('result_document_id')) {
      context.handle(
        _resultDocumentIdMeta,
        resultDocumentId.isAcceptableOrUnknown(
          data['result_document_id']!,
          _resultDocumentIdMeta,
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
      resultDocumentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}result_document_id'],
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
  final int? resultDocumentId;
  const OperationReceipt({
    required this.operationId,
    required this.payloadHash,
    required this.resultCode,
    required this.resultCount,
    required this.status,
    required this.createdAtEpoch,
    this.committedAtEpoch,
    this.resultDocumentId,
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
    if (!nullToAbsent || resultDocumentId != null) {
      map['result_document_id'] = Variable<int>(resultDocumentId);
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
      resultDocumentId: resultDocumentId == null && nullToAbsent
          ? const Value.absent()
          : Value(resultDocumentId),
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
      resultDocumentId: serializer.fromJson<int?>(json['resultDocumentId']),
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
      'resultDocumentId': serializer.toJson<int?>(resultDocumentId),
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
    Value<int?> resultDocumentId = const Value.absent(),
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
    resultDocumentId: resultDocumentId.present
        ? resultDocumentId.value
        : this.resultDocumentId,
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
      resultDocumentId: data.resultDocumentId.present
          ? data.resultDocumentId.value
          : this.resultDocumentId,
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
          ..write('committedAtEpoch: $committedAtEpoch, ')
          ..write('resultDocumentId: $resultDocumentId')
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
    resultDocumentId,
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
          other.committedAtEpoch == this.committedAtEpoch &&
          other.resultDocumentId == this.resultDocumentId);
}

class OperationReceiptsCompanion extends UpdateCompanion<OperationReceipt> {
  final Value<String> operationId;
  final Value<String> payloadHash;
  final Value<String> resultCode;
  final Value<int> resultCount;
  final Value<String> status;
  final Value<int> createdAtEpoch;
  final Value<int?> committedAtEpoch;
  final Value<int?> resultDocumentId;
  final Value<int> rowid;
  const OperationReceiptsCompanion({
    this.operationId = const Value.absent(),
    this.payloadHash = const Value.absent(),
    this.resultCode = const Value.absent(),
    this.resultCount = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAtEpoch = const Value.absent(),
    this.committedAtEpoch = const Value.absent(),
    this.resultDocumentId = const Value.absent(),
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
    this.resultDocumentId = const Value.absent(),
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
    Expression<int>? resultDocumentId,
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
      if (resultDocumentId != null) 'result_document_id': resultDocumentId,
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
    Value<int?>? resultDocumentId,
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
      resultDocumentId: resultDocumentId ?? this.resultDocumentId,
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
    if (resultDocumentId.present) {
      map['result_document_id'] = Variable<int>(resultDocumentId.value);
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
          ..write('resultDocumentId: $resultDocumentId, ')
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

class $FinancialDocumentsTable extends FinancialDocuments
    with TableInfo<$FinancialDocumentsTable, FinancialDocument> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinancialDocumentsTable(this.attachedDatabase, [this._alias]);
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
      'UNIQUE REFERENCES operation_receipts (operation_id)',
    ),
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
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<int> supplierId = GeneratedColumn<int>(
    'supplier_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES catalog_parties (id)',
    ),
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<int> customerId = GeneratedColumn<int>(
    'customer_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES catalog_parties (id)',
    ),
  );
  static const VerificationMeta _locationIdMeta = const VerificationMeta(
    'locationId',
  );
  @override
  late final GeneratedColumn<int> locationId = GeneratedColumn<int>(
    'location_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES catalog_stock_locations (id)',
    ),
  );
  static const VerificationMeta _cashboxCodeMeta = const VerificationMeta(
    'cashboxCode',
  );
  @override
  late final GeneratedColumn<String> cashboxCode = GeneratedColumn<String>(
    'cashbox_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _grossTotalMinorMeta = const VerificationMeta(
    'grossTotalMinor',
  );
  @override
  late final GeneratedColumn<int> grossTotalMinor = GeneratedColumn<int>(
    'gross_total_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _discountTotalMinorMeta =
      const VerificationMeta('discountTotalMinor');
  @override
  late final GeneratedColumn<int> discountTotalMinor = GeneratedColumn<int>(
    'discount_total_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _netTotalMinorMeta = const VerificationMeta(
    'netTotalMinor',
  );
  @override
  late final GeneratedColumn<int> netTotalMinor = GeneratedColumn<int>(
    'net_total_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidTotalMinorMeta = const VerificationMeta(
    'paidTotalMinor',
  );
  @override
  late final GeneratedColumn<int> paidTotalMinor = GeneratedColumn<int>(
    'paid_total_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    externalId,
    operationId,
    documentType,
    supplierId,
    customerId,
    locationId,
    cashboxCode,
    currencyCode,
    businessDate,
    effectiveAtEpoch,
    postingSequence,
    grossTotalMinor,
    discountTotalMinor,
    netTotalMinor,
    paidTotalMinor,
    createdAtEpoch,
    postedAtEpoch,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'financial_documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<FinancialDocument> instance, {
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
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    }
    if (data.containsKey('location_id')) {
      context.handle(
        _locationIdMeta,
        locationId.isAcceptableOrUnknown(data['location_id']!, _locationIdMeta),
      );
    }
    if (data.containsKey('cashbox_code')) {
      context.handle(
        _cashboxCodeMeta,
        cashboxCode.isAcceptableOrUnknown(
          data['cashbox_code']!,
          _cashboxCodeMeta,
        ),
      );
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
    if (data.containsKey('gross_total_minor')) {
      context.handle(
        _grossTotalMinorMeta,
        grossTotalMinor.isAcceptableOrUnknown(
          data['gross_total_minor']!,
          _grossTotalMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_grossTotalMinorMeta);
    }
    if (data.containsKey('discount_total_minor')) {
      context.handle(
        _discountTotalMinorMeta,
        discountTotalMinor.isAcceptableOrUnknown(
          data['discount_total_minor']!,
          _discountTotalMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_discountTotalMinorMeta);
    }
    if (data.containsKey('net_total_minor')) {
      context.handle(
        _netTotalMinorMeta,
        netTotalMinor.isAcceptableOrUnknown(
          data['net_total_minor']!,
          _netTotalMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_netTotalMinorMeta);
    }
    if (data.containsKey('paid_total_minor')) {
      context.handle(
        _paidTotalMinorMeta,
        paidTotalMinor.isAcceptableOrUnknown(
          data['paid_total_minor']!,
          _paidTotalMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paidTotalMinorMeta);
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
  FinancialDocument map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinancialDocument(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      externalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}external_id'],
      )!,
      operationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_id'],
      )!,
      documentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document_type'],
      )!,
      supplierId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}supplier_id'],
      ),
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}customer_id'],
      ),
      locationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}location_id'],
      ),
      cashboxCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cashbox_code'],
      ),
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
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
      grossTotalMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gross_total_minor'],
      )!,
      discountTotalMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}discount_total_minor'],
      )!,
      netTotalMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}net_total_minor'],
      )!,
      paidTotalMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paid_total_minor'],
      )!,
      createdAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch'],
      )!,
      postedAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}posted_at_epoch'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
    );
  }

  @override
  $FinancialDocumentsTable createAlias(String alias) {
    return $FinancialDocumentsTable(attachedDatabase, alias);
  }
}

class FinancialDocument extends DataClass
    implements Insertable<FinancialDocument> {
  final int id;
  final String externalId;
  final String operationId;
  final String documentType;
  final int? supplierId;
  final int? customerId;
  final int? locationId;
  final String? cashboxCode;
  final String currencyCode;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postingSequence;
  final int grossTotalMinor;
  final int discountTotalMinor;
  final int netTotalMinor;
  final int paidTotalMinor;
  final int createdAtEpoch;
  final int postedAtEpoch;
  final String note;
  const FinancialDocument({
    required this.id,
    required this.externalId,
    required this.operationId,
    required this.documentType,
    this.supplierId,
    this.customerId,
    this.locationId,
    this.cashboxCode,
    required this.currencyCode,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postingSequence,
    required this.grossTotalMinor,
    required this.discountTotalMinor,
    required this.netTotalMinor,
    required this.paidTotalMinor,
    required this.createdAtEpoch,
    required this.postedAtEpoch,
    required this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['external_id'] = Variable<String>(externalId);
    map['operation_id'] = Variable<String>(operationId);
    map['document_type'] = Variable<String>(documentType);
    if (!nullToAbsent || supplierId != null) {
      map['supplier_id'] = Variable<int>(supplierId);
    }
    if (!nullToAbsent || customerId != null) {
      map['customer_id'] = Variable<int>(customerId);
    }
    if (!nullToAbsent || locationId != null) {
      map['location_id'] = Variable<int>(locationId);
    }
    if (!nullToAbsent || cashboxCode != null) {
      map['cashbox_code'] = Variable<String>(cashboxCode);
    }
    map['currency_code'] = Variable<String>(currencyCode);
    map['business_date'] = Variable<int>(businessDate);
    map['effective_at_epoch'] = Variable<int>(effectiveAtEpoch);
    map['posting_sequence'] = Variable<int>(postingSequence);
    map['gross_total_minor'] = Variable<int>(grossTotalMinor);
    map['discount_total_minor'] = Variable<int>(discountTotalMinor);
    map['net_total_minor'] = Variable<int>(netTotalMinor);
    map['paid_total_minor'] = Variable<int>(paidTotalMinor);
    map['created_at_epoch'] = Variable<int>(createdAtEpoch);
    map['posted_at_epoch'] = Variable<int>(postedAtEpoch);
    map['note'] = Variable<String>(note);
    return map;
  }

  FinancialDocumentsCompanion toCompanion(bool nullToAbsent) {
    return FinancialDocumentsCompanion(
      id: Value(id),
      externalId: Value(externalId),
      operationId: Value(operationId),
      documentType: Value(documentType),
      supplierId: supplierId == null && nullToAbsent
          ? const Value.absent()
          : Value(supplierId),
      customerId: customerId == null && nullToAbsent
          ? const Value.absent()
          : Value(customerId),
      locationId: locationId == null && nullToAbsent
          ? const Value.absent()
          : Value(locationId),
      cashboxCode: cashboxCode == null && nullToAbsent
          ? const Value.absent()
          : Value(cashboxCode),
      currencyCode: Value(currencyCode),
      businessDate: Value(businessDate),
      effectiveAtEpoch: Value(effectiveAtEpoch),
      postingSequence: Value(postingSequence),
      grossTotalMinor: Value(grossTotalMinor),
      discountTotalMinor: Value(discountTotalMinor),
      netTotalMinor: Value(netTotalMinor),
      paidTotalMinor: Value(paidTotalMinor),
      createdAtEpoch: Value(createdAtEpoch),
      postedAtEpoch: Value(postedAtEpoch),
      note: Value(note),
    );
  }

  factory FinancialDocument.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinancialDocument(
      id: serializer.fromJson<int>(json['id']),
      externalId: serializer.fromJson<String>(json['externalId']),
      operationId: serializer.fromJson<String>(json['operationId']),
      documentType: serializer.fromJson<String>(json['documentType']),
      supplierId: serializer.fromJson<int?>(json['supplierId']),
      customerId: serializer.fromJson<int?>(json['customerId']),
      locationId: serializer.fromJson<int?>(json['locationId']),
      cashboxCode: serializer.fromJson<String?>(json['cashboxCode']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      businessDate: serializer.fromJson<int>(json['businessDate']),
      effectiveAtEpoch: serializer.fromJson<int>(json['effectiveAtEpoch']),
      postingSequence: serializer.fromJson<int>(json['postingSequence']),
      grossTotalMinor: serializer.fromJson<int>(json['grossTotalMinor']),
      discountTotalMinor: serializer.fromJson<int>(json['discountTotalMinor']),
      netTotalMinor: serializer.fromJson<int>(json['netTotalMinor']),
      paidTotalMinor: serializer.fromJson<int>(json['paidTotalMinor']),
      createdAtEpoch: serializer.fromJson<int>(json['createdAtEpoch']),
      postedAtEpoch: serializer.fromJson<int>(json['postedAtEpoch']),
      note: serializer.fromJson<String>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'externalId': serializer.toJson<String>(externalId),
      'operationId': serializer.toJson<String>(operationId),
      'documentType': serializer.toJson<String>(documentType),
      'supplierId': serializer.toJson<int?>(supplierId),
      'customerId': serializer.toJson<int?>(customerId),
      'locationId': serializer.toJson<int?>(locationId),
      'cashboxCode': serializer.toJson<String?>(cashboxCode),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'businessDate': serializer.toJson<int>(businessDate),
      'effectiveAtEpoch': serializer.toJson<int>(effectiveAtEpoch),
      'postingSequence': serializer.toJson<int>(postingSequence),
      'grossTotalMinor': serializer.toJson<int>(grossTotalMinor),
      'discountTotalMinor': serializer.toJson<int>(discountTotalMinor),
      'netTotalMinor': serializer.toJson<int>(netTotalMinor),
      'paidTotalMinor': serializer.toJson<int>(paidTotalMinor),
      'createdAtEpoch': serializer.toJson<int>(createdAtEpoch),
      'postedAtEpoch': serializer.toJson<int>(postedAtEpoch),
      'note': serializer.toJson<String>(note),
    };
  }

  FinancialDocument copyWith({
    int? id,
    String? externalId,
    String? operationId,
    String? documentType,
    Value<int?> supplierId = const Value.absent(),
    Value<int?> customerId = const Value.absent(),
    Value<int?> locationId = const Value.absent(),
    Value<String?> cashboxCode = const Value.absent(),
    String? currencyCode,
    int? businessDate,
    int? effectiveAtEpoch,
    int? postingSequence,
    int? grossTotalMinor,
    int? discountTotalMinor,
    int? netTotalMinor,
    int? paidTotalMinor,
    int? createdAtEpoch,
    int? postedAtEpoch,
    String? note,
  }) => FinancialDocument(
    id: id ?? this.id,
    externalId: externalId ?? this.externalId,
    operationId: operationId ?? this.operationId,
    documentType: documentType ?? this.documentType,
    supplierId: supplierId.present ? supplierId.value : this.supplierId,
    customerId: customerId.present ? customerId.value : this.customerId,
    locationId: locationId.present ? locationId.value : this.locationId,
    cashboxCode: cashboxCode.present ? cashboxCode.value : this.cashboxCode,
    currencyCode: currencyCode ?? this.currencyCode,
    businessDate: businessDate ?? this.businessDate,
    effectiveAtEpoch: effectiveAtEpoch ?? this.effectiveAtEpoch,
    postingSequence: postingSequence ?? this.postingSequence,
    grossTotalMinor: grossTotalMinor ?? this.grossTotalMinor,
    discountTotalMinor: discountTotalMinor ?? this.discountTotalMinor,
    netTotalMinor: netTotalMinor ?? this.netTotalMinor,
    paidTotalMinor: paidTotalMinor ?? this.paidTotalMinor,
    createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
    postedAtEpoch: postedAtEpoch ?? this.postedAtEpoch,
    note: note ?? this.note,
  );
  FinancialDocument copyWithCompanion(FinancialDocumentsCompanion data) {
    return FinancialDocument(
      id: data.id.present ? data.id.value : this.id,
      externalId: data.externalId.present
          ? data.externalId.value
          : this.externalId,
      operationId: data.operationId.present
          ? data.operationId.value
          : this.operationId,
      documentType: data.documentType.present
          ? data.documentType.value
          : this.documentType,
      supplierId: data.supplierId.present
          ? data.supplierId.value
          : this.supplierId,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      locationId: data.locationId.present
          ? data.locationId.value
          : this.locationId,
      cashboxCode: data.cashboxCode.present
          ? data.cashboxCode.value
          : this.cashboxCode,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      businessDate: data.businessDate.present
          ? data.businessDate.value
          : this.businessDate,
      effectiveAtEpoch: data.effectiveAtEpoch.present
          ? data.effectiveAtEpoch.value
          : this.effectiveAtEpoch,
      postingSequence: data.postingSequence.present
          ? data.postingSequence.value
          : this.postingSequence,
      grossTotalMinor: data.grossTotalMinor.present
          ? data.grossTotalMinor.value
          : this.grossTotalMinor,
      discountTotalMinor: data.discountTotalMinor.present
          ? data.discountTotalMinor.value
          : this.discountTotalMinor,
      netTotalMinor: data.netTotalMinor.present
          ? data.netTotalMinor.value
          : this.netTotalMinor,
      paidTotalMinor: data.paidTotalMinor.present
          ? data.paidTotalMinor.value
          : this.paidTotalMinor,
      createdAtEpoch: data.createdAtEpoch.present
          ? data.createdAtEpoch.value
          : this.createdAtEpoch,
      postedAtEpoch: data.postedAtEpoch.present
          ? data.postedAtEpoch.value
          : this.postedAtEpoch,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinancialDocument(')
          ..write('id: $id, ')
          ..write('externalId: $externalId, ')
          ..write('operationId: $operationId, ')
          ..write('documentType: $documentType, ')
          ..write('supplierId: $supplierId, ')
          ..write('customerId: $customerId, ')
          ..write('locationId: $locationId, ')
          ..write('cashboxCode: $cashboxCode, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('businessDate: $businessDate, ')
          ..write('effectiveAtEpoch: $effectiveAtEpoch, ')
          ..write('postingSequence: $postingSequence, ')
          ..write('grossTotalMinor: $grossTotalMinor, ')
          ..write('discountTotalMinor: $discountTotalMinor, ')
          ..write('netTotalMinor: $netTotalMinor, ')
          ..write('paidTotalMinor: $paidTotalMinor, ')
          ..write('createdAtEpoch: $createdAtEpoch, ')
          ..write('postedAtEpoch: $postedAtEpoch, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    externalId,
    operationId,
    documentType,
    supplierId,
    customerId,
    locationId,
    cashboxCode,
    currencyCode,
    businessDate,
    effectiveAtEpoch,
    postingSequence,
    grossTotalMinor,
    discountTotalMinor,
    netTotalMinor,
    paidTotalMinor,
    createdAtEpoch,
    postedAtEpoch,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinancialDocument &&
          other.id == this.id &&
          other.externalId == this.externalId &&
          other.operationId == this.operationId &&
          other.documentType == this.documentType &&
          other.supplierId == this.supplierId &&
          other.customerId == this.customerId &&
          other.locationId == this.locationId &&
          other.cashboxCode == this.cashboxCode &&
          other.currencyCode == this.currencyCode &&
          other.businessDate == this.businessDate &&
          other.effectiveAtEpoch == this.effectiveAtEpoch &&
          other.postingSequence == this.postingSequence &&
          other.grossTotalMinor == this.grossTotalMinor &&
          other.discountTotalMinor == this.discountTotalMinor &&
          other.netTotalMinor == this.netTotalMinor &&
          other.paidTotalMinor == this.paidTotalMinor &&
          other.createdAtEpoch == this.createdAtEpoch &&
          other.postedAtEpoch == this.postedAtEpoch &&
          other.note == this.note);
}

class FinancialDocumentsCompanion extends UpdateCompanion<FinancialDocument> {
  final Value<int> id;
  final Value<String> externalId;
  final Value<String> operationId;
  final Value<String> documentType;
  final Value<int?> supplierId;
  final Value<int?> customerId;
  final Value<int?> locationId;
  final Value<String?> cashboxCode;
  final Value<String> currencyCode;
  final Value<int> businessDate;
  final Value<int> effectiveAtEpoch;
  final Value<int> postingSequence;
  final Value<int> grossTotalMinor;
  final Value<int> discountTotalMinor;
  final Value<int> netTotalMinor;
  final Value<int> paidTotalMinor;
  final Value<int> createdAtEpoch;
  final Value<int> postedAtEpoch;
  final Value<String> note;
  const FinancialDocumentsCompanion({
    this.id = const Value.absent(),
    this.externalId = const Value.absent(),
    this.operationId = const Value.absent(),
    this.documentType = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.customerId = const Value.absent(),
    this.locationId = const Value.absent(),
    this.cashboxCode = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.businessDate = const Value.absent(),
    this.effectiveAtEpoch = const Value.absent(),
    this.postingSequence = const Value.absent(),
    this.grossTotalMinor = const Value.absent(),
    this.discountTotalMinor = const Value.absent(),
    this.netTotalMinor = const Value.absent(),
    this.paidTotalMinor = const Value.absent(),
    this.createdAtEpoch = const Value.absent(),
    this.postedAtEpoch = const Value.absent(),
    this.note = const Value.absent(),
  });
  FinancialDocumentsCompanion.insert({
    this.id = const Value.absent(),
    required String externalId,
    required String operationId,
    required String documentType,
    this.supplierId = const Value.absent(),
    this.customerId = const Value.absent(),
    this.locationId = const Value.absent(),
    this.cashboxCode = const Value.absent(),
    required String currencyCode,
    required int businessDate,
    required int effectiveAtEpoch,
    required int postingSequence,
    required int grossTotalMinor,
    required int discountTotalMinor,
    required int netTotalMinor,
    required int paidTotalMinor,
    required int createdAtEpoch,
    required int postedAtEpoch,
    this.note = const Value.absent(),
  }) : externalId = Value(externalId),
       operationId = Value(operationId),
       documentType = Value(documentType),
       currencyCode = Value(currencyCode),
       businessDate = Value(businessDate),
       effectiveAtEpoch = Value(effectiveAtEpoch),
       postingSequence = Value(postingSequence),
       grossTotalMinor = Value(grossTotalMinor),
       discountTotalMinor = Value(discountTotalMinor),
       netTotalMinor = Value(netTotalMinor),
       paidTotalMinor = Value(paidTotalMinor),
       createdAtEpoch = Value(createdAtEpoch),
       postedAtEpoch = Value(postedAtEpoch);
  static Insertable<FinancialDocument> custom({
    Expression<int>? id,
    Expression<String>? externalId,
    Expression<String>? operationId,
    Expression<String>? documentType,
    Expression<int>? supplierId,
    Expression<int>? customerId,
    Expression<int>? locationId,
    Expression<String>? cashboxCode,
    Expression<String>? currencyCode,
    Expression<int>? businessDate,
    Expression<int>? effectiveAtEpoch,
    Expression<int>? postingSequence,
    Expression<int>? grossTotalMinor,
    Expression<int>? discountTotalMinor,
    Expression<int>? netTotalMinor,
    Expression<int>? paidTotalMinor,
    Expression<int>? createdAtEpoch,
    Expression<int>? postedAtEpoch,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (externalId != null) 'external_id': externalId,
      if (operationId != null) 'operation_id': operationId,
      if (documentType != null) 'document_type': documentType,
      if (supplierId != null) 'supplier_id': supplierId,
      if (customerId != null) 'customer_id': customerId,
      if (locationId != null) 'location_id': locationId,
      if (cashboxCode != null) 'cashbox_code': cashboxCode,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (businessDate != null) 'business_date': businessDate,
      if (effectiveAtEpoch != null) 'effective_at_epoch': effectiveAtEpoch,
      if (postingSequence != null) 'posting_sequence': postingSequence,
      if (grossTotalMinor != null) 'gross_total_minor': grossTotalMinor,
      if (discountTotalMinor != null)
        'discount_total_minor': discountTotalMinor,
      if (netTotalMinor != null) 'net_total_minor': netTotalMinor,
      if (paidTotalMinor != null) 'paid_total_minor': paidTotalMinor,
      if (createdAtEpoch != null) 'created_at_epoch': createdAtEpoch,
      if (postedAtEpoch != null) 'posted_at_epoch': postedAtEpoch,
      if (note != null) 'note': note,
    });
  }

  FinancialDocumentsCompanion copyWith({
    Value<int>? id,
    Value<String>? externalId,
    Value<String>? operationId,
    Value<String>? documentType,
    Value<int?>? supplierId,
    Value<int?>? customerId,
    Value<int?>? locationId,
    Value<String?>? cashboxCode,
    Value<String>? currencyCode,
    Value<int>? businessDate,
    Value<int>? effectiveAtEpoch,
    Value<int>? postingSequence,
    Value<int>? grossTotalMinor,
    Value<int>? discountTotalMinor,
    Value<int>? netTotalMinor,
    Value<int>? paidTotalMinor,
    Value<int>? createdAtEpoch,
    Value<int>? postedAtEpoch,
    Value<String>? note,
  }) {
    return FinancialDocumentsCompanion(
      id: id ?? this.id,
      externalId: externalId ?? this.externalId,
      operationId: operationId ?? this.operationId,
      documentType: documentType ?? this.documentType,
      supplierId: supplierId ?? this.supplierId,
      customerId: customerId ?? this.customerId,
      locationId: locationId ?? this.locationId,
      cashboxCode: cashboxCode ?? this.cashboxCode,
      currencyCode: currencyCode ?? this.currencyCode,
      businessDate: businessDate ?? this.businessDate,
      effectiveAtEpoch: effectiveAtEpoch ?? this.effectiveAtEpoch,
      postingSequence: postingSequence ?? this.postingSequence,
      grossTotalMinor: grossTotalMinor ?? this.grossTotalMinor,
      discountTotalMinor: discountTotalMinor ?? this.discountTotalMinor,
      netTotalMinor: netTotalMinor ?? this.netTotalMinor,
      paidTotalMinor: paidTotalMinor ?? this.paidTotalMinor,
      createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
      postedAtEpoch: postedAtEpoch ?? this.postedAtEpoch,
      note: note ?? this.note,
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
    if (operationId.present) {
      map['operation_id'] = Variable<String>(operationId.value);
    }
    if (documentType.present) {
      map['document_type'] = Variable<String>(documentType.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<int>(supplierId.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<int>(customerId.value);
    }
    if (locationId.present) {
      map['location_id'] = Variable<int>(locationId.value);
    }
    if (cashboxCode.present) {
      map['cashbox_code'] = Variable<String>(cashboxCode.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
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
    if (grossTotalMinor.present) {
      map['gross_total_minor'] = Variable<int>(grossTotalMinor.value);
    }
    if (discountTotalMinor.present) {
      map['discount_total_minor'] = Variable<int>(discountTotalMinor.value);
    }
    if (netTotalMinor.present) {
      map['net_total_minor'] = Variable<int>(netTotalMinor.value);
    }
    if (paidTotalMinor.present) {
      map['paid_total_minor'] = Variable<int>(paidTotalMinor.value);
    }
    if (createdAtEpoch.present) {
      map['created_at_epoch'] = Variable<int>(createdAtEpoch.value);
    }
    if (postedAtEpoch.present) {
      map['posted_at_epoch'] = Variable<int>(postedAtEpoch.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinancialDocumentsCompanion(')
          ..write('id: $id, ')
          ..write('externalId: $externalId, ')
          ..write('operationId: $operationId, ')
          ..write('documentType: $documentType, ')
          ..write('supplierId: $supplierId, ')
          ..write('customerId: $customerId, ')
          ..write('locationId: $locationId, ')
          ..write('cashboxCode: $cashboxCode, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('businessDate: $businessDate, ')
          ..write('effectiveAtEpoch: $effectiveAtEpoch, ')
          ..write('postingSequence: $postingSequence, ')
          ..write('grossTotalMinor: $grossTotalMinor, ')
          ..write('discountTotalMinor: $discountTotalMinor, ')
          ..write('netTotalMinor: $netTotalMinor, ')
          ..write('paidTotalMinor: $paidTotalMinor, ')
          ..write('createdAtEpoch: $createdAtEpoch, ')
          ..write('postedAtEpoch: $postedAtEpoch, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $PurchaseLinesTable extends PurchaseLines
    with TableInfo<$PurchaseLinesTable, PurchaseLine> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PurchaseLinesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _documentIdMeta = const VerificationMeta(
    'documentId',
  );
  @override
  late final GeneratedColumn<int> documentId = GeneratedColumn<int>(
    'document_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES financial_documents (id)',
    ),
  );
  static const VerificationMeta _lineNumberMeta = const VerificationMeta(
    'lineNumber',
  );
  @override
  late final GeneratedColumn<int> lineNumber = GeneratedColumn<int>(
    'line_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _bonusQuantityMilliMeta =
      const VerificationMeta('bonusQuantityMilli');
  @override
  late final GeneratedColumn<int> bonusQuantityMilli = GeneratedColumn<int>(
    'bonus_quantity_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseQuantityMilliMeta = const VerificationMeta(
    'baseQuantityMilli',
  );
  @override
  late final GeneratedColumn<int> baseQuantityMilli = GeneratedColumn<int>(
    'base_quantity_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitPriceMinorMeta = const VerificationMeta(
    'unitPriceMinor',
  );
  @override
  late final GeneratedColumn<int> unitPriceMinor = GeneratedColumn<int>(
    'unit_price_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _grossAmountMinorMeta = const VerificationMeta(
    'grossAmountMinor',
  );
  @override
  late final GeneratedColumn<int> grossAmountMinor = GeneratedColumn<int>(
    'gross_amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _discountMinorMeta = const VerificationMeta(
    'discountMinor',
  );
  @override
  late final GeneratedColumn<int> discountMinor = GeneratedColumn<int>(
    'discount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _netAmountMinorMeta = const VerificationMeta(
    'netAmountMinor',
  );
  @override
  late final GeneratedColumn<int> netAmountMinor = GeneratedColumn<int>(
    'net_amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    documentId,
    lineNumber,
    sourceLineId,
    productId,
    unitCode,
    conversionNumerator,
    conversionDenominator,
    quantityMilli,
    bonusQuantityMilli,
    baseQuantityMilli,
    unitPriceMinor,
    grossAmountMinor,
    discountMinor,
    netAmountMinor,
    currencyCode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'purchase_lines';
  @override
  VerificationContext validateIntegrity(
    Insertable<PurchaseLine> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('document_id')) {
      context.handle(
        _documentIdMeta,
        documentId.isAcceptableOrUnknown(data['document_id']!, _documentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_documentIdMeta);
    }
    if (data.containsKey('line_number')) {
      context.handle(
        _lineNumberMeta,
        lineNumber.isAcceptableOrUnknown(data['line_number']!, _lineNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_lineNumberMeta);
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
    if (data.containsKey('bonus_quantity_milli')) {
      context.handle(
        _bonusQuantityMilliMeta,
        bonusQuantityMilli.isAcceptableOrUnknown(
          data['bonus_quantity_milli']!,
          _bonusQuantityMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bonusQuantityMilliMeta);
    }
    if (data.containsKey('base_quantity_milli')) {
      context.handle(
        _baseQuantityMilliMeta,
        baseQuantityMilli.isAcceptableOrUnknown(
          data['base_quantity_milli']!,
          _baseQuantityMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_baseQuantityMilliMeta);
    }
    if (data.containsKey('unit_price_minor')) {
      context.handle(
        _unitPriceMinorMeta,
        unitPriceMinor.isAcceptableOrUnknown(
          data['unit_price_minor']!,
          _unitPriceMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitPriceMinorMeta);
    }
    if (data.containsKey('gross_amount_minor')) {
      context.handle(
        _grossAmountMinorMeta,
        grossAmountMinor.isAcceptableOrUnknown(
          data['gross_amount_minor']!,
          _grossAmountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_grossAmountMinorMeta);
    }
    if (data.containsKey('discount_minor')) {
      context.handle(
        _discountMinorMeta,
        discountMinor.isAcceptableOrUnknown(
          data['discount_minor']!,
          _discountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_discountMinorMeta);
    }
    if (data.containsKey('net_amount_minor')) {
      context.handle(
        _netAmountMinorMeta,
        netAmountMinor.isAcceptableOrUnknown(
          data['net_amount_minor']!,
          _netAmountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_netAmountMinorMeta);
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PurchaseLine map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PurchaseLine(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      documentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}document_id'],
      )!,
      lineNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}line_number'],
      )!,
      sourceLineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_line_id'],
      )!,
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
      quantityMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity_milli'],
      )!,
      bonusQuantityMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bonus_quantity_milli'],
      )!,
      baseQuantityMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_quantity_milli'],
      )!,
      unitPriceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_price_minor'],
      )!,
      grossAmountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gross_amount_minor'],
      )!,
      discountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}discount_minor'],
      )!,
      netAmountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}net_amount_minor'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
    );
  }

  @override
  $PurchaseLinesTable createAlias(String alias) {
    return $PurchaseLinesTable(attachedDatabase, alias);
  }
}

class PurchaseLine extends DataClass implements Insertable<PurchaseLine> {
  final int id;
  final int documentId;
  final int lineNumber;
  final String sourceLineId;
  final int productId;
  final String unitCode;
  final int conversionNumerator;
  final int conversionDenominator;
  final int quantityMilli;
  final int bonusQuantityMilli;
  final int baseQuantityMilli;
  final int unitPriceMinor;
  final int grossAmountMinor;
  final int discountMinor;
  final int netAmountMinor;
  final String currencyCode;
  const PurchaseLine({
    required this.id,
    required this.documentId,
    required this.lineNumber,
    required this.sourceLineId,
    required this.productId,
    required this.unitCode,
    required this.conversionNumerator,
    required this.conversionDenominator,
    required this.quantityMilli,
    required this.bonusQuantityMilli,
    required this.baseQuantityMilli,
    required this.unitPriceMinor,
    required this.grossAmountMinor,
    required this.discountMinor,
    required this.netAmountMinor,
    required this.currencyCode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['document_id'] = Variable<int>(documentId);
    map['line_number'] = Variable<int>(lineNumber);
    map['source_line_id'] = Variable<String>(sourceLineId);
    map['product_id'] = Variable<int>(productId);
    map['unit_code'] = Variable<String>(unitCode);
    map['conversion_numerator'] = Variable<int>(conversionNumerator);
    map['conversion_denominator'] = Variable<int>(conversionDenominator);
    map['quantity_milli'] = Variable<int>(quantityMilli);
    map['bonus_quantity_milli'] = Variable<int>(bonusQuantityMilli);
    map['base_quantity_milli'] = Variable<int>(baseQuantityMilli);
    map['unit_price_minor'] = Variable<int>(unitPriceMinor);
    map['gross_amount_minor'] = Variable<int>(grossAmountMinor);
    map['discount_minor'] = Variable<int>(discountMinor);
    map['net_amount_minor'] = Variable<int>(netAmountMinor);
    map['currency_code'] = Variable<String>(currencyCode);
    return map;
  }

  PurchaseLinesCompanion toCompanion(bool nullToAbsent) {
    return PurchaseLinesCompanion(
      id: Value(id),
      documentId: Value(documentId),
      lineNumber: Value(lineNumber),
      sourceLineId: Value(sourceLineId),
      productId: Value(productId),
      unitCode: Value(unitCode),
      conversionNumerator: Value(conversionNumerator),
      conversionDenominator: Value(conversionDenominator),
      quantityMilli: Value(quantityMilli),
      bonusQuantityMilli: Value(bonusQuantityMilli),
      baseQuantityMilli: Value(baseQuantityMilli),
      unitPriceMinor: Value(unitPriceMinor),
      grossAmountMinor: Value(grossAmountMinor),
      discountMinor: Value(discountMinor),
      netAmountMinor: Value(netAmountMinor),
      currencyCode: Value(currencyCode),
    );
  }

  factory PurchaseLine.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PurchaseLine(
      id: serializer.fromJson<int>(json['id']),
      documentId: serializer.fromJson<int>(json['documentId']),
      lineNumber: serializer.fromJson<int>(json['lineNumber']),
      sourceLineId: serializer.fromJson<String>(json['sourceLineId']),
      productId: serializer.fromJson<int>(json['productId']),
      unitCode: serializer.fromJson<String>(json['unitCode']),
      conversionNumerator: serializer.fromJson<int>(
        json['conversionNumerator'],
      ),
      conversionDenominator: serializer.fromJson<int>(
        json['conversionDenominator'],
      ),
      quantityMilli: serializer.fromJson<int>(json['quantityMilli']),
      bonusQuantityMilli: serializer.fromJson<int>(json['bonusQuantityMilli']),
      baseQuantityMilli: serializer.fromJson<int>(json['baseQuantityMilli']),
      unitPriceMinor: serializer.fromJson<int>(json['unitPriceMinor']),
      grossAmountMinor: serializer.fromJson<int>(json['grossAmountMinor']),
      discountMinor: serializer.fromJson<int>(json['discountMinor']),
      netAmountMinor: serializer.fromJson<int>(json['netAmountMinor']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'documentId': serializer.toJson<int>(documentId),
      'lineNumber': serializer.toJson<int>(lineNumber),
      'sourceLineId': serializer.toJson<String>(sourceLineId),
      'productId': serializer.toJson<int>(productId),
      'unitCode': serializer.toJson<String>(unitCode),
      'conversionNumerator': serializer.toJson<int>(conversionNumerator),
      'conversionDenominator': serializer.toJson<int>(conversionDenominator),
      'quantityMilli': serializer.toJson<int>(quantityMilli),
      'bonusQuantityMilli': serializer.toJson<int>(bonusQuantityMilli),
      'baseQuantityMilli': serializer.toJson<int>(baseQuantityMilli),
      'unitPriceMinor': serializer.toJson<int>(unitPriceMinor),
      'grossAmountMinor': serializer.toJson<int>(grossAmountMinor),
      'discountMinor': serializer.toJson<int>(discountMinor),
      'netAmountMinor': serializer.toJson<int>(netAmountMinor),
      'currencyCode': serializer.toJson<String>(currencyCode),
    };
  }

  PurchaseLine copyWith({
    int? id,
    int? documentId,
    int? lineNumber,
    String? sourceLineId,
    int? productId,
    String? unitCode,
    int? conversionNumerator,
    int? conversionDenominator,
    int? quantityMilli,
    int? bonusQuantityMilli,
    int? baseQuantityMilli,
    int? unitPriceMinor,
    int? grossAmountMinor,
    int? discountMinor,
    int? netAmountMinor,
    String? currencyCode,
  }) => PurchaseLine(
    id: id ?? this.id,
    documentId: documentId ?? this.documentId,
    lineNumber: lineNumber ?? this.lineNumber,
    sourceLineId: sourceLineId ?? this.sourceLineId,
    productId: productId ?? this.productId,
    unitCode: unitCode ?? this.unitCode,
    conversionNumerator: conversionNumerator ?? this.conversionNumerator,
    conversionDenominator: conversionDenominator ?? this.conversionDenominator,
    quantityMilli: quantityMilli ?? this.quantityMilli,
    bonusQuantityMilli: bonusQuantityMilli ?? this.bonusQuantityMilli,
    baseQuantityMilli: baseQuantityMilli ?? this.baseQuantityMilli,
    unitPriceMinor: unitPriceMinor ?? this.unitPriceMinor,
    grossAmountMinor: grossAmountMinor ?? this.grossAmountMinor,
    discountMinor: discountMinor ?? this.discountMinor,
    netAmountMinor: netAmountMinor ?? this.netAmountMinor,
    currencyCode: currencyCode ?? this.currencyCode,
  );
  PurchaseLine copyWithCompanion(PurchaseLinesCompanion data) {
    return PurchaseLine(
      id: data.id.present ? data.id.value : this.id,
      documentId: data.documentId.present
          ? data.documentId.value
          : this.documentId,
      lineNumber: data.lineNumber.present
          ? data.lineNumber.value
          : this.lineNumber,
      sourceLineId: data.sourceLineId.present
          ? data.sourceLineId.value
          : this.sourceLineId,
      productId: data.productId.present ? data.productId.value : this.productId,
      unitCode: data.unitCode.present ? data.unitCode.value : this.unitCode,
      conversionNumerator: data.conversionNumerator.present
          ? data.conversionNumerator.value
          : this.conversionNumerator,
      conversionDenominator: data.conversionDenominator.present
          ? data.conversionDenominator.value
          : this.conversionDenominator,
      quantityMilli: data.quantityMilli.present
          ? data.quantityMilli.value
          : this.quantityMilli,
      bonusQuantityMilli: data.bonusQuantityMilli.present
          ? data.bonusQuantityMilli.value
          : this.bonusQuantityMilli,
      baseQuantityMilli: data.baseQuantityMilli.present
          ? data.baseQuantityMilli.value
          : this.baseQuantityMilli,
      unitPriceMinor: data.unitPriceMinor.present
          ? data.unitPriceMinor.value
          : this.unitPriceMinor,
      grossAmountMinor: data.grossAmountMinor.present
          ? data.grossAmountMinor.value
          : this.grossAmountMinor,
      discountMinor: data.discountMinor.present
          ? data.discountMinor.value
          : this.discountMinor,
      netAmountMinor: data.netAmountMinor.present
          ? data.netAmountMinor.value
          : this.netAmountMinor,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PurchaseLine(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('lineNumber: $lineNumber, ')
          ..write('sourceLineId: $sourceLineId, ')
          ..write('productId: $productId, ')
          ..write('unitCode: $unitCode, ')
          ..write('conversionNumerator: $conversionNumerator, ')
          ..write('conversionDenominator: $conversionDenominator, ')
          ..write('quantityMilli: $quantityMilli, ')
          ..write('bonusQuantityMilli: $bonusQuantityMilli, ')
          ..write('baseQuantityMilli: $baseQuantityMilli, ')
          ..write('unitPriceMinor: $unitPriceMinor, ')
          ..write('grossAmountMinor: $grossAmountMinor, ')
          ..write('discountMinor: $discountMinor, ')
          ..write('netAmountMinor: $netAmountMinor, ')
          ..write('currencyCode: $currencyCode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    documentId,
    lineNumber,
    sourceLineId,
    productId,
    unitCode,
    conversionNumerator,
    conversionDenominator,
    quantityMilli,
    bonusQuantityMilli,
    baseQuantityMilli,
    unitPriceMinor,
    grossAmountMinor,
    discountMinor,
    netAmountMinor,
    currencyCode,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PurchaseLine &&
          other.id == this.id &&
          other.documentId == this.documentId &&
          other.lineNumber == this.lineNumber &&
          other.sourceLineId == this.sourceLineId &&
          other.productId == this.productId &&
          other.unitCode == this.unitCode &&
          other.conversionNumerator == this.conversionNumerator &&
          other.conversionDenominator == this.conversionDenominator &&
          other.quantityMilli == this.quantityMilli &&
          other.bonusQuantityMilli == this.bonusQuantityMilli &&
          other.baseQuantityMilli == this.baseQuantityMilli &&
          other.unitPriceMinor == this.unitPriceMinor &&
          other.grossAmountMinor == this.grossAmountMinor &&
          other.discountMinor == this.discountMinor &&
          other.netAmountMinor == this.netAmountMinor &&
          other.currencyCode == this.currencyCode);
}

class PurchaseLinesCompanion extends UpdateCompanion<PurchaseLine> {
  final Value<int> id;
  final Value<int> documentId;
  final Value<int> lineNumber;
  final Value<String> sourceLineId;
  final Value<int> productId;
  final Value<String> unitCode;
  final Value<int> conversionNumerator;
  final Value<int> conversionDenominator;
  final Value<int> quantityMilli;
  final Value<int> bonusQuantityMilli;
  final Value<int> baseQuantityMilli;
  final Value<int> unitPriceMinor;
  final Value<int> grossAmountMinor;
  final Value<int> discountMinor;
  final Value<int> netAmountMinor;
  final Value<String> currencyCode;
  const PurchaseLinesCompanion({
    this.id = const Value.absent(),
    this.documentId = const Value.absent(),
    this.lineNumber = const Value.absent(),
    this.sourceLineId = const Value.absent(),
    this.productId = const Value.absent(),
    this.unitCode = const Value.absent(),
    this.conversionNumerator = const Value.absent(),
    this.conversionDenominator = const Value.absent(),
    this.quantityMilli = const Value.absent(),
    this.bonusQuantityMilli = const Value.absent(),
    this.baseQuantityMilli = const Value.absent(),
    this.unitPriceMinor = const Value.absent(),
    this.grossAmountMinor = const Value.absent(),
    this.discountMinor = const Value.absent(),
    this.netAmountMinor = const Value.absent(),
    this.currencyCode = const Value.absent(),
  });
  PurchaseLinesCompanion.insert({
    this.id = const Value.absent(),
    required int documentId,
    required int lineNumber,
    required String sourceLineId,
    required int productId,
    required String unitCode,
    required int conversionNumerator,
    required int conversionDenominator,
    required int quantityMilli,
    required int bonusQuantityMilli,
    required int baseQuantityMilli,
    required int unitPriceMinor,
    required int grossAmountMinor,
    required int discountMinor,
    required int netAmountMinor,
    required String currencyCode,
  }) : documentId = Value(documentId),
       lineNumber = Value(lineNumber),
       sourceLineId = Value(sourceLineId),
       productId = Value(productId),
       unitCode = Value(unitCode),
       conversionNumerator = Value(conversionNumerator),
       conversionDenominator = Value(conversionDenominator),
       quantityMilli = Value(quantityMilli),
       bonusQuantityMilli = Value(bonusQuantityMilli),
       baseQuantityMilli = Value(baseQuantityMilli),
       unitPriceMinor = Value(unitPriceMinor),
       grossAmountMinor = Value(grossAmountMinor),
       discountMinor = Value(discountMinor),
       netAmountMinor = Value(netAmountMinor),
       currencyCode = Value(currencyCode);
  static Insertable<PurchaseLine> custom({
    Expression<int>? id,
    Expression<int>? documentId,
    Expression<int>? lineNumber,
    Expression<String>? sourceLineId,
    Expression<int>? productId,
    Expression<String>? unitCode,
    Expression<int>? conversionNumerator,
    Expression<int>? conversionDenominator,
    Expression<int>? quantityMilli,
    Expression<int>? bonusQuantityMilli,
    Expression<int>? baseQuantityMilli,
    Expression<int>? unitPriceMinor,
    Expression<int>? grossAmountMinor,
    Expression<int>? discountMinor,
    Expression<int>? netAmountMinor,
    Expression<String>? currencyCode,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (documentId != null) 'document_id': documentId,
      if (lineNumber != null) 'line_number': lineNumber,
      if (sourceLineId != null) 'source_line_id': sourceLineId,
      if (productId != null) 'product_id': productId,
      if (unitCode != null) 'unit_code': unitCode,
      if (conversionNumerator != null)
        'conversion_numerator': conversionNumerator,
      if (conversionDenominator != null)
        'conversion_denominator': conversionDenominator,
      if (quantityMilli != null) 'quantity_milli': quantityMilli,
      if (bonusQuantityMilli != null)
        'bonus_quantity_milli': bonusQuantityMilli,
      if (baseQuantityMilli != null) 'base_quantity_milli': baseQuantityMilli,
      if (unitPriceMinor != null) 'unit_price_minor': unitPriceMinor,
      if (grossAmountMinor != null) 'gross_amount_minor': grossAmountMinor,
      if (discountMinor != null) 'discount_minor': discountMinor,
      if (netAmountMinor != null) 'net_amount_minor': netAmountMinor,
      if (currencyCode != null) 'currency_code': currencyCode,
    });
  }

  PurchaseLinesCompanion copyWith({
    Value<int>? id,
    Value<int>? documentId,
    Value<int>? lineNumber,
    Value<String>? sourceLineId,
    Value<int>? productId,
    Value<String>? unitCode,
    Value<int>? conversionNumerator,
    Value<int>? conversionDenominator,
    Value<int>? quantityMilli,
    Value<int>? bonusQuantityMilli,
    Value<int>? baseQuantityMilli,
    Value<int>? unitPriceMinor,
    Value<int>? grossAmountMinor,
    Value<int>? discountMinor,
    Value<int>? netAmountMinor,
    Value<String>? currencyCode,
  }) {
    return PurchaseLinesCompanion(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      lineNumber: lineNumber ?? this.lineNumber,
      sourceLineId: sourceLineId ?? this.sourceLineId,
      productId: productId ?? this.productId,
      unitCode: unitCode ?? this.unitCode,
      conversionNumerator: conversionNumerator ?? this.conversionNumerator,
      conversionDenominator:
          conversionDenominator ?? this.conversionDenominator,
      quantityMilli: quantityMilli ?? this.quantityMilli,
      bonusQuantityMilli: bonusQuantityMilli ?? this.bonusQuantityMilli,
      baseQuantityMilli: baseQuantityMilli ?? this.baseQuantityMilli,
      unitPriceMinor: unitPriceMinor ?? this.unitPriceMinor,
      grossAmountMinor: grossAmountMinor ?? this.grossAmountMinor,
      discountMinor: discountMinor ?? this.discountMinor,
      netAmountMinor: netAmountMinor ?? this.netAmountMinor,
      currencyCode: currencyCode ?? this.currencyCode,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<int>(documentId.value);
    }
    if (lineNumber.present) {
      map['line_number'] = Variable<int>(lineNumber.value);
    }
    if (sourceLineId.present) {
      map['source_line_id'] = Variable<String>(sourceLineId.value);
    }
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
    if (quantityMilli.present) {
      map['quantity_milli'] = Variable<int>(quantityMilli.value);
    }
    if (bonusQuantityMilli.present) {
      map['bonus_quantity_milli'] = Variable<int>(bonusQuantityMilli.value);
    }
    if (baseQuantityMilli.present) {
      map['base_quantity_milli'] = Variable<int>(baseQuantityMilli.value);
    }
    if (unitPriceMinor.present) {
      map['unit_price_minor'] = Variable<int>(unitPriceMinor.value);
    }
    if (grossAmountMinor.present) {
      map['gross_amount_minor'] = Variable<int>(grossAmountMinor.value);
    }
    if (discountMinor.present) {
      map['discount_minor'] = Variable<int>(discountMinor.value);
    }
    if (netAmountMinor.present) {
      map['net_amount_minor'] = Variable<int>(netAmountMinor.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PurchaseLinesCompanion(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('lineNumber: $lineNumber, ')
          ..write('sourceLineId: $sourceLineId, ')
          ..write('productId: $productId, ')
          ..write('unitCode: $unitCode, ')
          ..write('conversionNumerator: $conversionNumerator, ')
          ..write('conversionDenominator: $conversionDenominator, ')
          ..write('quantityMilli: $quantityMilli, ')
          ..write('bonusQuantityMilli: $bonusQuantityMilli, ')
          ..write('baseQuantityMilli: $baseQuantityMilli, ')
          ..write('unitPriceMinor: $unitPriceMinor, ')
          ..write('grossAmountMinor: $grossAmountMinor, ')
          ..write('discountMinor: $discountMinor, ')
          ..write('netAmountMinor: $netAmountMinor, ')
          ..write('currencyCode: $currencyCode')
          ..write(')'))
        .toString();
  }
}

class $SaleLinesTable extends SaleLines
    with TableInfo<$SaleLinesTable, SaleLine> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SaleLinesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _documentIdMeta = const VerificationMeta(
    'documentId',
  );
  @override
  late final GeneratedColumn<int> documentId = GeneratedColumn<int>(
    'document_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES financial_documents (id)',
    ),
  );
  static const VerificationMeta _lineNumberMeta = const VerificationMeta(
    'lineNumber',
  );
  @override
  late final GeneratedColumn<int> lineNumber = GeneratedColumn<int>(
    'line_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _baseQuantityMilliMeta = const VerificationMeta(
    'baseQuantityMilli',
  );
  @override
  late final GeneratedColumn<int> baseQuantityMilli = GeneratedColumn<int>(
    'base_quantity_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitPriceMinorMeta = const VerificationMeta(
    'unitPriceMinor',
  );
  @override
  late final GeneratedColumn<int> unitPriceMinor = GeneratedColumn<int>(
    'unit_price_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _grossAmountMinorMeta = const VerificationMeta(
    'grossAmountMinor',
  );
  @override
  late final GeneratedColumn<int> grossAmountMinor = GeneratedColumn<int>(
    'gross_amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _discountMinorMeta = const VerificationMeta(
    'discountMinor',
  );
  @override
  late final GeneratedColumn<int> discountMinor = GeneratedColumn<int>(
    'discount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _netAmountMinorMeta = const VerificationMeta(
    'netAmountMinor',
  );
  @override
  late final GeneratedColumn<int> netAmountMinor = GeneratedColumn<int>(
    'net_amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _costOfGoodsSoldMinorMeta =
      const VerificationMeta('costOfGoodsSoldMinor');
  @override
  late final GeneratedColumn<int> costOfGoodsSoldMinor = GeneratedColumn<int>(
    'cost_of_goods_sold_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceListIdMeta = const VerificationMeta(
    'priceListId',
  );
  @override
  late final GeneratedColumn<int> priceListId = GeneratedColumn<int>(
    'price_list_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES price_lists (id)',
    ),
  );
  static const VerificationMeta _priceListCodeMeta = const VerificationMeta(
    'priceListCode',
  );
  @override
  late final GeneratedColumn<String> priceListCode = GeneratedColumn<String>(
    'price_list_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priceListKindMeta = const VerificationMeta(
    'priceListKind',
  );
  @override
  late final GeneratedColumn<String> priceListKind = GeneratedColumn<String>(
    'price_list_kind',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isPriceOverrideMeta = const VerificationMeta(
    'isPriceOverride',
  );
  @override
  late final GeneratedColumn<bool> isPriceOverride = GeneratedColumn<bool>(
    'is_price_override',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_price_override" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    documentId,
    lineNumber,
    sourceLineId,
    productId,
    unitCode,
    conversionNumerator,
    conversionDenominator,
    quantityMilli,
    baseQuantityMilli,
    unitPriceMinor,
    grossAmountMinor,
    discountMinor,
    netAmountMinor,
    costOfGoodsSoldMinor,
    priceListId,
    priceListCode,
    priceListKind,
    isPriceOverride,
    currencyCode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sale_lines';
  @override
  VerificationContext validateIntegrity(
    Insertable<SaleLine> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('document_id')) {
      context.handle(
        _documentIdMeta,
        documentId.isAcceptableOrUnknown(data['document_id']!, _documentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_documentIdMeta);
    }
    if (data.containsKey('line_number')) {
      context.handle(
        _lineNumberMeta,
        lineNumber.isAcceptableOrUnknown(data['line_number']!, _lineNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_lineNumberMeta);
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
    if (data.containsKey('base_quantity_milli')) {
      context.handle(
        _baseQuantityMilliMeta,
        baseQuantityMilli.isAcceptableOrUnknown(
          data['base_quantity_milli']!,
          _baseQuantityMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_baseQuantityMilliMeta);
    }
    if (data.containsKey('unit_price_minor')) {
      context.handle(
        _unitPriceMinorMeta,
        unitPriceMinor.isAcceptableOrUnknown(
          data['unit_price_minor']!,
          _unitPriceMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitPriceMinorMeta);
    }
    if (data.containsKey('gross_amount_minor')) {
      context.handle(
        _grossAmountMinorMeta,
        grossAmountMinor.isAcceptableOrUnknown(
          data['gross_amount_minor']!,
          _grossAmountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_grossAmountMinorMeta);
    }
    if (data.containsKey('discount_minor')) {
      context.handle(
        _discountMinorMeta,
        discountMinor.isAcceptableOrUnknown(
          data['discount_minor']!,
          _discountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_discountMinorMeta);
    }
    if (data.containsKey('net_amount_minor')) {
      context.handle(
        _netAmountMinorMeta,
        netAmountMinor.isAcceptableOrUnknown(
          data['net_amount_minor']!,
          _netAmountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_netAmountMinorMeta);
    }
    if (data.containsKey('cost_of_goods_sold_minor')) {
      context.handle(
        _costOfGoodsSoldMinorMeta,
        costOfGoodsSoldMinor.isAcceptableOrUnknown(
          data['cost_of_goods_sold_minor']!,
          _costOfGoodsSoldMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_costOfGoodsSoldMinorMeta);
    }
    if (data.containsKey('price_list_id')) {
      context.handle(
        _priceListIdMeta,
        priceListId.isAcceptableOrUnknown(
          data['price_list_id']!,
          _priceListIdMeta,
        ),
      );
    }
    if (data.containsKey('price_list_code')) {
      context.handle(
        _priceListCodeMeta,
        priceListCode.isAcceptableOrUnknown(
          data['price_list_code']!,
          _priceListCodeMeta,
        ),
      );
    }
    if (data.containsKey('price_list_kind')) {
      context.handle(
        _priceListKindMeta,
        priceListKind.isAcceptableOrUnknown(
          data['price_list_kind']!,
          _priceListKindMeta,
        ),
      );
    }
    if (data.containsKey('is_price_override')) {
      context.handle(
        _isPriceOverrideMeta,
        isPriceOverride.isAcceptableOrUnknown(
          data['is_price_override']!,
          _isPriceOverrideMeta,
        ),
      );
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SaleLine map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SaleLine(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      documentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}document_id'],
      )!,
      lineNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}line_number'],
      )!,
      sourceLineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_line_id'],
      )!,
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
      quantityMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity_milli'],
      )!,
      baseQuantityMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_quantity_milli'],
      )!,
      unitPriceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_price_minor'],
      )!,
      grossAmountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gross_amount_minor'],
      )!,
      discountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}discount_minor'],
      )!,
      netAmountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}net_amount_minor'],
      )!,
      costOfGoodsSoldMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cost_of_goods_sold_minor'],
      )!,
      priceListId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_list_id'],
      ),
      priceListCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}price_list_code'],
      ),
      priceListKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}price_list_kind'],
      ),
      isPriceOverride: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_price_override'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
    );
  }

  @override
  $SaleLinesTable createAlias(String alias) {
    return $SaleLinesTable(attachedDatabase, alias);
  }
}

class SaleLine extends DataClass implements Insertable<SaleLine> {
  final int id;
  final int documentId;
  final int lineNumber;
  final String sourceLineId;
  final int productId;
  final String unitCode;
  final int conversionNumerator;
  final int conversionDenominator;
  final int quantityMilli;
  final int baseQuantityMilli;
  final int unitPriceMinor;
  final int grossAmountMinor;
  final int discountMinor;
  final int netAmountMinor;
  final int costOfGoodsSoldMinor;
  final int? priceListId;
  final String? priceListCode;
  final String? priceListKind;
  final bool isPriceOverride;
  final String currencyCode;
  const SaleLine({
    required this.id,
    required this.documentId,
    required this.lineNumber,
    required this.sourceLineId,
    required this.productId,
    required this.unitCode,
    required this.conversionNumerator,
    required this.conversionDenominator,
    required this.quantityMilli,
    required this.baseQuantityMilli,
    required this.unitPriceMinor,
    required this.grossAmountMinor,
    required this.discountMinor,
    required this.netAmountMinor,
    required this.costOfGoodsSoldMinor,
    this.priceListId,
    this.priceListCode,
    this.priceListKind,
    required this.isPriceOverride,
    required this.currencyCode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['document_id'] = Variable<int>(documentId);
    map['line_number'] = Variable<int>(lineNumber);
    map['source_line_id'] = Variable<String>(sourceLineId);
    map['product_id'] = Variable<int>(productId);
    map['unit_code'] = Variable<String>(unitCode);
    map['conversion_numerator'] = Variable<int>(conversionNumerator);
    map['conversion_denominator'] = Variable<int>(conversionDenominator);
    map['quantity_milli'] = Variable<int>(quantityMilli);
    map['base_quantity_milli'] = Variable<int>(baseQuantityMilli);
    map['unit_price_minor'] = Variable<int>(unitPriceMinor);
    map['gross_amount_minor'] = Variable<int>(grossAmountMinor);
    map['discount_minor'] = Variable<int>(discountMinor);
    map['net_amount_minor'] = Variable<int>(netAmountMinor);
    map['cost_of_goods_sold_minor'] = Variable<int>(costOfGoodsSoldMinor);
    if (!nullToAbsent || priceListId != null) {
      map['price_list_id'] = Variable<int>(priceListId);
    }
    if (!nullToAbsent || priceListCode != null) {
      map['price_list_code'] = Variable<String>(priceListCode);
    }
    if (!nullToAbsent || priceListKind != null) {
      map['price_list_kind'] = Variable<String>(priceListKind);
    }
    map['is_price_override'] = Variable<bool>(isPriceOverride);
    map['currency_code'] = Variable<String>(currencyCode);
    return map;
  }

  SaleLinesCompanion toCompanion(bool nullToAbsent) {
    return SaleLinesCompanion(
      id: Value(id),
      documentId: Value(documentId),
      lineNumber: Value(lineNumber),
      sourceLineId: Value(sourceLineId),
      productId: Value(productId),
      unitCode: Value(unitCode),
      conversionNumerator: Value(conversionNumerator),
      conversionDenominator: Value(conversionDenominator),
      quantityMilli: Value(quantityMilli),
      baseQuantityMilli: Value(baseQuantityMilli),
      unitPriceMinor: Value(unitPriceMinor),
      grossAmountMinor: Value(grossAmountMinor),
      discountMinor: Value(discountMinor),
      netAmountMinor: Value(netAmountMinor),
      costOfGoodsSoldMinor: Value(costOfGoodsSoldMinor),
      priceListId: priceListId == null && nullToAbsent
          ? const Value.absent()
          : Value(priceListId),
      priceListCode: priceListCode == null && nullToAbsent
          ? const Value.absent()
          : Value(priceListCode),
      priceListKind: priceListKind == null && nullToAbsent
          ? const Value.absent()
          : Value(priceListKind),
      isPriceOverride: Value(isPriceOverride),
      currencyCode: Value(currencyCode),
    );
  }

  factory SaleLine.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SaleLine(
      id: serializer.fromJson<int>(json['id']),
      documentId: serializer.fromJson<int>(json['documentId']),
      lineNumber: serializer.fromJson<int>(json['lineNumber']),
      sourceLineId: serializer.fromJson<String>(json['sourceLineId']),
      productId: serializer.fromJson<int>(json['productId']),
      unitCode: serializer.fromJson<String>(json['unitCode']),
      conversionNumerator: serializer.fromJson<int>(
        json['conversionNumerator'],
      ),
      conversionDenominator: serializer.fromJson<int>(
        json['conversionDenominator'],
      ),
      quantityMilli: serializer.fromJson<int>(json['quantityMilli']),
      baseQuantityMilli: serializer.fromJson<int>(json['baseQuantityMilli']),
      unitPriceMinor: serializer.fromJson<int>(json['unitPriceMinor']),
      grossAmountMinor: serializer.fromJson<int>(json['grossAmountMinor']),
      discountMinor: serializer.fromJson<int>(json['discountMinor']),
      netAmountMinor: serializer.fromJson<int>(json['netAmountMinor']),
      costOfGoodsSoldMinor: serializer.fromJson<int>(
        json['costOfGoodsSoldMinor'],
      ),
      priceListId: serializer.fromJson<int?>(json['priceListId']),
      priceListCode: serializer.fromJson<String?>(json['priceListCode']),
      priceListKind: serializer.fromJson<String?>(json['priceListKind']),
      isPriceOverride: serializer.fromJson<bool>(json['isPriceOverride']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'documentId': serializer.toJson<int>(documentId),
      'lineNumber': serializer.toJson<int>(lineNumber),
      'sourceLineId': serializer.toJson<String>(sourceLineId),
      'productId': serializer.toJson<int>(productId),
      'unitCode': serializer.toJson<String>(unitCode),
      'conversionNumerator': serializer.toJson<int>(conversionNumerator),
      'conversionDenominator': serializer.toJson<int>(conversionDenominator),
      'quantityMilli': serializer.toJson<int>(quantityMilli),
      'baseQuantityMilli': serializer.toJson<int>(baseQuantityMilli),
      'unitPriceMinor': serializer.toJson<int>(unitPriceMinor),
      'grossAmountMinor': serializer.toJson<int>(grossAmountMinor),
      'discountMinor': serializer.toJson<int>(discountMinor),
      'netAmountMinor': serializer.toJson<int>(netAmountMinor),
      'costOfGoodsSoldMinor': serializer.toJson<int>(costOfGoodsSoldMinor),
      'priceListId': serializer.toJson<int?>(priceListId),
      'priceListCode': serializer.toJson<String?>(priceListCode),
      'priceListKind': serializer.toJson<String?>(priceListKind),
      'isPriceOverride': serializer.toJson<bool>(isPriceOverride),
      'currencyCode': serializer.toJson<String>(currencyCode),
    };
  }

  SaleLine copyWith({
    int? id,
    int? documentId,
    int? lineNumber,
    String? sourceLineId,
    int? productId,
    String? unitCode,
    int? conversionNumerator,
    int? conversionDenominator,
    int? quantityMilli,
    int? baseQuantityMilli,
    int? unitPriceMinor,
    int? grossAmountMinor,
    int? discountMinor,
    int? netAmountMinor,
    int? costOfGoodsSoldMinor,
    Value<int?> priceListId = const Value.absent(),
    Value<String?> priceListCode = const Value.absent(),
    Value<String?> priceListKind = const Value.absent(),
    bool? isPriceOverride,
    String? currencyCode,
  }) => SaleLine(
    id: id ?? this.id,
    documentId: documentId ?? this.documentId,
    lineNumber: lineNumber ?? this.lineNumber,
    sourceLineId: sourceLineId ?? this.sourceLineId,
    productId: productId ?? this.productId,
    unitCode: unitCode ?? this.unitCode,
    conversionNumerator: conversionNumerator ?? this.conversionNumerator,
    conversionDenominator: conversionDenominator ?? this.conversionDenominator,
    quantityMilli: quantityMilli ?? this.quantityMilli,
    baseQuantityMilli: baseQuantityMilli ?? this.baseQuantityMilli,
    unitPriceMinor: unitPriceMinor ?? this.unitPriceMinor,
    grossAmountMinor: grossAmountMinor ?? this.grossAmountMinor,
    discountMinor: discountMinor ?? this.discountMinor,
    netAmountMinor: netAmountMinor ?? this.netAmountMinor,
    costOfGoodsSoldMinor: costOfGoodsSoldMinor ?? this.costOfGoodsSoldMinor,
    priceListId: priceListId.present ? priceListId.value : this.priceListId,
    priceListCode: priceListCode.present
        ? priceListCode.value
        : this.priceListCode,
    priceListKind: priceListKind.present
        ? priceListKind.value
        : this.priceListKind,
    isPriceOverride: isPriceOverride ?? this.isPriceOverride,
    currencyCode: currencyCode ?? this.currencyCode,
  );
  SaleLine copyWithCompanion(SaleLinesCompanion data) {
    return SaleLine(
      id: data.id.present ? data.id.value : this.id,
      documentId: data.documentId.present
          ? data.documentId.value
          : this.documentId,
      lineNumber: data.lineNumber.present
          ? data.lineNumber.value
          : this.lineNumber,
      sourceLineId: data.sourceLineId.present
          ? data.sourceLineId.value
          : this.sourceLineId,
      productId: data.productId.present ? data.productId.value : this.productId,
      unitCode: data.unitCode.present ? data.unitCode.value : this.unitCode,
      conversionNumerator: data.conversionNumerator.present
          ? data.conversionNumerator.value
          : this.conversionNumerator,
      conversionDenominator: data.conversionDenominator.present
          ? data.conversionDenominator.value
          : this.conversionDenominator,
      quantityMilli: data.quantityMilli.present
          ? data.quantityMilli.value
          : this.quantityMilli,
      baseQuantityMilli: data.baseQuantityMilli.present
          ? data.baseQuantityMilli.value
          : this.baseQuantityMilli,
      unitPriceMinor: data.unitPriceMinor.present
          ? data.unitPriceMinor.value
          : this.unitPriceMinor,
      grossAmountMinor: data.grossAmountMinor.present
          ? data.grossAmountMinor.value
          : this.grossAmountMinor,
      discountMinor: data.discountMinor.present
          ? data.discountMinor.value
          : this.discountMinor,
      netAmountMinor: data.netAmountMinor.present
          ? data.netAmountMinor.value
          : this.netAmountMinor,
      costOfGoodsSoldMinor: data.costOfGoodsSoldMinor.present
          ? data.costOfGoodsSoldMinor.value
          : this.costOfGoodsSoldMinor,
      priceListId: data.priceListId.present
          ? data.priceListId.value
          : this.priceListId,
      priceListCode: data.priceListCode.present
          ? data.priceListCode.value
          : this.priceListCode,
      priceListKind: data.priceListKind.present
          ? data.priceListKind.value
          : this.priceListKind,
      isPriceOverride: data.isPriceOverride.present
          ? data.isPriceOverride.value
          : this.isPriceOverride,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SaleLine(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('lineNumber: $lineNumber, ')
          ..write('sourceLineId: $sourceLineId, ')
          ..write('productId: $productId, ')
          ..write('unitCode: $unitCode, ')
          ..write('conversionNumerator: $conversionNumerator, ')
          ..write('conversionDenominator: $conversionDenominator, ')
          ..write('quantityMilli: $quantityMilli, ')
          ..write('baseQuantityMilli: $baseQuantityMilli, ')
          ..write('unitPriceMinor: $unitPriceMinor, ')
          ..write('grossAmountMinor: $grossAmountMinor, ')
          ..write('discountMinor: $discountMinor, ')
          ..write('netAmountMinor: $netAmountMinor, ')
          ..write('costOfGoodsSoldMinor: $costOfGoodsSoldMinor, ')
          ..write('priceListId: $priceListId, ')
          ..write('priceListCode: $priceListCode, ')
          ..write('priceListKind: $priceListKind, ')
          ..write('isPriceOverride: $isPriceOverride, ')
          ..write('currencyCode: $currencyCode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    documentId,
    lineNumber,
    sourceLineId,
    productId,
    unitCode,
    conversionNumerator,
    conversionDenominator,
    quantityMilli,
    baseQuantityMilli,
    unitPriceMinor,
    grossAmountMinor,
    discountMinor,
    netAmountMinor,
    costOfGoodsSoldMinor,
    priceListId,
    priceListCode,
    priceListKind,
    isPriceOverride,
    currencyCode,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SaleLine &&
          other.id == this.id &&
          other.documentId == this.documentId &&
          other.lineNumber == this.lineNumber &&
          other.sourceLineId == this.sourceLineId &&
          other.productId == this.productId &&
          other.unitCode == this.unitCode &&
          other.conversionNumerator == this.conversionNumerator &&
          other.conversionDenominator == this.conversionDenominator &&
          other.quantityMilli == this.quantityMilli &&
          other.baseQuantityMilli == this.baseQuantityMilli &&
          other.unitPriceMinor == this.unitPriceMinor &&
          other.grossAmountMinor == this.grossAmountMinor &&
          other.discountMinor == this.discountMinor &&
          other.netAmountMinor == this.netAmountMinor &&
          other.costOfGoodsSoldMinor == this.costOfGoodsSoldMinor &&
          other.priceListId == this.priceListId &&
          other.priceListCode == this.priceListCode &&
          other.priceListKind == this.priceListKind &&
          other.isPriceOverride == this.isPriceOverride &&
          other.currencyCode == this.currencyCode);
}

class SaleLinesCompanion extends UpdateCompanion<SaleLine> {
  final Value<int> id;
  final Value<int> documentId;
  final Value<int> lineNumber;
  final Value<String> sourceLineId;
  final Value<int> productId;
  final Value<String> unitCode;
  final Value<int> conversionNumerator;
  final Value<int> conversionDenominator;
  final Value<int> quantityMilli;
  final Value<int> baseQuantityMilli;
  final Value<int> unitPriceMinor;
  final Value<int> grossAmountMinor;
  final Value<int> discountMinor;
  final Value<int> netAmountMinor;
  final Value<int> costOfGoodsSoldMinor;
  final Value<int?> priceListId;
  final Value<String?> priceListCode;
  final Value<String?> priceListKind;
  final Value<bool> isPriceOverride;
  final Value<String> currencyCode;
  const SaleLinesCompanion({
    this.id = const Value.absent(),
    this.documentId = const Value.absent(),
    this.lineNumber = const Value.absent(),
    this.sourceLineId = const Value.absent(),
    this.productId = const Value.absent(),
    this.unitCode = const Value.absent(),
    this.conversionNumerator = const Value.absent(),
    this.conversionDenominator = const Value.absent(),
    this.quantityMilli = const Value.absent(),
    this.baseQuantityMilli = const Value.absent(),
    this.unitPriceMinor = const Value.absent(),
    this.grossAmountMinor = const Value.absent(),
    this.discountMinor = const Value.absent(),
    this.netAmountMinor = const Value.absent(),
    this.costOfGoodsSoldMinor = const Value.absent(),
    this.priceListId = const Value.absent(),
    this.priceListCode = const Value.absent(),
    this.priceListKind = const Value.absent(),
    this.isPriceOverride = const Value.absent(),
    this.currencyCode = const Value.absent(),
  });
  SaleLinesCompanion.insert({
    this.id = const Value.absent(),
    required int documentId,
    required int lineNumber,
    required String sourceLineId,
    required int productId,
    required String unitCode,
    required int conversionNumerator,
    required int conversionDenominator,
    required int quantityMilli,
    required int baseQuantityMilli,
    required int unitPriceMinor,
    required int grossAmountMinor,
    required int discountMinor,
    required int netAmountMinor,
    required int costOfGoodsSoldMinor,
    this.priceListId = const Value.absent(),
    this.priceListCode = const Value.absent(),
    this.priceListKind = const Value.absent(),
    this.isPriceOverride = const Value.absent(),
    required String currencyCode,
  }) : documentId = Value(documentId),
       lineNumber = Value(lineNumber),
       sourceLineId = Value(sourceLineId),
       productId = Value(productId),
       unitCode = Value(unitCode),
       conversionNumerator = Value(conversionNumerator),
       conversionDenominator = Value(conversionDenominator),
       quantityMilli = Value(quantityMilli),
       baseQuantityMilli = Value(baseQuantityMilli),
       unitPriceMinor = Value(unitPriceMinor),
       grossAmountMinor = Value(grossAmountMinor),
       discountMinor = Value(discountMinor),
       netAmountMinor = Value(netAmountMinor),
       costOfGoodsSoldMinor = Value(costOfGoodsSoldMinor),
       currencyCode = Value(currencyCode);
  static Insertable<SaleLine> custom({
    Expression<int>? id,
    Expression<int>? documentId,
    Expression<int>? lineNumber,
    Expression<String>? sourceLineId,
    Expression<int>? productId,
    Expression<String>? unitCode,
    Expression<int>? conversionNumerator,
    Expression<int>? conversionDenominator,
    Expression<int>? quantityMilli,
    Expression<int>? baseQuantityMilli,
    Expression<int>? unitPriceMinor,
    Expression<int>? grossAmountMinor,
    Expression<int>? discountMinor,
    Expression<int>? netAmountMinor,
    Expression<int>? costOfGoodsSoldMinor,
    Expression<int>? priceListId,
    Expression<String>? priceListCode,
    Expression<String>? priceListKind,
    Expression<bool>? isPriceOverride,
    Expression<String>? currencyCode,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (documentId != null) 'document_id': documentId,
      if (lineNumber != null) 'line_number': lineNumber,
      if (sourceLineId != null) 'source_line_id': sourceLineId,
      if (productId != null) 'product_id': productId,
      if (unitCode != null) 'unit_code': unitCode,
      if (conversionNumerator != null)
        'conversion_numerator': conversionNumerator,
      if (conversionDenominator != null)
        'conversion_denominator': conversionDenominator,
      if (quantityMilli != null) 'quantity_milli': quantityMilli,
      if (baseQuantityMilli != null) 'base_quantity_milli': baseQuantityMilli,
      if (unitPriceMinor != null) 'unit_price_minor': unitPriceMinor,
      if (grossAmountMinor != null) 'gross_amount_minor': grossAmountMinor,
      if (discountMinor != null) 'discount_minor': discountMinor,
      if (netAmountMinor != null) 'net_amount_minor': netAmountMinor,
      if (costOfGoodsSoldMinor != null)
        'cost_of_goods_sold_minor': costOfGoodsSoldMinor,
      if (priceListId != null) 'price_list_id': priceListId,
      if (priceListCode != null) 'price_list_code': priceListCode,
      if (priceListKind != null) 'price_list_kind': priceListKind,
      if (isPriceOverride != null) 'is_price_override': isPriceOverride,
      if (currencyCode != null) 'currency_code': currencyCode,
    });
  }

  SaleLinesCompanion copyWith({
    Value<int>? id,
    Value<int>? documentId,
    Value<int>? lineNumber,
    Value<String>? sourceLineId,
    Value<int>? productId,
    Value<String>? unitCode,
    Value<int>? conversionNumerator,
    Value<int>? conversionDenominator,
    Value<int>? quantityMilli,
    Value<int>? baseQuantityMilli,
    Value<int>? unitPriceMinor,
    Value<int>? grossAmountMinor,
    Value<int>? discountMinor,
    Value<int>? netAmountMinor,
    Value<int>? costOfGoodsSoldMinor,
    Value<int?>? priceListId,
    Value<String?>? priceListCode,
    Value<String?>? priceListKind,
    Value<bool>? isPriceOverride,
    Value<String>? currencyCode,
  }) {
    return SaleLinesCompanion(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      lineNumber: lineNumber ?? this.lineNumber,
      sourceLineId: sourceLineId ?? this.sourceLineId,
      productId: productId ?? this.productId,
      unitCode: unitCode ?? this.unitCode,
      conversionNumerator: conversionNumerator ?? this.conversionNumerator,
      conversionDenominator:
          conversionDenominator ?? this.conversionDenominator,
      quantityMilli: quantityMilli ?? this.quantityMilli,
      baseQuantityMilli: baseQuantityMilli ?? this.baseQuantityMilli,
      unitPriceMinor: unitPriceMinor ?? this.unitPriceMinor,
      grossAmountMinor: grossAmountMinor ?? this.grossAmountMinor,
      discountMinor: discountMinor ?? this.discountMinor,
      netAmountMinor: netAmountMinor ?? this.netAmountMinor,
      costOfGoodsSoldMinor: costOfGoodsSoldMinor ?? this.costOfGoodsSoldMinor,
      priceListId: priceListId ?? this.priceListId,
      priceListCode: priceListCode ?? this.priceListCode,
      priceListKind: priceListKind ?? this.priceListKind,
      isPriceOverride: isPriceOverride ?? this.isPriceOverride,
      currencyCode: currencyCode ?? this.currencyCode,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<int>(documentId.value);
    }
    if (lineNumber.present) {
      map['line_number'] = Variable<int>(lineNumber.value);
    }
    if (sourceLineId.present) {
      map['source_line_id'] = Variable<String>(sourceLineId.value);
    }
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
    if (quantityMilli.present) {
      map['quantity_milli'] = Variable<int>(quantityMilli.value);
    }
    if (baseQuantityMilli.present) {
      map['base_quantity_milli'] = Variable<int>(baseQuantityMilli.value);
    }
    if (unitPriceMinor.present) {
      map['unit_price_minor'] = Variable<int>(unitPriceMinor.value);
    }
    if (grossAmountMinor.present) {
      map['gross_amount_minor'] = Variable<int>(grossAmountMinor.value);
    }
    if (discountMinor.present) {
      map['discount_minor'] = Variable<int>(discountMinor.value);
    }
    if (netAmountMinor.present) {
      map['net_amount_minor'] = Variable<int>(netAmountMinor.value);
    }
    if (costOfGoodsSoldMinor.present) {
      map['cost_of_goods_sold_minor'] = Variable<int>(
        costOfGoodsSoldMinor.value,
      );
    }
    if (priceListId.present) {
      map['price_list_id'] = Variable<int>(priceListId.value);
    }
    if (priceListCode.present) {
      map['price_list_code'] = Variable<String>(priceListCode.value);
    }
    if (priceListKind.present) {
      map['price_list_kind'] = Variable<String>(priceListKind.value);
    }
    if (isPriceOverride.present) {
      map['is_price_override'] = Variable<bool>(isPriceOverride.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SaleLinesCompanion(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('lineNumber: $lineNumber, ')
          ..write('sourceLineId: $sourceLineId, ')
          ..write('productId: $productId, ')
          ..write('unitCode: $unitCode, ')
          ..write('conversionNumerator: $conversionNumerator, ')
          ..write('conversionDenominator: $conversionDenominator, ')
          ..write('quantityMilli: $quantityMilli, ')
          ..write('baseQuantityMilli: $baseQuantityMilli, ')
          ..write('unitPriceMinor: $unitPriceMinor, ')
          ..write('grossAmountMinor: $grossAmountMinor, ')
          ..write('discountMinor: $discountMinor, ')
          ..write('netAmountMinor: $netAmountMinor, ')
          ..write('costOfGoodsSoldMinor: $costOfGoodsSoldMinor, ')
          ..write('priceListId: $priceListId, ')
          ..write('priceListCode: $priceListCode, ')
          ..write('priceListKind: $priceListKind, ')
          ..write('isPriceOverride: $isPriceOverride, ')
          ..write('currencyCode: $currencyCode')
          ..write(')'))
        .toString();
  }
}

class $InventoryMovementsTable extends InventoryMovements
    with TableInfo<$InventoryMovementsTable, InventoryMovement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryMovementsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _documentIdMeta = const VerificationMeta(
    'documentId',
  );
  @override
  late final GeneratedColumn<int> documentId = GeneratedColumn<int>(
    'document_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES financial_documents (id)',
    ),
  );
  static const VerificationMeta _purchaseLineIdMeta = const VerificationMeta(
    'purchaseLineId',
  );
  @override
  late final GeneratedColumn<int> purchaseLineId = GeneratedColumn<int>(
    'purchase_line_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES purchase_lines (id)',
    ),
  );
  static const VerificationMeta _saleLineIdMeta = const VerificationMeta(
    'saleLineId',
  );
  @override
  late final GeneratedColumn<int> saleLineId = GeneratedColumn<int>(
    'sale_line_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sale_lines (id)',
    ),
  );
  static const VerificationMeta _sourceLineIdMeta = const VerificationMeta(
    'sourceLineId',
  );
  @override
  late final GeneratedColumn<String> sourceLineId = GeneratedColumn<String>(
    'source_line_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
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
  static const VerificationMeta _quantityDeltaMilliMeta =
      const VerificationMeta('quantityDeltaMilli');
  @override
  late final GeneratedColumn<int> quantityDeltaMilli = GeneratedColumn<int>(
    'quantity_delta_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _carryingValueDeltaMinorMeta =
      const VerificationMeta('carryingValueDeltaMinor');
  @override
  late final GeneratedColumn<int> carryingValueDeltaMinor =
      GeneratedColumn<int>(
        'carrying_value_delta_minor',
        aliasedName,
        false,
        type: DriftSqlType.int,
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
    id,
    documentId,
    purchaseLineId,
    saleLineId,
    sourceLineId,
    productId,
    locationId,
    quantityDeltaMilli,
    carryingValueDeltaMinor,
    createdAtEpoch,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventory_movements';
  @override
  VerificationContext validateIntegrity(
    Insertable<InventoryMovement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('document_id')) {
      context.handle(
        _documentIdMeta,
        documentId.isAcceptableOrUnknown(data['document_id']!, _documentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_documentIdMeta);
    }
    if (data.containsKey('purchase_line_id')) {
      context.handle(
        _purchaseLineIdMeta,
        purchaseLineId.isAcceptableOrUnknown(
          data['purchase_line_id']!,
          _purchaseLineIdMeta,
        ),
      );
    }
    if (data.containsKey('sale_line_id')) {
      context.handle(
        _saleLineIdMeta,
        saleLineId.isAcceptableOrUnknown(
          data['sale_line_id']!,
          _saleLineIdMeta,
        ),
      );
    }
    if (data.containsKey('source_line_id')) {
      context.handle(
        _sourceLineIdMeta,
        sourceLineId.isAcceptableOrUnknown(
          data['source_line_id']!,
          _sourceLineIdMeta,
        ),
      );
    }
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
    if (data.containsKey('quantity_delta_milli')) {
      context.handle(
        _quantityDeltaMilliMeta,
        quantityDeltaMilli.isAcceptableOrUnknown(
          data['quantity_delta_milli']!,
          _quantityDeltaMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_quantityDeltaMilliMeta);
    }
    if (data.containsKey('carrying_value_delta_minor')) {
      context.handle(
        _carryingValueDeltaMinorMeta,
        carryingValueDeltaMinor.isAcceptableOrUnknown(
          data['carrying_value_delta_minor']!,
          _carryingValueDeltaMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_carryingValueDeltaMinorMeta);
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
  InventoryMovement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryMovement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      documentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}document_id'],
      )!,
      purchaseLineId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}purchase_line_id'],
      ),
      saleLineId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sale_line_id'],
      ),
      sourceLineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_line_id'],
      ),
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      locationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}location_id'],
      )!,
      quantityDeltaMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity_delta_milli'],
      )!,
      carryingValueDeltaMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}carrying_value_delta_minor'],
      )!,
      createdAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch'],
      )!,
    );
  }

  @override
  $InventoryMovementsTable createAlias(String alias) {
    return $InventoryMovementsTable(attachedDatabase, alias);
  }
}

class InventoryMovement extends DataClass
    implements Insertable<InventoryMovement> {
  final int id;
  final int documentId;
  final int? purchaseLineId;
  final int? saleLineId;
  final String? sourceLineId;
  final int productId;
  final int locationId;
  final int quantityDeltaMilli;
  final int carryingValueDeltaMinor;
  final int createdAtEpoch;
  const InventoryMovement({
    required this.id,
    required this.documentId,
    this.purchaseLineId,
    this.saleLineId,
    this.sourceLineId,
    required this.productId,
    required this.locationId,
    required this.quantityDeltaMilli,
    required this.carryingValueDeltaMinor,
    required this.createdAtEpoch,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['document_id'] = Variable<int>(documentId);
    if (!nullToAbsent || purchaseLineId != null) {
      map['purchase_line_id'] = Variable<int>(purchaseLineId);
    }
    if (!nullToAbsent || saleLineId != null) {
      map['sale_line_id'] = Variable<int>(saleLineId);
    }
    if (!nullToAbsent || sourceLineId != null) {
      map['source_line_id'] = Variable<String>(sourceLineId);
    }
    map['product_id'] = Variable<int>(productId);
    map['location_id'] = Variable<int>(locationId);
    map['quantity_delta_milli'] = Variable<int>(quantityDeltaMilli);
    map['carrying_value_delta_minor'] = Variable<int>(carryingValueDeltaMinor);
    map['created_at_epoch'] = Variable<int>(createdAtEpoch);
    return map;
  }

  InventoryMovementsCompanion toCompanion(bool nullToAbsent) {
    return InventoryMovementsCompanion(
      id: Value(id),
      documentId: Value(documentId),
      purchaseLineId: purchaseLineId == null && nullToAbsent
          ? const Value.absent()
          : Value(purchaseLineId),
      saleLineId: saleLineId == null && nullToAbsent
          ? const Value.absent()
          : Value(saleLineId),
      sourceLineId: sourceLineId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceLineId),
      productId: Value(productId),
      locationId: Value(locationId),
      quantityDeltaMilli: Value(quantityDeltaMilli),
      carryingValueDeltaMinor: Value(carryingValueDeltaMinor),
      createdAtEpoch: Value(createdAtEpoch),
    );
  }

  factory InventoryMovement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryMovement(
      id: serializer.fromJson<int>(json['id']),
      documentId: serializer.fromJson<int>(json['documentId']),
      purchaseLineId: serializer.fromJson<int?>(json['purchaseLineId']),
      saleLineId: serializer.fromJson<int?>(json['saleLineId']),
      sourceLineId: serializer.fromJson<String?>(json['sourceLineId']),
      productId: serializer.fromJson<int>(json['productId']),
      locationId: serializer.fromJson<int>(json['locationId']),
      quantityDeltaMilli: serializer.fromJson<int>(json['quantityDeltaMilli']),
      carryingValueDeltaMinor: serializer.fromJson<int>(
        json['carryingValueDeltaMinor'],
      ),
      createdAtEpoch: serializer.fromJson<int>(json['createdAtEpoch']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'documentId': serializer.toJson<int>(documentId),
      'purchaseLineId': serializer.toJson<int?>(purchaseLineId),
      'saleLineId': serializer.toJson<int?>(saleLineId),
      'sourceLineId': serializer.toJson<String?>(sourceLineId),
      'productId': serializer.toJson<int>(productId),
      'locationId': serializer.toJson<int>(locationId),
      'quantityDeltaMilli': serializer.toJson<int>(quantityDeltaMilli),
      'carryingValueDeltaMinor': serializer.toJson<int>(
        carryingValueDeltaMinor,
      ),
      'createdAtEpoch': serializer.toJson<int>(createdAtEpoch),
    };
  }

  InventoryMovement copyWith({
    int? id,
    int? documentId,
    Value<int?> purchaseLineId = const Value.absent(),
    Value<int?> saleLineId = const Value.absent(),
    Value<String?> sourceLineId = const Value.absent(),
    int? productId,
    int? locationId,
    int? quantityDeltaMilli,
    int? carryingValueDeltaMinor,
    int? createdAtEpoch,
  }) => InventoryMovement(
    id: id ?? this.id,
    documentId: documentId ?? this.documentId,
    purchaseLineId: purchaseLineId.present
        ? purchaseLineId.value
        : this.purchaseLineId,
    saleLineId: saleLineId.present ? saleLineId.value : this.saleLineId,
    sourceLineId: sourceLineId.present ? sourceLineId.value : this.sourceLineId,
    productId: productId ?? this.productId,
    locationId: locationId ?? this.locationId,
    quantityDeltaMilli: quantityDeltaMilli ?? this.quantityDeltaMilli,
    carryingValueDeltaMinor:
        carryingValueDeltaMinor ?? this.carryingValueDeltaMinor,
    createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
  );
  InventoryMovement copyWithCompanion(InventoryMovementsCompanion data) {
    return InventoryMovement(
      id: data.id.present ? data.id.value : this.id,
      documentId: data.documentId.present
          ? data.documentId.value
          : this.documentId,
      purchaseLineId: data.purchaseLineId.present
          ? data.purchaseLineId.value
          : this.purchaseLineId,
      saleLineId: data.saleLineId.present
          ? data.saleLineId.value
          : this.saleLineId,
      sourceLineId: data.sourceLineId.present
          ? data.sourceLineId.value
          : this.sourceLineId,
      productId: data.productId.present ? data.productId.value : this.productId,
      locationId: data.locationId.present
          ? data.locationId.value
          : this.locationId,
      quantityDeltaMilli: data.quantityDeltaMilli.present
          ? data.quantityDeltaMilli.value
          : this.quantityDeltaMilli,
      carryingValueDeltaMinor: data.carryingValueDeltaMinor.present
          ? data.carryingValueDeltaMinor.value
          : this.carryingValueDeltaMinor,
      createdAtEpoch: data.createdAtEpoch.present
          ? data.createdAtEpoch.value
          : this.createdAtEpoch,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryMovement(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('purchaseLineId: $purchaseLineId, ')
          ..write('saleLineId: $saleLineId, ')
          ..write('sourceLineId: $sourceLineId, ')
          ..write('productId: $productId, ')
          ..write('locationId: $locationId, ')
          ..write('quantityDeltaMilli: $quantityDeltaMilli, ')
          ..write('carryingValueDeltaMinor: $carryingValueDeltaMinor, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    documentId,
    purchaseLineId,
    saleLineId,
    sourceLineId,
    productId,
    locationId,
    quantityDeltaMilli,
    carryingValueDeltaMinor,
    createdAtEpoch,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryMovement &&
          other.id == this.id &&
          other.documentId == this.documentId &&
          other.purchaseLineId == this.purchaseLineId &&
          other.saleLineId == this.saleLineId &&
          other.sourceLineId == this.sourceLineId &&
          other.productId == this.productId &&
          other.locationId == this.locationId &&
          other.quantityDeltaMilli == this.quantityDeltaMilli &&
          other.carryingValueDeltaMinor == this.carryingValueDeltaMinor &&
          other.createdAtEpoch == this.createdAtEpoch);
}

class InventoryMovementsCompanion extends UpdateCompanion<InventoryMovement> {
  final Value<int> id;
  final Value<int> documentId;
  final Value<int?> purchaseLineId;
  final Value<int?> saleLineId;
  final Value<String?> sourceLineId;
  final Value<int> productId;
  final Value<int> locationId;
  final Value<int> quantityDeltaMilli;
  final Value<int> carryingValueDeltaMinor;
  final Value<int> createdAtEpoch;
  const InventoryMovementsCompanion({
    this.id = const Value.absent(),
    this.documentId = const Value.absent(),
    this.purchaseLineId = const Value.absent(),
    this.saleLineId = const Value.absent(),
    this.sourceLineId = const Value.absent(),
    this.productId = const Value.absent(),
    this.locationId = const Value.absent(),
    this.quantityDeltaMilli = const Value.absent(),
    this.carryingValueDeltaMinor = const Value.absent(),
    this.createdAtEpoch = const Value.absent(),
  });
  InventoryMovementsCompanion.insert({
    this.id = const Value.absent(),
    required int documentId,
    this.purchaseLineId = const Value.absent(),
    this.saleLineId = const Value.absent(),
    this.sourceLineId = const Value.absent(),
    required int productId,
    required int locationId,
    required int quantityDeltaMilli,
    required int carryingValueDeltaMinor,
    required int createdAtEpoch,
  }) : documentId = Value(documentId),
       productId = Value(productId),
       locationId = Value(locationId),
       quantityDeltaMilli = Value(quantityDeltaMilli),
       carryingValueDeltaMinor = Value(carryingValueDeltaMinor),
       createdAtEpoch = Value(createdAtEpoch);
  static Insertable<InventoryMovement> custom({
    Expression<int>? id,
    Expression<int>? documentId,
    Expression<int>? purchaseLineId,
    Expression<int>? saleLineId,
    Expression<String>? sourceLineId,
    Expression<int>? productId,
    Expression<int>? locationId,
    Expression<int>? quantityDeltaMilli,
    Expression<int>? carryingValueDeltaMinor,
    Expression<int>? createdAtEpoch,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (documentId != null) 'document_id': documentId,
      if (purchaseLineId != null) 'purchase_line_id': purchaseLineId,
      if (saleLineId != null) 'sale_line_id': saleLineId,
      if (sourceLineId != null) 'source_line_id': sourceLineId,
      if (productId != null) 'product_id': productId,
      if (locationId != null) 'location_id': locationId,
      if (quantityDeltaMilli != null)
        'quantity_delta_milli': quantityDeltaMilli,
      if (carryingValueDeltaMinor != null)
        'carrying_value_delta_minor': carryingValueDeltaMinor,
      if (createdAtEpoch != null) 'created_at_epoch': createdAtEpoch,
    });
  }

  InventoryMovementsCompanion copyWith({
    Value<int>? id,
    Value<int>? documentId,
    Value<int?>? purchaseLineId,
    Value<int?>? saleLineId,
    Value<String?>? sourceLineId,
    Value<int>? productId,
    Value<int>? locationId,
    Value<int>? quantityDeltaMilli,
    Value<int>? carryingValueDeltaMinor,
    Value<int>? createdAtEpoch,
  }) {
    return InventoryMovementsCompanion(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      purchaseLineId: purchaseLineId ?? this.purchaseLineId,
      saleLineId: saleLineId ?? this.saleLineId,
      sourceLineId: sourceLineId ?? this.sourceLineId,
      productId: productId ?? this.productId,
      locationId: locationId ?? this.locationId,
      quantityDeltaMilli: quantityDeltaMilli ?? this.quantityDeltaMilli,
      carryingValueDeltaMinor:
          carryingValueDeltaMinor ?? this.carryingValueDeltaMinor,
      createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<int>(documentId.value);
    }
    if (purchaseLineId.present) {
      map['purchase_line_id'] = Variable<int>(purchaseLineId.value);
    }
    if (saleLineId.present) {
      map['sale_line_id'] = Variable<int>(saleLineId.value);
    }
    if (sourceLineId.present) {
      map['source_line_id'] = Variable<String>(sourceLineId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (locationId.present) {
      map['location_id'] = Variable<int>(locationId.value);
    }
    if (quantityDeltaMilli.present) {
      map['quantity_delta_milli'] = Variable<int>(quantityDeltaMilli.value);
    }
    if (carryingValueDeltaMinor.present) {
      map['carrying_value_delta_minor'] = Variable<int>(
        carryingValueDeltaMinor.value,
      );
    }
    if (createdAtEpoch.present) {
      map['created_at_epoch'] = Variable<int>(createdAtEpoch.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryMovementsCompanion(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('purchaseLineId: $purchaseLineId, ')
          ..write('saleLineId: $saleLineId, ')
          ..write('sourceLineId: $sourceLineId, ')
          ..write('productId: $productId, ')
          ..write('locationId: $locationId, ')
          ..write('quantityDeltaMilli: $quantityDeltaMilli, ')
          ..write('carryingValueDeltaMinor: $carryingValueDeltaMinor, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }
}

class $SupplierEntriesTable extends SupplierEntries
    with TableInfo<$SupplierEntriesTable, SupplierEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SupplierEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _documentIdMeta = const VerificationMeta(
    'documentId',
  );
  @override
  late final GeneratedColumn<int> documentId = GeneratedColumn<int>(
    'document_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES financial_documents (id)',
    ),
  );
  static const VerificationMeta _partyIdMeta = const VerificationMeta(
    'partyId',
  );
  @override
  late final GeneratedColumn<int> partyId = GeneratedColumn<int>(
    'party_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES catalog_parties (id)',
    ),
  );
  static const VerificationMeta _payableDeltaMinorMeta = const VerificationMeta(
    'payableDeltaMinor',
  );
  @override
  late final GeneratedColumn<int> payableDeltaMinor = GeneratedColumn<int>(
    'payable_delta_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _advanceDeltaMinorMeta = const VerificationMeta(
    'advanceDeltaMinor',
  );
  @override
  late final GeneratedColumn<int> advanceDeltaMinor = GeneratedColumn<int>(
    'advance_delta_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entryKindMeta = const VerificationMeta(
    'entryKind',
  );
  @override
  late final GeneratedColumn<String> entryKind = GeneratedColumn<String>(
    'entry_kind',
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
    id,
    documentId,
    partyId,
    payableDeltaMinor,
    advanceDeltaMinor,
    entryKind,
    createdAtEpoch,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'supplier_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SupplierEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('document_id')) {
      context.handle(
        _documentIdMeta,
        documentId.isAcceptableOrUnknown(data['document_id']!, _documentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_documentIdMeta);
    }
    if (data.containsKey('party_id')) {
      context.handle(
        _partyIdMeta,
        partyId.isAcceptableOrUnknown(data['party_id']!, _partyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_partyIdMeta);
    }
    if (data.containsKey('payable_delta_minor')) {
      context.handle(
        _payableDeltaMinorMeta,
        payableDeltaMinor.isAcceptableOrUnknown(
          data['payable_delta_minor']!,
          _payableDeltaMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payableDeltaMinorMeta);
    }
    if (data.containsKey('advance_delta_minor')) {
      context.handle(
        _advanceDeltaMinorMeta,
        advanceDeltaMinor.isAcceptableOrUnknown(
          data['advance_delta_minor']!,
          _advanceDeltaMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_advanceDeltaMinorMeta);
    }
    if (data.containsKey('entry_kind')) {
      context.handle(
        _entryKindMeta,
        entryKind.isAcceptableOrUnknown(data['entry_kind']!, _entryKindMeta),
      );
    } else if (isInserting) {
      context.missing(_entryKindMeta);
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
  SupplierEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SupplierEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      documentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}document_id'],
      )!,
      partyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}party_id'],
      )!,
      payableDeltaMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}payable_delta_minor'],
      )!,
      advanceDeltaMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}advance_delta_minor'],
      )!,
      entryKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_kind'],
      )!,
      createdAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch'],
      )!,
    );
  }

  @override
  $SupplierEntriesTable createAlias(String alias) {
    return $SupplierEntriesTable(attachedDatabase, alias);
  }
}

class SupplierEntry extends DataClass implements Insertable<SupplierEntry> {
  final int id;
  final int documentId;
  final int partyId;
  final int payableDeltaMinor;
  final int advanceDeltaMinor;
  final String entryKind;
  final int createdAtEpoch;
  const SupplierEntry({
    required this.id,
    required this.documentId,
    required this.partyId,
    required this.payableDeltaMinor,
    required this.advanceDeltaMinor,
    required this.entryKind,
    required this.createdAtEpoch,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['document_id'] = Variable<int>(documentId);
    map['party_id'] = Variable<int>(partyId);
    map['payable_delta_minor'] = Variable<int>(payableDeltaMinor);
    map['advance_delta_minor'] = Variable<int>(advanceDeltaMinor);
    map['entry_kind'] = Variable<String>(entryKind);
    map['created_at_epoch'] = Variable<int>(createdAtEpoch);
    return map;
  }

  SupplierEntriesCompanion toCompanion(bool nullToAbsent) {
    return SupplierEntriesCompanion(
      id: Value(id),
      documentId: Value(documentId),
      partyId: Value(partyId),
      payableDeltaMinor: Value(payableDeltaMinor),
      advanceDeltaMinor: Value(advanceDeltaMinor),
      entryKind: Value(entryKind),
      createdAtEpoch: Value(createdAtEpoch),
    );
  }

  factory SupplierEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SupplierEntry(
      id: serializer.fromJson<int>(json['id']),
      documentId: serializer.fromJson<int>(json['documentId']),
      partyId: serializer.fromJson<int>(json['partyId']),
      payableDeltaMinor: serializer.fromJson<int>(json['payableDeltaMinor']),
      advanceDeltaMinor: serializer.fromJson<int>(json['advanceDeltaMinor']),
      entryKind: serializer.fromJson<String>(json['entryKind']),
      createdAtEpoch: serializer.fromJson<int>(json['createdAtEpoch']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'documentId': serializer.toJson<int>(documentId),
      'partyId': serializer.toJson<int>(partyId),
      'payableDeltaMinor': serializer.toJson<int>(payableDeltaMinor),
      'advanceDeltaMinor': serializer.toJson<int>(advanceDeltaMinor),
      'entryKind': serializer.toJson<String>(entryKind),
      'createdAtEpoch': serializer.toJson<int>(createdAtEpoch),
    };
  }

  SupplierEntry copyWith({
    int? id,
    int? documentId,
    int? partyId,
    int? payableDeltaMinor,
    int? advanceDeltaMinor,
    String? entryKind,
    int? createdAtEpoch,
  }) => SupplierEntry(
    id: id ?? this.id,
    documentId: documentId ?? this.documentId,
    partyId: partyId ?? this.partyId,
    payableDeltaMinor: payableDeltaMinor ?? this.payableDeltaMinor,
    advanceDeltaMinor: advanceDeltaMinor ?? this.advanceDeltaMinor,
    entryKind: entryKind ?? this.entryKind,
    createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
  );
  SupplierEntry copyWithCompanion(SupplierEntriesCompanion data) {
    return SupplierEntry(
      id: data.id.present ? data.id.value : this.id,
      documentId: data.documentId.present
          ? data.documentId.value
          : this.documentId,
      partyId: data.partyId.present ? data.partyId.value : this.partyId,
      payableDeltaMinor: data.payableDeltaMinor.present
          ? data.payableDeltaMinor.value
          : this.payableDeltaMinor,
      advanceDeltaMinor: data.advanceDeltaMinor.present
          ? data.advanceDeltaMinor.value
          : this.advanceDeltaMinor,
      entryKind: data.entryKind.present ? data.entryKind.value : this.entryKind,
      createdAtEpoch: data.createdAtEpoch.present
          ? data.createdAtEpoch.value
          : this.createdAtEpoch,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SupplierEntry(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('partyId: $partyId, ')
          ..write('payableDeltaMinor: $payableDeltaMinor, ')
          ..write('advanceDeltaMinor: $advanceDeltaMinor, ')
          ..write('entryKind: $entryKind, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    documentId,
    partyId,
    payableDeltaMinor,
    advanceDeltaMinor,
    entryKind,
    createdAtEpoch,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SupplierEntry &&
          other.id == this.id &&
          other.documentId == this.documentId &&
          other.partyId == this.partyId &&
          other.payableDeltaMinor == this.payableDeltaMinor &&
          other.advanceDeltaMinor == this.advanceDeltaMinor &&
          other.entryKind == this.entryKind &&
          other.createdAtEpoch == this.createdAtEpoch);
}

class SupplierEntriesCompanion extends UpdateCompanion<SupplierEntry> {
  final Value<int> id;
  final Value<int> documentId;
  final Value<int> partyId;
  final Value<int> payableDeltaMinor;
  final Value<int> advanceDeltaMinor;
  final Value<String> entryKind;
  final Value<int> createdAtEpoch;
  const SupplierEntriesCompanion({
    this.id = const Value.absent(),
    this.documentId = const Value.absent(),
    this.partyId = const Value.absent(),
    this.payableDeltaMinor = const Value.absent(),
    this.advanceDeltaMinor = const Value.absent(),
    this.entryKind = const Value.absent(),
    this.createdAtEpoch = const Value.absent(),
  });
  SupplierEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int documentId,
    required int partyId,
    required int payableDeltaMinor,
    required int advanceDeltaMinor,
    required String entryKind,
    required int createdAtEpoch,
  }) : documentId = Value(documentId),
       partyId = Value(partyId),
       payableDeltaMinor = Value(payableDeltaMinor),
       advanceDeltaMinor = Value(advanceDeltaMinor),
       entryKind = Value(entryKind),
       createdAtEpoch = Value(createdAtEpoch);
  static Insertable<SupplierEntry> custom({
    Expression<int>? id,
    Expression<int>? documentId,
    Expression<int>? partyId,
    Expression<int>? payableDeltaMinor,
    Expression<int>? advanceDeltaMinor,
    Expression<String>? entryKind,
    Expression<int>? createdAtEpoch,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (documentId != null) 'document_id': documentId,
      if (partyId != null) 'party_id': partyId,
      if (payableDeltaMinor != null) 'payable_delta_minor': payableDeltaMinor,
      if (advanceDeltaMinor != null) 'advance_delta_minor': advanceDeltaMinor,
      if (entryKind != null) 'entry_kind': entryKind,
      if (createdAtEpoch != null) 'created_at_epoch': createdAtEpoch,
    });
  }

  SupplierEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? documentId,
    Value<int>? partyId,
    Value<int>? payableDeltaMinor,
    Value<int>? advanceDeltaMinor,
    Value<String>? entryKind,
    Value<int>? createdAtEpoch,
  }) {
    return SupplierEntriesCompanion(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      partyId: partyId ?? this.partyId,
      payableDeltaMinor: payableDeltaMinor ?? this.payableDeltaMinor,
      advanceDeltaMinor: advanceDeltaMinor ?? this.advanceDeltaMinor,
      entryKind: entryKind ?? this.entryKind,
      createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<int>(documentId.value);
    }
    if (partyId.present) {
      map['party_id'] = Variable<int>(partyId.value);
    }
    if (payableDeltaMinor.present) {
      map['payable_delta_minor'] = Variable<int>(payableDeltaMinor.value);
    }
    if (advanceDeltaMinor.present) {
      map['advance_delta_minor'] = Variable<int>(advanceDeltaMinor.value);
    }
    if (entryKind.present) {
      map['entry_kind'] = Variable<String>(entryKind.value);
    }
    if (createdAtEpoch.present) {
      map['created_at_epoch'] = Variable<int>(createdAtEpoch.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SupplierEntriesCompanion(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('partyId: $partyId, ')
          ..write('payableDeltaMinor: $payableDeltaMinor, ')
          ..write('advanceDeltaMinor: $advanceDeltaMinor, ')
          ..write('entryKind: $entryKind, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }
}

class $CashEntriesTable extends CashEntries
    with TableInfo<$CashEntriesTable, CashEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CashEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _documentIdMeta = const VerificationMeta(
    'documentId',
  );
  @override
  late final GeneratedColumn<int> documentId = GeneratedColumn<int>(
    'document_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES financial_documents (id)',
    ),
  );
  static const VerificationMeta _cashboxCodeMeta = const VerificationMeta(
    'cashboxCode',
  );
  @override
  late final GeneratedColumn<String> cashboxCode = GeneratedColumn<String>(
    'cashbox_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deltaMinorMeta = const VerificationMeta(
    'deltaMinor',
  );
  @override
  late final GeneratedColumn<int> deltaMinor = GeneratedColumn<int>(
    'delta_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entryKindMeta = const VerificationMeta(
    'entryKind',
  );
  @override
  late final GeneratedColumn<String> entryKind = GeneratedColumn<String>(
    'entry_kind',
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
    id,
    documentId,
    cashboxCode,
    deltaMinor,
    entryKind,
    createdAtEpoch,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cash_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<CashEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('document_id')) {
      context.handle(
        _documentIdMeta,
        documentId.isAcceptableOrUnknown(data['document_id']!, _documentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_documentIdMeta);
    }
    if (data.containsKey('cashbox_code')) {
      context.handle(
        _cashboxCodeMeta,
        cashboxCode.isAcceptableOrUnknown(
          data['cashbox_code']!,
          _cashboxCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cashboxCodeMeta);
    }
    if (data.containsKey('delta_minor')) {
      context.handle(
        _deltaMinorMeta,
        deltaMinor.isAcceptableOrUnknown(data['delta_minor']!, _deltaMinorMeta),
      );
    } else if (isInserting) {
      context.missing(_deltaMinorMeta);
    }
    if (data.containsKey('entry_kind')) {
      context.handle(
        _entryKindMeta,
        entryKind.isAcceptableOrUnknown(data['entry_kind']!, _entryKindMeta),
      );
    } else if (isInserting) {
      context.missing(_entryKindMeta);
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
  CashEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CashEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      documentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}document_id'],
      )!,
      cashboxCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cashbox_code'],
      )!,
      deltaMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}delta_minor'],
      )!,
      entryKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_kind'],
      )!,
      createdAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch'],
      )!,
    );
  }

  @override
  $CashEntriesTable createAlias(String alias) {
    return $CashEntriesTable(attachedDatabase, alias);
  }
}

class CashEntry extends DataClass implements Insertable<CashEntry> {
  final int id;
  final int documentId;
  final String cashboxCode;
  final int deltaMinor;
  final String entryKind;
  final int createdAtEpoch;
  const CashEntry({
    required this.id,
    required this.documentId,
    required this.cashboxCode,
    required this.deltaMinor,
    required this.entryKind,
    required this.createdAtEpoch,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['document_id'] = Variable<int>(documentId);
    map['cashbox_code'] = Variable<String>(cashboxCode);
    map['delta_minor'] = Variable<int>(deltaMinor);
    map['entry_kind'] = Variable<String>(entryKind);
    map['created_at_epoch'] = Variable<int>(createdAtEpoch);
    return map;
  }

  CashEntriesCompanion toCompanion(bool nullToAbsent) {
    return CashEntriesCompanion(
      id: Value(id),
      documentId: Value(documentId),
      cashboxCode: Value(cashboxCode),
      deltaMinor: Value(deltaMinor),
      entryKind: Value(entryKind),
      createdAtEpoch: Value(createdAtEpoch),
    );
  }

  factory CashEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CashEntry(
      id: serializer.fromJson<int>(json['id']),
      documentId: serializer.fromJson<int>(json['documentId']),
      cashboxCode: serializer.fromJson<String>(json['cashboxCode']),
      deltaMinor: serializer.fromJson<int>(json['deltaMinor']),
      entryKind: serializer.fromJson<String>(json['entryKind']),
      createdAtEpoch: serializer.fromJson<int>(json['createdAtEpoch']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'documentId': serializer.toJson<int>(documentId),
      'cashboxCode': serializer.toJson<String>(cashboxCode),
      'deltaMinor': serializer.toJson<int>(deltaMinor),
      'entryKind': serializer.toJson<String>(entryKind),
      'createdAtEpoch': serializer.toJson<int>(createdAtEpoch),
    };
  }

  CashEntry copyWith({
    int? id,
    int? documentId,
    String? cashboxCode,
    int? deltaMinor,
    String? entryKind,
    int? createdAtEpoch,
  }) => CashEntry(
    id: id ?? this.id,
    documentId: documentId ?? this.documentId,
    cashboxCode: cashboxCode ?? this.cashboxCode,
    deltaMinor: deltaMinor ?? this.deltaMinor,
    entryKind: entryKind ?? this.entryKind,
    createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
  );
  CashEntry copyWithCompanion(CashEntriesCompanion data) {
    return CashEntry(
      id: data.id.present ? data.id.value : this.id,
      documentId: data.documentId.present
          ? data.documentId.value
          : this.documentId,
      cashboxCode: data.cashboxCode.present
          ? data.cashboxCode.value
          : this.cashboxCode,
      deltaMinor: data.deltaMinor.present
          ? data.deltaMinor.value
          : this.deltaMinor,
      entryKind: data.entryKind.present ? data.entryKind.value : this.entryKind,
      createdAtEpoch: data.createdAtEpoch.present
          ? data.createdAtEpoch.value
          : this.createdAtEpoch,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CashEntry(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('cashboxCode: $cashboxCode, ')
          ..write('deltaMinor: $deltaMinor, ')
          ..write('entryKind: $entryKind, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    documentId,
    cashboxCode,
    deltaMinor,
    entryKind,
    createdAtEpoch,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CashEntry &&
          other.id == this.id &&
          other.documentId == this.documentId &&
          other.cashboxCode == this.cashboxCode &&
          other.deltaMinor == this.deltaMinor &&
          other.entryKind == this.entryKind &&
          other.createdAtEpoch == this.createdAtEpoch);
}

class CashEntriesCompanion extends UpdateCompanion<CashEntry> {
  final Value<int> id;
  final Value<int> documentId;
  final Value<String> cashboxCode;
  final Value<int> deltaMinor;
  final Value<String> entryKind;
  final Value<int> createdAtEpoch;
  const CashEntriesCompanion({
    this.id = const Value.absent(),
    this.documentId = const Value.absent(),
    this.cashboxCode = const Value.absent(),
    this.deltaMinor = const Value.absent(),
    this.entryKind = const Value.absent(),
    this.createdAtEpoch = const Value.absent(),
  });
  CashEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int documentId,
    required String cashboxCode,
    required int deltaMinor,
    required String entryKind,
    required int createdAtEpoch,
  }) : documentId = Value(documentId),
       cashboxCode = Value(cashboxCode),
       deltaMinor = Value(deltaMinor),
       entryKind = Value(entryKind),
       createdAtEpoch = Value(createdAtEpoch);
  static Insertable<CashEntry> custom({
    Expression<int>? id,
    Expression<int>? documentId,
    Expression<String>? cashboxCode,
    Expression<int>? deltaMinor,
    Expression<String>? entryKind,
    Expression<int>? createdAtEpoch,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (documentId != null) 'document_id': documentId,
      if (cashboxCode != null) 'cashbox_code': cashboxCode,
      if (deltaMinor != null) 'delta_minor': deltaMinor,
      if (entryKind != null) 'entry_kind': entryKind,
      if (createdAtEpoch != null) 'created_at_epoch': createdAtEpoch,
    });
  }

  CashEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? documentId,
    Value<String>? cashboxCode,
    Value<int>? deltaMinor,
    Value<String>? entryKind,
    Value<int>? createdAtEpoch,
  }) {
    return CashEntriesCompanion(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      cashboxCode: cashboxCode ?? this.cashboxCode,
      deltaMinor: deltaMinor ?? this.deltaMinor,
      entryKind: entryKind ?? this.entryKind,
      createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<int>(documentId.value);
    }
    if (cashboxCode.present) {
      map['cashbox_code'] = Variable<String>(cashboxCode.value);
    }
    if (deltaMinor.present) {
      map['delta_minor'] = Variable<int>(deltaMinor.value);
    }
    if (entryKind.present) {
      map['entry_kind'] = Variable<String>(entryKind.value);
    }
    if (createdAtEpoch.present) {
      map['created_at_epoch'] = Variable<int>(createdAtEpoch.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CashEntriesCompanion(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('cashboxCode: $cashboxCode, ')
          ..write('deltaMinor: $deltaMinor, ')
          ..write('entryKind: $entryKind, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }
}

class $CashBalancesTable extends CashBalances
    with TableInfo<$CashBalancesTable, CashBalance> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CashBalancesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cashboxCodeMeta = const VerificationMeta(
    'cashboxCode',
  );
  @override
  late final GeneratedColumn<String> cashboxCode = GeneratedColumn<String>(
    'cashbox_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    cashboxCode,
    balanceMinor,
    sourceSequence,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cash_balances';
  @override
  VerificationContext validateIntegrity(
    Insertable<CashBalance> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('cashbox_code')) {
      context.handle(
        _cashboxCodeMeta,
        cashboxCode.isAcceptableOrUnknown(
          data['cashbox_code']!,
          _cashboxCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cashboxCodeMeta);
    }
    if (data.containsKey('balance_minor')) {
      context.handle(
        _balanceMinorMeta,
        balanceMinor.isAcceptableOrUnknown(
          data['balance_minor']!,
          _balanceMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_balanceMinorMeta);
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
  Set<GeneratedColumn> get $primaryKey => {cashboxCode};
  @override
  CashBalance map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CashBalance(
      cashboxCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cashbox_code'],
      )!,
      balanceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}balance_minor'],
      )!,
      sourceSequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_sequence'],
      )!,
    );
  }

  @override
  $CashBalancesTable createAlias(String alias) {
    return $CashBalancesTable(attachedDatabase, alias);
  }
}

class CashBalance extends DataClass implements Insertable<CashBalance> {
  final String cashboxCode;
  final int balanceMinor;
  final int sourceSequence;
  const CashBalance({
    required this.cashboxCode,
    required this.balanceMinor,
    required this.sourceSequence,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['cashbox_code'] = Variable<String>(cashboxCode);
    map['balance_minor'] = Variable<int>(balanceMinor);
    map['source_sequence'] = Variable<int>(sourceSequence);
    return map;
  }

  CashBalancesCompanion toCompanion(bool nullToAbsent) {
    return CashBalancesCompanion(
      cashboxCode: Value(cashboxCode),
      balanceMinor: Value(balanceMinor),
      sourceSequence: Value(sourceSequence),
    );
  }

  factory CashBalance.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CashBalance(
      cashboxCode: serializer.fromJson<String>(json['cashboxCode']),
      balanceMinor: serializer.fromJson<int>(json['balanceMinor']),
      sourceSequence: serializer.fromJson<int>(json['sourceSequence']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cashboxCode': serializer.toJson<String>(cashboxCode),
      'balanceMinor': serializer.toJson<int>(balanceMinor),
      'sourceSequence': serializer.toJson<int>(sourceSequence),
    };
  }

  CashBalance copyWith({
    String? cashboxCode,
    int? balanceMinor,
    int? sourceSequence,
  }) => CashBalance(
    cashboxCode: cashboxCode ?? this.cashboxCode,
    balanceMinor: balanceMinor ?? this.balanceMinor,
    sourceSequence: sourceSequence ?? this.sourceSequence,
  );
  CashBalance copyWithCompanion(CashBalancesCompanion data) {
    return CashBalance(
      cashboxCode: data.cashboxCode.present
          ? data.cashboxCode.value
          : this.cashboxCode,
      balanceMinor: data.balanceMinor.present
          ? data.balanceMinor.value
          : this.balanceMinor,
      sourceSequence: data.sourceSequence.present
          ? data.sourceSequence.value
          : this.sourceSequence,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CashBalance(')
          ..write('cashboxCode: $cashboxCode, ')
          ..write('balanceMinor: $balanceMinor, ')
          ..write('sourceSequence: $sourceSequence')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(cashboxCode, balanceMinor, sourceSequence);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CashBalance &&
          other.cashboxCode == this.cashboxCode &&
          other.balanceMinor == this.balanceMinor &&
          other.sourceSequence == this.sourceSequence);
}

class CashBalancesCompanion extends UpdateCompanion<CashBalance> {
  final Value<String> cashboxCode;
  final Value<int> balanceMinor;
  final Value<int> sourceSequence;
  final Value<int> rowid;
  const CashBalancesCompanion({
    this.cashboxCode = const Value.absent(),
    this.balanceMinor = const Value.absent(),
    this.sourceSequence = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CashBalancesCompanion.insert({
    required String cashboxCode,
    required int balanceMinor,
    required int sourceSequence,
    this.rowid = const Value.absent(),
  }) : cashboxCode = Value(cashboxCode),
       balanceMinor = Value(balanceMinor),
       sourceSequence = Value(sourceSequence);
  static Insertable<CashBalance> custom({
    Expression<String>? cashboxCode,
    Expression<int>? balanceMinor,
    Expression<int>? sourceSequence,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cashboxCode != null) 'cashbox_code': cashboxCode,
      if (balanceMinor != null) 'balance_minor': balanceMinor,
      if (sourceSequence != null) 'source_sequence': sourceSequence,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CashBalancesCompanion copyWith({
    Value<String>? cashboxCode,
    Value<int>? balanceMinor,
    Value<int>? sourceSequence,
    Value<int>? rowid,
  }) {
    return CashBalancesCompanion(
      cashboxCode: cashboxCode ?? this.cashboxCode,
      balanceMinor: balanceMinor ?? this.balanceMinor,
      sourceSequence: sourceSequence ?? this.sourceSequence,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cashboxCode.present) {
      map['cashbox_code'] = Variable<String>(cashboxCode.value);
    }
    if (balanceMinor.present) {
      map['balance_minor'] = Variable<int>(balanceMinor.value);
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
    return (StringBuffer('CashBalancesCompanion(')
          ..write('cashboxCode: $cashboxCode, ')
          ..write('balanceMinor: $balanceMinor, ')
          ..write('sourceSequence: $sourceSequence, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $JournalEntriesTable extends JournalEntries
    with TableInfo<$JournalEntriesTable, JournalEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _documentIdMeta = const VerificationMeta(
    'documentId',
  );
  @override
  late final GeneratedColumn<int> documentId = GeneratedColumn<int>(
    'document_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES financial_documents (id)',
    ),
  );
  static const VerificationMeta _totalDebitMinorMeta = const VerificationMeta(
    'totalDebitMinor',
  );
  @override
  late final GeneratedColumn<int> totalDebitMinor = GeneratedColumn<int>(
    'total_debit_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalCreditMinorMeta = const VerificationMeta(
    'totalCreditMinor',
  );
  @override
  late final GeneratedColumn<int> totalCreditMinor = GeneratedColumn<int>(
    'total_credit_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    id,
    documentId,
    totalDebitMinor,
    totalCreditMinor,
    createdAtEpoch,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('document_id')) {
      context.handle(
        _documentIdMeta,
        documentId.isAcceptableOrUnknown(data['document_id']!, _documentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_documentIdMeta);
    }
    if (data.containsKey('total_debit_minor')) {
      context.handle(
        _totalDebitMinorMeta,
        totalDebitMinor.isAcceptableOrUnknown(
          data['total_debit_minor']!,
          _totalDebitMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalDebitMinorMeta);
    }
    if (data.containsKey('total_credit_minor')) {
      context.handle(
        _totalCreditMinorMeta,
        totalCreditMinor.isAcceptableOrUnknown(
          data['total_credit_minor']!,
          _totalCreditMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalCreditMinorMeta);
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
  JournalEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      documentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}document_id'],
      )!,
      totalDebitMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_debit_minor'],
      )!,
      totalCreditMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_credit_minor'],
      )!,
      createdAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch'],
      )!,
    );
  }

  @override
  $JournalEntriesTable createAlias(String alias) {
    return $JournalEntriesTable(attachedDatabase, alias);
  }
}

class JournalEntry extends DataClass implements Insertable<JournalEntry> {
  final int id;
  final int documentId;
  final int totalDebitMinor;
  final int totalCreditMinor;
  final int createdAtEpoch;
  const JournalEntry({
    required this.id,
    required this.documentId,
    required this.totalDebitMinor,
    required this.totalCreditMinor,
    required this.createdAtEpoch,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['document_id'] = Variable<int>(documentId);
    map['total_debit_minor'] = Variable<int>(totalDebitMinor);
    map['total_credit_minor'] = Variable<int>(totalCreditMinor);
    map['created_at_epoch'] = Variable<int>(createdAtEpoch);
    return map;
  }

  JournalEntriesCompanion toCompanion(bool nullToAbsent) {
    return JournalEntriesCompanion(
      id: Value(id),
      documentId: Value(documentId),
      totalDebitMinor: Value(totalDebitMinor),
      totalCreditMinor: Value(totalCreditMinor),
      createdAtEpoch: Value(createdAtEpoch),
    );
  }

  factory JournalEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalEntry(
      id: serializer.fromJson<int>(json['id']),
      documentId: serializer.fromJson<int>(json['documentId']),
      totalDebitMinor: serializer.fromJson<int>(json['totalDebitMinor']),
      totalCreditMinor: serializer.fromJson<int>(json['totalCreditMinor']),
      createdAtEpoch: serializer.fromJson<int>(json['createdAtEpoch']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'documentId': serializer.toJson<int>(documentId),
      'totalDebitMinor': serializer.toJson<int>(totalDebitMinor),
      'totalCreditMinor': serializer.toJson<int>(totalCreditMinor),
      'createdAtEpoch': serializer.toJson<int>(createdAtEpoch),
    };
  }

  JournalEntry copyWith({
    int? id,
    int? documentId,
    int? totalDebitMinor,
    int? totalCreditMinor,
    int? createdAtEpoch,
  }) => JournalEntry(
    id: id ?? this.id,
    documentId: documentId ?? this.documentId,
    totalDebitMinor: totalDebitMinor ?? this.totalDebitMinor,
    totalCreditMinor: totalCreditMinor ?? this.totalCreditMinor,
    createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
  );
  JournalEntry copyWithCompanion(JournalEntriesCompanion data) {
    return JournalEntry(
      id: data.id.present ? data.id.value : this.id,
      documentId: data.documentId.present
          ? data.documentId.value
          : this.documentId,
      totalDebitMinor: data.totalDebitMinor.present
          ? data.totalDebitMinor.value
          : this.totalDebitMinor,
      totalCreditMinor: data.totalCreditMinor.present
          ? data.totalCreditMinor.value
          : this.totalCreditMinor,
      createdAtEpoch: data.createdAtEpoch.present
          ? data.createdAtEpoch.value
          : this.createdAtEpoch,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntry(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('totalDebitMinor: $totalDebitMinor, ')
          ..write('totalCreditMinor: $totalCreditMinor, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    documentId,
    totalDebitMinor,
    totalCreditMinor,
    createdAtEpoch,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalEntry &&
          other.id == this.id &&
          other.documentId == this.documentId &&
          other.totalDebitMinor == this.totalDebitMinor &&
          other.totalCreditMinor == this.totalCreditMinor &&
          other.createdAtEpoch == this.createdAtEpoch);
}

class JournalEntriesCompanion extends UpdateCompanion<JournalEntry> {
  final Value<int> id;
  final Value<int> documentId;
  final Value<int> totalDebitMinor;
  final Value<int> totalCreditMinor;
  final Value<int> createdAtEpoch;
  const JournalEntriesCompanion({
    this.id = const Value.absent(),
    this.documentId = const Value.absent(),
    this.totalDebitMinor = const Value.absent(),
    this.totalCreditMinor = const Value.absent(),
    this.createdAtEpoch = const Value.absent(),
  });
  JournalEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int documentId,
    required int totalDebitMinor,
    required int totalCreditMinor,
    required int createdAtEpoch,
  }) : documentId = Value(documentId),
       totalDebitMinor = Value(totalDebitMinor),
       totalCreditMinor = Value(totalCreditMinor),
       createdAtEpoch = Value(createdAtEpoch);
  static Insertable<JournalEntry> custom({
    Expression<int>? id,
    Expression<int>? documentId,
    Expression<int>? totalDebitMinor,
    Expression<int>? totalCreditMinor,
    Expression<int>? createdAtEpoch,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (documentId != null) 'document_id': documentId,
      if (totalDebitMinor != null) 'total_debit_minor': totalDebitMinor,
      if (totalCreditMinor != null) 'total_credit_minor': totalCreditMinor,
      if (createdAtEpoch != null) 'created_at_epoch': createdAtEpoch,
    });
  }

  JournalEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? documentId,
    Value<int>? totalDebitMinor,
    Value<int>? totalCreditMinor,
    Value<int>? createdAtEpoch,
  }) {
    return JournalEntriesCompanion(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      totalDebitMinor: totalDebitMinor ?? this.totalDebitMinor,
      totalCreditMinor: totalCreditMinor ?? this.totalCreditMinor,
      createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<int>(documentId.value);
    }
    if (totalDebitMinor.present) {
      map['total_debit_minor'] = Variable<int>(totalDebitMinor.value);
    }
    if (totalCreditMinor.present) {
      map['total_credit_minor'] = Variable<int>(totalCreditMinor.value);
    }
    if (createdAtEpoch.present) {
      map['created_at_epoch'] = Variable<int>(createdAtEpoch.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntriesCompanion(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('totalDebitMinor: $totalDebitMinor, ')
          ..write('totalCreditMinor: $totalCreditMinor, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }
}

class $JournalLinesTable extends JournalLines
    with TableInfo<$JournalLinesTable, JournalLine> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalLinesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _journalEntryIdMeta = const VerificationMeta(
    'journalEntryId',
  );
  @override
  late final GeneratedColumn<int> journalEntryId = GeneratedColumn<int>(
    'journal_entry_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES journal_entries (id)',
    ),
  );
  static const VerificationMeta _lineNumberMeta = const VerificationMeta(
    'lineNumber',
  );
  @override
  late final GeneratedColumn<int> lineNumber = GeneratedColumn<int>(
    'line_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountRoleMeta = const VerificationMeta(
    'accountRole',
  );
  @override
  late final GeneratedColumn<String> accountRole = GeneratedColumn<String>(
    'account_role',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _debitMinorMeta = const VerificationMeta(
    'debitMinor',
  );
  @override
  late final GeneratedColumn<int> debitMinor = GeneratedColumn<int>(
    'debit_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    journalEntryId,
    lineNumber,
    accountRole,
    partyId,
    debitMinor,
    creditMinor,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_lines';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalLine> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('journal_entry_id')) {
      context.handle(
        _journalEntryIdMeta,
        journalEntryId.isAcceptableOrUnknown(
          data['journal_entry_id']!,
          _journalEntryIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_journalEntryIdMeta);
    }
    if (data.containsKey('line_number')) {
      context.handle(
        _lineNumberMeta,
        lineNumber.isAcceptableOrUnknown(data['line_number']!, _lineNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_lineNumberMeta);
    }
    if (data.containsKey('account_role')) {
      context.handle(
        _accountRoleMeta,
        accountRole.isAcceptableOrUnknown(
          data['account_role']!,
          _accountRoleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountRoleMeta);
    }
    if (data.containsKey('party_id')) {
      context.handle(
        _partyIdMeta,
        partyId.isAcceptableOrUnknown(data['party_id']!, _partyIdMeta),
      );
    }
    if (data.containsKey('debit_minor')) {
      context.handle(
        _debitMinorMeta,
        debitMinor.isAcceptableOrUnknown(data['debit_minor']!, _debitMinorMeta),
      );
    } else if (isInserting) {
      context.missing(_debitMinorMeta);
    }
    if (data.containsKey('credit_minor')) {
      context.handle(
        _creditMinorMeta,
        creditMinor.isAcceptableOrUnknown(
          data['credit_minor']!,
          _creditMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_creditMinorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JournalLine map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalLine(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      journalEntryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}journal_entry_id'],
      )!,
      lineNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}line_number'],
      )!,
      accountRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_role'],
      )!,
      partyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}party_id'],
      ),
      debitMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}debit_minor'],
      )!,
      creditMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}credit_minor'],
      )!,
    );
  }

  @override
  $JournalLinesTable createAlias(String alias) {
    return $JournalLinesTable(attachedDatabase, alias);
  }
}

class JournalLine extends DataClass implements Insertable<JournalLine> {
  final int id;
  final int journalEntryId;
  final int lineNumber;
  final String accountRole;
  final int? partyId;
  final int debitMinor;
  final int creditMinor;
  const JournalLine({
    required this.id,
    required this.journalEntryId,
    required this.lineNumber,
    required this.accountRole,
    this.partyId,
    required this.debitMinor,
    required this.creditMinor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['journal_entry_id'] = Variable<int>(journalEntryId);
    map['line_number'] = Variable<int>(lineNumber);
    map['account_role'] = Variable<String>(accountRole);
    if (!nullToAbsent || partyId != null) {
      map['party_id'] = Variable<int>(partyId);
    }
    map['debit_minor'] = Variable<int>(debitMinor);
    map['credit_minor'] = Variable<int>(creditMinor);
    return map;
  }

  JournalLinesCompanion toCompanion(bool nullToAbsent) {
    return JournalLinesCompanion(
      id: Value(id),
      journalEntryId: Value(journalEntryId),
      lineNumber: Value(lineNumber),
      accountRole: Value(accountRole),
      partyId: partyId == null && nullToAbsent
          ? const Value.absent()
          : Value(partyId),
      debitMinor: Value(debitMinor),
      creditMinor: Value(creditMinor),
    );
  }

  factory JournalLine.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalLine(
      id: serializer.fromJson<int>(json['id']),
      journalEntryId: serializer.fromJson<int>(json['journalEntryId']),
      lineNumber: serializer.fromJson<int>(json['lineNumber']),
      accountRole: serializer.fromJson<String>(json['accountRole']),
      partyId: serializer.fromJson<int?>(json['partyId']),
      debitMinor: serializer.fromJson<int>(json['debitMinor']),
      creditMinor: serializer.fromJson<int>(json['creditMinor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'journalEntryId': serializer.toJson<int>(journalEntryId),
      'lineNumber': serializer.toJson<int>(lineNumber),
      'accountRole': serializer.toJson<String>(accountRole),
      'partyId': serializer.toJson<int?>(partyId),
      'debitMinor': serializer.toJson<int>(debitMinor),
      'creditMinor': serializer.toJson<int>(creditMinor),
    };
  }

  JournalLine copyWith({
    int? id,
    int? journalEntryId,
    int? lineNumber,
    String? accountRole,
    Value<int?> partyId = const Value.absent(),
    int? debitMinor,
    int? creditMinor,
  }) => JournalLine(
    id: id ?? this.id,
    journalEntryId: journalEntryId ?? this.journalEntryId,
    lineNumber: lineNumber ?? this.lineNumber,
    accountRole: accountRole ?? this.accountRole,
    partyId: partyId.present ? partyId.value : this.partyId,
    debitMinor: debitMinor ?? this.debitMinor,
    creditMinor: creditMinor ?? this.creditMinor,
  );
  JournalLine copyWithCompanion(JournalLinesCompanion data) {
    return JournalLine(
      id: data.id.present ? data.id.value : this.id,
      journalEntryId: data.journalEntryId.present
          ? data.journalEntryId.value
          : this.journalEntryId,
      lineNumber: data.lineNumber.present
          ? data.lineNumber.value
          : this.lineNumber,
      accountRole: data.accountRole.present
          ? data.accountRole.value
          : this.accountRole,
      partyId: data.partyId.present ? data.partyId.value : this.partyId,
      debitMinor: data.debitMinor.present
          ? data.debitMinor.value
          : this.debitMinor,
      creditMinor: data.creditMinor.present
          ? data.creditMinor.value
          : this.creditMinor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalLine(')
          ..write('id: $id, ')
          ..write('journalEntryId: $journalEntryId, ')
          ..write('lineNumber: $lineNumber, ')
          ..write('accountRole: $accountRole, ')
          ..write('partyId: $partyId, ')
          ..write('debitMinor: $debitMinor, ')
          ..write('creditMinor: $creditMinor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    journalEntryId,
    lineNumber,
    accountRole,
    partyId,
    debitMinor,
    creditMinor,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalLine &&
          other.id == this.id &&
          other.journalEntryId == this.journalEntryId &&
          other.lineNumber == this.lineNumber &&
          other.accountRole == this.accountRole &&
          other.partyId == this.partyId &&
          other.debitMinor == this.debitMinor &&
          other.creditMinor == this.creditMinor);
}

class JournalLinesCompanion extends UpdateCompanion<JournalLine> {
  final Value<int> id;
  final Value<int> journalEntryId;
  final Value<int> lineNumber;
  final Value<String> accountRole;
  final Value<int?> partyId;
  final Value<int> debitMinor;
  final Value<int> creditMinor;
  const JournalLinesCompanion({
    this.id = const Value.absent(),
    this.journalEntryId = const Value.absent(),
    this.lineNumber = const Value.absent(),
    this.accountRole = const Value.absent(),
    this.partyId = const Value.absent(),
    this.debitMinor = const Value.absent(),
    this.creditMinor = const Value.absent(),
  });
  JournalLinesCompanion.insert({
    this.id = const Value.absent(),
    required int journalEntryId,
    required int lineNumber,
    required String accountRole,
    this.partyId = const Value.absent(),
    required int debitMinor,
    required int creditMinor,
  }) : journalEntryId = Value(journalEntryId),
       lineNumber = Value(lineNumber),
       accountRole = Value(accountRole),
       debitMinor = Value(debitMinor),
       creditMinor = Value(creditMinor);
  static Insertable<JournalLine> custom({
    Expression<int>? id,
    Expression<int>? journalEntryId,
    Expression<int>? lineNumber,
    Expression<String>? accountRole,
    Expression<int>? partyId,
    Expression<int>? debitMinor,
    Expression<int>? creditMinor,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (journalEntryId != null) 'journal_entry_id': journalEntryId,
      if (lineNumber != null) 'line_number': lineNumber,
      if (accountRole != null) 'account_role': accountRole,
      if (partyId != null) 'party_id': partyId,
      if (debitMinor != null) 'debit_minor': debitMinor,
      if (creditMinor != null) 'credit_minor': creditMinor,
    });
  }

  JournalLinesCompanion copyWith({
    Value<int>? id,
    Value<int>? journalEntryId,
    Value<int>? lineNumber,
    Value<String>? accountRole,
    Value<int?>? partyId,
    Value<int>? debitMinor,
    Value<int>? creditMinor,
  }) {
    return JournalLinesCompanion(
      id: id ?? this.id,
      journalEntryId: journalEntryId ?? this.journalEntryId,
      lineNumber: lineNumber ?? this.lineNumber,
      accountRole: accountRole ?? this.accountRole,
      partyId: partyId ?? this.partyId,
      debitMinor: debitMinor ?? this.debitMinor,
      creditMinor: creditMinor ?? this.creditMinor,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (journalEntryId.present) {
      map['journal_entry_id'] = Variable<int>(journalEntryId.value);
    }
    if (lineNumber.present) {
      map['line_number'] = Variable<int>(lineNumber.value);
    }
    if (accountRole.present) {
      map['account_role'] = Variable<String>(accountRole.value);
    }
    if (partyId.present) {
      map['party_id'] = Variable<int>(partyId.value);
    }
    if (debitMinor.present) {
      map['debit_minor'] = Variable<int>(debitMinor.value);
    }
    if (creditMinor.present) {
      map['credit_minor'] = Variable<int>(creditMinor.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalLinesCompanion(')
          ..write('id: $id, ')
          ..write('journalEntryId: $journalEntryId, ')
          ..write('lineNumber: $lineNumber, ')
          ..write('accountRole: $accountRole, ')
          ..write('partyId: $partyId, ')
          ..write('debitMinor: $debitMinor, ')
          ..write('creditMinor: $creditMinor')
          ..write(')'))
        .toString();
  }
}

class $CustomerEntriesTable extends CustomerEntries
    with TableInfo<$CustomerEntriesTable, CustomerEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomerEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _documentIdMeta = const VerificationMeta(
    'documentId',
  );
  @override
  late final GeneratedColumn<int> documentId = GeneratedColumn<int>(
    'document_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES financial_documents (id)',
    ),
  );
  static const VerificationMeta _partyIdMeta = const VerificationMeta(
    'partyId',
  );
  @override
  late final GeneratedColumn<int> partyId = GeneratedColumn<int>(
    'party_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES catalog_parties (id)',
    ),
  );
  static const VerificationMeta _receivableDeltaMinorMeta =
      const VerificationMeta('receivableDeltaMinor');
  @override
  late final GeneratedColumn<int> receivableDeltaMinor = GeneratedColumn<int>(
    'receivable_delta_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creditDeltaMinorMeta = const VerificationMeta(
    'creditDeltaMinor',
  );
  @override
  late final GeneratedColumn<int> creditDeltaMinor = GeneratedColumn<int>(
    'credit_delta_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entryKindMeta = const VerificationMeta(
    'entryKind',
  );
  @override
  late final GeneratedColumn<String> entryKind = GeneratedColumn<String>(
    'entry_kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
    documentId,
    partyId,
    receivableDeltaMinor,
    creditDeltaMinor,
    entryKind,
    effectiveAtEpoch,
    postingSequence,
    createdAtEpoch,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'customer_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomerEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('document_id')) {
      context.handle(
        _documentIdMeta,
        documentId.isAcceptableOrUnknown(data['document_id']!, _documentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_documentIdMeta);
    }
    if (data.containsKey('party_id')) {
      context.handle(
        _partyIdMeta,
        partyId.isAcceptableOrUnknown(data['party_id']!, _partyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_partyIdMeta);
    }
    if (data.containsKey('receivable_delta_minor')) {
      context.handle(
        _receivableDeltaMinorMeta,
        receivableDeltaMinor.isAcceptableOrUnknown(
          data['receivable_delta_minor']!,
          _receivableDeltaMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_receivableDeltaMinorMeta);
    }
    if (data.containsKey('credit_delta_minor')) {
      context.handle(
        _creditDeltaMinorMeta,
        creditDeltaMinor.isAcceptableOrUnknown(
          data['credit_delta_minor']!,
          _creditDeltaMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_creditDeltaMinorMeta);
    }
    if (data.containsKey('entry_kind')) {
      context.handle(
        _entryKindMeta,
        entryKind.isAcceptableOrUnknown(data['entry_kind']!, _entryKindMeta),
      );
    } else if (isInserting) {
      context.missing(_entryKindMeta);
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
  CustomerEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomerEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      documentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}document_id'],
      )!,
      partyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}party_id'],
      )!,
      receivableDeltaMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}receivable_delta_minor'],
      )!,
      creditDeltaMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}credit_delta_minor'],
      )!,
      entryKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_kind'],
      )!,
      effectiveAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}effective_at_epoch'],
      )!,
      postingSequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}posting_sequence'],
      )!,
      createdAtEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_epoch'],
      )!,
    );
  }

  @override
  $CustomerEntriesTable createAlias(String alias) {
    return $CustomerEntriesTable(attachedDatabase, alias);
  }
}

class CustomerEntry extends DataClass implements Insertable<CustomerEntry> {
  final int id;
  final int documentId;
  final int partyId;
  final int receivableDeltaMinor;
  final int creditDeltaMinor;
  final String entryKind;
  final int effectiveAtEpoch;
  final int postingSequence;
  final int createdAtEpoch;
  const CustomerEntry({
    required this.id,
    required this.documentId,
    required this.partyId,
    required this.receivableDeltaMinor,
    required this.creditDeltaMinor,
    required this.entryKind,
    required this.effectiveAtEpoch,
    required this.postingSequence,
    required this.createdAtEpoch,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['document_id'] = Variable<int>(documentId);
    map['party_id'] = Variable<int>(partyId);
    map['receivable_delta_minor'] = Variable<int>(receivableDeltaMinor);
    map['credit_delta_minor'] = Variable<int>(creditDeltaMinor);
    map['entry_kind'] = Variable<String>(entryKind);
    map['effective_at_epoch'] = Variable<int>(effectiveAtEpoch);
    map['posting_sequence'] = Variable<int>(postingSequence);
    map['created_at_epoch'] = Variable<int>(createdAtEpoch);
    return map;
  }

  CustomerEntriesCompanion toCompanion(bool nullToAbsent) {
    return CustomerEntriesCompanion(
      id: Value(id),
      documentId: Value(documentId),
      partyId: Value(partyId),
      receivableDeltaMinor: Value(receivableDeltaMinor),
      creditDeltaMinor: Value(creditDeltaMinor),
      entryKind: Value(entryKind),
      effectiveAtEpoch: Value(effectiveAtEpoch),
      postingSequence: Value(postingSequence),
      createdAtEpoch: Value(createdAtEpoch),
    );
  }

  factory CustomerEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomerEntry(
      id: serializer.fromJson<int>(json['id']),
      documentId: serializer.fromJson<int>(json['documentId']),
      partyId: serializer.fromJson<int>(json['partyId']),
      receivableDeltaMinor: serializer.fromJson<int>(
        json['receivableDeltaMinor'],
      ),
      creditDeltaMinor: serializer.fromJson<int>(json['creditDeltaMinor']),
      entryKind: serializer.fromJson<String>(json['entryKind']),
      effectiveAtEpoch: serializer.fromJson<int>(json['effectiveAtEpoch']),
      postingSequence: serializer.fromJson<int>(json['postingSequence']),
      createdAtEpoch: serializer.fromJson<int>(json['createdAtEpoch']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'documentId': serializer.toJson<int>(documentId),
      'partyId': serializer.toJson<int>(partyId),
      'receivableDeltaMinor': serializer.toJson<int>(receivableDeltaMinor),
      'creditDeltaMinor': serializer.toJson<int>(creditDeltaMinor),
      'entryKind': serializer.toJson<String>(entryKind),
      'effectiveAtEpoch': serializer.toJson<int>(effectiveAtEpoch),
      'postingSequence': serializer.toJson<int>(postingSequence),
      'createdAtEpoch': serializer.toJson<int>(createdAtEpoch),
    };
  }

  CustomerEntry copyWith({
    int? id,
    int? documentId,
    int? partyId,
    int? receivableDeltaMinor,
    int? creditDeltaMinor,
    String? entryKind,
    int? effectiveAtEpoch,
    int? postingSequence,
    int? createdAtEpoch,
  }) => CustomerEntry(
    id: id ?? this.id,
    documentId: documentId ?? this.documentId,
    partyId: partyId ?? this.partyId,
    receivableDeltaMinor: receivableDeltaMinor ?? this.receivableDeltaMinor,
    creditDeltaMinor: creditDeltaMinor ?? this.creditDeltaMinor,
    entryKind: entryKind ?? this.entryKind,
    effectiveAtEpoch: effectiveAtEpoch ?? this.effectiveAtEpoch,
    postingSequence: postingSequence ?? this.postingSequence,
    createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
  );
  CustomerEntry copyWithCompanion(CustomerEntriesCompanion data) {
    return CustomerEntry(
      id: data.id.present ? data.id.value : this.id,
      documentId: data.documentId.present
          ? data.documentId.value
          : this.documentId,
      partyId: data.partyId.present ? data.partyId.value : this.partyId,
      receivableDeltaMinor: data.receivableDeltaMinor.present
          ? data.receivableDeltaMinor.value
          : this.receivableDeltaMinor,
      creditDeltaMinor: data.creditDeltaMinor.present
          ? data.creditDeltaMinor.value
          : this.creditDeltaMinor,
      entryKind: data.entryKind.present ? data.entryKind.value : this.entryKind,
      effectiveAtEpoch: data.effectiveAtEpoch.present
          ? data.effectiveAtEpoch.value
          : this.effectiveAtEpoch,
      postingSequence: data.postingSequence.present
          ? data.postingSequence.value
          : this.postingSequence,
      createdAtEpoch: data.createdAtEpoch.present
          ? data.createdAtEpoch.value
          : this.createdAtEpoch,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomerEntry(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('partyId: $partyId, ')
          ..write('receivableDeltaMinor: $receivableDeltaMinor, ')
          ..write('creditDeltaMinor: $creditDeltaMinor, ')
          ..write('entryKind: $entryKind, ')
          ..write('effectiveAtEpoch: $effectiveAtEpoch, ')
          ..write('postingSequence: $postingSequence, ')
          ..write('createdAtEpoch: $createdAtEpoch')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    documentId,
    partyId,
    receivableDeltaMinor,
    creditDeltaMinor,
    entryKind,
    effectiveAtEpoch,
    postingSequence,
    createdAtEpoch,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomerEntry &&
          other.id == this.id &&
          other.documentId == this.documentId &&
          other.partyId == this.partyId &&
          other.receivableDeltaMinor == this.receivableDeltaMinor &&
          other.creditDeltaMinor == this.creditDeltaMinor &&
          other.entryKind == this.entryKind &&
          other.effectiveAtEpoch == this.effectiveAtEpoch &&
          other.postingSequence == this.postingSequence &&
          other.createdAtEpoch == this.createdAtEpoch);
}

class CustomerEntriesCompanion extends UpdateCompanion<CustomerEntry> {
  final Value<int> id;
  final Value<int> documentId;
  final Value<int> partyId;
  final Value<int> receivableDeltaMinor;
  final Value<int> creditDeltaMinor;
  final Value<String> entryKind;
  final Value<int> effectiveAtEpoch;
  final Value<int> postingSequence;
  final Value<int> createdAtEpoch;
  const CustomerEntriesCompanion({
    this.id = const Value.absent(),
    this.documentId = const Value.absent(),
    this.partyId = const Value.absent(),
    this.receivableDeltaMinor = const Value.absent(),
    this.creditDeltaMinor = const Value.absent(),
    this.entryKind = const Value.absent(),
    this.effectiveAtEpoch = const Value.absent(),
    this.postingSequence = const Value.absent(),
    this.createdAtEpoch = const Value.absent(),
  });
  CustomerEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int documentId,
    required int partyId,
    required int receivableDeltaMinor,
    required int creditDeltaMinor,
    required String entryKind,
    required int effectiveAtEpoch,
    required int postingSequence,
    required int createdAtEpoch,
  }) : documentId = Value(documentId),
       partyId = Value(partyId),
       receivableDeltaMinor = Value(receivableDeltaMinor),
       creditDeltaMinor = Value(creditDeltaMinor),
       entryKind = Value(entryKind),
       effectiveAtEpoch = Value(effectiveAtEpoch),
       postingSequence = Value(postingSequence),
       createdAtEpoch = Value(createdAtEpoch);
  static Insertable<CustomerEntry> custom({
    Expression<int>? id,
    Expression<int>? documentId,
    Expression<int>? partyId,
    Expression<int>? receivableDeltaMinor,
    Expression<int>? creditDeltaMinor,
    Expression<String>? entryKind,
    Expression<int>? effectiveAtEpoch,
    Expression<int>? postingSequence,
    Expression<int>? createdAtEpoch,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (documentId != null) 'document_id': documentId,
      if (partyId != null) 'party_id': partyId,
      if (receivableDeltaMinor != null)
        'receivable_delta_minor': receivableDeltaMinor,
      if (creditDeltaMinor != null) 'credit_delta_minor': creditDeltaMinor,
      if (entryKind != null) 'entry_kind': entryKind,
      if (effectiveAtEpoch != null) 'effective_at_epoch': effectiveAtEpoch,
      if (postingSequence != null) 'posting_sequence': postingSequence,
      if (createdAtEpoch != null) 'created_at_epoch': createdAtEpoch,
    });
  }

  CustomerEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? documentId,
    Value<int>? partyId,
    Value<int>? receivableDeltaMinor,
    Value<int>? creditDeltaMinor,
    Value<String>? entryKind,
    Value<int>? effectiveAtEpoch,
    Value<int>? postingSequence,
    Value<int>? createdAtEpoch,
  }) {
    return CustomerEntriesCompanion(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      partyId: partyId ?? this.partyId,
      receivableDeltaMinor: receivableDeltaMinor ?? this.receivableDeltaMinor,
      creditDeltaMinor: creditDeltaMinor ?? this.creditDeltaMinor,
      entryKind: entryKind ?? this.entryKind,
      effectiveAtEpoch: effectiveAtEpoch ?? this.effectiveAtEpoch,
      postingSequence: postingSequence ?? this.postingSequence,
      createdAtEpoch: createdAtEpoch ?? this.createdAtEpoch,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<int>(documentId.value);
    }
    if (partyId.present) {
      map['party_id'] = Variable<int>(partyId.value);
    }
    if (receivableDeltaMinor.present) {
      map['receivable_delta_minor'] = Variable<int>(receivableDeltaMinor.value);
    }
    if (creditDeltaMinor.present) {
      map['credit_delta_minor'] = Variable<int>(creditDeltaMinor.value);
    }
    if (entryKind.present) {
      map['entry_kind'] = Variable<String>(entryKind.value);
    }
    if (effectiveAtEpoch.present) {
      map['effective_at_epoch'] = Variable<int>(effectiveAtEpoch.value);
    }
    if (postingSequence.present) {
      map['posting_sequence'] = Variable<int>(postingSequence.value);
    }
    if (createdAtEpoch.present) {
      map['created_at_epoch'] = Variable<int>(createdAtEpoch.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomerEntriesCompanion(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('partyId: $partyId, ')
          ..write('receivableDeltaMinor: $receivableDeltaMinor, ')
          ..write('creditDeltaMinor: $creditDeltaMinor, ')
          ..write('entryKind: $entryKind, ')
          ..write('effectiveAtEpoch: $effectiveAtEpoch, ')
          ..write('postingSequence: $postingSequence, ')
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
  late final $FinancialDocumentsTable financialDocuments =
      $FinancialDocumentsTable(this);
  late final $PurchaseLinesTable purchaseLines = $PurchaseLinesTable(this);
  late final $SaleLinesTable saleLines = $SaleLinesTable(this);
  late final $InventoryMovementsTable inventoryMovements =
      $InventoryMovementsTable(this);
  late final $SupplierEntriesTable supplierEntries = $SupplierEntriesTable(
    this,
  );
  late final $CashEntriesTable cashEntries = $CashEntriesTable(this);
  late final $CashBalancesTable cashBalances = $CashBalancesTable(this);
  late final $JournalEntriesTable journalEntries = $JournalEntriesTable(this);
  late final $JournalLinesTable journalLines = $JournalLinesTable(this);
  late final $CustomerEntriesTable customerEntries = $CustomerEntriesTable(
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
  late final Index idxFinancialDocumentsHistory = Index(
    'idx_financial_documents_history',
    'CREATE INDEX idx_financial_documents_history ON financial_documents (effective_at_epoch, posting_sequence, id)',
  );
  late final Index idxFinancialDocumentsSupplierHistory = Index(
    'idx_financial_documents_supplier_history',
    'CREATE INDEX idx_financial_documents_supplier_history ON financial_documents (supplier_id, effective_at_epoch, posting_sequence, id)',
  );
  late final Index idxFinancialDocumentsCustomerHistory = Index(
    'idx_financial_documents_customer_history',
    'CREATE INDEX idx_financial_documents_customer_history ON financial_documents (customer_id, effective_at_epoch, posting_sequence, id)',
  );
  late final Index idxPurchaseLinesProduct = Index(
    'idx_purchase_lines_product',
    'CREATE INDEX idx_purchase_lines_product ON purchase_lines (product_id, id)',
  );
  late final Index idxInventoryMovementsProductLocation = Index(
    'idx_inventory_movements_product_location',
    'CREATE INDEX idx_inventory_movements_product_location ON inventory_movements (product_id, location_id, id)',
  );
  late final Index idxSupplierEntriesPartyHistory = Index(
    'idx_supplier_entries_party_history',
    'CREATE INDEX idx_supplier_entries_party_history ON supplier_entries (party_id, id)',
  );
  late final Index idxCashEntriesCashboxHistory = Index(
    'idx_cash_entries_cashbox_history',
    'CREATE INDEX idx_cash_entries_cashbox_history ON cash_entries (cashbox_code, id)',
  );
  late final Index idxSaleLinesProduct = Index(
    'idx_sale_lines_product',
    'CREATE INDEX idx_sale_lines_product ON sale_lines (product_id, id)',
  );
  late final Index idxCustomerEntriesPartyHistory = Index(
    'idx_customer_entries_party_history',
    'CREATE INDEX idx_customer_entries_party_history ON customer_entries (party_id, effective_at_epoch, posting_sequence, id)',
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
    financialDocuments,
    purchaseLines,
    saleLines,
    inventoryMovements,
    supplierEntries,
    cashEntries,
    cashBalances,
    journalEntries,
    journalLines,
    customerEntries,
    idxCatalogProductsSearch,
    idxCatalogProductsCodeSearch,
    idxCatalogPartiesSearch,
    idxCatalogPartiesCodeSearch,
    idxDocumentHistoryOrder,
    idxDocumentPartyHistory,
    idxPurchasePriceProductOrder,
    idxFinancialDocumentsHistory,
    idxFinancialDocumentsSupplierHistory,
    idxFinancialDocumentsCustomerHistory,
    idxPurchaseLinesProduct,
    idxInventoryMovementsProductLocation,
    idxSupplierEntriesPartyHistory,
    idxCashEntriesCashboxHistory,
    idxSaleLinesProduct,
    idxCustomerEntriesPartyHistory,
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

  static MultiTypedResultKey<$PurchaseLinesTable, List<PurchaseLine>>
  _purchaseLinesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.purchaseLines,
    aliasName: 'catalog_products__id__purchase_lines__product_id',
  );

  $$PurchaseLinesTableProcessedTableManager get purchaseLinesRefs {
    final manager = $$PurchaseLinesTableTableManager(
      $_db,
      $_db.purchaseLines,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_purchaseLinesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SaleLinesTable, List<SaleLine>>
  _saleLinesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.saleLines,
    aliasName: 'catalog_products__id__sale_lines__product_id',
  );

  $$SaleLinesTableProcessedTableManager get saleLinesRefs {
    final manager = $$SaleLinesTableTableManager(
      $_db,
      $_db.saleLines,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_saleLinesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InventoryMovementsTable, List<InventoryMovement>>
  _inventoryMovementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inventoryMovements,
        aliasName: 'catalog_products__id__inventory_movements__product_id',
      );

  $$InventoryMovementsTableProcessedTableManager get inventoryMovementsRefs {
    final manager = $$InventoryMovementsTableTableManager(
      $_db,
      $_db.inventoryMovements,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inventoryMovementsRefsTable($_db),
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

  Expression<bool> purchaseLinesRefs(
    Expression<bool> Function($$PurchaseLinesTableFilterComposer f) f,
  ) {
    final $$PurchaseLinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseLines,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseLinesTableFilterComposer(
            $db: $db,
            $table: $db.purchaseLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> saleLinesRefs(
    Expression<bool> Function($$SaleLinesTableFilterComposer f) f,
  ) {
    final $$SaleLinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleLines,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleLinesTableFilterComposer(
            $db: $db,
            $table: $db.saleLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> inventoryMovementsRefs(
    Expression<bool> Function($$InventoryMovementsTableFilterComposer f) f,
  ) {
    final $$InventoryMovementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inventoryMovements,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InventoryMovementsTableFilterComposer(
            $db: $db,
            $table: $db.inventoryMovements,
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

  Expression<T> purchaseLinesRefs<T extends Object>(
    Expression<T> Function($$PurchaseLinesTableAnnotationComposer a) f,
  ) {
    final $$PurchaseLinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseLines,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseLinesTableAnnotationComposer(
            $db: $db,
            $table: $db.purchaseLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> saleLinesRefs<T extends Object>(
    Expression<T> Function($$SaleLinesTableAnnotationComposer a) f,
  ) {
    final $$SaleLinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleLines,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleLinesTableAnnotationComposer(
            $db: $db,
            $table: $db.saleLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> inventoryMovementsRefs<T extends Object>(
    Expression<T> Function($$InventoryMovementsTableAnnotationComposer a) f,
  ) {
    final $$InventoryMovementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inventoryMovements,
          getReferencedColumn: (t) => t.productId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InventoryMovementsTableAnnotationComposer(
                $db: $db,
                $table: $db.inventoryMovements,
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
            bool purchaseLinesRefs,
            bool saleLinesRefs,
            bool inventoryMovementsRefs,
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
                purchaseLinesRefs = false,
                saleLinesRefs = false,
                inventoryMovementsRefs = false,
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
                    if (purchaseLinesRefs) db.purchaseLines,
                    if (saleLinesRefs) db.saleLines,
                    if (inventoryMovementsRefs) db.inventoryMovements,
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
                      if (purchaseLinesRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogProduct,
                          $CatalogProductsTable,
                          PurchaseLine,
                          $PurchaseLinesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatalogProductsTableReferences
                              ._purchaseLinesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).purchaseLinesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                      if (saleLinesRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogProduct,
                          $CatalogProductsTable,
                          SaleLine,
                          $SaleLinesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatalogProductsTableReferences
                              ._saleLinesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).saleLinesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                      if (inventoryMovementsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogProduct,
                          $CatalogProductsTable,
                          InventoryMovement,
                          $InventoryMovementsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatalogProductsTableReferences
                              ._inventoryMovementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).inventoryMovementsRefs,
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
        bool purchaseLinesRefs,
        bool saleLinesRefs,
        bool inventoryMovementsRefs,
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

  static MultiTypedResultKey<$SupplierEntriesTable, List<SupplierEntry>>
  _supplierEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.supplierEntries,
    aliasName: 'catalog_parties__id__supplier_entries__party_id',
  );

  $$SupplierEntriesTableProcessedTableManager get supplierEntriesRefs {
    final manager = $$SupplierEntriesTableTableManager(
      $_db,
      $_db.supplierEntries,
    ).filter((f) => f.partyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _supplierEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$JournalLinesTable, List<JournalLine>>
  _journalLinesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.journalLines,
    aliasName: 'catalog_parties__id__journal_lines__party_id',
  );

  $$JournalLinesTableProcessedTableManager get journalLinesRefs {
    final manager = $$JournalLinesTableTableManager(
      $_db,
      $_db.journalLines,
    ).filter((f) => f.partyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_journalLinesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CustomerEntriesTable, List<CustomerEntry>>
  _customerEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.customerEntries,
    aliasName: 'catalog_parties__id__customer_entries__party_id',
  );

  $$CustomerEntriesTableProcessedTableManager get customerEntriesRefs {
    final manager = $$CustomerEntriesTableTableManager(
      $_db,
      $_db.customerEntries,
    ).filter((f) => f.partyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _customerEntriesRefsTable($_db),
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

  Expression<bool> supplierEntriesRefs(
    Expression<bool> Function($$SupplierEntriesTableFilterComposer f) f,
  ) {
    final $$SupplierEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.supplierEntries,
      getReferencedColumn: (t) => t.partyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierEntriesTableFilterComposer(
            $db: $db,
            $table: $db.supplierEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> journalLinesRefs(
    Expression<bool> Function($$JournalLinesTableFilterComposer f) f,
  ) {
    final $$JournalLinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journalLines,
      getReferencedColumn: (t) => t.partyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalLinesTableFilterComposer(
            $db: $db,
            $table: $db.journalLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> customerEntriesRefs(
    Expression<bool> Function($$CustomerEntriesTableFilterComposer f) f,
  ) {
    final $$CustomerEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customerEntries,
      getReferencedColumn: (t) => t.partyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomerEntriesTableFilterComposer(
            $db: $db,
            $table: $db.customerEntries,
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

  Expression<T> supplierEntriesRefs<T extends Object>(
    Expression<T> Function($$SupplierEntriesTableAnnotationComposer a) f,
  ) {
    final $$SupplierEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.supplierEntries,
      getReferencedColumn: (t) => t.partyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.supplierEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> journalLinesRefs<T extends Object>(
    Expression<T> Function($$JournalLinesTableAnnotationComposer a) f,
  ) {
    final $$JournalLinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journalLines,
      getReferencedColumn: (t) => t.partyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalLinesTableAnnotationComposer(
            $db: $db,
            $table: $db.journalLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> customerEntriesRefs<T extends Object>(
    Expression<T> Function($$CustomerEntriesTableAnnotationComposer a) f,
  ) {
    final $$CustomerEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customerEntries,
      getReferencedColumn: (t) => t.partyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomerEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.customerEntries,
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
            bool supplierEntriesRefs,
            bool journalLinesRefs,
            bool customerEntriesRefs,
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
              ({
                partyBalancesRefs = false,
                documentSummariesRefs = false,
                supplierEntriesRefs = false,
                journalLinesRefs = false,
                customerEntriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (partyBalancesRefs) db.partyBalances,
                    if (documentSummariesRefs) db.documentSummaries,
                    if (supplierEntriesRefs) db.supplierEntries,
                    if (journalLinesRefs) db.journalLines,
                    if (customerEntriesRefs) db.customerEntries,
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
                      if (supplierEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogParty,
                          $CatalogPartiesTable,
                          SupplierEntry,
                          $SupplierEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatalogPartiesTableReferences
                              ._supplierEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogPartiesTableReferences(
                                db,
                                table,
                                p0,
                              ).supplierEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'party_id',
                          typedResults: items,
                        ),
                      if (journalLinesRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogParty,
                          $CatalogPartiesTable,
                          JournalLine,
                          $JournalLinesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatalogPartiesTableReferences
                              ._journalLinesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogPartiesTableReferences(
                                db,
                                table,
                                p0,
                              ).journalLinesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'party_id',
                          typedResults: items,
                        ),
                      if (customerEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogParty,
                          $CatalogPartiesTable,
                          CustomerEntry,
                          $CustomerEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatalogPartiesTableReferences
                              ._customerEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogPartiesTableReferences(
                                db,
                                table,
                                p0,
                              ).customerEntriesRefs,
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
        bool supplierEntriesRefs,
        bool journalLinesRefs,
        bool customerEntriesRefs,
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

  static MultiTypedResultKey<$FinancialDocumentsTable, List<FinancialDocument>>
  _financialDocumentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.financialDocuments,
        aliasName:
            'catalog_stock_locations__id__financial_documents__location_id',
      );

  $$FinancialDocumentsTableProcessedTableManager get financialDocumentsRefs {
    final manager = $$FinancialDocumentsTableTableManager(
      $_db,
      $_db.financialDocuments,
    ).filter((f) => f.locationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _financialDocumentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InventoryMovementsTable, List<InventoryMovement>>
  _inventoryMovementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inventoryMovements,
        aliasName:
            'catalog_stock_locations__id__inventory_movements__location_id',
      );

  $$InventoryMovementsTableProcessedTableManager get inventoryMovementsRefs {
    final manager = $$InventoryMovementsTableTableManager(
      $_db,
      $_db.inventoryMovements,
    ).filter((f) => f.locationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inventoryMovementsRefsTable($_db),
    );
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

  Expression<bool> financialDocumentsRefs(
    Expression<bool> Function($$FinancialDocumentsTableFilterComposer f) f,
  ) {
    final $$FinancialDocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.financialDocuments,
      getReferencedColumn: (t) => t.locationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FinancialDocumentsTableFilterComposer(
            $db: $db,
            $table: $db.financialDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> inventoryMovementsRefs(
    Expression<bool> Function($$InventoryMovementsTableFilterComposer f) f,
  ) {
    final $$InventoryMovementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inventoryMovements,
      getReferencedColumn: (t) => t.locationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InventoryMovementsTableFilterComposer(
            $db: $db,
            $table: $db.inventoryMovements,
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

  Expression<T> financialDocumentsRefs<T extends Object>(
    Expression<T> Function($$FinancialDocumentsTableAnnotationComposer a) f,
  ) {
    final $$FinancialDocumentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.financialDocuments,
          getReferencedColumn: (t) => t.locationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FinancialDocumentsTableAnnotationComposer(
                $db: $db,
                $table: $db.financialDocuments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> inventoryMovementsRefs<T extends Object>(
    Expression<T> Function($$InventoryMovementsTableAnnotationComposer a) f,
  ) {
    final $$InventoryMovementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inventoryMovements,
          getReferencedColumn: (t) => t.locationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InventoryMovementsTableAnnotationComposer(
                $db: $db,
                $table: $db.inventoryMovements,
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
          PrefetchHooks Function({
            bool stockBalancesRefs,
            bool financialDocumentsRefs,
            bool inventoryMovementsRefs,
          })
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
          prefetchHooksCallback:
              ({
                stockBalancesRefs = false,
                financialDocumentsRefs = false,
                inventoryMovementsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (stockBalancesRefs) db.stockBalances,
                    if (financialDocumentsRefs) db.financialDocuments,
                    if (inventoryMovementsRefs) db.inventoryMovements,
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
                          referencedTable:
                              $$CatalogStockLocationsTableReferences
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
                      if (financialDocumentsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogStockLocation,
                          $CatalogStockLocationsTable,
                          FinancialDocument,
                          $FinancialDocumentsTable
                        >(
                          currentTable: table,
                          referencedTable:
                              $$CatalogStockLocationsTableReferences
                                  ._financialDocumentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogStockLocationsTableReferences(
                                db,
                                table,
                                p0,
                              ).financialDocumentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'location_id',
                          typedResults: items,
                        ),
                      if (inventoryMovementsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogStockLocation,
                          $CatalogStockLocationsTable,
                          InventoryMovement,
                          $InventoryMovementsTable
                        >(
                          currentTable: table,
                          referencedTable:
                              $$CatalogStockLocationsTableReferences
                                  ._inventoryMovementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogStockLocationsTableReferences(
                                db,
                                table,
                                p0,
                              ).inventoryMovementsRefs,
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
      PrefetchHooks Function({
        bool stockBalancesRefs,
        bool financialDocumentsRefs,
        bool inventoryMovementsRefs,
      })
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
      Value<int> supplierAdvanceMinor,
      required int sourceSequence,
    });
typedef $$PartyBalancesTableUpdateCompanionBuilder =
    PartyBalancesCompanion Function({
      Value<int> partyId,
      Value<int> receivableMinor,
      Value<int> payableMinor,
      Value<int> creditMinor,
      Value<int> supplierAdvanceMinor,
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

  ColumnFilters<int> get supplierAdvanceMinor => $composableBuilder(
    column: $table.supplierAdvanceMinor,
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

  ColumnOrderings<int> get supplierAdvanceMinor => $composableBuilder(
    column: $table.supplierAdvanceMinor,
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

  GeneratedColumn<int> get supplierAdvanceMinor => $composableBuilder(
    column: $table.supplierAdvanceMinor,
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
                Value<int> supplierAdvanceMinor = const Value.absent(),
                Value<int> sourceSequence = const Value.absent(),
              }) => PartyBalancesCompanion(
                partyId: partyId,
                receivableMinor: receivableMinor,
                payableMinor: payableMinor,
                creditMinor: creditMinor,
                supplierAdvanceMinor: supplierAdvanceMinor,
                sourceSequence: sourceSequence,
              ),
          createCompanionCallback:
              ({
                Value<int> partyId = const Value.absent(),
                Value<int> receivableMinor = const Value.absent(),
                Value<int> payableMinor = const Value.absent(),
                Value<int> creditMinor = const Value.absent(),
                Value<int> supplierAdvanceMinor = const Value.absent(),
                required int sourceSequence,
              }) => PartyBalancesCompanion.insert(
                partyId: partyId,
                receivableMinor: receivableMinor,
                payableMinor: payableMinor,
                creditMinor: creditMinor,
                supplierAdvanceMinor: supplierAdvanceMinor,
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
      Value<int?> resultDocumentId,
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
      Value<int?> resultDocumentId,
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

  static MultiTypedResultKey<$FinancialDocumentsTable, List<FinancialDocument>>
  _financialDocumentsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.financialDocuments,
    aliasName:
        'operation_receipts__operation_id__financial_documents__operation_id',
  );

  $$FinancialDocumentsTableProcessedTableManager get financialDocumentsRefs {
    final manager =
        $$FinancialDocumentsTableTableManager(
          $_db,
          $_db.financialDocuments,
        ).filter(
          (f) => f.operationId.operationId.sqlEquals(
            $_itemColumn<String>('operation_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _financialDocumentsRefsTable($_db),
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

  ColumnFilters<int> get resultDocumentId => $composableBuilder(
    column: $table.resultDocumentId,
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

  Expression<bool> financialDocumentsRefs(
    Expression<bool> Function($$FinancialDocumentsTableFilterComposer f) f,
  ) {
    final $$FinancialDocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.operationId,
      referencedTable: $db.financialDocuments,
      getReferencedColumn: (t) => t.operationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FinancialDocumentsTableFilterComposer(
            $db: $db,
            $table: $db.financialDocuments,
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

  ColumnOrderings<int> get resultDocumentId => $composableBuilder(
    column: $table.resultDocumentId,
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

  GeneratedColumn<int> get resultDocumentId => $composableBuilder(
    column: $table.resultDocumentId,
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

  Expression<T> financialDocumentsRefs<T extends Object>(
    Expression<T> Function($$FinancialDocumentsTableAnnotationComposer a) f,
  ) {
    final $$FinancialDocumentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.operationId,
          referencedTable: $db.financialDocuments,
          getReferencedColumn: (t) => t.operationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FinancialDocumentsTableAnnotationComposer(
                $db: $db,
                $table: $db.financialDocuments,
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
          PrefetchHooks Function({
            bool purchasePriceEventsRefs,
            bool financialDocumentsRefs,
          })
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
                Value<int?> resultDocumentId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OperationReceiptsCompanion(
                operationId: operationId,
                payloadHash: payloadHash,
                resultCode: resultCode,
                resultCount: resultCount,
                status: status,
                createdAtEpoch: createdAtEpoch,
                committedAtEpoch: committedAtEpoch,
                resultDocumentId: resultDocumentId,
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
                Value<int?> resultDocumentId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OperationReceiptsCompanion.insert(
                operationId: operationId,
                payloadHash: payloadHash,
                resultCode: resultCode,
                resultCount: resultCount,
                status: status,
                createdAtEpoch: createdAtEpoch,
                committedAtEpoch: committedAtEpoch,
                resultDocumentId: resultDocumentId,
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
          prefetchHooksCallback:
              ({
                purchasePriceEventsRefs = false,
                financialDocumentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (purchasePriceEventsRefs) db.purchasePriceEvents,
                    if (financialDocumentsRefs) db.financialDocuments,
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
                      if (financialDocumentsRefs)
                        await $_getPrefetchedDataByColumns<
                          OperationReceipt,
                          $OperationReceiptsTable,
                          FinancialDocument,
                          $FinancialDocumentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$OperationReceiptsTableReferences
                              ._financialDocumentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OperationReceiptsTableReferences(
                                db,
                                table,
                                p0,
                              ).financialDocumentsRefs,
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
      PrefetchHooks Function({
        bool purchasePriceEventsRefs,
        bool financialDocumentsRefs,
      })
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

  static MultiTypedResultKey<$SaleLinesTable, List<SaleLine>>
  _saleLinesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.saleLines,
    aliasName: 'price_lists__id__sale_lines__price_list_id',
  );

  $$SaleLinesTableProcessedTableManager get saleLinesRefs {
    final manager = $$SaleLinesTableTableManager(
      $_db,
      $_db.saleLines,
    ).filter((f) => f.priceListId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_saleLinesRefsTable($_db));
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

  Expression<bool> saleLinesRefs(
    Expression<bool> Function($$SaleLinesTableFilterComposer f) f,
  ) {
    final $$SaleLinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleLines,
      getReferencedColumn: (t) => t.priceListId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleLinesTableFilterComposer(
            $db: $db,
            $table: $db.saleLines,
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

  Expression<T> saleLinesRefs<T extends Object>(
    Expression<T> Function($$SaleLinesTableAnnotationComposer a) f,
  ) {
    final $$SaleLinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleLines,
      getReferencedColumn: (t) => t.priceListId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleLinesTableAnnotationComposer(
            $db: $db,
            $table: $db.saleLines,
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
          PrefetchHooks Function({
            bool priceListEntriesRefs,
            bool saleLinesRefs,
          })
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
          prefetchHooksCallback:
              ({priceListEntriesRefs = false, saleLinesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (priceListEntriesRefs) db.priceListEntries,
                    if (saleLinesRefs) db.saleLines,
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
                      if (saleLinesRefs)
                        await $_getPrefetchedDataByColumns<
                          PriceList,
                          $PriceListsTable,
                          SaleLine,
                          $SaleLinesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PriceListsTableReferences
                              ._saleLinesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PriceListsTableReferences(
                                db,
                                table,
                                p0,
                              ).saleLinesRefs,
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
      PrefetchHooks Function({bool priceListEntriesRefs, bool saleLinesRefs})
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
typedef $$FinancialDocumentsTableCreateCompanionBuilder =
    FinancialDocumentsCompanion Function({
      Value<int> id,
      required String externalId,
      required String operationId,
      required String documentType,
      Value<int?> supplierId,
      Value<int?> customerId,
      Value<int?> locationId,
      Value<String?> cashboxCode,
      required String currencyCode,
      required int businessDate,
      required int effectiveAtEpoch,
      required int postingSequence,
      required int grossTotalMinor,
      required int discountTotalMinor,
      required int netTotalMinor,
      required int paidTotalMinor,
      required int createdAtEpoch,
      required int postedAtEpoch,
      Value<String> note,
    });
typedef $$FinancialDocumentsTableUpdateCompanionBuilder =
    FinancialDocumentsCompanion Function({
      Value<int> id,
      Value<String> externalId,
      Value<String> operationId,
      Value<String> documentType,
      Value<int?> supplierId,
      Value<int?> customerId,
      Value<int?> locationId,
      Value<String?> cashboxCode,
      Value<String> currencyCode,
      Value<int> businessDate,
      Value<int> effectiveAtEpoch,
      Value<int> postingSequence,
      Value<int> grossTotalMinor,
      Value<int> discountTotalMinor,
      Value<int> netTotalMinor,
      Value<int> paidTotalMinor,
      Value<int> createdAtEpoch,
      Value<int> postedAtEpoch,
      Value<String> note,
    });

final class $$FinancialDocumentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $FinancialDocumentsTable,
          FinancialDocument
        > {
  $$FinancialDocumentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $OperationReceiptsTable _operationIdTable(_$AppDatabase db) =>
      db.operationReceipts.createAlias(
        'financial_documents__operation_id__operation_receipts__operation_id',
      );

  $$OperationReceiptsTableProcessedTableManager get operationId {
    final $_column = $_itemColumn<String>('operation_id')!;

    final manager = $$OperationReceiptsTableTableManager(
      $_db,
      $_db.operationReceipts,
    ).filter((f) => f.operationId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_operationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CatalogPartiesTable _supplierIdTable(_$AppDatabase db) => db
      .catalogParties
      .createAlias('financial_documents__supplier_id__catalog_parties__id');

  $$CatalogPartiesTableProcessedTableManager? get supplierId {
    final $_column = $_itemColumn<int>('supplier_id');
    if ($_column == null) return null;
    final manager = $$CatalogPartiesTableTableManager(
      $_db,
      $_db.catalogParties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CatalogPartiesTable _customerIdTable(_$AppDatabase db) => db
      .catalogParties
      .createAlias('financial_documents__customer_id__catalog_parties__id');

  $$CatalogPartiesTableProcessedTableManager? get customerId {
    final $_column = $_itemColumn<int>('customer_id');
    if ($_column == null) return null;
    final manager = $$CatalogPartiesTableTableManager(
      $_db,
      $_db.catalogParties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CatalogStockLocationsTable _locationIdTable(_$AppDatabase db) =>
      db.catalogStockLocations.createAlias(
        'financial_documents__location_id__catalog_stock_locations__id',
      );

  $$CatalogStockLocationsTableProcessedTableManager? get locationId {
    final $_column = $_itemColumn<int>('location_id');
    if ($_column == null) return null;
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

  static MultiTypedResultKey<$PurchaseLinesTable, List<PurchaseLine>>
  _purchaseLinesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.purchaseLines,
    aliasName: 'financial_documents__id__purchase_lines__document_id',
  );

  $$PurchaseLinesTableProcessedTableManager get purchaseLinesRefs {
    final manager = $$PurchaseLinesTableTableManager(
      $_db,
      $_db.purchaseLines,
    ).filter((f) => f.documentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_purchaseLinesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SaleLinesTable, List<SaleLine>>
  _saleLinesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.saleLines,
    aliasName: 'financial_documents__id__sale_lines__document_id',
  );

  $$SaleLinesTableProcessedTableManager get saleLinesRefs {
    final manager = $$SaleLinesTableTableManager(
      $_db,
      $_db.saleLines,
    ).filter((f) => f.documentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_saleLinesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InventoryMovementsTable, List<InventoryMovement>>
  _inventoryMovementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inventoryMovements,
        aliasName: 'financial_documents__id__inventory_movements__document_id',
      );

  $$InventoryMovementsTableProcessedTableManager get inventoryMovementsRefs {
    final manager = $$InventoryMovementsTableTableManager(
      $_db,
      $_db.inventoryMovements,
    ).filter((f) => f.documentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inventoryMovementsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SupplierEntriesTable, List<SupplierEntry>>
  _supplierEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.supplierEntries,
    aliasName: 'financial_documents__id__supplier_entries__document_id',
  );

  $$SupplierEntriesTableProcessedTableManager get supplierEntriesRefs {
    final manager = $$SupplierEntriesTableTableManager(
      $_db,
      $_db.supplierEntries,
    ).filter((f) => f.documentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _supplierEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CashEntriesTable, List<CashEntry>>
  _cashEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.cashEntries,
    aliasName: 'financial_documents__id__cash_entries__document_id',
  );

  $$CashEntriesTableProcessedTableManager get cashEntriesRefs {
    final manager = $$CashEntriesTableTableManager(
      $_db,
      $_db.cashEntries,
    ).filter((f) => f.documentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_cashEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$JournalEntriesTable, List<JournalEntry>>
  _journalEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.journalEntries,
    aliasName: 'financial_documents__id__journal_entries__document_id',
  );

  $$JournalEntriesTableProcessedTableManager get journalEntriesRefs {
    final manager = $$JournalEntriesTableTableManager(
      $_db,
      $_db.journalEntries,
    ).filter((f) => f.documentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_journalEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CustomerEntriesTable, List<CustomerEntry>>
  _customerEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.customerEntries,
    aliasName: 'financial_documents__id__customer_entries__document_id',
  );

  $$CustomerEntriesTableProcessedTableManager get customerEntriesRefs {
    final manager = $$CustomerEntriesTableTableManager(
      $_db,
      $_db.customerEntries,
    ).filter((f) => f.documentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _customerEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FinancialDocumentsTableFilterComposer
    extends Composer<_$AppDatabase, $FinancialDocumentsTable> {
  $$FinancialDocumentsTableFilterComposer({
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

  ColumnFilters<String> get cashboxCode => $composableBuilder(
    column: $table.cashboxCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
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

  ColumnFilters<int> get grossTotalMinor => $composableBuilder(
    column: $table.grossTotalMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get discountTotalMinor => $composableBuilder(
    column: $table.discountTotalMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get netTotalMinor => $composableBuilder(
    column: $table.netTotalMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paidTotalMinor => $composableBuilder(
    column: $table.paidTotalMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get postedAtEpoch => $composableBuilder(
    column: $table.postedAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$OperationReceiptsTableFilterComposer get operationId {
    final $$OperationReceiptsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.operationId,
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

  $$CatalogPartiesTableFilterComposer get supplierId {
    final $$CatalogPartiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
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

  $$CatalogPartiesTableFilterComposer get customerId {
    final $$CatalogPartiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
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

  Expression<bool> purchaseLinesRefs(
    Expression<bool> Function($$PurchaseLinesTableFilterComposer f) f,
  ) {
    final $$PurchaseLinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseLines,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseLinesTableFilterComposer(
            $db: $db,
            $table: $db.purchaseLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> saleLinesRefs(
    Expression<bool> Function($$SaleLinesTableFilterComposer f) f,
  ) {
    final $$SaleLinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleLines,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleLinesTableFilterComposer(
            $db: $db,
            $table: $db.saleLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> inventoryMovementsRefs(
    Expression<bool> Function($$InventoryMovementsTableFilterComposer f) f,
  ) {
    final $$InventoryMovementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inventoryMovements,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InventoryMovementsTableFilterComposer(
            $db: $db,
            $table: $db.inventoryMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> supplierEntriesRefs(
    Expression<bool> Function($$SupplierEntriesTableFilterComposer f) f,
  ) {
    final $$SupplierEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.supplierEntries,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierEntriesTableFilterComposer(
            $db: $db,
            $table: $db.supplierEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> cashEntriesRefs(
    Expression<bool> Function($$CashEntriesTableFilterComposer f) f,
  ) {
    final $$CashEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cashEntries,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashEntriesTableFilterComposer(
            $db: $db,
            $table: $db.cashEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> journalEntriesRefs(
    Expression<bool> Function($$JournalEntriesTableFilterComposer f) f,
  ) {
    final $$JournalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> customerEntriesRefs(
    Expression<bool> Function($$CustomerEntriesTableFilterComposer f) f,
  ) {
    final $$CustomerEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customerEntries,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomerEntriesTableFilterComposer(
            $db: $db,
            $table: $db.customerEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FinancialDocumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $FinancialDocumentsTable> {
  $$FinancialDocumentsTableOrderingComposer({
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

  ColumnOrderings<String> get cashboxCode => $composableBuilder(
    column: $table.cashboxCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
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

  ColumnOrderings<int> get grossTotalMinor => $composableBuilder(
    column: $table.grossTotalMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get discountTotalMinor => $composableBuilder(
    column: $table.discountTotalMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get netTotalMinor => $composableBuilder(
    column: $table.netTotalMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paidTotalMinor => $composableBuilder(
    column: $table.paidTotalMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get postedAtEpoch => $composableBuilder(
    column: $table.postedAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$OperationReceiptsTableOrderingComposer get operationId {
    final $$OperationReceiptsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.operationId,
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

  $$CatalogPartiesTableOrderingComposer get supplierId {
    final $$CatalogPartiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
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

  $$CatalogPartiesTableOrderingComposer get customerId {
    final $$CatalogPartiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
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

class $$FinancialDocumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FinancialDocumentsTable> {
  $$FinancialDocumentsTableAnnotationComposer({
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

  GeneratedColumn<String> get cashboxCode => $composableBuilder(
    column: $table.cashboxCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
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

  GeneratedColumn<int> get grossTotalMinor => $composableBuilder(
    column: $table.grossTotalMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get discountTotalMinor => $composableBuilder(
    column: $table.discountTotalMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get netTotalMinor => $composableBuilder(
    column: $table.netTotalMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get paidTotalMinor => $composableBuilder(
    column: $table.paidTotalMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => column,
  );

  GeneratedColumn<int> get postedAtEpoch => $composableBuilder(
    column: $table.postedAtEpoch,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$OperationReceiptsTableAnnotationComposer get operationId {
    final $$OperationReceiptsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.operationId,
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

  $$CatalogPartiesTableAnnotationComposer get supplierId {
    final $$CatalogPartiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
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

  $$CatalogPartiesTableAnnotationComposer get customerId {
    final $$CatalogPartiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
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

  Expression<T> purchaseLinesRefs<T extends Object>(
    Expression<T> Function($$PurchaseLinesTableAnnotationComposer a) f,
  ) {
    final $$PurchaseLinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseLines,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseLinesTableAnnotationComposer(
            $db: $db,
            $table: $db.purchaseLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> saleLinesRefs<T extends Object>(
    Expression<T> Function($$SaleLinesTableAnnotationComposer a) f,
  ) {
    final $$SaleLinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleLines,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleLinesTableAnnotationComposer(
            $db: $db,
            $table: $db.saleLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> inventoryMovementsRefs<T extends Object>(
    Expression<T> Function($$InventoryMovementsTableAnnotationComposer a) f,
  ) {
    final $$InventoryMovementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inventoryMovements,
          getReferencedColumn: (t) => t.documentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InventoryMovementsTableAnnotationComposer(
                $db: $db,
                $table: $db.inventoryMovements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> supplierEntriesRefs<T extends Object>(
    Expression<T> Function($$SupplierEntriesTableAnnotationComposer a) f,
  ) {
    final $$SupplierEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.supplierEntries,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplierEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.supplierEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> cashEntriesRefs<T extends Object>(
    Expression<T> Function($$CashEntriesTableAnnotationComposer a) f,
  ) {
    final $$CashEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cashEntries,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.cashEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> journalEntriesRefs<T extends Object>(
    Expression<T> Function($$JournalEntriesTableAnnotationComposer a) f,
  ) {
    final $$JournalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> customerEntriesRefs<T extends Object>(
    Expression<T> Function($$CustomerEntriesTableAnnotationComposer a) f,
  ) {
    final $$CustomerEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customerEntries,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomerEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.customerEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FinancialDocumentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FinancialDocumentsTable,
          FinancialDocument,
          $$FinancialDocumentsTableFilterComposer,
          $$FinancialDocumentsTableOrderingComposer,
          $$FinancialDocumentsTableAnnotationComposer,
          $$FinancialDocumentsTableCreateCompanionBuilder,
          $$FinancialDocumentsTableUpdateCompanionBuilder,
          (FinancialDocument, $$FinancialDocumentsTableReferences),
          FinancialDocument,
          PrefetchHooks Function({
            bool operationId,
            bool supplierId,
            bool customerId,
            bool locationId,
            bool purchaseLinesRefs,
            bool saleLinesRefs,
            bool inventoryMovementsRefs,
            bool supplierEntriesRefs,
            bool cashEntriesRefs,
            bool journalEntriesRefs,
            bool customerEntriesRefs,
          })
        > {
  $$FinancialDocumentsTableTableManager(
    _$AppDatabase db,
    $FinancialDocumentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinancialDocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FinancialDocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FinancialDocumentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> externalId = const Value.absent(),
                Value<String> operationId = const Value.absent(),
                Value<String> documentType = const Value.absent(),
                Value<int?> supplierId = const Value.absent(),
                Value<int?> customerId = const Value.absent(),
                Value<int?> locationId = const Value.absent(),
                Value<String?> cashboxCode = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<int> businessDate = const Value.absent(),
                Value<int> effectiveAtEpoch = const Value.absent(),
                Value<int> postingSequence = const Value.absent(),
                Value<int> grossTotalMinor = const Value.absent(),
                Value<int> discountTotalMinor = const Value.absent(),
                Value<int> netTotalMinor = const Value.absent(),
                Value<int> paidTotalMinor = const Value.absent(),
                Value<int> createdAtEpoch = const Value.absent(),
                Value<int> postedAtEpoch = const Value.absent(),
                Value<String> note = const Value.absent(),
              }) => FinancialDocumentsCompanion(
                id: id,
                externalId: externalId,
                operationId: operationId,
                documentType: documentType,
                supplierId: supplierId,
                customerId: customerId,
                locationId: locationId,
                cashboxCode: cashboxCode,
                currencyCode: currencyCode,
                businessDate: businessDate,
                effectiveAtEpoch: effectiveAtEpoch,
                postingSequence: postingSequence,
                grossTotalMinor: grossTotalMinor,
                discountTotalMinor: discountTotalMinor,
                netTotalMinor: netTotalMinor,
                paidTotalMinor: paidTotalMinor,
                createdAtEpoch: createdAtEpoch,
                postedAtEpoch: postedAtEpoch,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String externalId,
                required String operationId,
                required String documentType,
                Value<int?> supplierId = const Value.absent(),
                Value<int?> customerId = const Value.absent(),
                Value<int?> locationId = const Value.absent(),
                Value<String?> cashboxCode = const Value.absent(),
                required String currencyCode,
                required int businessDate,
                required int effectiveAtEpoch,
                required int postingSequence,
                required int grossTotalMinor,
                required int discountTotalMinor,
                required int netTotalMinor,
                required int paidTotalMinor,
                required int createdAtEpoch,
                required int postedAtEpoch,
                Value<String> note = const Value.absent(),
              }) => FinancialDocumentsCompanion.insert(
                id: id,
                externalId: externalId,
                operationId: operationId,
                documentType: documentType,
                supplierId: supplierId,
                customerId: customerId,
                locationId: locationId,
                cashboxCode: cashboxCode,
                currencyCode: currencyCode,
                businessDate: businessDate,
                effectiveAtEpoch: effectiveAtEpoch,
                postingSequence: postingSequence,
                grossTotalMinor: grossTotalMinor,
                discountTotalMinor: discountTotalMinor,
                netTotalMinor: netTotalMinor,
                paidTotalMinor: paidTotalMinor,
                createdAtEpoch: createdAtEpoch,
                postedAtEpoch: postedAtEpoch,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FinancialDocumentsTable, FinancialDocument>(
                    table,
                  ),
                  $$FinancialDocumentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                operationId = false,
                supplierId = false,
                customerId = false,
                locationId = false,
                purchaseLinesRefs = false,
                saleLinesRefs = false,
                inventoryMovementsRefs = false,
                supplierEntriesRefs = false,
                cashEntriesRefs = false,
                journalEntriesRefs = false,
                customerEntriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (purchaseLinesRefs) db.purchaseLines,
                    if (saleLinesRefs) db.saleLines,
                    if (inventoryMovementsRefs) db.inventoryMovements,
                    if (supplierEntriesRefs) db.supplierEntries,
                    if (cashEntriesRefs) db.cashEntries,
                    if (journalEntriesRefs) db.journalEntries,
                    if (customerEntriesRefs) db.customerEntries,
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
                        if (operationId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.operationId,
                            referencedTable: $$FinancialDocumentsTableReferences
                                ._operationIdTable(db),
                            referencedColumn:
                                $$FinancialDocumentsTableReferences
                                    ._operationIdTable(db)
                                    .operationId,
                          ) as T;
                        }
                        if (supplierId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.supplierId,
                            referencedTable: $$FinancialDocumentsTableReferences
                                ._supplierIdTable(db),
                            referencedColumn:
                                $$FinancialDocumentsTableReferences
                                    ._supplierIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (customerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.customerId,
                            referencedTable: $$FinancialDocumentsTableReferences
                                ._customerIdTable(db),
                            referencedColumn:
                                $$FinancialDocumentsTableReferences
                                    ._customerIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (locationId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.locationId,
                            referencedTable: $$FinancialDocumentsTableReferences
                                ._locationIdTable(db),
                            referencedColumn:
                                $$FinancialDocumentsTableReferences
                                    ._locationIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (purchaseLinesRefs)
                        await $_getPrefetchedDataByColumns<
                          FinancialDocument,
                          $FinancialDocumentsTable,
                          PurchaseLine,
                          $PurchaseLinesTable
                        >(
                          currentTable: table,
                          referencedTable: $$FinancialDocumentsTableReferences
                              ._purchaseLinesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FinancialDocumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).purchaseLinesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'document_id',
                          typedResults: items,
                        ),
                      if (saleLinesRefs)
                        await $_getPrefetchedDataByColumns<
                          FinancialDocument,
                          $FinancialDocumentsTable,
                          SaleLine,
                          $SaleLinesTable
                        >(
                          currentTable: table,
                          referencedTable: $$FinancialDocumentsTableReferences
                              ._saleLinesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FinancialDocumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).saleLinesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'document_id',
                          typedResults: items,
                        ),
                      if (inventoryMovementsRefs)
                        await $_getPrefetchedDataByColumns<
                          FinancialDocument,
                          $FinancialDocumentsTable,
                          InventoryMovement,
                          $InventoryMovementsTable
                        >(
                          currentTable: table,
                          referencedTable: $$FinancialDocumentsTableReferences
                              ._inventoryMovementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FinancialDocumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).inventoryMovementsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'document_id',
                          typedResults: items,
                        ),
                      if (supplierEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          FinancialDocument,
                          $FinancialDocumentsTable,
                          SupplierEntry,
                          $SupplierEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$FinancialDocumentsTableReferences
                              ._supplierEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FinancialDocumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).supplierEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'document_id',
                          typedResults: items,
                        ),
                      if (cashEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          FinancialDocument,
                          $FinancialDocumentsTable,
                          CashEntry,
                          $CashEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$FinancialDocumentsTableReferences
                              ._cashEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FinancialDocumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).cashEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'document_id',
                          typedResults: items,
                        ),
                      if (journalEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          FinancialDocument,
                          $FinancialDocumentsTable,
                          JournalEntry,
                          $JournalEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$FinancialDocumentsTableReferences
                              ._journalEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FinancialDocumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).journalEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'document_id',
                          typedResults: items,
                        ),
                      if (customerEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          FinancialDocument,
                          $FinancialDocumentsTable,
                          CustomerEntry,
                          $CustomerEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$FinancialDocumentsTableReferences
                              ._customerEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FinancialDocumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).customerEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'document_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$FinancialDocumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FinancialDocumentsTable,
      FinancialDocument,
      $$FinancialDocumentsTableFilterComposer,
      $$FinancialDocumentsTableOrderingComposer,
      $$FinancialDocumentsTableAnnotationComposer,
      $$FinancialDocumentsTableCreateCompanionBuilder,
      $$FinancialDocumentsTableUpdateCompanionBuilder,
      (FinancialDocument, $$FinancialDocumentsTableReferences),
      FinancialDocument,
      PrefetchHooks Function({
        bool operationId,
        bool supplierId,
        bool customerId,
        bool locationId,
        bool purchaseLinesRefs,
        bool saleLinesRefs,
        bool inventoryMovementsRefs,
        bool supplierEntriesRefs,
        bool cashEntriesRefs,
        bool journalEntriesRefs,
        bool customerEntriesRefs,
      })
    >;
typedef $$PurchaseLinesTableCreateCompanionBuilder =
    PurchaseLinesCompanion Function({
      Value<int> id,
      required int documentId,
      required int lineNumber,
      required String sourceLineId,
      required int productId,
      required String unitCode,
      required int conversionNumerator,
      required int conversionDenominator,
      required int quantityMilli,
      required int bonusQuantityMilli,
      required int baseQuantityMilli,
      required int unitPriceMinor,
      required int grossAmountMinor,
      required int discountMinor,
      required int netAmountMinor,
      required String currencyCode,
    });
typedef $$PurchaseLinesTableUpdateCompanionBuilder =
    PurchaseLinesCompanion Function({
      Value<int> id,
      Value<int> documentId,
      Value<int> lineNumber,
      Value<String> sourceLineId,
      Value<int> productId,
      Value<String> unitCode,
      Value<int> conversionNumerator,
      Value<int> conversionDenominator,
      Value<int> quantityMilli,
      Value<int> bonusQuantityMilli,
      Value<int> baseQuantityMilli,
      Value<int> unitPriceMinor,
      Value<int> grossAmountMinor,
      Value<int> discountMinor,
      Value<int> netAmountMinor,
      Value<String> currencyCode,
    });

final class $$PurchaseLinesTableReferences
    extends BaseReferences<_$AppDatabase, $PurchaseLinesTable, PurchaseLine> {
  $$PurchaseLinesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $FinancialDocumentsTable _documentIdTable(_$AppDatabase db) => db
      .financialDocuments
      .createAlias('purchase_lines__document_id__financial_documents__id');

  $$FinancialDocumentsTableProcessedTableManager get documentId {
    final $_column = $_itemColumn<int>('document_id')!;

    final manager = $$FinancialDocumentsTableTableManager(
      $_db,
      $_db.financialDocuments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_documentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CatalogProductsTable _productIdTable(_$AppDatabase db) => db
      .catalogProducts
      .createAlias('purchase_lines__product_id__catalog_products__id');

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

  static MultiTypedResultKey<$InventoryMovementsTable, List<InventoryMovement>>
  _inventoryMovementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inventoryMovements,
        aliasName: 'purchase_lines__id__inventory_movements__purchase_line_id',
      );

  $$InventoryMovementsTableProcessedTableManager get inventoryMovementsRefs {
    final manager = $$InventoryMovementsTableTableManager(
      $_db,
      $_db.inventoryMovements,
    ).filter((f) => f.purchaseLineId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inventoryMovementsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PurchaseLinesTableFilterComposer
    extends Composer<_$AppDatabase, $PurchaseLinesTable> {
  $$PurchaseLinesTableFilterComposer({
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

  ColumnFilters<int> get lineNumber => $composableBuilder(
    column: $table.lineNumber,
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

  ColumnFilters<int> get conversionNumerator => $composableBuilder(
    column: $table.conversionNumerator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get conversionDenominator => $composableBuilder(
    column: $table.conversionDenominator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bonusQuantityMilli => $composableBuilder(
    column: $table.bonusQuantityMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseQuantityMilli => $composableBuilder(
    column: $table.baseQuantityMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitPriceMinor => $composableBuilder(
    column: $table.unitPriceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get grossAmountMinor => $composableBuilder(
    column: $table.grossAmountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get discountMinor => $composableBuilder(
    column: $table.discountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get netAmountMinor => $composableBuilder(
    column: $table.netAmountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  $$FinancialDocumentsTableFilterComposer get documentId {
    final $$FinancialDocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.financialDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FinancialDocumentsTableFilterComposer(
            $db: $db,
            $table: $db.financialDocuments,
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

  Expression<bool> inventoryMovementsRefs(
    Expression<bool> Function($$InventoryMovementsTableFilterComposer f) f,
  ) {
    final $$InventoryMovementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inventoryMovements,
      getReferencedColumn: (t) => t.purchaseLineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InventoryMovementsTableFilterComposer(
            $db: $db,
            $table: $db.inventoryMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PurchaseLinesTableOrderingComposer
    extends Composer<_$AppDatabase, $PurchaseLinesTable> {
  $$PurchaseLinesTableOrderingComposer({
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

  ColumnOrderings<int> get lineNumber => $composableBuilder(
    column: $table.lineNumber,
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

  ColumnOrderings<int> get conversionNumerator => $composableBuilder(
    column: $table.conversionNumerator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get conversionDenominator => $composableBuilder(
    column: $table.conversionDenominator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bonusQuantityMilli => $composableBuilder(
    column: $table.bonusQuantityMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseQuantityMilli => $composableBuilder(
    column: $table.baseQuantityMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitPriceMinor => $composableBuilder(
    column: $table.unitPriceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get grossAmountMinor => $composableBuilder(
    column: $table.grossAmountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get discountMinor => $composableBuilder(
    column: $table.discountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get netAmountMinor => $composableBuilder(
    column: $table.netAmountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  $$FinancialDocumentsTableOrderingComposer get documentId {
    final $$FinancialDocumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.financialDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FinancialDocumentsTableOrderingComposer(
            $db: $db,
            $table: $db.financialDocuments,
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

class $$PurchaseLinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PurchaseLinesTable> {
  $$PurchaseLinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get lineNumber => $composableBuilder(
    column: $table.lineNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceLineId => $composableBuilder(
    column: $table.sourceLineId,
    builder: (column) => column,
  );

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

  GeneratedColumn<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bonusQuantityMilli => $composableBuilder(
    column: $table.bonusQuantityMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseQuantityMilli => $composableBuilder(
    column: $table.baseQuantityMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unitPriceMinor => $composableBuilder(
    column: $table.unitPriceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get grossAmountMinor => $composableBuilder(
    column: $table.grossAmountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get discountMinor => $composableBuilder(
    column: $table.discountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get netAmountMinor => $composableBuilder(
    column: $table.netAmountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  $$FinancialDocumentsTableAnnotationComposer get documentId {
    final $$FinancialDocumentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.documentId,
          referencedTable: $db.financialDocuments,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FinancialDocumentsTableAnnotationComposer(
                $db: $db,
                $table: $db.financialDocuments,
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

  Expression<T> inventoryMovementsRefs<T extends Object>(
    Expression<T> Function($$InventoryMovementsTableAnnotationComposer a) f,
  ) {
    final $$InventoryMovementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inventoryMovements,
          getReferencedColumn: (t) => t.purchaseLineId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InventoryMovementsTableAnnotationComposer(
                $db: $db,
                $table: $db.inventoryMovements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PurchaseLinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PurchaseLinesTable,
          PurchaseLine,
          $$PurchaseLinesTableFilterComposer,
          $$PurchaseLinesTableOrderingComposer,
          $$PurchaseLinesTableAnnotationComposer,
          $$PurchaseLinesTableCreateCompanionBuilder,
          $$PurchaseLinesTableUpdateCompanionBuilder,
          (PurchaseLine, $$PurchaseLinesTableReferences),
          PurchaseLine,
          PrefetchHooks Function({
            bool documentId,
            bool productId,
            bool inventoryMovementsRefs,
          })
        > {
  $$PurchaseLinesTableTableManager(_$AppDatabase db, $PurchaseLinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PurchaseLinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PurchaseLinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PurchaseLinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> documentId = const Value.absent(),
                Value<int> lineNumber = const Value.absent(),
                Value<String> sourceLineId = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<String> unitCode = const Value.absent(),
                Value<int> conversionNumerator = const Value.absent(),
                Value<int> conversionDenominator = const Value.absent(),
                Value<int> quantityMilli = const Value.absent(),
                Value<int> bonusQuantityMilli = const Value.absent(),
                Value<int> baseQuantityMilli = const Value.absent(),
                Value<int> unitPriceMinor = const Value.absent(),
                Value<int> grossAmountMinor = const Value.absent(),
                Value<int> discountMinor = const Value.absent(),
                Value<int> netAmountMinor = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
              }) => PurchaseLinesCompanion(
                id: id,
                documentId: documentId,
                lineNumber: lineNumber,
                sourceLineId: sourceLineId,
                productId: productId,
                unitCode: unitCode,
                conversionNumerator: conversionNumerator,
                conversionDenominator: conversionDenominator,
                quantityMilli: quantityMilli,
                bonusQuantityMilli: bonusQuantityMilli,
                baseQuantityMilli: baseQuantityMilli,
                unitPriceMinor: unitPriceMinor,
                grossAmountMinor: grossAmountMinor,
                discountMinor: discountMinor,
                netAmountMinor: netAmountMinor,
                currencyCode: currencyCode,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int documentId,
                required int lineNumber,
                required String sourceLineId,
                required int productId,
                required String unitCode,
                required int conversionNumerator,
                required int conversionDenominator,
                required int quantityMilli,
                required int bonusQuantityMilli,
                required int baseQuantityMilli,
                required int unitPriceMinor,
                required int grossAmountMinor,
                required int discountMinor,
                required int netAmountMinor,
                required String currencyCode,
              }) => PurchaseLinesCompanion.insert(
                id: id,
                documentId: documentId,
                lineNumber: lineNumber,
                sourceLineId: sourceLineId,
                productId: productId,
                unitCode: unitCode,
                conversionNumerator: conversionNumerator,
                conversionDenominator: conversionDenominator,
                quantityMilli: quantityMilli,
                bonusQuantityMilli: bonusQuantityMilli,
                baseQuantityMilli: baseQuantityMilli,
                unitPriceMinor: unitPriceMinor,
                grossAmountMinor: grossAmountMinor,
                discountMinor: discountMinor,
                netAmountMinor: netAmountMinor,
                currencyCode: currencyCode,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PurchaseLinesTable, PurchaseLine>(table),
                  $$PurchaseLinesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                documentId = false,
                productId = false,
                inventoryMovementsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (inventoryMovementsRefs) db.inventoryMovements,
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
                        if (documentId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.documentId,
                            referencedTable: $$PurchaseLinesTableReferences
                                ._documentIdTable(db),
                            referencedColumn: $$PurchaseLinesTableReferences
                                ._documentIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (productId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.productId,
                            referencedTable: $$PurchaseLinesTableReferences
                                ._productIdTable(db),
                            referencedColumn: $$PurchaseLinesTableReferences
                                ._productIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (inventoryMovementsRefs)
                        await $_getPrefetchedDataByColumns<
                          PurchaseLine,
                          $PurchaseLinesTable,
                          InventoryMovement,
                          $InventoryMovementsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PurchaseLinesTableReferences
                              ._inventoryMovementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PurchaseLinesTableReferences(
                                db,
                                table,
                                p0,
                              ).inventoryMovementsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'purchase_line_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PurchaseLinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PurchaseLinesTable,
      PurchaseLine,
      $$PurchaseLinesTableFilterComposer,
      $$PurchaseLinesTableOrderingComposer,
      $$PurchaseLinesTableAnnotationComposer,
      $$PurchaseLinesTableCreateCompanionBuilder,
      $$PurchaseLinesTableUpdateCompanionBuilder,
      (PurchaseLine, $$PurchaseLinesTableReferences),
      PurchaseLine,
      PrefetchHooks Function({
        bool documentId,
        bool productId,
        bool inventoryMovementsRefs,
      })
    >;
typedef $$SaleLinesTableCreateCompanionBuilder = SaleLinesCompanion Function({
  Value<int> id,
  required int documentId,
  required int lineNumber,
  required String sourceLineId,
  required int productId,
  required String unitCode,
  required int conversionNumerator,
  required int conversionDenominator,
  required int quantityMilli,
  required int baseQuantityMilli,
  required int unitPriceMinor,
  required int grossAmountMinor,
  required int discountMinor,
  required int netAmountMinor,
  required int costOfGoodsSoldMinor,
  Value<int?> priceListId,
  Value<String?> priceListCode,
  Value<String?> priceListKind,
  Value<bool> isPriceOverride,
  required String currencyCode,
});
typedef $$SaleLinesTableUpdateCompanionBuilder = SaleLinesCompanion Function({
  Value<int> id,
  Value<int> documentId,
  Value<int> lineNumber,
  Value<String> sourceLineId,
  Value<int> productId,
  Value<String> unitCode,
  Value<int> conversionNumerator,
  Value<int> conversionDenominator,
  Value<int> quantityMilli,
  Value<int> baseQuantityMilli,
  Value<int> unitPriceMinor,
  Value<int> grossAmountMinor,
  Value<int> discountMinor,
  Value<int> netAmountMinor,
  Value<int> costOfGoodsSoldMinor,
  Value<int?> priceListId,
  Value<String?> priceListCode,
  Value<String?> priceListKind,
  Value<bool> isPriceOverride,
  Value<String> currencyCode,
});

final class $$SaleLinesTableReferences
    extends BaseReferences<_$AppDatabase, $SaleLinesTable, SaleLine> {
  $$SaleLinesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FinancialDocumentsTable _documentIdTable(_$AppDatabase db) => db
      .financialDocuments
      .createAlias('sale_lines__document_id__financial_documents__id');

  $$FinancialDocumentsTableProcessedTableManager get documentId {
    final $_column = $_itemColumn<int>('document_id')!;

    final manager = $$FinancialDocumentsTableTableManager(
      $_db,
      $_db.financialDocuments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_documentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CatalogProductsTable _productIdTable(_$AppDatabase db) => db
      .catalogProducts
      .createAlias('sale_lines__product_id__catalog_products__id');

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

  static $PriceListsTable _priceListIdTable(_$AppDatabase db) =>
      db.priceLists.createAlias('sale_lines__price_list_id__price_lists__id');

  $$PriceListsTableProcessedTableManager? get priceListId {
    final $_column = $_itemColumn<int>('price_list_id');
    if ($_column == null) return null;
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

  static MultiTypedResultKey<$InventoryMovementsTable, List<InventoryMovement>>
  _inventoryMovementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inventoryMovements,
        aliasName: 'sale_lines__id__inventory_movements__sale_line_id',
      );

  $$InventoryMovementsTableProcessedTableManager get inventoryMovementsRefs {
    final manager = $$InventoryMovementsTableTableManager(
      $_db,
      $_db.inventoryMovements,
    ).filter((f) => f.saleLineId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inventoryMovementsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SaleLinesTableFilterComposer
    extends Composer<_$AppDatabase, $SaleLinesTable> {
  $$SaleLinesTableFilterComposer({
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

  ColumnFilters<int> get lineNumber => $composableBuilder(
    column: $table.lineNumber,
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

  ColumnFilters<int> get conversionNumerator => $composableBuilder(
    column: $table.conversionNumerator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get conversionDenominator => $composableBuilder(
    column: $table.conversionDenominator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseQuantityMilli => $composableBuilder(
    column: $table.baseQuantityMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitPriceMinor => $composableBuilder(
    column: $table.unitPriceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get grossAmountMinor => $composableBuilder(
    column: $table.grossAmountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get discountMinor => $composableBuilder(
    column: $table.discountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get netAmountMinor => $composableBuilder(
    column: $table.netAmountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get costOfGoodsSoldMinor => $composableBuilder(
    column: $table.costOfGoodsSoldMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priceListCode => $composableBuilder(
    column: $table.priceListCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priceListKind => $composableBuilder(
    column: $table.priceListKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPriceOverride => $composableBuilder(
    column: $table.isPriceOverride,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  $$FinancialDocumentsTableFilterComposer get documentId {
    final $$FinancialDocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.financialDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FinancialDocumentsTableFilterComposer(
            $db: $db,
            $table: $db.financialDocuments,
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

  Expression<bool> inventoryMovementsRefs(
    Expression<bool> Function($$InventoryMovementsTableFilterComposer f) f,
  ) {
    final $$InventoryMovementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inventoryMovements,
      getReferencedColumn: (t) => t.saleLineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InventoryMovementsTableFilterComposer(
            $db: $db,
            $table: $db.inventoryMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SaleLinesTableOrderingComposer
    extends Composer<_$AppDatabase, $SaleLinesTable> {
  $$SaleLinesTableOrderingComposer({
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

  ColumnOrderings<int> get lineNumber => $composableBuilder(
    column: $table.lineNumber,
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

  ColumnOrderings<int> get conversionNumerator => $composableBuilder(
    column: $table.conversionNumerator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get conversionDenominator => $composableBuilder(
    column: $table.conversionDenominator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseQuantityMilli => $composableBuilder(
    column: $table.baseQuantityMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitPriceMinor => $composableBuilder(
    column: $table.unitPriceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get grossAmountMinor => $composableBuilder(
    column: $table.grossAmountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get discountMinor => $composableBuilder(
    column: $table.discountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get netAmountMinor => $composableBuilder(
    column: $table.netAmountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get costOfGoodsSoldMinor => $composableBuilder(
    column: $table.costOfGoodsSoldMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priceListCode => $composableBuilder(
    column: $table.priceListCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priceListKind => $composableBuilder(
    column: $table.priceListKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPriceOverride => $composableBuilder(
    column: $table.isPriceOverride,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  $$FinancialDocumentsTableOrderingComposer get documentId {
    final $$FinancialDocumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.financialDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FinancialDocumentsTableOrderingComposer(
            $db: $db,
            $table: $db.financialDocuments,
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
}

class $$SaleLinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SaleLinesTable> {
  $$SaleLinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get lineNumber => $composableBuilder(
    column: $table.lineNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceLineId => $composableBuilder(
    column: $table.sourceLineId,
    builder: (column) => column,
  );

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

  GeneratedColumn<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseQuantityMilli => $composableBuilder(
    column: $table.baseQuantityMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unitPriceMinor => $composableBuilder(
    column: $table.unitPriceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get grossAmountMinor => $composableBuilder(
    column: $table.grossAmountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get discountMinor => $composableBuilder(
    column: $table.discountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get netAmountMinor => $composableBuilder(
    column: $table.netAmountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get costOfGoodsSoldMinor => $composableBuilder(
    column: $table.costOfGoodsSoldMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get priceListCode => $composableBuilder(
    column: $table.priceListCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get priceListKind => $composableBuilder(
    column: $table.priceListKind,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPriceOverride => $composableBuilder(
    column: $table.isPriceOverride,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  $$FinancialDocumentsTableAnnotationComposer get documentId {
    final $$FinancialDocumentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.documentId,
          referencedTable: $db.financialDocuments,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FinancialDocumentsTableAnnotationComposer(
                $db: $db,
                $table: $db.financialDocuments,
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

  Expression<T> inventoryMovementsRefs<T extends Object>(
    Expression<T> Function($$InventoryMovementsTableAnnotationComposer a) f,
  ) {
    final $$InventoryMovementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inventoryMovements,
          getReferencedColumn: (t) => t.saleLineId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InventoryMovementsTableAnnotationComposer(
                $db: $db,
                $table: $db.inventoryMovements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SaleLinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SaleLinesTable,
          SaleLine,
          $$SaleLinesTableFilterComposer,
          $$SaleLinesTableOrderingComposer,
          $$SaleLinesTableAnnotationComposer,
          $$SaleLinesTableCreateCompanionBuilder,
          $$SaleLinesTableUpdateCompanionBuilder,
          (SaleLine, $$SaleLinesTableReferences),
          SaleLine,
          PrefetchHooks Function({
            bool documentId,
            bool productId,
            bool priceListId,
            bool inventoryMovementsRefs,
          })
        > {
  $$SaleLinesTableTableManager(_$AppDatabase db, $SaleLinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SaleLinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SaleLinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SaleLinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> documentId = const Value.absent(),
                Value<int> lineNumber = const Value.absent(),
                Value<String> sourceLineId = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<String> unitCode = const Value.absent(),
                Value<int> conversionNumerator = const Value.absent(),
                Value<int> conversionDenominator = const Value.absent(),
                Value<int> quantityMilli = const Value.absent(),
                Value<int> baseQuantityMilli = const Value.absent(),
                Value<int> unitPriceMinor = const Value.absent(),
                Value<int> grossAmountMinor = const Value.absent(),
                Value<int> discountMinor = const Value.absent(),
                Value<int> netAmountMinor = const Value.absent(),
                Value<int> costOfGoodsSoldMinor = const Value.absent(),
                Value<int?> priceListId = const Value.absent(),
                Value<String?> priceListCode = const Value.absent(),
                Value<String?> priceListKind = const Value.absent(),
                Value<bool> isPriceOverride = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
              }) => SaleLinesCompanion(
                id: id,
                documentId: documentId,
                lineNumber: lineNumber,
                sourceLineId: sourceLineId,
                productId: productId,
                unitCode: unitCode,
                conversionNumerator: conversionNumerator,
                conversionDenominator: conversionDenominator,
                quantityMilli: quantityMilli,
                baseQuantityMilli: baseQuantityMilli,
                unitPriceMinor: unitPriceMinor,
                grossAmountMinor: grossAmountMinor,
                discountMinor: discountMinor,
                netAmountMinor: netAmountMinor,
                costOfGoodsSoldMinor: costOfGoodsSoldMinor,
                priceListId: priceListId,
                priceListCode: priceListCode,
                priceListKind: priceListKind,
                isPriceOverride: isPriceOverride,
                currencyCode: currencyCode,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int documentId,
                required int lineNumber,
                required String sourceLineId,
                required int productId,
                required String unitCode,
                required int conversionNumerator,
                required int conversionDenominator,
                required int quantityMilli,
                required int baseQuantityMilli,
                required int unitPriceMinor,
                required int grossAmountMinor,
                required int discountMinor,
                required int netAmountMinor,
                required int costOfGoodsSoldMinor,
                Value<int?> priceListId = const Value.absent(),
                Value<String?> priceListCode = const Value.absent(),
                Value<String?> priceListKind = const Value.absent(),
                Value<bool> isPriceOverride = const Value.absent(),
                required String currencyCode,
              }) => SaleLinesCompanion.insert(
                id: id,
                documentId: documentId,
                lineNumber: lineNumber,
                sourceLineId: sourceLineId,
                productId: productId,
                unitCode: unitCode,
                conversionNumerator: conversionNumerator,
                conversionDenominator: conversionDenominator,
                quantityMilli: quantityMilli,
                baseQuantityMilli: baseQuantityMilli,
                unitPriceMinor: unitPriceMinor,
                grossAmountMinor: grossAmountMinor,
                discountMinor: discountMinor,
                netAmountMinor: netAmountMinor,
                costOfGoodsSoldMinor: costOfGoodsSoldMinor,
                priceListId: priceListId,
                priceListCode: priceListCode,
                priceListKind: priceListKind,
                isPriceOverride: isPriceOverride,
                currencyCode: currencyCode,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SaleLinesTable, SaleLine>(table),
                  $$SaleLinesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                documentId = false,
                productId = false,
                priceListId = false,
                inventoryMovementsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (inventoryMovementsRefs) db.inventoryMovements,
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
                        if (documentId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.documentId,
                            referencedTable: $$SaleLinesTableReferences
                                ._documentIdTable(db),
                            referencedColumn: $$SaleLinesTableReferences
                                ._documentIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (productId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.productId,
                            referencedTable: $$SaleLinesTableReferences
                                ._productIdTable(db),
                            referencedColumn: $$SaleLinesTableReferences
                                ._productIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (priceListId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.priceListId,
                            referencedTable: $$SaleLinesTableReferences
                                ._priceListIdTable(db),
                            referencedColumn: $$SaleLinesTableReferences
                                ._priceListIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (inventoryMovementsRefs)
                        await $_getPrefetchedDataByColumns<
                          SaleLine,
                          $SaleLinesTable,
                          InventoryMovement,
                          $InventoryMovementsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SaleLinesTableReferences
                              ._inventoryMovementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SaleLinesTableReferences(
                                db,
                                table,
                                p0,
                              ).inventoryMovementsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'sale_line_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SaleLinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SaleLinesTable,
      SaleLine,
      $$SaleLinesTableFilterComposer,
      $$SaleLinesTableOrderingComposer,
      $$SaleLinesTableAnnotationComposer,
      $$SaleLinesTableCreateCompanionBuilder,
      $$SaleLinesTableUpdateCompanionBuilder,
      (SaleLine, $$SaleLinesTableReferences),
      SaleLine,
      PrefetchHooks Function({
        bool documentId,
        bool productId,
        bool priceListId,
        bool inventoryMovementsRefs,
      })
    >;
typedef $$InventoryMovementsTableCreateCompanionBuilder =
    InventoryMovementsCompanion Function({
      Value<int> id,
      required int documentId,
      Value<int?> purchaseLineId,
      Value<int?> saleLineId,
      Value<String?> sourceLineId,
      required int productId,
      required int locationId,
      required int quantityDeltaMilli,
      required int carryingValueDeltaMinor,
      required int createdAtEpoch,
    });
typedef $$InventoryMovementsTableUpdateCompanionBuilder =
    InventoryMovementsCompanion Function({
      Value<int> id,
      Value<int> documentId,
      Value<int?> purchaseLineId,
      Value<int?> saleLineId,
      Value<String?> sourceLineId,
      Value<int> productId,
      Value<int> locationId,
      Value<int> quantityDeltaMilli,
      Value<int> carryingValueDeltaMinor,
      Value<int> createdAtEpoch,
    });

final class $$InventoryMovementsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $InventoryMovementsTable,
          InventoryMovement
        > {
  $$InventoryMovementsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $FinancialDocumentsTable _documentIdTable(_$AppDatabase db) => db
      .financialDocuments
      .createAlias('inventory_movements__document_id__financial_documents__id');

  $$FinancialDocumentsTableProcessedTableManager get documentId {
    final $_column = $_itemColumn<int>('document_id')!;

    final manager = $$FinancialDocumentsTableTableManager(
      $_db,
      $_db.financialDocuments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_documentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PurchaseLinesTable _purchaseLineIdTable(_$AppDatabase db) => db
      .purchaseLines
      .createAlias('inventory_movements__purchase_line_id__purchase_lines__id');

  $$PurchaseLinesTableProcessedTableManager? get purchaseLineId {
    final $_column = $_itemColumn<int>('purchase_line_id');
    if ($_column == null) return null;
    final manager = $$PurchaseLinesTableTableManager(
      $_db,
      $_db.purchaseLines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_purchaseLineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SaleLinesTable _saleLineIdTable(_$AppDatabase db) => db.saleLines
      .createAlias('inventory_movements__sale_line_id__sale_lines__id');

  $$SaleLinesTableProcessedTableManager? get saleLineId {
    final $_column = $_itemColumn<int>('sale_line_id');
    if ($_column == null) return null;
    final manager = $$SaleLinesTableTableManager(
      $_db,
      $_db.saleLines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_saleLineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CatalogProductsTable _productIdTable(_$AppDatabase db) => db
      .catalogProducts
      .createAlias('inventory_movements__product_id__catalog_products__id');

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

  static $CatalogStockLocationsTable _locationIdTable(_$AppDatabase db) =>
      db.catalogStockLocations.createAlias(
        'inventory_movements__location_id__catalog_stock_locations__id',
      );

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

class $$InventoryMovementsTableFilterComposer
    extends Composer<_$AppDatabase, $InventoryMovementsTable> {
  $$InventoryMovementsTableFilterComposer({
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

  ColumnFilters<int> get quantityDeltaMilli => $composableBuilder(
    column: $table.quantityDeltaMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get carryingValueDeltaMinor => $composableBuilder(
    column: $table.carryingValueDeltaMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  $$FinancialDocumentsTableFilterComposer get documentId {
    final $$FinancialDocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.financialDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FinancialDocumentsTableFilterComposer(
            $db: $db,
            $table: $db.financialDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchaseLinesTableFilterComposer get purchaseLineId {
    final $$PurchaseLinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseLineId,
      referencedTable: $db.purchaseLines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseLinesTableFilterComposer(
            $db: $db,
            $table: $db.purchaseLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SaleLinesTableFilterComposer get saleLineId {
    final $$SaleLinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleLineId,
      referencedTable: $db.saleLines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleLinesTableFilterComposer(
            $db: $db,
            $table: $db.saleLines,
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

class $$InventoryMovementsTableOrderingComposer
    extends Composer<_$AppDatabase, $InventoryMovementsTable> {
  $$InventoryMovementsTableOrderingComposer({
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

  ColumnOrderings<int> get quantityDeltaMilli => $composableBuilder(
    column: $table.quantityDeltaMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get carryingValueDeltaMinor => $composableBuilder(
    column: $table.carryingValueDeltaMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  $$FinancialDocumentsTableOrderingComposer get documentId {
    final $$FinancialDocumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.financialDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FinancialDocumentsTableOrderingComposer(
            $db: $db,
            $table: $db.financialDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchaseLinesTableOrderingComposer get purchaseLineId {
    final $$PurchaseLinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseLineId,
      referencedTable: $db.purchaseLines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseLinesTableOrderingComposer(
            $db: $db,
            $table: $db.purchaseLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SaleLinesTableOrderingComposer get saleLineId {
    final $$SaleLinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleLineId,
      referencedTable: $db.saleLines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleLinesTableOrderingComposer(
            $db: $db,
            $table: $db.saleLines,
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

class $$InventoryMovementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryMovementsTable> {
  $$InventoryMovementsTableAnnotationComposer({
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

  GeneratedColumn<int> get quantityDeltaMilli => $composableBuilder(
    column: $table.quantityDeltaMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get carryingValueDeltaMinor => $composableBuilder(
    column: $table.carryingValueDeltaMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => column,
  );

  $$FinancialDocumentsTableAnnotationComposer get documentId {
    final $$FinancialDocumentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.documentId,
          referencedTable: $db.financialDocuments,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FinancialDocumentsTableAnnotationComposer(
                $db: $db,
                $table: $db.financialDocuments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$PurchaseLinesTableAnnotationComposer get purchaseLineId {
    final $$PurchaseLinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseLineId,
      referencedTable: $db.purchaseLines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseLinesTableAnnotationComposer(
            $db: $db,
            $table: $db.purchaseLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SaleLinesTableAnnotationComposer get saleLineId {
    final $$SaleLinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleLineId,
      referencedTable: $db.saleLines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleLinesTableAnnotationComposer(
            $db: $db,
            $table: $db.saleLines,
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

class $$InventoryMovementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InventoryMovementsTable,
          InventoryMovement,
          $$InventoryMovementsTableFilterComposer,
          $$InventoryMovementsTableOrderingComposer,
          $$InventoryMovementsTableAnnotationComposer,
          $$InventoryMovementsTableCreateCompanionBuilder,
          $$InventoryMovementsTableUpdateCompanionBuilder,
          (InventoryMovement, $$InventoryMovementsTableReferences),
          InventoryMovement,
          PrefetchHooks Function({
            bool documentId,
            bool purchaseLineId,
            bool saleLineId,
            bool productId,
            bool locationId,
          })
        > {
  $$InventoryMovementsTableTableManager(
    _$AppDatabase db,
    $InventoryMovementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InventoryMovementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InventoryMovementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InventoryMovementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> documentId = const Value.absent(),
                Value<int?> purchaseLineId = const Value.absent(),
                Value<int?> saleLineId = const Value.absent(),
                Value<String?> sourceLineId = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<int> locationId = const Value.absent(),
                Value<int> quantityDeltaMilli = const Value.absent(),
                Value<int> carryingValueDeltaMinor = const Value.absent(),
                Value<int> createdAtEpoch = const Value.absent(),
              }) => InventoryMovementsCompanion(
                id: id,
                documentId: documentId,
                purchaseLineId: purchaseLineId,
                saleLineId: saleLineId,
                sourceLineId: sourceLineId,
                productId: productId,
                locationId: locationId,
                quantityDeltaMilli: quantityDeltaMilli,
                carryingValueDeltaMinor: carryingValueDeltaMinor,
                createdAtEpoch: createdAtEpoch,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int documentId,
                Value<int?> purchaseLineId = const Value.absent(),
                Value<int?> saleLineId = const Value.absent(),
                Value<String?> sourceLineId = const Value.absent(),
                required int productId,
                required int locationId,
                required int quantityDeltaMilli,
                required int carryingValueDeltaMinor,
                required int createdAtEpoch,
              }) => InventoryMovementsCompanion.insert(
                id: id,
                documentId: documentId,
                purchaseLineId: purchaseLineId,
                saleLineId: saleLineId,
                sourceLineId: sourceLineId,
                productId: productId,
                locationId: locationId,
                quantityDeltaMilli: quantityDeltaMilli,
                carryingValueDeltaMinor: carryingValueDeltaMinor,
                createdAtEpoch: createdAtEpoch,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InventoryMovementsTable, InventoryMovement>(
                    table,
                  ),
                  $$InventoryMovementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                documentId = false,
                purchaseLineId = false,
                saleLineId = false,
                productId = false,
                locationId = false,
              }) {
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
                        if (documentId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.documentId,
                            referencedTable: $$InventoryMovementsTableReferences
                                ._documentIdTable(db),
                            referencedColumn:
                                $$InventoryMovementsTableReferences
                                    ._documentIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (purchaseLineId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.purchaseLineId,
                            referencedTable: $$InventoryMovementsTableReferences
                                ._purchaseLineIdTable(db),
                            referencedColumn:
                                $$InventoryMovementsTableReferences
                                    ._purchaseLineIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (saleLineId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.saleLineId,
                            referencedTable: $$InventoryMovementsTableReferences
                                ._saleLineIdTable(db),
                            referencedColumn:
                                $$InventoryMovementsTableReferences
                                    ._saleLineIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (productId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.productId,
                            referencedTable: $$InventoryMovementsTableReferences
                                ._productIdTable(db),
                            referencedColumn:
                                $$InventoryMovementsTableReferences
                                    ._productIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (locationId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.locationId,
                            referencedTable: $$InventoryMovementsTableReferences
                                ._locationIdTable(db),
                            referencedColumn:
                                $$InventoryMovementsTableReferences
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

typedef $$InventoryMovementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InventoryMovementsTable,
      InventoryMovement,
      $$InventoryMovementsTableFilterComposer,
      $$InventoryMovementsTableOrderingComposer,
      $$InventoryMovementsTableAnnotationComposer,
      $$InventoryMovementsTableCreateCompanionBuilder,
      $$InventoryMovementsTableUpdateCompanionBuilder,
      (InventoryMovement, $$InventoryMovementsTableReferences),
      InventoryMovement,
      PrefetchHooks Function({
        bool documentId,
        bool purchaseLineId,
        bool saleLineId,
        bool productId,
        bool locationId,
      })
    >;
typedef $$SupplierEntriesTableCreateCompanionBuilder =
    SupplierEntriesCompanion Function({
      Value<int> id,
      required int documentId,
      required int partyId,
      required int payableDeltaMinor,
      required int advanceDeltaMinor,
      required String entryKind,
      required int createdAtEpoch,
    });
typedef $$SupplierEntriesTableUpdateCompanionBuilder =
    SupplierEntriesCompanion Function({
      Value<int> id,
      Value<int> documentId,
      Value<int> partyId,
      Value<int> payableDeltaMinor,
      Value<int> advanceDeltaMinor,
      Value<String> entryKind,
      Value<int> createdAtEpoch,
    });

final class $$SupplierEntriesTableReferences
    extends
        BaseReferences<_$AppDatabase, $SupplierEntriesTable, SupplierEntry> {
  $$SupplierEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $FinancialDocumentsTable _documentIdTable(_$AppDatabase db) => db
      .financialDocuments
      .createAlias('supplier_entries__document_id__financial_documents__id');

  $$FinancialDocumentsTableProcessedTableManager get documentId {
    final $_column = $_itemColumn<int>('document_id')!;

    final manager = $$FinancialDocumentsTableTableManager(
      $_db,
      $_db.financialDocuments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_documentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CatalogPartiesTable _partyIdTable(_$AppDatabase db) => db
      .catalogParties
      .createAlias('supplier_entries__party_id__catalog_parties__id');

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

class $$SupplierEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SupplierEntriesTable> {
  $$SupplierEntriesTableFilterComposer({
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

  ColumnFilters<int> get payableDeltaMinor => $composableBuilder(
    column: $table.payableDeltaMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get advanceDeltaMinor => $composableBuilder(
    column: $table.advanceDeltaMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entryKind => $composableBuilder(
    column: $table.entryKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  $$FinancialDocumentsTableFilterComposer get documentId {
    final $$FinancialDocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.financialDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FinancialDocumentsTableFilterComposer(
            $db: $db,
            $table: $db.financialDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

class $$SupplierEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SupplierEntriesTable> {
  $$SupplierEntriesTableOrderingComposer({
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

  ColumnOrderings<int> get payableDeltaMinor => $composableBuilder(
    column: $table.payableDeltaMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get advanceDeltaMinor => $composableBuilder(
    column: $table.advanceDeltaMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryKind => $composableBuilder(
    column: $table.entryKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  $$FinancialDocumentsTableOrderingComposer get documentId {
    final $$FinancialDocumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.financialDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FinancialDocumentsTableOrderingComposer(
            $db: $db,
            $table: $db.financialDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

class $$SupplierEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SupplierEntriesTable> {
  $$SupplierEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get payableDeltaMinor => $composableBuilder(
    column: $table.payableDeltaMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get advanceDeltaMinor => $composableBuilder(
    column: $table.advanceDeltaMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entryKind =>
      $composableBuilder(column: $table.entryKind, builder: (column) => column);

  GeneratedColumn<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => column,
  );

  $$FinancialDocumentsTableAnnotationComposer get documentId {
    final $$FinancialDocumentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.documentId,
          referencedTable: $db.financialDocuments,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FinancialDocumentsTableAnnotationComposer(
                $db: $db,
                $table: $db.financialDocuments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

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

class $$SupplierEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SupplierEntriesTable,
          SupplierEntry,
          $$SupplierEntriesTableFilterComposer,
          $$SupplierEntriesTableOrderingComposer,
          $$SupplierEntriesTableAnnotationComposer,
          $$SupplierEntriesTableCreateCompanionBuilder,
          $$SupplierEntriesTableUpdateCompanionBuilder,
          (SupplierEntry, $$SupplierEntriesTableReferences),
          SupplierEntry,
          PrefetchHooks Function({bool documentId, bool partyId})
        > {
  $$SupplierEntriesTableTableManager(
    _$AppDatabase db,
    $SupplierEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SupplierEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SupplierEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SupplierEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> documentId = const Value.absent(),
                Value<int> partyId = const Value.absent(),
                Value<int> payableDeltaMinor = const Value.absent(),
                Value<int> advanceDeltaMinor = const Value.absent(),
                Value<String> entryKind = const Value.absent(),
                Value<int> createdAtEpoch = const Value.absent(),
              }) => SupplierEntriesCompanion(
                id: id,
                documentId: documentId,
                partyId: partyId,
                payableDeltaMinor: payableDeltaMinor,
                advanceDeltaMinor: advanceDeltaMinor,
                entryKind: entryKind,
                createdAtEpoch: createdAtEpoch,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int documentId,
                required int partyId,
                required int payableDeltaMinor,
                required int advanceDeltaMinor,
                required String entryKind,
                required int createdAtEpoch,
              }) => SupplierEntriesCompanion.insert(
                id: id,
                documentId: documentId,
                partyId: partyId,
                payableDeltaMinor: payableDeltaMinor,
                advanceDeltaMinor: advanceDeltaMinor,
                entryKind: entryKind,
                createdAtEpoch: createdAtEpoch,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SupplierEntriesTable, SupplierEntry>(table),
                  $$SupplierEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({documentId = false, partyId = false}) {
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
                    if (documentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.documentId,
                        referencedTable: $$SupplierEntriesTableReferences
                            ._documentIdTable(db),
                        referencedColumn: $$SupplierEntriesTableReferences
                            ._documentIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (partyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.partyId,
                        referencedTable: $$SupplierEntriesTableReferences
                            ._partyIdTable(db),
                        referencedColumn: $$SupplierEntriesTableReferences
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

typedef $$SupplierEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SupplierEntriesTable,
      SupplierEntry,
      $$SupplierEntriesTableFilterComposer,
      $$SupplierEntriesTableOrderingComposer,
      $$SupplierEntriesTableAnnotationComposer,
      $$SupplierEntriesTableCreateCompanionBuilder,
      $$SupplierEntriesTableUpdateCompanionBuilder,
      (SupplierEntry, $$SupplierEntriesTableReferences),
      SupplierEntry,
      PrefetchHooks Function({bool documentId, bool partyId})
    >;
typedef $$CashEntriesTableCreateCompanionBuilder =
    CashEntriesCompanion Function({
      Value<int> id,
      required int documentId,
      required String cashboxCode,
      required int deltaMinor,
      required String entryKind,
      required int createdAtEpoch,
    });
typedef $$CashEntriesTableUpdateCompanionBuilder =
    CashEntriesCompanion Function({
      Value<int> id,
      Value<int> documentId,
      Value<String> cashboxCode,
      Value<int> deltaMinor,
      Value<String> entryKind,
      Value<int> createdAtEpoch,
    });

final class $$CashEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $CashEntriesTable, CashEntry> {
  $$CashEntriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FinancialDocumentsTable _documentIdTable(_$AppDatabase db) => db
      .financialDocuments
      .createAlias('cash_entries__document_id__financial_documents__id');

  $$FinancialDocumentsTableProcessedTableManager get documentId {
    final $_column = $_itemColumn<int>('document_id')!;

    final manager = $$FinancialDocumentsTableTableManager(
      $_db,
      $_db.financialDocuments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_documentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CashEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $CashEntriesTable> {
  $$CashEntriesTableFilterComposer({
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

  ColumnFilters<String> get cashboxCode => $composableBuilder(
    column: $table.cashboxCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deltaMinor => $composableBuilder(
    column: $table.deltaMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entryKind => $composableBuilder(
    column: $table.entryKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  $$FinancialDocumentsTableFilterComposer get documentId {
    final $$FinancialDocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.financialDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FinancialDocumentsTableFilterComposer(
            $db: $db,
            $table: $db.financialDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CashEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CashEntriesTable> {
  $$CashEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get cashboxCode => $composableBuilder(
    column: $table.cashboxCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deltaMinor => $composableBuilder(
    column: $table.deltaMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryKind => $composableBuilder(
    column: $table.entryKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  $$FinancialDocumentsTableOrderingComposer get documentId {
    final $$FinancialDocumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.financialDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FinancialDocumentsTableOrderingComposer(
            $db: $db,
            $table: $db.financialDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CashEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CashEntriesTable> {
  $$CashEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cashboxCode => $composableBuilder(
    column: $table.cashboxCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deltaMinor => $composableBuilder(
    column: $table.deltaMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entryKind =>
      $composableBuilder(column: $table.entryKind, builder: (column) => column);

  GeneratedColumn<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => column,
  );

  $$FinancialDocumentsTableAnnotationComposer get documentId {
    final $$FinancialDocumentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.documentId,
          referencedTable: $db.financialDocuments,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FinancialDocumentsTableAnnotationComposer(
                $db: $db,
                $table: $db.financialDocuments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$CashEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CashEntriesTable,
          CashEntry,
          $$CashEntriesTableFilterComposer,
          $$CashEntriesTableOrderingComposer,
          $$CashEntriesTableAnnotationComposer,
          $$CashEntriesTableCreateCompanionBuilder,
          $$CashEntriesTableUpdateCompanionBuilder,
          (CashEntry, $$CashEntriesTableReferences),
          CashEntry,
          PrefetchHooks Function({bool documentId})
        > {
  $$CashEntriesTableTableManager(_$AppDatabase db, $CashEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CashEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CashEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CashEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> documentId = const Value.absent(),
                Value<String> cashboxCode = const Value.absent(),
                Value<int> deltaMinor = const Value.absent(),
                Value<String> entryKind = const Value.absent(),
                Value<int> createdAtEpoch = const Value.absent(),
              }) => CashEntriesCompanion(
                id: id,
                documentId: documentId,
                cashboxCode: cashboxCode,
                deltaMinor: deltaMinor,
                entryKind: entryKind,
                createdAtEpoch: createdAtEpoch,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int documentId,
                required String cashboxCode,
                required int deltaMinor,
                required String entryKind,
                required int createdAtEpoch,
              }) => CashEntriesCompanion.insert(
                id: id,
                documentId: documentId,
                cashboxCode: cashboxCode,
                deltaMinor: deltaMinor,
                entryKind: entryKind,
                createdAtEpoch: createdAtEpoch,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CashEntriesTable, CashEntry>(table),
                  $$CashEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({documentId = false}) {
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
                    if (documentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.documentId,
                        referencedTable: $$CashEntriesTableReferences
                            ._documentIdTable(db),
                        referencedColumn: $$CashEntriesTableReferences
                            ._documentIdTable(db)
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

typedef $$CashEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CashEntriesTable,
      CashEntry,
      $$CashEntriesTableFilterComposer,
      $$CashEntriesTableOrderingComposer,
      $$CashEntriesTableAnnotationComposer,
      $$CashEntriesTableCreateCompanionBuilder,
      $$CashEntriesTableUpdateCompanionBuilder,
      (CashEntry, $$CashEntriesTableReferences),
      CashEntry,
      PrefetchHooks Function({bool documentId})
    >;
typedef $$CashBalancesTableCreateCompanionBuilder =
    CashBalancesCompanion Function({
      required String cashboxCode,
      required int balanceMinor,
      required int sourceSequence,
      Value<int> rowid,
    });
typedef $$CashBalancesTableUpdateCompanionBuilder =
    CashBalancesCompanion Function({
      Value<String> cashboxCode,
      Value<int> balanceMinor,
      Value<int> sourceSequence,
      Value<int> rowid,
    });

class $$CashBalancesTableFilterComposer
    extends Composer<_$AppDatabase, $CashBalancesTable> {
  $$CashBalancesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get cashboxCode => $composableBuilder(
    column: $table.cashboxCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get balanceMinor => $composableBuilder(
    column: $table.balanceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceSequence => $composableBuilder(
    column: $table.sourceSequence,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CashBalancesTableOrderingComposer
    extends Composer<_$AppDatabase, $CashBalancesTable> {
  $$CashBalancesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get cashboxCode => $composableBuilder(
    column: $table.cashboxCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get balanceMinor => $composableBuilder(
    column: $table.balanceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceSequence => $composableBuilder(
    column: $table.sourceSequence,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CashBalancesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CashBalancesTable> {
  $$CashBalancesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get cashboxCode => $composableBuilder(
    column: $table.cashboxCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get balanceMinor => $composableBuilder(
    column: $table.balanceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sourceSequence => $composableBuilder(
    column: $table.sourceSequence,
    builder: (column) => column,
  );
}

class $$CashBalancesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CashBalancesTable,
          CashBalance,
          $$CashBalancesTableFilterComposer,
          $$CashBalancesTableOrderingComposer,
          $$CashBalancesTableAnnotationComposer,
          $$CashBalancesTableCreateCompanionBuilder,
          $$CashBalancesTableUpdateCompanionBuilder,
          (
            CashBalance,
            BaseReferences<_$AppDatabase, $CashBalancesTable, CashBalance>,
          ),
          CashBalance,
          PrefetchHooks Function()
        > {
  $$CashBalancesTableTableManager(_$AppDatabase db, $CashBalancesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CashBalancesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CashBalancesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CashBalancesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> cashboxCode = const Value.absent(),
                Value<int> balanceMinor = const Value.absent(),
                Value<int> sourceSequence = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CashBalancesCompanion(
                cashboxCode: cashboxCode,
                balanceMinor: balanceMinor,
                sourceSequence: sourceSequence,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String cashboxCode,
                required int balanceMinor,
                required int sourceSequence,
                Value<int> rowid = const Value.absent(),
              }) => CashBalancesCompanion.insert(
                cashboxCode: cashboxCode,
                balanceMinor: balanceMinor,
                sourceSequence: sourceSequence,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CashBalancesTable, CashBalance>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CashBalancesTable,
                    CashBalance
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CashBalancesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CashBalancesTable,
      CashBalance,
      $$CashBalancesTableFilterComposer,
      $$CashBalancesTableOrderingComposer,
      $$CashBalancesTableAnnotationComposer,
      $$CashBalancesTableCreateCompanionBuilder,
      $$CashBalancesTableUpdateCompanionBuilder,
      (
        CashBalance,
        BaseReferences<_$AppDatabase, $CashBalancesTable, CashBalance>,
      ),
      CashBalance,
      PrefetchHooks Function()
    >;
typedef $$JournalEntriesTableCreateCompanionBuilder =
    JournalEntriesCompanion Function({
      Value<int> id,
      required int documentId,
      required int totalDebitMinor,
      required int totalCreditMinor,
      required int createdAtEpoch,
    });
typedef $$JournalEntriesTableUpdateCompanionBuilder =
    JournalEntriesCompanion Function({
      Value<int> id,
      Value<int> documentId,
      Value<int> totalDebitMinor,
      Value<int> totalCreditMinor,
      Value<int> createdAtEpoch,
    });

final class $$JournalEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $JournalEntriesTable, JournalEntry> {
  $$JournalEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $FinancialDocumentsTable _documentIdTable(_$AppDatabase db) => db
      .financialDocuments
      .createAlias('journal_entries__document_id__financial_documents__id');

  $$FinancialDocumentsTableProcessedTableManager get documentId {
    final $_column = $_itemColumn<int>('document_id')!;

    final manager = $$FinancialDocumentsTableTableManager(
      $_db,
      $_db.financialDocuments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_documentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$JournalLinesTable, List<JournalLine>>
  _journalLinesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.journalLines,
    aliasName: 'journal_entries__id__journal_lines__journal_entry_id',
  );

  $$JournalLinesTableProcessedTableManager get journalLinesRefs {
    final manager = $$JournalLinesTableTableManager(
      $_db,
      $_db.journalLines,
    ).filter((f) => f.journalEntryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_journalLinesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$JournalEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableFilterComposer({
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

  ColumnFilters<int> get totalDebitMinor => $composableBuilder(
    column: $table.totalDebitMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalCreditMinor => $composableBuilder(
    column: $table.totalCreditMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  $$FinancialDocumentsTableFilterComposer get documentId {
    final $$FinancialDocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.financialDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FinancialDocumentsTableFilterComposer(
            $db: $db,
            $table: $db.financialDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> journalLinesRefs(
    Expression<bool> Function($$JournalLinesTableFilterComposer f) f,
  ) {
    final $$JournalLinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journalLines,
      getReferencedColumn: (t) => t.journalEntryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalLinesTableFilterComposer(
            $db: $db,
            $table: $db.journalLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$JournalEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableOrderingComposer({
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

  ColumnOrderings<int> get totalDebitMinor => $composableBuilder(
    column: $table.totalDebitMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalCreditMinor => $composableBuilder(
    column: $table.totalCreditMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  $$FinancialDocumentsTableOrderingComposer get documentId {
    final $$FinancialDocumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.financialDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FinancialDocumentsTableOrderingComposer(
            $db: $db,
            $table: $db.financialDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$JournalEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get totalDebitMinor => $composableBuilder(
    column: $table.totalDebitMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalCreditMinor => $composableBuilder(
    column: $table.totalCreditMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => column,
  );

  $$FinancialDocumentsTableAnnotationComposer get documentId {
    final $$FinancialDocumentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.documentId,
          referencedTable: $db.financialDocuments,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FinancialDocumentsTableAnnotationComposer(
                $db: $db,
                $table: $db.financialDocuments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> journalLinesRefs<T extends Object>(
    Expression<T> Function($$JournalLinesTableAnnotationComposer a) f,
  ) {
    final $$JournalLinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journalLines,
      getReferencedColumn: (t) => t.journalEntryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalLinesTableAnnotationComposer(
            $db: $db,
            $table: $db.journalLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$JournalEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JournalEntriesTable,
          JournalEntry,
          $$JournalEntriesTableFilterComposer,
          $$JournalEntriesTableOrderingComposer,
          $$JournalEntriesTableAnnotationComposer,
          $$JournalEntriesTableCreateCompanionBuilder,
          $$JournalEntriesTableUpdateCompanionBuilder,
          (JournalEntry, $$JournalEntriesTableReferences),
          JournalEntry,
          PrefetchHooks Function({bool documentId, bool journalLinesRefs})
        > {
  $$JournalEntriesTableTableManager(
    _$AppDatabase db,
    $JournalEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JournalEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> documentId = const Value.absent(),
                Value<int> totalDebitMinor = const Value.absent(),
                Value<int> totalCreditMinor = const Value.absent(),
                Value<int> createdAtEpoch = const Value.absent(),
              }) => JournalEntriesCompanion(
                id: id,
                documentId: documentId,
                totalDebitMinor: totalDebitMinor,
                totalCreditMinor: totalCreditMinor,
                createdAtEpoch: createdAtEpoch,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int documentId,
                required int totalDebitMinor,
                required int totalCreditMinor,
                required int createdAtEpoch,
              }) => JournalEntriesCompanion.insert(
                id: id,
                documentId: documentId,
                totalDebitMinor: totalDebitMinor,
                totalCreditMinor: totalCreditMinor,
                createdAtEpoch: createdAtEpoch,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$JournalEntriesTable, JournalEntry>(table),
                  $$JournalEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({documentId = false, journalLinesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (journalLinesRefs) db.journalLines,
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
                        if (documentId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.documentId,
                            referencedTable: $$JournalEntriesTableReferences
                                ._documentIdTable(db),
                            referencedColumn: $$JournalEntriesTableReferences
                                ._documentIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (journalLinesRefs)
                        await $_getPrefetchedDataByColumns<
                          JournalEntry,
                          $JournalEntriesTable,
                          JournalLine,
                          $JournalLinesTable
                        >(
                          currentTable: table,
                          referencedTable: $$JournalEntriesTableReferences
                              ._journalLinesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$JournalEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).journalLinesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'journal_entry_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$JournalEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JournalEntriesTable,
      JournalEntry,
      $$JournalEntriesTableFilterComposer,
      $$JournalEntriesTableOrderingComposer,
      $$JournalEntriesTableAnnotationComposer,
      $$JournalEntriesTableCreateCompanionBuilder,
      $$JournalEntriesTableUpdateCompanionBuilder,
      (JournalEntry, $$JournalEntriesTableReferences),
      JournalEntry,
      PrefetchHooks Function({bool documentId, bool journalLinesRefs})
    >;
typedef $$JournalLinesTableCreateCompanionBuilder =
    JournalLinesCompanion Function({
      Value<int> id,
      required int journalEntryId,
      required int lineNumber,
      required String accountRole,
      Value<int?> partyId,
      required int debitMinor,
      required int creditMinor,
    });
typedef $$JournalLinesTableUpdateCompanionBuilder =
    JournalLinesCompanion Function({
      Value<int> id,
      Value<int> journalEntryId,
      Value<int> lineNumber,
      Value<String> accountRole,
      Value<int?> partyId,
      Value<int> debitMinor,
      Value<int> creditMinor,
    });

final class $$JournalLinesTableReferences
    extends BaseReferences<_$AppDatabase, $JournalLinesTable, JournalLine> {
  $$JournalLinesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $JournalEntriesTable _journalEntryIdTable(_$AppDatabase db) => db
      .journalEntries
      .createAlias('journal_lines__journal_entry_id__journal_entries__id');

  $$JournalEntriesTableProcessedTableManager get journalEntryId {
    final $_column = $_itemColumn<int>('journal_entry_id')!;

    final manager = $$JournalEntriesTableTableManager(
      $_db,
      $_db.journalEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_journalEntryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CatalogPartiesTable _partyIdTable(_$AppDatabase db) => db
      .catalogParties
      .createAlias('journal_lines__party_id__catalog_parties__id');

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

class $$JournalLinesTableFilterComposer
    extends Composer<_$AppDatabase, $JournalLinesTable> {
  $$JournalLinesTableFilterComposer({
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

  ColumnFilters<int> get lineNumber => $composableBuilder(
    column: $table.lineNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountRole => $composableBuilder(
    column: $table.accountRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get debitMinor => $composableBuilder(
    column: $table.debitMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creditMinor => $composableBuilder(
    column: $table.creditMinor,
    builder: (column) => ColumnFilters(column),
  );

  $$JournalEntriesTableFilterComposer get journalEntryId {
    final $$JournalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journalEntryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

class $$JournalLinesTableOrderingComposer
    extends Composer<_$AppDatabase, $JournalLinesTable> {
  $$JournalLinesTableOrderingComposer({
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

  ColumnOrderings<int> get lineNumber => $composableBuilder(
    column: $table.lineNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountRole => $composableBuilder(
    column: $table.accountRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get debitMinor => $composableBuilder(
    column: $table.debitMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creditMinor => $composableBuilder(
    column: $table.creditMinor,
    builder: (column) => ColumnOrderings(column),
  );

  $$JournalEntriesTableOrderingComposer get journalEntryId {
    final $$JournalEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journalEntryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

class $$JournalLinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $JournalLinesTable> {
  $$JournalLinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get lineNumber => $composableBuilder(
    column: $table.lineNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get accountRole => $composableBuilder(
    column: $table.accountRole,
    builder: (column) => column,
  );

  GeneratedColumn<int> get debitMinor => $composableBuilder(
    column: $table.debitMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get creditMinor => $composableBuilder(
    column: $table.creditMinor,
    builder: (column) => column,
  );

  $$JournalEntriesTableAnnotationComposer get journalEntryId {
    final $$JournalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journalEntryId,
      referencedTable: $db.journalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JournalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.journalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

class $$JournalLinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JournalLinesTable,
          JournalLine,
          $$JournalLinesTableFilterComposer,
          $$JournalLinesTableOrderingComposer,
          $$JournalLinesTableAnnotationComposer,
          $$JournalLinesTableCreateCompanionBuilder,
          $$JournalLinesTableUpdateCompanionBuilder,
          (JournalLine, $$JournalLinesTableReferences),
          JournalLine,
          PrefetchHooks Function({bool journalEntryId, bool partyId})
        > {
  $$JournalLinesTableTableManager(_$AppDatabase db, $JournalLinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalLinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalLinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JournalLinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> journalEntryId = const Value.absent(),
                Value<int> lineNumber = const Value.absent(),
                Value<String> accountRole = const Value.absent(),
                Value<int?> partyId = const Value.absent(),
                Value<int> debitMinor = const Value.absent(),
                Value<int> creditMinor = const Value.absent(),
              }) => JournalLinesCompanion(
                id: id,
                journalEntryId: journalEntryId,
                lineNumber: lineNumber,
                accountRole: accountRole,
                partyId: partyId,
                debitMinor: debitMinor,
                creditMinor: creditMinor,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int journalEntryId,
                required int lineNumber,
                required String accountRole,
                Value<int?> partyId = const Value.absent(),
                required int debitMinor,
                required int creditMinor,
              }) => JournalLinesCompanion.insert(
                id: id,
                journalEntryId: journalEntryId,
                lineNumber: lineNumber,
                accountRole: accountRole,
                partyId: partyId,
                debitMinor: debitMinor,
                creditMinor: creditMinor,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$JournalLinesTable, JournalLine>(table),
                  $$JournalLinesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({journalEntryId = false, partyId = false}) {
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
                    if (journalEntryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.journalEntryId,
                        referencedTable: $$JournalLinesTableReferences
                            ._journalEntryIdTable(db),
                        referencedColumn: $$JournalLinesTableReferences
                            ._journalEntryIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (partyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.partyId,
                        referencedTable: $$JournalLinesTableReferences
                            ._partyIdTable(db),
                        referencedColumn: $$JournalLinesTableReferences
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

typedef $$JournalLinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JournalLinesTable,
      JournalLine,
      $$JournalLinesTableFilterComposer,
      $$JournalLinesTableOrderingComposer,
      $$JournalLinesTableAnnotationComposer,
      $$JournalLinesTableCreateCompanionBuilder,
      $$JournalLinesTableUpdateCompanionBuilder,
      (JournalLine, $$JournalLinesTableReferences),
      JournalLine,
      PrefetchHooks Function({bool journalEntryId, bool partyId})
    >;
typedef $$CustomerEntriesTableCreateCompanionBuilder =
    CustomerEntriesCompanion Function({
      Value<int> id,
      required int documentId,
      required int partyId,
      required int receivableDeltaMinor,
      required int creditDeltaMinor,
      required String entryKind,
      required int effectiveAtEpoch,
      required int postingSequence,
      required int createdAtEpoch,
    });
typedef $$CustomerEntriesTableUpdateCompanionBuilder =
    CustomerEntriesCompanion Function({
      Value<int> id,
      Value<int> documentId,
      Value<int> partyId,
      Value<int> receivableDeltaMinor,
      Value<int> creditDeltaMinor,
      Value<String> entryKind,
      Value<int> effectiveAtEpoch,
      Value<int> postingSequence,
      Value<int> createdAtEpoch,
    });

final class $$CustomerEntriesTableReferences
    extends
        BaseReferences<_$AppDatabase, $CustomerEntriesTable, CustomerEntry> {
  $$CustomerEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $FinancialDocumentsTable _documentIdTable(_$AppDatabase db) => db
      .financialDocuments
      .createAlias('customer_entries__document_id__financial_documents__id');

  $$FinancialDocumentsTableProcessedTableManager get documentId {
    final $_column = $_itemColumn<int>('document_id')!;

    final manager = $$FinancialDocumentsTableTableManager(
      $_db,
      $_db.financialDocuments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_documentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CatalogPartiesTable _partyIdTable(_$AppDatabase db) => db
      .catalogParties
      .createAlias('customer_entries__party_id__catalog_parties__id');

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

class $$CustomerEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $CustomerEntriesTable> {
  $$CustomerEntriesTableFilterComposer({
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

  ColumnFilters<int> get receivableDeltaMinor => $composableBuilder(
    column: $table.receivableDeltaMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creditDeltaMinor => $composableBuilder(
    column: $table.creditDeltaMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entryKind => $composableBuilder(
    column: $table.entryKind,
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

  ColumnFilters<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnFilters(column),
  );

  $$FinancialDocumentsTableFilterComposer get documentId {
    final $$FinancialDocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.financialDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FinancialDocumentsTableFilterComposer(
            $db: $db,
            $table: $db.financialDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

class $$CustomerEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomerEntriesTable> {
  $$CustomerEntriesTableOrderingComposer({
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

  ColumnOrderings<int> get receivableDeltaMinor => $composableBuilder(
    column: $table.receivableDeltaMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creditDeltaMinor => $composableBuilder(
    column: $table.creditDeltaMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryKind => $composableBuilder(
    column: $table.entryKind,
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

  ColumnOrderings<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  $$FinancialDocumentsTableOrderingComposer get documentId {
    final $$FinancialDocumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.documentId,
      referencedTable: $db.financialDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FinancialDocumentsTableOrderingComposer(
            $db: $db,
            $table: $db.financialDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

class $$CustomerEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomerEntriesTable> {
  $$CustomerEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get receivableDeltaMinor => $composableBuilder(
    column: $table.receivableDeltaMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get creditDeltaMinor => $composableBuilder(
    column: $table.creditDeltaMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entryKind =>
      $composableBuilder(column: $table.entryKind, builder: (column) => column);

  GeneratedColumn<int> get effectiveAtEpoch => $composableBuilder(
    column: $table.effectiveAtEpoch,
    builder: (column) => column,
  );

  GeneratedColumn<int> get postingSequence => $composableBuilder(
    column: $table.postingSequence,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtEpoch => $composableBuilder(
    column: $table.createdAtEpoch,
    builder: (column) => column,
  );

  $$FinancialDocumentsTableAnnotationComposer get documentId {
    final $$FinancialDocumentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.documentId,
          referencedTable: $db.financialDocuments,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FinancialDocumentsTableAnnotationComposer(
                $db: $db,
                $table: $db.financialDocuments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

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

class $$CustomerEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomerEntriesTable,
          CustomerEntry,
          $$CustomerEntriesTableFilterComposer,
          $$CustomerEntriesTableOrderingComposer,
          $$CustomerEntriesTableAnnotationComposer,
          $$CustomerEntriesTableCreateCompanionBuilder,
          $$CustomerEntriesTableUpdateCompanionBuilder,
          (CustomerEntry, $$CustomerEntriesTableReferences),
          CustomerEntry,
          PrefetchHooks Function({bool documentId, bool partyId})
        > {
  $$CustomerEntriesTableTableManager(
    _$AppDatabase db,
    $CustomerEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomerEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomerEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomerEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> documentId = const Value.absent(),
                Value<int> partyId = const Value.absent(),
                Value<int> receivableDeltaMinor = const Value.absent(),
                Value<int> creditDeltaMinor = const Value.absent(),
                Value<String> entryKind = const Value.absent(),
                Value<int> effectiveAtEpoch = const Value.absent(),
                Value<int> postingSequence = const Value.absent(),
                Value<int> createdAtEpoch = const Value.absent(),
              }) => CustomerEntriesCompanion(
                id: id,
                documentId: documentId,
                partyId: partyId,
                receivableDeltaMinor: receivableDeltaMinor,
                creditDeltaMinor: creditDeltaMinor,
                entryKind: entryKind,
                effectiveAtEpoch: effectiveAtEpoch,
                postingSequence: postingSequence,
                createdAtEpoch: createdAtEpoch,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int documentId,
                required int partyId,
                required int receivableDeltaMinor,
                required int creditDeltaMinor,
                required String entryKind,
                required int effectiveAtEpoch,
                required int postingSequence,
                required int createdAtEpoch,
              }) => CustomerEntriesCompanion.insert(
                id: id,
                documentId: documentId,
                partyId: partyId,
                receivableDeltaMinor: receivableDeltaMinor,
                creditDeltaMinor: creditDeltaMinor,
                entryKind: entryKind,
                effectiveAtEpoch: effectiveAtEpoch,
                postingSequence: postingSequence,
                createdAtEpoch: createdAtEpoch,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CustomerEntriesTable, CustomerEntry>(table),
                  $$CustomerEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({documentId = false, partyId = false}) {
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
                    if (documentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.documentId,
                        referencedTable: $$CustomerEntriesTableReferences
                            ._documentIdTable(db),
                        referencedColumn: $$CustomerEntriesTableReferences
                            ._documentIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (partyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.partyId,
                        referencedTable: $$CustomerEntriesTableReferences
                            ._partyIdTable(db),
                        referencedColumn: $$CustomerEntriesTableReferences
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

typedef $$CustomerEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomerEntriesTable,
      CustomerEntry,
      $$CustomerEntriesTableFilterComposer,
      $$CustomerEntriesTableOrderingComposer,
      $$CustomerEntriesTableAnnotationComposer,
      $$CustomerEntriesTableCreateCompanionBuilder,
      $$CustomerEntriesTableUpdateCompanionBuilder,
      (CustomerEntry, $$CustomerEntriesTableReferences),
      CustomerEntry,
      PrefetchHooks Function({bool documentId, bool partyId})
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
  $$FinancialDocumentsTableTableManager get financialDocuments =>
      $$FinancialDocumentsTableTableManager(_db, _db.financialDocuments);
  $$PurchaseLinesTableTableManager get purchaseLines =>
      $$PurchaseLinesTableTableManager(_db, _db.purchaseLines);
  $$SaleLinesTableTableManager get saleLines =>
      $$SaleLinesTableTableManager(_db, _db.saleLines);
  $$InventoryMovementsTableTableManager get inventoryMovements =>
      $$InventoryMovementsTableTableManager(_db, _db.inventoryMovements);
  $$SupplierEntriesTableTableManager get supplierEntries =>
      $$SupplierEntriesTableTableManager(_db, _db.supplierEntries);
  $$CashEntriesTableTableManager get cashEntries =>
      $$CashEntriesTableTableManager(_db, _db.cashEntries);
  $$CashBalancesTableTableManager get cashBalances =>
      $$CashBalancesTableTableManager(_db, _db.cashBalances);
  $$JournalEntriesTableTableManager get journalEntries =>
      $$JournalEntriesTableTableManager(_db, _db.journalEntries);
  $$JournalLinesTableTableManager get journalLines =>
      $$JournalLinesTableTableManager(_db, _db.journalLines);
  $$CustomerEntriesTableTableManager get customerEntries =>
      $$CustomerEntriesTableTableManager(_db, _db.customerEntries);
}
