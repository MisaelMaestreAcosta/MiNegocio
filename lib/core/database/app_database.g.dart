// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $BusinessProfilesTable extends BusinessProfiles
    with TableInfo<$BusinessProfilesTable, BusinessProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BusinessProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('COP'),
  );
  static const VerificationMeta _costingMethodMeta = const VerificationMeta(
    'costingMethod',
  );
  @override
  late final GeneratedColumn<String> costingMethod = GeneratedColumn<String>(
    'costing_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('WEIGHTED_AVERAGE'),
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('LIGHT'),
  );
  static const VerificationMeta _backupFolderPathMeta = const VerificationMeta(
    'backupFolderPath',
  );
  @override
  late final GeneratedColumn<String> backupFolderPath = GeneratedColumn<String>(
    'backup_folder_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _secondaryBackupPathMeta =
      const VerificationMeta('secondaryBackupPath');
  @override
  late final GeneratedColumn<String> secondaryBackupPath =
      GeneratedColumn<String>(
        'secondary_backup_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    currencyCode,
    costingMethod,
    themeMode,
    backupFolderPath,
    secondaryBackupPath,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'business_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<BusinessProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    }
    if (data.containsKey('costing_method')) {
      context.handle(
        _costingMethodMeta,
        costingMethod.isAcceptableOrUnknown(
          data['costing_method']!,
          _costingMethodMeta,
        ),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('backup_folder_path')) {
      context.handle(
        _backupFolderPathMeta,
        backupFolderPath.isAcceptableOrUnknown(
          data['backup_folder_path']!,
          _backupFolderPathMeta,
        ),
      );
    }
    if (data.containsKey('secondary_backup_path')) {
      context.handle(
        _secondaryBackupPathMeta,
        secondaryBackupPath.isAcceptableOrUnknown(
          data['secondary_backup_path']!,
          _secondaryBackupPathMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BusinessProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BusinessProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      costingMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}costing_method'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      backupFolderPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backup_folder_path'],
      ),
      secondaryBackupPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}secondary_backup_path'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $BusinessProfilesTable createAlias(String alias) {
    return $BusinessProfilesTable(attachedDatabase, alias);
  }
}

class BusinessProfile extends DataClass implements Insertable<BusinessProfile> {
  final String id;
  final String name;
  final String currencyCode;
  final String costingMethod;
  final String themeMode;
  final String? backupFolderPath;
  final String? secondaryBackupPath;
  final String createdAt;
  final String updatedAt;
  const BusinessProfile({
    required this.id,
    required this.name,
    required this.currencyCode,
    required this.costingMethod,
    required this.themeMode,
    this.backupFolderPath,
    this.secondaryBackupPath,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['currency_code'] = Variable<String>(currencyCode);
    map['costing_method'] = Variable<String>(costingMethod);
    map['theme_mode'] = Variable<String>(themeMode);
    if (!nullToAbsent || backupFolderPath != null) {
      map['backup_folder_path'] = Variable<String>(backupFolderPath);
    }
    if (!nullToAbsent || secondaryBackupPath != null) {
      map['secondary_backup_path'] = Variable<String>(secondaryBackupPath);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  BusinessProfilesCompanion toCompanion(bool nullToAbsent) {
    return BusinessProfilesCompanion(
      id: Value(id),
      name: Value(name),
      currencyCode: Value(currencyCode),
      costingMethod: Value(costingMethod),
      themeMode: Value(themeMode),
      backupFolderPath: backupFolderPath == null && nullToAbsent
          ? const Value.absent()
          : Value(backupFolderPath),
      secondaryBackupPath: secondaryBackupPath == null && nullToAbsent
          ? const Value.absent()
          : Value(secondaryBackupPath),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory BusinessProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BusinessProfile(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      costingMethod: serializer.fromJson<String>(json['costingMethod']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      backupFolderPath: serializer.fromJson<String?>(json['backupFolderPath']),
      secondaryBackupPath: serializer.fromJson<String?>(
        json['secondaryBackupPath'],
      ),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'costingMethod': serializer.toJson<String>(costingMethod),
      'themeMode': serializer.toJson<String>(themeMode),
      'backupFolderPath': serializer.toJson<String?>(backupFolderPath),
      'secondaryBackupPath': serializer.toJson<String?>(secondaryBackupPath),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  BusinessProfile copyWith({
    String? id,
    String? name,
    String? currencyCode,
    String? costingMethod,
    String? themeMode,
    Value<String?> backupFolderPath = const Value.absent(),
    Value<String?> secondaryBackupPath = const Value.absent(),
    String? createdAt,
    String? updatedAt,
  }) => BusinessProfile(
    id: id ?? this.id,
    name: name ?? this.name,
    currencyCode: currencyCode ?? this.currencyCode,
    costingMethod: costingMethod ?? this.costingMethod,
    themeMode: themeMode ?? this.themeMode,
    backupFolderPath: backupFolderPath.present
        ? backupFolderPath.value
        : this.backupFolderPath,
    secondaryBackupPath: secondaryBackupPath.present
        ? secondaryBackupPath.value
        : this.secondaryBackupPath,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  BusinessProfile copyWithCompanion(BusinessProfilesCompanion data) {
    return BusinessProfile(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      costingMethod: data.costingMethod.present
          ? data.costingMethod.value
          : this.costingMethod,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      backupFolderPath: data.backupFolderPath.present
          ? data.backupFolderPath.value
          : this.backupFolderPath,
      secondaryBackupPath: data.secondaryBackupPath.present
          ? data.secondaryBackupPath.value
          : this.secondaryBackupPath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BusinessProfile(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('costingMethod: $costingMethod, ')
          ..write('themeMode: $themeMode, ')
          ..write('backupFolderPath: $backupFolderPath, ')
          ..write('secondaryBackupPath: $secondaryBackupPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    currencyCode,
    costingMethod,
    themeMode,
    backupFolderPath,
    secondaryBackupPath,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BusinessProfile &&
          other.id == this.id &&
          other.name == this.name &&
          other.currencyCode == this.currencyCode &&
          other.costingMethod == this.costingMethod &&
          other.themeMode == this.themeMode &&
          other.backupFolderPath == this.backupFolderPath &&
          other.secondaryBackupPath == this.secondaryBackupPath &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class BusinessProfilesCompanion extends UpdateCompanion<BusinessProfile> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> currencyCode;
  final Value<String> costingMethod;
  final Value<String> themeMode;
  final Value<String?> backupFolderPath;
  final Value<String?> secondaryBackupPath;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const BusinessProfilesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.costingMethod = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.backupFolderPath = const Value.absent(),
    this.secondaryBackupPath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BusinessProfilesCompanion.insert({
    required String id,
    required String name,
    this.currencyCode = const Value.absent(),
    this.costingMethod = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.backupFolderPath = const Value.absent(),
    this.secondaryBackupPath = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<BusinessProfile> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? currencyCode,
    Expression<String>? costingMethod,
    Expression<String>? themeMode,
    Expression<String>? backupFolderPath,
    Expression<String>? secondaryBackupPath,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (costingMethod != null) 'costing_method': costingMethod,
      if (themeMode != null) 'theme_mode': themeMode,
      if (backupFolderPath != null) 'backup_folder_path': backupFolderPath,
      if (secondaryBackupPath != null)
        'secondary_backup_path': secondaryBackupPath,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BusinessProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? currencyCode,
    Value<String>? costingMethod,
    Value<String>? themeMode,
    Value<String?>? backupFolderPath,
    Value<String?>? secondaryBackupPath,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return BusinessProfilesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      currencyCode: currencyCode ?? this.currencyCode,
      costingMethod: costingMethod ?? this.costingMethod,
      themeMode: themeMode ?? this.themeMode,
      backupFolderPath: backupFolderPath ?? this.backupFolderPath,
      secondaryBackupPath: secondaryBackupPath ?? this.secondaryBackupPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (costingMethod.present) {
      map['costing_method'] = Variable<String>(costingMethod.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (backupFolderPath.present) {
      map['backup_folder_path'] = Variable<String>(backupFolderPath.value);
    }
    if (secondaryBackupPath.present) {
      map['secondary_backup_path'] = Variable<String>(
        secondaryBackupPath.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BusinessProfilesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('costingMethod: $costingMethod, ')
          ..write('themeMode: $themeMode, ')
          ..write('backupFolderPath: $backupFolderPath, ')
          ..write('secondaryBackupPath: $secondaryBackupPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, Category> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<Category> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Category map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Category(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class Category extends DataClass implements Insertable<Category> {
  final String id;
  final String name;
  final bool isActive;
  final String createdAt;
  final String updatedAt;
  const Category({
    required this.id,
    required this.name,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      name: Value(name),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Category.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Category(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  Category copyWith({
    String? id,
    String? name,
    bool? isActive,
    String? createdAt,
    String? updatedAt,
  }) => Category(
    id: id ?? this.id,
    name: name ?? this.name,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Category copyWithCompanion(CategoriesCompanion data) {
    return Category(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Category(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, isActive, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Category &&
          other.id == this.id &&
          other.name == this.name &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CategoriesCompanion extends UpdateCompanion<Category> {
  final Value<String> id;
  final Value<String> name;
  final Value<bool> isActive;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriesCompanion.insert({
    required String id,
    required String name,
    this.isActive = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Category> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<bool>? isActive,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<bool>? isActive,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return CategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProductsTable extends Products with TableInfo<$ProductsTable, Product> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories (id)',
    ),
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
  static const VerificationMeta _variantLabelMeta = const VerificationMeta(
    'variantLabel',
  );
  @override
  late final GeneratedColumn<String> variantLabel = GeneratedColumn<String>(
    'variant_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _itemKindMeta = const VerificationMeta(
    'itemKind',
  );
  @override
  late final GeneratedColumn<String> itemKind = GeneratedColumn<String>(
    'item_kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PRODUCT'),
  );
  static const VerificationMeta _baseUnitMeta = const VerificationMeta(
    'baseUnit',
  );
  @override
  late final GeneratedColumn<String> baseUnit = GeneratedColumn<String>(
    'base_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('unidad'),
  );
  static const VerificationMeta _salePriceCop4Meta = const VerificationMeta(
    'salePriceCop4',
  );
  @override
  late final GeneratedColumn<int> salePriceCop4 = GeneratedColumn<int>(
    'sale_price_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentUnitCostCop4Meta =
      const VerificationMeta('currentUnitCostCop4');
  @override
  late final GeneratedColumn<int> currentUnitCostCop4 = GeneratedColumn<int>(
    'current_unit_cost_cop4',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _costUpdatedAtMeta = const VerificationMeta(
    'costUpdatedAt',
  );
  @override
  late final GeneratedColumn<String> costUpdatedAt = GeneratedColumn<String>(
    'cost_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _costSourceMeta = const VerificationMeta(
    'costSource',
  );
  @override
  late final GeneratedColumn<String> costSource = GeneratedColumn<String>(
    'cost_source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _minStockMilliMeta = const VerificationMeta(
    'minStockMilli',
  );
  @override
  late final GeneratedColumn<int> minStockMilli = GeneratedColumn<int>(
    'min_stock_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _currentStockMilliMeta = const VerificationMeta(
    'currentStockMilli',
  );
  @override
  late final GeneratedColumn<int> currentStockMilli = GeneratedColumn<int>(
    'current_stock_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isStockTheoreticalMeta =
      const VerificationMeta('isStockTheoretical');
  @override
  late final GeneratedColumn<bool> isStockTheoretical = GeneratedColumn<bool>(
    'is_stock_theoretical',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_stock_theoretical" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoryId,
    name,
    variantLabel,
    itemKind,
    baseUnit,
    salePriceCop4,
    currentUnitCostCop4,
    costUpdatedAt,
    costSource,
    minStockMilli,
    currentStockMilli,
    isStockTheoretical,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'products';
  @override
  VerificationContext validateIntegrity(
    Insertable<Product> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('variant_label')) {
      context.handle(
        _variantLabelMeta,
        variantLabel.isAcceptableOrUnknown(
          data['variant_label']!,
          _variantLabelMeta,
        ),
      );
    }
    if (data.containsKey('item_kind')) {
      context.handle(
        _itemKindMeta,
        itemKind.isAcceptableOrUnknown(data['item_kind']!, _itemKindMeta),
      );
    }
    if (data.containsKey('base_unit')) {
      context.handle(
        _baseUnitMeta,
        baseUnit.isAcceptableOrUnknown(data['base_unit']!, _baseUnitMeta),
      );
    }
    if (data.containsKey('sale_price_cop4')) {
      context.handle(
        _salePriceCop4Meta,
        salePriceCop4.isAcceptableOrUnknown(
          data['sale_price_cop4']!,
          _salePriceCop4Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_salePriceCop4Meta);
    }
    if (data.containsKey('current_unit_cost_cop4')) {
      context.handle(
        _currentUnitCostCop4Meta,
        currentUnitCostCop4.isAcceptableOrUnknown(
          data['current_unit_cost_cop4']!,
          _currentUnitCostCop4Meta,
        ),
      );
    }
    if (data.containsKey('cost_updated_at')) {
      context.handle(
        _costUpdatedAtMeta,
        costUpdatedAt.isAcceptableOrUnknown(
          data['cost_updated_at']!,
          _costUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('cost_source')) {
      context.handle(
        _costSourceMeta,
        costSource.isAcceptableOrUnknown(data['cost_source']!, _costSourceMeta),
      );
    }
    if (data.containsKey('min_stock_milli')) {
      context.handle(
        _minStockMilliMeta,
        minStockMilli.isAcceptableOrUnknown(
          data['min_stock_milli']!,
          _minStockMilliMeta,
        ),
      );
    }
    if (data.containsKey('current_stock_milli')) {
      context.handle(
        _currentStockMilliMeta,
        currentStockMilli.isAcceptableOrUnknown(
          data['current_stock_milli']!,
          _currentStockMilliMeta,
        ),
      );
    }
    if (data.containsKey('is_stock_theoretical')) {
      context.handle(
        _isStockTheoreticalMeta,
        isStockTheoretical.isAcceptableOrUnknown(
          data['is_stock_theoretical']!,
          _isStockTheoreticalMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Product map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Product(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      variantLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}variant_label'],
      ),
      itemKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_kind'],
      )!,
      baseUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}base_unit'],
      )!,
      salePriceCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sale_price_cop4'],
      )!,
      currentUnitCostCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_unit_cost_cop4'],
      ),
      costUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cost_updated_at'],
      ),
      costSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cost_source'],
      ),
      minStockMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}min_stock_milli'],
      )!,
      currentStockMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_stock_milli'],
      )!,
      isStockTheoretical: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_stock_theoretical'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProductsTable createAlias(String alias) {
    return $ProductsTable(attachedDatabase, alias);
  }
}

class Product extends DataClass implements Insertable<Product> {
  final String id;
  final String? categoryId;
  final String name;
  final String? variantLabel;
  final String itemKind;
  final String baseUnit;
  final int salePriceCop4;
  final int? currentUnitCostCop4;
  final String? costUpdatedAt;
  final String? costSource;
  final int minStockMilli;
  final int currentStockMilli;
  final bool isStockTheoretical;
  final bool isActive;
  final String createdAt;
  final String updatedAt;
  const Product({
    required this.id,
    this.categoryId,
    required this.name,
    this.variantLabel,
    required this.itemKind,
    required this.baseUnit,
    required this.salePriceCop4,
    this.currentUnitCostCop4,
    this.costUpdatedAt,
    this.costSource,
    required this.minStockMilli,
    required this.currentStockMilli,
    required this.isStockTheoretical,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<String>(categoryId);
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || variantLabel != null) {
      map['variant_label'] = Variable<String>(variantLabel);
    }
    map['item_kind'] = Variable<String>(itemKind);
    map['base_unit'] = Variable<String>(baseUnit);
    map['sale_price_cop4'] = Variable<int>(salePriceCop4);
    if (!nullToAbsent || currentUnitCostCop4 != null) {
      map['current_unit_cost_cop4'] = Variable<int>(currentUnitCostCop4);
    }
    if (!nullToAbsent || costUpdatedAt != null) {
      map['cost_updated_at'] = Variable<String>(costUpdatedAt);
    }
    if (!nullToAbsent || costSource != null) {
      map['cost_source'] = Variable<String>(costSource);
    }
    map['min_stock_milli'] = Variable<int>(minStockMilli);
    map['current_stock_milli'] = Variable<int>(currentStockMilli);
    map['is_stock_theoretical'] = Variable<bool>(isStockTheoretical);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  ProductsCompanion toCompanion(bool nullToAbsent) {
    return ProductsCompanion(
      id: Value(id),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      name: Value(name),
      variantLabel: variantLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(variantLabel),
      itemKind: Value(itemKind),
      baseUnit: Value(baseUnit),
      salePriceCop4: Value(salePriceCop4),
      currentUnitCostCop4: currentUnitCostCop4 == null && nullToAbsent
          ? const Value.absent()
          : Value(currentUnitCostCop4),
      costUpdatedAt: costUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(costUpdatedAt),
      costSource: costSource == null && nullToAbsent
          ? const Value.absent()
          : Value(costSource),
      minStockMilli: Value(minStockMilli),
      currentStockMilli: Value(currentStockMilli),
      isStockTheoretical: Value(isStockTheoretical),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Product.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Product(
      id: serializer.fromJson<String>(json['id']),
      categoryId: serializer.fromJson<String?>(json['categoryId']),
      name: serializer.fromJson<String>(json['name']),
      variantLabel: serializer.fromJson<String?>(json['variantLabel']),
      itemKind: serializer.fromJson<String>(json['itemKind']),
      baseUnit: serializer.fromJson<String>(json['baseUnit']),
      salePriceCop4: serializer.fromJson<int>(json['salePriceCop4']),
      currentUnitCostCop4: serializer.fromJson<int?>(
        json['currentUnitCostCop4'],
      ),
      costUpdatedAt: serializer.fromJson<String?>(json['costUpdatedAt']),
      costSource: serializer.fromJson<String?>(json['costSource']),
      minStockMilli: serializer.fromJson<int>(json['minStockMilli']),
      currentStockMilli: serializer.fromJson<int>(json['currentStockMilli']),
      isStockTheoretical: serializer.fromJson<bool>(json['isStockTheoretical']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'categoryId': serializer.toJson<String?>(categoryId),
      'name': serializer.toJson<String>(name),
      'variantLabel': serializer.toJson<String?>(variantLabel),
      'itemKind': serializer.toJson<String>(itemKind),
      'baseUnit': serializer.toJson<String>(baseUnit),
      'salePriceCop4': serializer.toJson<int>(salePriceCop4),
      'currentUnitCostCop4': serializer.toJson<int?>(currentUnitCostCop4),
      'costUpdatedAt': serializer.toJson<String?>(costUpdatedAt),
      'costSource': serializer.toJson<String?>(costSource),
      'minStockMilli': serializer.toJson<int>(minStockMilli),
      'currentStockMilli': serializer.toJson<int>(currentStockMilli),
      'isStockTheoretical': serializer.toJson<bool>(isStockTheoretical),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  Product copyWith({
    String? id,
    Value<String?> categoryId = const Value.absent(),
    String? name,
    Value<String?> variantLabel = const Value.absent(),
    String? itemKind,
    String? baseUnit,
    int? salePriceCop4,
    Value<int?> currentUnitCostCop4 = const Value.absent(),
    Value<String?> costUpdatedAt = const Value.absent(),
    Value<String?> costSource = const Value.absent(),
    int? minStockMilli,
    int? currentStockMilli,
    bool? isStockTheoretical,
    bool? isActive,
    String? createdAt,
    String? updatedAt,
  }) => Product(
    id: id ?? this.id,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    name: name ?? this.name,
    variantLabel: variantLabel.present ? variantLabel.value : this.variantLabel,
    itemKind: itemKind ?? this.itemKind,
    baseUnit: baseUnit ?? this.baseUnit,
    salePriceCop4: salePriceCop4 ?? this.salePriceCop4,
    currentUnitCostCop4: currentUnitCostCop4.present
        ? currentUnitCostCop4.value
        : this.currentUnitCostCop4,
    costUpdatedAt: costUpdatedAt.present
        ? costUpdatedAt.value
        : this.costUpdatedAt,
    costSource: costSource.present ? costSource.value : this.costSource,
    minStockMilli: minStockMilli ?? this.minStockMilli,
    currentStockMilli: currentStockMilli ?? this.currentStockMilli,
    isStockTheoretical: isStockTheoretical ?? this.isStockTheoretical,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Product copyWithCompanion(ProductsCompanion data) {
    return Product(
      id: data.id.present ? data.id.value : this.id,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      name: data.name.present ? data.name.value : this.name,
      variantLabel: data.variantLabel.present
          ? data.variantLabel.value
          : this.variantLabel,
      itemKind: data.itemKind.present ? data.itemKind.value : this.itemKind,
      baseUnit: data.baseUnit.present ? data.baseUnit.value : this.baseUnit,
      salePriceCop4: data.salePriceCop4.present
          ? data.salePriceCop4.value
          : this.salePriceCop4,
      currentUnitCostCop4: data.currentUnitCostCop4.present
          ? data.currentUnitCostCop4.value
          : this.currentUnitCostCop4,
      costUpdatedAt: data.costUpdatedAt.present
          ? data.costUpdatedAt.value
          : this.costUpdatedAt,
      costSource: data.costSource.present
          ? data.costSource.value
          : this.costSource,
      minStockMilli: data.minStockMilli.present
          ? data.minStockMilli.value
          : this.minStockMilli,
      currentStockMilli: data.currentStockMilli.present
          ? data.currentStockMilli.value
          : this.currentStockMilli,
      isStockTheoretical: data.isStockTheoretical.present
          ? data.isStockTheoretical.value
          : this.isStockTheoretical,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Product(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('name: $name, ')
          ..write('variantLabel: $variantLabel, ')
          ..write('itemKind: $itemKind, ')
          ..write('baseUnit: $baseUnit, ')
          ..write('salePriceCop4: $salePriceCop4, ')
          ..write('currentUnitCostCop4: $currentUnitCostCop4, ')
          ..write('costUpdatedAt: $costUpdatedAt, ')
          ..write('costSource: $costSource, ')
          ..write('minStockMilli: $minStockMilli, ')
          ..write('currentStockMilli: $currentStockMilli, ')
          ..write('isStockTheoretical: $isStockTheoretical, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    categoryId,
    name,
    variantLabel,
    itemKind,
    baseUnit,
    salePriceCop4,
    currentUnitCostCop4,
    costUpdatedAt,
    costSource,
    minStockMilli,
    currentStockMilli,
    isStockTheoretical,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Product &&
          other.id == this.id &&
          other.categoryId == this.categoryId &&
          other.name == this.name &&
          other.variantLabel == this.variantLabel &&
          other.itemKind == this.itemKind &&
          other.baseUnit == this.baseUnit &&
          other.salePriceCop4 == this.salePriceCop4 &&
          other.currentUnitCostCop4 == this.currentUnitCostCop4 &&
          other.costUpdatedAt == this.costUpdatedAt &&
          other.costSource == this.costSource &&
          other.minStockMilli == this.minStockMilli &&
          other.currentStockMilli == this.currentStockMilli &&
          other.isStockTheoretical == this.isStockTheoretical &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProductsCompanion extends UpdateCompanion<Product> {
  final Value<String> id;
  final Value<String?> categoryId;
  final Value<String> name;
  final Value<String?> variantLabel;
  final Value<String> itemKind;
  final Value<String> baseUnit;
  final Value<int> salePriceCop4;
  final Value<int?> currentUnitCostCop4;
  final Value<String?> costUpdatedAt;
  final Value<String?> costSource;
  final Value<int> minStockMilli;
  final Value<int> currentStockMilli;
  final Value<bool> isStockTheoretical;
  final Value<bool> isActive;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const ProductsCompanion({
    this.id = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.name = const Value.absent(),
    this.variantLabel = const Value.absent(),
    this.itemKind = const Value.absent(),
    this.baseUnit = const Value.absent(),
    this.salePriceCop4 = const Value.absent(),
    this.currentUnitCostCop4 = const Value.absent(),
    this.costUpdatedAt = const Value.absent(),
    this.costSource = const Value.absent(),
    this.minStockMilli = const Value.absent(),
    this.currentStockMilli = const Value.absent(),
    this.isStockTheoretical = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductsCompanion.insert({
    required String id,
    this.categoryId = const Value.absent(),
    required String name,
    this.variantLabel = const Value.absent(),
    this.itemKind = const Value.absent(),
    this.baseUnit = const Value.absent(),
    required int salePriceCop4,
    this.currentUnitCostCop4 = const Value.absent(),
    this.costUpdatedAt = const Value.absent(),
    this.costSource = const Value.absent(),
    this.minStockMilli = const Value.absent(),
    this.currentStockMilli = const Value.absent(),
    this.isStockTheoretical = const Value.absent(),
    this.isActive = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       salePriceCop4 = Value(salePriceCop4),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Product> custom({
    Expression<String>? id,
    Expression<String>? categoryId,
    Expression<String>? name,
    Expression<String>? variantLabel,
    Expression<String>? itemKind,
    Expression<String>? baseUnit,
    Expression<int>? salePriceCop4,
    Expression<int>? currentUnitCostCop4,
    Expression<String>? costUpdatedAt,
    Expression<String>? costSource,
    Expression<int>? minStockMilli,
    Expression<int>? currentStockMilli,
    Expression<bool>? isStockTheoretical,
    Expression<bool>? isActive,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoryId != null) 'category_id': categoryId,
      if (name != null) 'name': name,
      if (variantLabel != null) 'variant_label': variantLabel,
      if (itemKind != null) 'item_kind': itemKind,
      if (baseUnit != null) 'base_unit': baseUnit,
      if (salePriceCop4 != null) 'sale_price_cop4': salePriceCop4,
      if (currentUnitCostCop4 != null)
        'current_unit_cost_cop4': currentUnitCostCop4,
      if (costUpdatedAt != null) 'cost_updated_at': costUpdatedAt,
      if (costSource != null) 'cost_source': costSource,
      if (minStockMilli != null) 'min_stock_milli': minStockMilli,
      if (currentStockMilli != null) 'current_stock_milli': currentStockMilli,
      if (isStockTheoretical != null)
        'is_stock_theoretical': isStockTheoretical,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductsCompanion copyWith({
    Value<String>? id,
    Value<String?>? categoryId,
    Value<String>? name,
    Value<String?>? variantLabel,
    Value<String>? itemKind,
    Value<String>? baseUnit,
    Value<int>? salePriceCop4,
    Value<int?>? currentUnitCostCop4,
    Value<String?>? costUpdatedAt,
    Value<String?>? costSource,
    Value<int>? minStockMilli,
    Value<int>? currentStockMilli,
    Value<bool>? isStockTheoretical,
    Value<bool>? isActive,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return ProductsCompanion(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      variantLabel: variantLabel ?? this.variantLabel,
      itemKind: itemKind ?? this.itemKind,
      baseUnit: baseUnit ?? this.baseUnit,
      salePriceCop4: salePriceCop4 ?? this.salePriceCop4,
      currentUnitCostCop4: currentUnitCostCop4 ?? this.currentUnitCostCop4,
      costUpdatedAt: costUpdatedAt ?? this.costUpdatedAt,
      costSource: costSource ?? this.costSource,
      minStockMilli: minStockMilli ?? this.minStockMilli,
      currentStockMilli: currentStockMilli ?? this.currentStockMilli,
      isStockTheoretical: isStockTheoretical ?? this.isStockTheoretical,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (variantLabel.present) {
      map['variant_label'] = Variable<String>(variantLabel.value);
    }
    if (itemKind.present) {
      map['item_kind'] = Variable<String>(itemKind.value);
    }
    if (baseUnit.present) {
      map['base_unit'] = Variable<String>(baseUnit.value);
    }
    if (salePriceCop4.present) {
      map['sale_price_cop4'] = Variable<int>(salePriceCop4.value);
    }
    if (currentUnitCostCop4.present) {
      map['current_unit_cost_cop4'] = Variable<int>(currentUnitCostCop4.value);
    }
    if (costUpdatedAt.present) {
      map['cost_updated_at'] = Variable<String>(costUpdatedAt.value);
    }
    if (costSource.present) {
      map['cost_source'] = Variable<String>(costSource.value);
    }
    if (minStockMilli.present) {
      map['min_stock_milli'] = Variable<int>(minStockMilli.value);
    }
    if (currentStockMilli.present) {
      map['current_stock_milli'] = Variable<int>(currentStockMilli.value);
    }
    if (isStockTheoretical.present) {
      map['is_stock_theoretical'] = Variable<bool>(isStockTheoretical.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductsCompanion(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('name: $name, ')
          ..write('variantLabel: $variantLabel, ')
          ..write('itemKind: $itemKind, ')
          ..write('baseUnit: $baseUnit, ')
          ..write('salePriceCop4: $salePriceCop4, ')
          ..write('currentUnitCostCop4: $currentUnitCostCop4, ')
          ..write('costUpdatedAt: $costUpdatedAt, ')
          ..write('costSource: $costSource, ')
          ..write('minStockMilli: $minStockMilli, ')
          ..write('currentStockMilli: $currentStockMilli, ')
          ..write('isStockTheoretical: $isStockTheoretical, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProductPresentationsTable extends ProductPresentations
    with TableInfo<$ProductPresentationsTable, ProductPresentation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductPresentationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id)',
    ),
  );
  static const VerificationMeta _presentationNameMeta = const VerificationMeta(
    'presentationName',
  );
  @override
  late final GeneratedColumn<String> presentationName = GeneratedColumn<String>(
    'presentation_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitsPerPresentationMilliMeta =
      const VerificationMeta('unitsPerPresentationMilli');
  @override
  late final GeneratedColumn<int> unitsPerPresentationMilli =
      GeneratedColumn<int>(
        'units_per_presentation_milli',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _isVerifiedMeta = const VerificationMeta(
    'isVerified',
  );
  @override
  late final GeneratedColumn<bool> isVerified = GeneratedColumn<bool>(
    'is_verified',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_verified" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    productId,
    presentationName,
    unitsPerPresentationMilli,
    isVerified,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'product_presentations';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductPresentation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('presentation_name')) {
      context.handle(
        _presentationNameMeta,
        presentationName.isAcceptableOrUnknown(
          data['presentation_name']!,
          _presentationNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_presentationNameMeta);
    }
    if (data.containsKey('units_per_presentation_milli')) {
      context.handle(
        _unitsPerPresentationMilliMeta,
        unitsPerPresentationMilli.isAcceptableOrUnknown(
          data['units_per_presentation_milli']!,
          _unitsPerPresentationMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitsPerPresentationMilliMeta);
    }
    if (data.containsKey('is_verified')) {
      context.handle(
        _isVerifiedMeta,
        isVerified.isAcceptableOrUnknown(data['is_verified']!, _isVerifiedMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {productId, presentationName},
  ];
  @override
  ProductPresentation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductPresentation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      )!,
      presentationName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}presentation_name'],
      )!,
      unitsPerPresentationMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}units_per_presentation_milli'],
      )!,
      isVerified: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_verified'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProductPresentationsTable createAlias(String alias) {
    return $ProductPresentationsTable(attachedDatabase, alias);
  }
}

class ProductPresentation extends DataClass
    implements Insertable<ProductPresentation> {
  final String id;
  final String productId;
  final String presentationName;
  final int unitsPerPresentationMilli;
  final bool isVerified;
  final bool isActive;
  final String createdAt;
  final String updatedAt;
  const ProductPresentation({
    required this.id,
    required this.productId,
    required this.presentationName,
    required this.unitsPerPresentationMilli,
    required this.isVerified,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['product_id'] = Variable<String>(productId);
    map['presentation_name'] = Variable<String>(presentationName);
    map['units_per_presentation_milli'] = Variable<int>(
      unitsPerPresentationMilli,
    );
    map['is_verified'] = Variable<bool>(isVerified);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  ProductPresentationsCompanion toCompanion(bool nullToAbsent) {
    return ProductPresentationsCompanion(
      id: Value(id),
      productId: Value(productId),
      presentationName: Value(presentationName),
      unitsPerPresentationMilli: Value(unitsPerPresentationMilli),
      isVerified: Value(isVerified),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ProductPresentation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductPresentation(
      id: serializer.fromJson<String>(json['id']),
      productId: serializer.fromJson<String>(json['productId']),
      presentationName: serializer.fromJson<String>(json['presentationName']),
      unitsPerPresentationMilli: serializer.fromJson<int>(
        json['unitsPerPresentationMilli'],
      ),
      isVerified: serializer.fromJson<bool>(json['isVerified']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'productId': serializer.toJson<String>(productId),
      'presentationName': serializer.toJson<String>(presentationName),
      'unitsPerPresentationMilli': serializer.toJson<int>(
        unitsPerPresentationMilli,
      ),
      'isVerified': serializer.toJson<bool>(isVerified),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  ProductPresentation copyWith({
    String? id,
    String? productId,
    String? presentationName,
    int? unitsPerPresentationMilli,
    bool? isVerified,
    bool? isActive,
    String? createdAt,
    String? updatedAt,
  }) => ProductPresentation(
    id: id ?? this.id,
    productId: productId ?? this.productId,
    presentationName: presentationName ?? this.presentationName,
    unitsPerPresentationMilli:
        unitsPerPresentationMilli ?? this.unitsPerPresentationMilli,
    isVerified: isVerified ?? this.isVerified,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ProductPresentation copyWithCompanion(ProductPresentationsCompanion data) {
    return ProductPresentation(
      id: data.id.present ? data.id.value : this.id,
      productId: data.productId.present ? data.productId.value : this.productId,
      presentationName: data.presentationName.present
          ? data.presentationName.value
          : this.presentationName,
      unitsPerPresentationMilli: data.unitsPerPresentationMilli.present
          ? data.unitsPerPresentationMilli.value
          : this.unitsPerPresentationMilli,
      isVerified: data.isVerified.present
          ? data.isVerified.value
          : this.isVerified,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductPresentation(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('presentationName: $presentationName, ')
          ..write('unitsPerPresentationMilli: $unitsPerPresentationMilli, ')
          ..write('isVerified: $isVerified, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    productId,
    presentationName,
    unitsPerPresentationMilli,
    isVerified,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductPresentation &&
          other.id == this.id &&
          other.productId == this.productId &&
          other.presentationName == this.presentationName &&
          other.unitsPerPresentationMilli == this.unitsPerPresentationMilli &&
          other.isVerified == this.isVerified &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProductPresentationsCompanion
    extends UpdateCompanion<ProductPresentation> {
  final Value<String> id;
  final Value<String> productId;
  final Value<String> presentationName;
  final Value<int> unitsPerPresentationMilli;
  final Value<bool> isVerified;
  final Value<bool> isActive;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const ProductPresentationsCompanion({
    this.id = const Value.absent(),
    this.productId = const Value.absent(),
    this.presentationName = const Value.absent(),
    this.unitsPerPresentationMilli = const Value.absent(),
    this.isVerified = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductPresentationsCompanion.insert({
    required String id,
    required String productId,
    required String presentationName,
    required int unitsPerPresentationMilli,
    this.isVerified = const Value.absent(),
    this.isActive = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       productId = Value(productId),
       presentationName = Value(presentationName),
       unitsPerPresentationMilli = Value(unitsPerPresentationMilli),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ProductPresentation> custom({
    Expression<String>? id,
    Expression<String>? productId,
    Expression<String>? presentationName,
    Expression<int>? unitsPerPresentationMilli,
    Expression<bool>? isVerified,
    Expression<bool>? isActive,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (productId != null) 'product_id': productId,
      if (presentationName != null) 'presentation_name': presentationName,
      if (unitsPerPresentationMilli != null)
        'units_per_presentation_milli': unitsPerPresentationMilli,
      if (isVerified != null) 'is_verified': isVerified,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductPresentationsCompanion copyWith({
    Value<String>? id,
    Value<String>? productId,
    Value<String>? presentationName,
    Value<int>? unitsPerPresentationMilli,
    Value<bool>? isVerified,
    Value<bool>? isActive,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return ProductPresentationsCompanion(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      presentationName: presentationName ?? this.presentationName,
      unitsPerPresentationMilli:
          unitsPerPresentationMilli ?? this.unitsPerPresentationMilli,
      isVerified: isVerified ?? this.isVerified,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (presentationName.present) {
      map['presentation_name'] = Variable<String>(presentationName.value);
    }
    if (unitsPerPresentationMilli.present) {
      map['units_per_presentation_milli'] = Variable<int>(
        unitsPerPresentationMilli.value,
      );
    }
    if (isVerified.present) {
      map['is_verified'] = Variable<bool>(isVerified.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductPresentationsCompanion(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('presentationName: $presentationName, ')
          ..write('unitsPerPresentationMilli: $unitsPerPresentationMilli, ')
          ..write('isVerified: $isVerified, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $BusinessProfilesTable businessProfiles = $BusinessProfilesTable(
    this,
  );
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $ProductsTable products = $ProductsTable(this);
  late final $ProductPresentationsTable productPresentations =
      $ProductPresentationsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    businessProfiles,
    categories,
    products,
    productPresentations,
  ];
}

typedef $$BusinessProfilesTableCreateCompanionBuilder =
    BusinessProfilesCompanion Function({
      required String id,
      required String name,
      Value<String> currencyCode,
      Value<String> costingMethod,
      Value<String> themeMode,
      Value<String?> backupFolderPath,
      Value<String?> secondaryBackupPath,
      required String createdAt,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$BusinessProfilesTableUpdateCompanionBuilder =
    BusinessProfilesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> currencyCode,
      Value<String> costingMethod,
      Value<String> themeMode,
      Value<String?> backupFolderPath,
      Value<String?> secondaryBackupPath,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<int> rowid,
    });

class $$BusinessProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $BusinessProfilesTable> {
  $$BusinessProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get costingMethod => $composableBuilder(
    column: $table.costingMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backupFolderPath => $composableBuilder(
    column: $table.backupFolderPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get secondaryBackupPath => $composableBuilder(
    column: $table.secondaryBackupPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BusinessProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $BusinessProfilesTable> {
  $$BusinessProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get costingMethod => $composableBuilder(
    column: $table.costingMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backupFolderPath => $composableBuilder(
    column: $table.backupFolderPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get secondaryBackupPath => $composableBuilder(
    column: $table.secondaryBackupPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BusinessProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BusinessProfilesTable> {
  $$BusinessProfilesTableAnnotationComposer({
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

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get costingMethod => $composableBuilder(
    column: $table.costingMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<String> get backupFolderPath => $composableBuilder(
    column: $table.backupFolderPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get secondaryBackupPath => $composableBuilder(
    column: $table.secondaryBackupPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$BusinessProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BusinessProfilesTable,
          BusinessProfile,
          $$BusinessProfilesTableFilterComposer,
          $$BusinessProfilesTableOrderingComposer,
          $$BusinessProfilesTableAnnotationComposer,
          $$BusinessProfilesTableCreateCompanionBuilder,
          $$BusinessProfilesTableUpdateCompanionBuilder,
          (
            BusinessProfile,
            BaseReferences<
              _$AppDatabase,
              $BusinessProfilesTable,
              BusinessProfile
            >,
          ),
          BusinessProfile,
          PrefetchHooks Function()
        > {
  $$BusinessProfilesTableTableManager(
    _$AppDatabase db,
    $BusinessProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BusinessProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BusinessProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BusinessProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> costingMethod = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String?> backupFolderPath = const Value.absent(),
                Value<String?> secondaryBackupPath = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BusinessProfilesCompanion(
                id: id,
                name: name,
                currencyCode: currencyCode,
                costingMethod: costingMethod,
                themeMode: themeMode,
                backupFolderPath: backupFolderPath,
                secondaryBackupPath: secondaryBackupPath,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> currencyCode = const Value.absent(),
                Value<String> costingMethod = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String?> backupFolderPath = const Value.absent(),
                Value<String?> secondaryBackupPath = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => BusinessProfilesCompanion.insert(
                id: id,
                name: name,
                currencyCode: currencyCode,
                costingMethod: costingMethod,
                themeMode: themeMode,
                backupFolderPath: backupFolderPath,
                secondaryBackupPath: secondaryBackupPath,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BusinessProfilesTable, BusinessProfile>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $BusinessProfilesTable,
                    BusinessProfile
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BusinessProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BusinessProfilesTable,
      BusinessProfile,
      $$BusinessProfilesTableFilterComposer,
      $$BusinessProfilesTableOrderingComposer,
      $$BusinessProfilesTableAnnotationComposer,
      $$BusinessProfilesTableCreateCompanionBuilder,
      $$BusinessProfilesTableUpdateCompanionBuilder,
      (
        BusinessProfile,
        BaseReferences<_$AppDatabase, $BusinessProfilesTable, BusinessProfile>,
      ),
      BusinessProfile,
      PrefetchHooks Function()
    >;
typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  required String id,
  required String name,
  Value<bool> isActive,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<bool> isActive,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$CategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriesTable, Category> {
  $$CategoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ProductsTable, List<Product>> _productsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.products,
    aliasName: 'categories__id__products__category_id',
  );

  $$ProductsTableProcessedTableManager get productsRefs {
    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_productsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> productsRefs(
    Expression<bool> Function($$ProductsTableFilterComposer f) f,
  ) {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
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

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> productsRefs<T extends Object>(
    Expression<T> Function($$ProductsTableAnnotationComposer a) f,
  ) {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          Category,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (Category, $$CategoriesTableReferences),
          Category,
          PrefetchHooks Function({bool productsRefs})
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion(
                id: id,
                name: name,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<bool> isActive = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion.insert(
                id: id,
                name: name,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CategoriesTable, Category>(table),
                  $$CategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (productsRefs) db.products],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (productsRefs)
                    await $_getPrefetchedDataByColumns<
                      Category,
                      $CategoriesTable,
                      Product,
                      $ProductsTable
                    >(
                      currentTable: table,
                      referencedTable: $$CategoriesTableReferences
                          ._productsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CategoriesTableReferences(
                            db,
                            table,
                            p0,
                          ).productsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'category_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      Category,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (Category, $$CategoriesTableReferences),
      Category,
      PrefetchHooks Function({bool productsRefs})
    >;
typedef $$ProductsTableCreateCompanionBuilder = ProductsCompanion Function({
  required String id,
  Value<String?> categoryId,
  required String name,
  Value<String?> variantLabel,
  Value<String> itemKind,
  Value<String> baseUnit,
  required int salePriceCop4,
  Value<int?> currentUnitCostCop4,
  Value<String?> costUpdatedAt,
  Value<String?> costSource,
  Value<int> minStockMilli,
  Value<int> currentStockMilli,
  Value<bool> isStockTheoretical,
  Value<bool> isActive,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$ProductsTableUpdateCompanionBuilder = ProductsCompanion Function({
  Value<String> id,
  Value<String?> categoryId,
  Value<String> name,
  Value<String?> variantLabel,
  Value<String> itemKind,
  Value<String> baseUnit,
  Value<int> salePriceCop4,
  Value<int?> currentUnitCostCop4,
  Value<String?> costUpdatedAt,
  Value<String?> costSource,
  Value<int> minStockMilli,
  Value<int> currentStockMilli,
  Value<bool> isStockTheoretical,
  Value<bool> isActive,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$ProductsTableReferences
    extends BaseReferences<_$AppDatabase, $ProductsTable, Product> {
  $$ProductsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias('products__category_id__categories__id');

  $$CategoriesTableProcessedTableManager? get categoryId {
    final $_column = $_itemColumn<String>('category_id');
    if ($_column == null) return null;
    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ProductPresentationsTable,
    List<ProductPresentation>
  >
  _productPresentationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.productPresentations,
        aliasName: 'products__id__product_presentations__product_id',
      );

  $$ProductPresentationsTableProcessedTableManager
  get productPresentationsRefs {
    final manager = $$ProductPresentationsTableTableManager(
      $_db,
      $_db.productPresentations,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _productPresentationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProductsTableFilterComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get variantLabel => $composableBuilder(
    column: $table.variantLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemKind => $composableBuilder(
    column: $table.itemKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get baseUnit => $composableBuilder(
    column: $table.baseUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get salePriceCop4 => $composableBuilder(
    column: $table.salePriceCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentUnitCostCop4 => $composableBuilder(
    column: $table.currentUnitCostCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get costUpdatedAt => $composableBuilder(
    column: $table.costUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get costSource => $composableBuilder(
    column: $table.costSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minStockMilli => $composableBuilder(
    column: $table.minStockMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentStockMilli => $composableBuilder(
    column: $table.currentStockMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isStockTheoretical => $composableBuilder(
    column: $table.isStockTheoretical,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> productPresentationsRefs(
    Expression<bool> Function($$ProductPresentationsTableFilterComposer f) f,
  ) {
    final $$ProductPresentationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productPresentations,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductPresentationsTableFilterComposer(
            $db: $db,
            $table: $db.productPresentations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get variantLabel => $composableBuilder(
    column: $table.variantLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemKind => $composableBuilder(
    column: $table.itemKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get baseUnit => $composableBuilder(
    column: $table.baseUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get salePriceCop4 => $composableBuilder(
    column: $table.salePriceCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentUnitCostCop4 => $composableBuilder(
    column: $table.currentUnitCostCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get costUpdatedAt => $composableBuilder(
    column: $table.costUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get costSource => $composableBuilder(
    column: $table.costSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minStockMilli => $composableBuilder(
    column: $table.minStockMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentStockMilli => $composableBuilder(
    column: $table.currentStockMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isStockTheoretical => $composableBuilder(
    column: $table.isStockTheoretical,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableAnnotationComposer({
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

  GeneratedColumn<String> get variantLabel => $composableBuilder(
    column: $table.variantLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemKind =>
      $composableBuilder(column: $table.itemKind, builder: (column) => column);

  GeneratedColumn<String> get baseUnit =>
      $composableBuilder(column: $table.baseUnit, builder: (column) => column);

  GeneratedColumn<int> get salePriceCop4 => $composableBuilder(
    column: $table.salePriceCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentUnitCostCop4 => $composableBuilder(
    column: $table.currentUnitCostCop4,
    builder: (column) => column,
  );

  GeneratedColumn<String> get costUpdatedAt => $composableBuilder(
    column: $table.costUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get costSource => $composableBuilder(
    column: $table.costSource,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minStockMilli => $composableBuilder(
    column: $table.minStockMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentStockMilli => $composableBuilder(
    column: $table.currentStockMilli,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isStockTheoretical => $composableBuilder(
    column: $table.isStockTheoretical,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> productPresentationsRefs<T extends Object>(
    Expression<T> Function($$ProductPresentationsTableAnnotationComposer a) f,
  ) {
    final $$ProductPresentationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.productPresentations,
          getReferencedColumn: (t) => t.productId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProductPresentationsTableAnnotationComposer(
                $db: $db,
                $table: $db.productPresentations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ProductsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductsTable,
          Product,
          $$ProductsTableFilterComposer,
          $$ProductsTableOrderingComposer,
          $$ProductsTableAnnotationComposer,
          $$ProductsTableCreateCompanionBuilder,
          $$ProductsTableUpdateCompanionBuilder,
          (Product, $$ProductsTableReferences),
          Product,
          PrefetchHooks Function({
            bool categoryId,
            bool productPresentationsRefs,
          })
        > {
  $$ProductsTableTableManager(_$AppDatabase db, $ProductsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> categoryId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> variantLabel = const Value.absent(),
                Value<String> itemKind = const Value.absent(),
                Value<String> baseUnit = const Value.absent(),
                Value<int> salePriceCop4 = const Value.absent(),
                Value<int?> currentUnitCostCop4 = const Value.absent(),
                Value<String?> costUpdatedAt = const Value.absent(),
                Value<String?> costSource = const Value.absent(),
                Value<int> minStockMilli = const Value.absent(),
                Value<int> currentStockMilli = const Value.absent(),
                Value<bool> isStockTheoretical = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductsCompanion(
                id: id,
                categoryId: categoryId,
                name: name,
                variantLabel: variantLabel,
                itemKind: itemKind,
                baseUnit: baseUnit,
                salePriceCop4: salePriceCop4,
                currentUnitCostCop4: currentUnitCostCop4,
                costUpdatedAt: costUpdatedAt,
                costSource: costSource,
                minStockMilli: minStockMilli,
                currentStockMilli: currentStockMilli,
                isStockTheoretical: isStockTheoretical,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> categoryId = const Value.absent(),
                required String name,
                Value<String?> variantLabel = const Value.absent(),
                Value<String> itemKind = const Value.absent(),
                Value<String> baseUnit = const Value.absent(),
                required int salePriceCop4,
                Value<int?> currentUnitCostCop4 = const Value.absent(),
                Value<String?> costUpdatedAt = const Value.absent(),
                Value<String?> costSource = const Value.absent(),
                Value<int> minStockMilli = const Value.absent(),
                Value<int> currentStockMilli = const Value.absent(),
                Value<bool> isStockTheoretical = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ProductsCompanion.insert(
                id: id,
                categoryId: categoryId,
                name: name,
                variantLabel: variantLabel,
                itemKind: itemKind,
                baseUnit: baseUnit,
                salePriceCop4: salePriceCop4,
                currentUnitCostCop4: currentUnitCostCop4,
                costUpdatedAt: costUpdatedAt,
                costSource: costSource,
                minStockMilli: minStockMilli,
                currentStockMilli: currentStockMilli,
                isStockTheoretical: isStockTheoretical,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductsTable, Product>(table),
                  $$ProductsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({categoryId = false, productPresentationsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (productPresentationsRefs) db.productPresentations,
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
                        if (categoryId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.categoryId,
                            referencedTable: $$ProductsTableReferences
                                ._categoryIdTable(db),
                            referencedColumn: $$ProductsTableReferences
                                ._categoryIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (productPresentationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          ProductPresentation,
                          $ProductPresentationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._productPresentationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).productPresentationsRefs,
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

typedef $$ProductsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductsTable,
      Product,
      $$ProductsTableFilterComposer,
      $$ProductsTableOrderingComposer,
      $$ProductsTableAnnotationComposer,
      $$ProductsTableCreateCompanionBuilder,
      $$ProductsTableUpdateCompanionBuilder,
      (Product, $$ProductsTableReferences),
      Product,
      PrefetchHooks Function({bool categoryId, bool productPresentationsRefs})
    >;
typedef $$ProductPresentationsTableCreateCompanionBuilder =
    ProductPresentationsCompanion Function({
      required String id,
      required String productId,
      required String presentationName,
      required int unitsPerPresentationMilli,
      Value<bool> isVerified,
      Value<bool> isActive,
      required String createdAt,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$ProductPresentationsTableUpdateCompanionBuilder =
    ProductPresentationsCompanion Function({
      Value<String> id,
      Value<String> productId,
      Value<String> presentationName,
      Value<int> unitsPerPresentationMilli,
      Value<bool> isVerified,
      Value<bool> isActive,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<int> rowid,
    });

final class $$ProductPresentationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProductPresentationsTable,
          ProductPresentation
        > {
  $$ProductPresentationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProductsTable _productIdTable(_$AppDatabase db) => db.products
      .createAlias('product_presentations__product_id__products__id');

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<String>('product_id')!;

    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProductPresentationsTableFilterComposer
    extends Composer<_$AppDatabase, $ProductPresentationsTable> {
  $$ProductPresentationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get presentationName => $composableBuilder(
    column: $table.presentationName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitsPerPresentationMilli => $composableBuilder(
    column: $table.unitsPerPresentationMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProductsTableFilterComposer get productId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductPresentationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductPresentationsTable> {
  $$ProductPresentationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get presentationName => $composableBuilder(
    column: $table.presentationName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitsPerPresentationMilli => $composableBuilder(
    column: $table.unitsPerPresentationMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProductsTableOrderingComposer get productId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableOrderingComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductPresentationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductPresentationsTable> {
  $$ProductPresentationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get presentationName => $composableBuilder(
    column: $table.presentationName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unitsPerPresentationMilli => $composableBuilder(
    column: $table.unitsPerPresentationMilli,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProductsTableAnnotationComposer get productId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductPresentationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductPresentationsTable,
          ProductPresentation,
          $$ProductPresentationsTableFilterComposer,
          $$ProductPresentationsTableOrderingComposer,
          $$ProductPresentationsTableAnnotationComposer,
          $$ProductPresentationsTableCreateCompanionBuilder,
          $$ProductPresentationsTableUpdateCompanionBuilder,
          (ProductPresentation, $$ProductPresentationsTableReferences),
          ProductPresentation,
          PrefetchHooks Function({bool productId})
        > {
  $$ProductPresentationsTableTableManager(
    _$AppDatabase db,
    $ProductPresentationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductPresentationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductPresentationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ProductPresentationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> productId = const Value.absent(),
                Value<String> presentationName = const Value.absent(),
                Value<int> unitsPerPresentationMilli = const Value.absent(),
                Value<bool> isVerified = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductPresentationsCompanion(
                id: id,
                productId: productId,
                presentationName: presentationName,
                unitsPerPresentationMilli: unitsPerPresentationMilli,
                isVerified: isVerified,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String productId,
                required String presentationName,
                required int unitsPerPresentationMilli,
                Value<bool> isVerified = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ProductPresentationsCompanion.insert(
                id: id,
                productId: productId,
                presentationName: presentationName,
                unitsPerPresentationMilli: unitsPerPresentationMilli,
                isVerified: isVerified,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductPresentationsTable, ProductPresentation>(
                    table,
                  ),
                  $$ProductPresentationsTableReferences(db, table, e),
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
                        referencedTable: $$ProductPresentationsTableReferences
                            ._productIdTable(db),
                        referencedColumn: $$ProductPresentationsTableReferences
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

typedef $$ProductPresentationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductPresentationsTable,
      ProductPresentation,
      $$ProductPresentationsTableFilterComposer,
      $$ProductPresentationsTableOrderingComposer,
      $$ProductPresentationsTableAnnotationComposer,
      $$ProductPresentationsTableCreateCompanionBuilder,
      $$ProductPresentationsTableUpdateCompanionBuilder,
      (ProductPresentation, $$ProductPresentationsTableReferences),
      ProductPresentation,
      PrefetchHooks Function({bool productId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$BusinessProfilesTableTableManager get businessProfiles =>
      $$BusinessProfilesTableTableManager(_db, _db.businessProfiles);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db, _db.products);
  $$ProductPresentationsTableTableManager get productPresentations =>
      $$ProductPresentationsTableTableManager(_db, _db.productPresentations);
}
