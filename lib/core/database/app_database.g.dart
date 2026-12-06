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

class $ProductCostHistoriesTable extends ProductCostHistories
    with TableInfo<$ProductCostHistoriesTable, ProductCostHistory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductCostHistoriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _unitCostCop4Meta = const VerificationMeta(
    'unitCostCop4',
  );
  @override
  late final GeneratedColumn<int> unitCostCop4 = GeneratedColumn<int>(
    'unit_cost_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _previousUnitCostCop4Meta =
      const VerificationMeta('previousUnitCostCop4');
  @override
  late final GeneratedColumn<int> previousUnitCostCop4 = GeneratedColumn<int>(
    'previous_unit_cost_cop4',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
    'source_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceRefIdMeta = const VerificationMeta(
    'sourceRefId',
  );
  @override
  late final GeneratedColumn<String> sourceRefId = GeneratedColumn<String>(
    'source_ref_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _effectiveDateMeta = const VerificationMeta(
    'effectiveDate',
  );
  @override
  late final GeneratedColumn<String> effectiveDate = GeneratedColumn<String>(
    'effective_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    productId,
    unitCostCop4,
    previousUnitCostCop4,
    sourceType,
    sourceRefId,
    effectiveDate,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'product_cost_histories';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductCostHistory> instance, {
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
    if (data.containsKey('unit_cost_cop4')) {
      context.handle(
        _unitCostCop4Meta,
        unitCostCop4.isAcceptableOrUnknown(
          data['unit_cost_cop4']!,
          _unitCostCop4Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitCostCop4Meta);
    }
    if (data.containsKey('previous_unit_cost_cop4')) {
      context.handle(
        _previousUnitCostCop4Meta,
        previousUnitCostCop4.isAcceptableOrUnknown(
          data['previous_unit_cost_cop4']!,
          _previousUnitCostCop4Meta,
        ),
      );
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceTypeMeta);
    }
    if (data.containsKey('source_ref_id')) {
      context.handle(
        _sourceRefIdMeta,
        sourceRefId.isAcceptableOrUnknown(
          data['source_ref_id']!,
          _sourceRefIdMeta,
        ),
      );
    }
    if (data.containsKey('effective_date')) {
      context.handle(
        _effectiveDateMeta,
        effectiveDate.isAcceptableOrUnknown(
          data['effective_date']!,
          _effectiveDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveDateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductCostHistory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductCostHistory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      )!,
      unitCostCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_cost_cop4'],
      )!,
      previousUnitCostCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}previous_unit_cost_cop4'],
      ),
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_type'],
      )!,
      sourceRefId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_ref_id'],
      ),
      effectiveDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}effective_date'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ProductCostHistoriesTable createAlias(String alias) {
    return $ProductCostHistoriesTable(attachedDatabase, alias);
  }
}

class ProductCostHistory extends DataClass
    implements Insertable<ProductCostHistory> {
  final String id;
  final String productId;
  final int unitCostCop4;
  final int? previousUnitCostCop4;
  final String sourceType;
  final String? sourceRefId;
  final String effectiveDate;
  final String createdAt;
  const ProductCostHistory({
    required this.id,
    required this.productId,
    required this.unitCostCop4,
    this.previousUnitCostCop4,
    required this.sourceType,
    this.sourceRefId,
    required this.effectiveDate,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['product_id'] = Variable<String>(productId);
    map['unit_cost_cop4'] = Variable<int>(unitCostCop4);
    if (!nullToAbsent || previousUnitCostCop4 != null) {
      map['previous_unit_cost_cop4'] = Variable<int>(previousUnitCostCop4);
    }
    map['source_type'] = Variable<String>(sourceType);
    if (!nullToAbsent || sourceRefId != null) {
      map['source_ref_id'] = Variable<String>(sourceRefId);
    }
    map['effective_date'] = Variable<String>(effectiveDate);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  ProductCostHistoriesCompanion toCompanion(bool nullToAbsent) {
    return ProductCostHistoriesCompanion(
      id: Value(id),
      productId: Value(productId),
      unitCostCop4: Value(unitCostCop4),
      previousUnitCostCop4: previousUnitCostCop4 == null && nullToAbsent
          ? const Value.absent()
          : Value(previousUnitCostCop4),
      sourceType: Value(sourceType),
      sourceRefId: sourceRefId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceRefId),
      effectiveDate: Value(effectiveDate),
      createdAt: Value(createdAt),
    );
  }

  factory ProductCostHistory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductCostHistory(
      id: serializer.fromJson<String>(json['id']),
      productId: serializer.fromJson<String>(json['productId']),
      unitCostCop4: serializer.fromJson<int>(json['unitCostCop4']),
      previousUnitCostCop4: serializer.fromJson<int?>(
        json['previousUnitCostCop4'],
      ),
      sourceType: serializer.fromJson<String>(json['sourceType']),
      sourceRefId: serializer.fromJson<String?>(json['sourceRefId']),
      effectiveDate: serializer.fromJson<String>(json['effectiveDate']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'productId': serializer.toJson<String>(productId),
      'unitCostCop4': serializer.toJson<int>(unitCostCop4),
      'previousUnitCostCop4': serializer.toJson<int?>(previousUnitCostCop4),
      'sourceType': serializer.toJson<String>(sourceType),
      'sourceRefId': serializer.toJson<String?>(sourceRefId),
      'effectiveDate': serializer.toJson<String>(effectiveDate),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  ProductCostHistory copyWith({
    String? id,
    String? productId,
    int? unitCostCop4,
    Value<int?> previousUnitCostCop4 = const Value.absent(),
    String? sourceType,
    Value<String?> sourceRefId = const Value.absent(),
    String? effectiveDate,
    String? createdAt,
  }) => ProductCostHistory(
    id: id ?? this.id,
    productId: productId ?? this.productId,
    unitCostCop4: unitCostCop4 ?? this.unitCostCop4,
    previousUnitCostCop4: previousUnitCostCop4.present
        ? previousUnitCostCop4.value
        : this.previousUnitCostCop4,
    sourceType: sourceType ?? this.sourceType,
    sourceRefId: sourceRefId.present ? sourceRefId.value : this.sourceRefId,
    effectiveDate: effectiveDate ?? this.effectiveDate,
    createdAt: createdAt ?? this.createdAt,
  );
  ProductCostHistory copyWithCompanion(ProductCostHistoriesCompanion data) {
    return ProductCostHistory(
      id: data.id.present ? data.id.value : this.id,
      productId: data.productId.present ? data.productId.value : this.productId,
      unitCostCop4: data.unitCostCop4.present
          ? data.unitCostCop4.value
          : this.unitCostCop4,
      previousUnitCostCop4: data.previousUnitCostCop4.present
          ? data.previousUnitCostCop4.value
          : this.previousUnitCostCop4,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      sourceRefId: data.sourceRefId.present
          ? data.sourceRefId.value
          : this.sourceRefId,
      effectiveDate: data.effectiveDate.present
          ? data.effectiveDate.value
          : this.effectiveDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductCostHistory(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('unitCostCop4: $unitCostCop4, ')
          ..write('previousUnitCostCop4: $previousUnitCostCop4, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceRefId: $sourceRefId, ')
          ..write('effectiveDate: $effectiveDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    productId,
    unitCostCop4,
    previousUnitCostCop4,
    sourceType,
    sourceRefId,
    effectiveDate,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductCostHistory &&
          other.id == this.id &&
          other.productId == this.productId &&
          other.unitCostCop4 == this.unitCostCop4 &&
          other.previousUnitCostCop4 == this.previousUnitCostCop4 &&
          other.sourceType == this.sourceType &&
          other.sourceRefId == this.sourceRefId &&
          other.effectiveDate == this.effectiveDate &&
          other.createdAt == this.createdAt);
}

class ProductCostHistoriesCompanion
    extends UpdateCompanion<ProductCostHistory> {
  final Value<String> id;
  final Value<String> productId;
  final Value<int> unitCostCop4;
  final Value<int?> previousUnitCostCop4;
  final Value<String> sourceType;
  final Value<String?> sourceRefId;
  final Value<String> effectiveDate;
  final Value<String> createdAt;
  final Value<int> rowid;
  const ProductCostHistoriesCompanion({
    this.id = const Value.absent(),
    this.productId = const Value.absent(),
    this.unitCostCop4 = const Value.absent(),
    this.previousUnitCostCop4 = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.sourceRefId = const Value.absent(),
    this.effectiveDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductCostHistoriesCompanion.insert({
    required String id,
    required String productId,
    required int unitCostCop4,
    this.previousUnitCostCop4 = const Value.absent(),
    required String sourceType,
    this.sourceRefId = const Value.absent(),
    required String effectiveDate,
    required String createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       productId = Value(productId),
       unitCostCop4 = Value(unitCostCop4),
       sourceType = Value(sourceType),
       effectiveDate = Value(effectiveDate),
       createdAt = Value(createdAt);
  static Insertable<ProductCostHistory> custom({
    Expression<String>? id,
    Expression<String>? productId,
    Expression<int>? unitCostCop4,
    Expression<int>? previousUnitCostCop4,
    Expression<String>? sourceType,
    Expression<String>? sourceRefId,
    Expression<String>? effectiveDate,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (productId != null) 'product_id': productId,
      if (unitCostCop4 != null) 'unit_cost_cop4': unitCostCop4,
      if (previousUnitCostCop4 != null)
        'previous_unit_cost_cop4': previousUnitCostCop4,
      if (sourceType != null) 'source_type': sourceType,
      if (sourceRefId != null) 'source_ref_id': sourceRefId,
      if (effectiveDate != null) 'effective_date': effectiveDate,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductCostHistoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? productId,
    Value<int>? unitCostCop4,
    Value<int?>? previousUnitCostCop4,
    Value<String>? sourceType,
    Value<String?>? sourceRefId,
    Value<String>? effectiveDate,
    Value<String>? createdAt,
    Value<int>? rowid,
  }) {
    return ProductCostHistoriesCompanion(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      unitCostCop4: unitCostCop4 ?? this.unitCostCop4,
      previousUnitCostCop4: previousUnitCostCop4 ?? this.previousUnitCostCop4,
      sourceType: sourceType ?? this.sourceType,
      sourceRefId: sourceRefId ?? this.sourceRefId,
      effectiveDate: effectiveDate ?? this.effectiveDate,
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
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (unitCostCop4.present) {
      map['unit_cost_cop4'] = Variable<int>(unitCostCop4.value);
    }
    if (previousUnitCostCop4.present) {
      map['previous_unit_cost_cop4'] = Variable<int>(
        previousUnitCostCop4.value,
      );
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (sourceRefId.present) {
      map['source_ref_id'] = Variable<String>(sourceRefId.value);
    }
    if (effectiveDate.present) {
      map['effective_date'] = Variable<String>(effectiveDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductCostHistoriesCompanion(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('unitCostCop4: $unitCostCop4, ')
          ..write('previousUnitCostCop4: $previousUnitCostCop4, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceRefId: $sourceRefId, ')
          ..write('effectiveDate: $effectiveDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InventoryImportsTable extends InventoryImports
    with TableInfo<$InventoryImportsTable, InventoryImport> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryImportsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationKeyMeta = const VerificationMeta(
    'operationKey',
  );
  @override
  late final GeneratedColumn<String> operationKey = GeneratedColumn<String>(
    'operation_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _importTypeMeta = const VerificationMeta(
    'importType',
  );
  @override
  late final GeneratedColumn<String> importType = GeneratedColumn<String>(
    'import_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceFilenameMeta = const VerificationMeta(
    'sourceFilename',
  );
  @override
  late final GeneratedColumn<String> sourceFilename = GeneratedColumn<String>(
    'source_filename',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _countDateMeta = const VerificationMeta(
    'countDate',
  );
  @override
  late final GeneratedColumn<String> countDate = GeneratedColumn<String>(
    'count_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalRowsMeta = const VerificationMeta(
    'totalRows',
  );
  @override
  late final GeneratedColumn<int> totalRows = GeneratedColumn<int>(
    'total_rows',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedRowsMeta = const VerificationMeta(
    'importedRows',
  );
  @override
  late final GeneratedColumn<int> importedRows = GeneratedColumn<int>(
    'imported_rows',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _skippedRowsMeta = const VerificationMeta(
    'skippedRows',
  );
  @override
  late final GeneratedColumn<int> skippedRows = GeneratedColumn<int>(
    'skipped_rows',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    operationKey,
    importType,
    sourceFilename,
    countDate,
    totalRows,
    importedRows,
    skippedRows,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventory_imports';
  @override
  VerificationContext validateIntegrity(
    Insertable<InventoryImport> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('operation_key')) {
      context.handle(
        _operationKeyMeta,
        operationKey.isAcceptableOrUnknown(
          data['operation_key']!,
          _operationKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_operationKeyMeta);
    }
    if (data.containsKey('import_type')) {
      context.handle(
        _importTypeMeta,
        importType.isAcceptableOrUnknown(data['import_type']!, _importTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_importTypeMeta);
    }
    if (data.containsKey('source_filename')) {
      context.handle(
        _sourceFilenameMeta,
        sourceFilename.isAcceptableOrUnknown(
          data['source_filename']!,
          _sourceFilenameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceFilenameMeta);
    }
    if (data.containsKey('count_date')) {
      context.handle(
        _countDateMeta,
        countDate.isAcceptableOrUnknown(data['count_date']!, _countDateMeta),
      );
    } else if (isInserting) {
      context.missing(_countDateMeta);
    }
    if (data.containsKey('total_rows')) {
      context.handle(
        _totalRowsMeta,
        totalRows.isAcceptableOrUnknown(data['total_rows']!, _totalRowsMeta),
      );
    } else if (isInserting) {
      context.missing(_totalRowsMeta);
    }
    if (data.containsKey('imported_rows')) {
      context.handle(
        _importedRowsMeta,
        importedRows.isAcceptableOrUnknown(
          data['imported_rows']!,
          _importedRowsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importedRowsMeta);
    }
    if (data.containsKey('skipped_rows')) {
      context.handle(
        _skippedRowsMeta,
        skippedRows.isAcceptableOrUnknown(
          data['skipped_rows']!,
          _skippedRowsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_skippedRowsMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InventoryImport map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryImport(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      operationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_key'],
      )!,
      importType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}import_type'],
      )!,
      sourceFilename: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_filename'],
      )!,
      countDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}count_date'],
      )!,
      totalRows: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_rows'],
      )!,
      importedRows: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_rows'],
      )!,
      skippedRows: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}skipped_rows'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $InventoryImportsTable createAlias(String alias) {
    return $InventoryImportsTable(attachedDatabase, alias);
  }
}

class InventoryImport extends DataClass implements Insertable<InventoryImport> {
  final String id;
  final String operationKey;
  final String importType;
  final String sourceFilename;
  final String countDate;
  final int totalRows;
  final int importedRows;
  final int skippedRows;
  final String createdAt;
  const InventoryImport({
    required this.id,
    required this.operationKey,
    required this.importType,
    required this.sourceFilename,
    required this.countDate,
    required this.totalRows,
    required this.importedRows,
    required this.skippedRows,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['operation_key'] = Variable<String>(operationKey);
    map['import_type'] = Variable<String>(importType);
    map['source_filename'] = Variable<String>(sourceFilename);
    map['count_date'] = Variable<String>(countDate);
    map['total_rows'] = Variable<int>(totalRows);
    map['imported_rows'] = Variable<int>(importedRows);
    map['skipped_rows'] = Variable<int>(skippedRows);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  InventoryImportsCompanion toCompanion(bool nullToAbsent) {
    return InventoryImportsCompanion(
      id: Value(id),
      operationKey: Value(operationKey),
      importType: Value(importType),
      sourceFilename: Value(sourceFilename),
      countDate: Value(countDate),
      totalRows: Value(totalRows),
      importedRows: Value(importedRows),
      skippedRows: Value(skippedRows),
      createdAt: Value(createdAt),
    );
  }

  factory InventoryImport.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryImport(
      id: serializer.fromJson<String>(json['id']),
      operationKey: serializer.fromJson<String>(json['operationKey']),
      importType: serializer.fromJson<String>(json['importType']),
      sourceFilename: serializer.fromJson<String>(json['sourceFilename']),
      countDate: serializer.fromJson<String>(json['countDate']),
      totalRows: serializer.fromJson<int>(json['totalRows']),
      importedRows: serializer.fromJson<int>(json['importedRows']),
      skippedRows: serializer.fromJson<int>(json['skippedRows']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'operationKey': serializer.toJson<String>(operationKey),
      'importType': serializer.toJson<String>(importType),
      'sourceFilename': serializer.toJson<String>(sourceFilename),
      'countDate': serializer.toJson<String>(countDate),
      'totalRows': serializer.toJson<int>(totalRows),
      'importedRows': serializer.toJson<int>(importedRows),
      'skippedRows': serializer.toJson<int>(skippedRows),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  InventoryImport copyWith({
    String? id,
    String? operationKey,
    String? importType,
    String? sourceFilename,
    String? countDate,
    int? totalRows,
    int? importedRows,
    int? skippedRows,
    String? createdAt,
  }) => InventoryImport(
    id: id ?? this.id,
    operationKey: operationKey ?? this.operationKey,
    importType: importType ?? this.importType,
    sourceFilename: sourceFilename ?? this.sourceFilename,
    countDate: countDate ?? this.countDate,
    totalRows: totalRows ?? this.totalRows,
    importedRows: importedRows ?? this.importedRows,
    skippedRows: skippedRows ?? this.skippedRows,
    createdAt: createdAt ?? this.createdAt,
  );
  InventoryImport copyWithCompanion(InventoryImportsCompanion data) {
    return InventoryImport(
      id: data.id.present ? data.id.value : this.id,
      operationKey: data.operationKey.present
          ? data.operationKey.value
          : this.operationKey,
      importType: data.importType.present
          ? data.importType.value
          : this.importType,
      sourceFilename: data.sourceFilename.present
          ? data.sourceFilename.value
          : this.sourceFilename,
      countDate: data.countDate.present ? data.countDate.value : this.countDate,
      totalRows: data.totalRows.present ? data.totalRows.value : this.totalRows,
      importedRows: data.importedRows.present
          ? data.importedRows.value
          : this.importedRows,
      skippedRows: data.skippedRows.present
          ? data.skippedRows.value
          : this.skippedRows,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryImport(')
          ..write('id: $id, ')
          ..write('operationKey: $operationKey, ')
          ..write('importType: $importType, ')
          ..write('sourceFilename: $sourceFilename, ')
          ..write('countDate: $countDate, ')
          ..write('totalRows: $totalRows, ')
          ..write('importedRows: $importedRows, ')
          ..write('skippedRows: $skippedRows, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    operationKey,
    importType,
    sourceFilename,
    countDate,
    totalRows,
    importedRows,
    skippedRows,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryImport &&
          other.id == this.id &&
          other.operationKey == this.operationKey &&
          other.importType == this.importType &&
          other.sourceFilename == this.sourceFilename &&
          other.countDate == this.countDate &&
          other.totalRows == this.totalRows &&
          other.importedRows == this.importedRows &&
          other.skippedRows == this.skippedRows &&
          other.createdAt == this.createdAt);
}

class InventoryImportsCompanion extends UpdateCompanion<InventoryImport> {
  final Value<String> id;
  final Value<String> operationKey;
  final Value<String> importType;
  final Value<String> sourceFilename;
  final Value<String> countDate;
  final Value<int> totalRows;
  final Value<int> importedRows;
  final Value<int> skippedRows;
  final Value<String> createdAt;
  final Value<int> rowid;
  const InventoryImportsCompanion({
    this.id = const Value.absent(),
    this.operationKey = const Value.absent(),
    this.importType = const Value.absent(),
    this.sourceFilename = const Value.absent(),
    this.countDate = const Value.absent(),
    this.totalRows = const Value.absent(),
    this.importedRows = const Value.absent(),
    this.skippedRows = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InventoryImportsCompanion.insert({
    required String id,
    required String operationKey,
    required String importType,
    required String sourceFilename,
    required String countDate,
    required int totalRows,
    required int importedRows,
    required int skippedRows,
    required String createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       operationKey = Value(operationKey),
       importType = Value(importType),
       sourceFilename = Value(sourceFilename),
       countDate = Value(countDate),
       totalRows = Value(totalRows),
       importedRows = Value(importedRows),
       skippedRows = Value(skippedRows),
       createdAt = Value(createdAt);
  static Insertable<InventoryImport> custom({
    Expression<String>? id,
    Expression<String>? operationKey,
    Expression<String>? importType,
    Expression<String>? sourceFilename,
    Expression<String>? countDate,
    Expression<int>? totalRows,
    Expression<int>? importedRows,
    Expression<int>? skippedRows,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (operationKey != null) 'operation_key': operationKey,
      if (importType != null) 'import_type': importType,
      if (sourceFilename != null) 'source_filename': sourceFilename,
      if (countDate != null) 'count_date': countDate,
      if (totalRows != null) 'total_rows': totalRows,
      if (importedRows != null) 'imported_rows': importedRows,
      if (skippedRows != null) 'skipped_rows': skippedRows,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InventoryImportsCompanion copyWith({
    Value<String>? id,
    Value<String>? operationKey,
    Value<String>? importType,
    Value<String>? sourceFilename,
    Value<String>? countDate,
    Value<int>? totalRows,
    Value<int>? importedRows,
    Value<int>? skippedRows,
    Value<String>? createdAt,
    Value<int>? rowid,
  }) {
    return InventoryImportsCompanion(
      id: id ?? this.id,
      operationKey: operationKey ?? this.operationKey,
      importType: importType ?? this.importType,
      sourceFilename: sourceFilename ?? this.sourceFilename,
      countDate: countDate ?? this.countDate,
      totalRows: totalRows ?? this.totalRows,
      importedRows: importedRows ?? this.importedRows,
      skippedRows: skippedRows ?? this.skippedRows,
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
    if (operationKey.present) {
      map['operation_key'] = Variable<String>(operationKey.value);
    }
    if (importType.present) {
      map['import_type'] = Variable<String>(importType.value);
    }
    if (sourceFilename.present) {
      map['source_filename'] = Variable<String>(sourceFilename.value);
    }
    if (countDate.present) {
      map['count_date'] = Variable<String>(countDate.value);
    }
    if (totalRows.present) {
      map['total_rows'] = Variable<int>(totalRows.value);
    }
    if (importedRows.present) {
      map['imported_rows'] = Variable<int>(importedRows.value);
    }
    if (skippedRows.present) {
      map['skipped_rows'] = Variable<int>(skippedRows.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryImportsCompanion(')
          ..write('id: $id, ')
          ..write('operationKey: $operationKey, ')
          ..write('importType: $importType, ')
          ..write('sourceFilename: $sourceFilename, ')
          ..write('countDate: $countDate, ')
          ..write('totalRows: $totalRows, ')
          ..write('importedRows: $importedRows, ')
          ..write('skippedRows: $skippedRows, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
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
  static const VerificationMeta _movementDateMeta = const VerificationMeta(
    'movementDate',
  );
  @override
  late final GeneratedColumn<String> movementDate = GeneratedColumn<String>(
    'movement_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _movementTypeMeta = const VerificationMeta(
    'movementType',
  );
  @override
  late final GeneratedColumn<String> movementType = GeneratedColumn<String>(
    'movement_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _unitCostCop4Meta = const VerificationMeta(
    'unitCostCop4',
  );
  @override
  late final GeneratedColumn<int> unitCostCop4 = GeneratedColumn<int>(
    'unit_cost_cop4',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenceTypeMeta = const VerificationMeta(
    'referenceType',
  );
  @override
  late final GeneratedColumn<String> referenceType = GeneratedColumn<String>(
    'reference_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenceIdMeta = const VerificationMeta(
    'referenceId',
  );
  @override
  late final GeneratedColumn<String> referenceId = GeneratedColumn<String>(
    'reference_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    productId,
    movementDate,
    movementType,
    quantityDeltaMilli,
    unitCostCop4,
    referenceType,
    referenceId,
    reason,
    createdAt,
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
    if (data.containsKey('movement_date')) {
      context.handle(
        _movementDateMeta,
        movementDate.isAcceptableOrUnknown(
          data['movement_date']!,
          _movementDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_movementDateMeta);
    }
    if (data.containsKey('movement_type')) {
      context.handle(
        _movementTypeMeta,
        movementType.isAcceptableOrUnknown(
          data['movement_type']!,
          _movementTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_movementTypeMeta);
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
    if (data.containsKey('unit_cost_cop4')) {
      context.handle(
        _unitCostCop4Meta,
        unitCostCop4.isAcceptableOrUnknown(
          data['unit_cost_cop4']!,
          _unitCostCop4Meta,
        ),
      );
    }
    if (data.containsKey('reference_type')) {
      context.handle(
        _referenceTypeMeta,
        referenceType.isAcceptableOrUnknown(
          data['reference_type']!,
          _referenceTypeMeta,
        ),
      );
    }
    if (data.containsKey('reference_id')) {
      context.handle(
        _referenceIdMeta,
        referenceId.isAcceptableOrUnknown(
          data['reference_id']!,
          _referenceIdMeta,
        ),
      );
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InventoryMovement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryMovement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      )!,
      movementDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}movement_date'],
      )!,
      movementType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}movement_type'],
      )!,
      quantityDeltaMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity_delta_milli'],
      )!,
      unitCostCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_cost_cop4'],
      ),
      referenceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_type'],
      ),
      referenceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_id'],
      ),
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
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
  final String id;
  final String productId;
  final String movementDate;
  final String movementType;
  final int quantityDeltaMilli;
  final int? unitCostCop4;
  final String? referenceType;
  final String? referenceId;
  final String? reason;
  final String createdAt;
  const InventoryMovement({
    required this.id,
    required this.productId,
    required this.movementDate,
    required this.movementType,
    required this.quantityDeltaMilli,
    this.unitCostCop4,
    this.referenceType,
    this.referenceId,
    this.reason,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['product_id'] = Variable<String>(productId);
    map['movement_date'] = Variable<String>(movementDate);
    map['movement_type'] = Variable<String>(movementType);
    map['quantity_delta_milli'] = Variable<int>(quantityDeltaMilli);
    if (!nullToAbsent || unitCostCop4 != null) {
      map['unit_cost_cop4'] = Variable<int>(unitCostCop4);
    }
    if (!nullToAbsent || referenceType != null) {
      map['reference_type'] = Variable<String>(referenceType);
    }
    if (!nullToAbsent || referenceId != null) {
      map['reference_id'] = Variable<String>(referenceId);
    }
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  InventoryMovementsCompanion toCompanion(bool nullToAbsent) {
    return InventoryMovementsCompanion(
      id: Value(id),
      productId: Value(productId),
      movementDate: Value(movementDate),
      movementType: Value(movementType),
      quantityDeltaMilli: Value(quantityDeltaMilli),
      unitCostCop4: unitCostCop4 == null && nullToAbsent
          ? const Value.absent()
          : Value(unitCostCop4),
      referenceType: referenceType == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceType),
      referenceId: referenceId == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceId),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
      createdAt: Value(createdAt),
    );
  }

  factory InventoryMovement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryMovement(
      id: serializer.fromJson<String>(json['id']),
      productId: serializer.fromJson<String>(json['productId']),
      movementDate: serializer.fromJson<String>(json['movementDate']),
      movementType: serializer.fromJson<String>(json['movementType']),
      quantityDeltaMilli: serializer.fromJson<int>(json['quantityDeltaMilli']),
      unitCostCop4: serializer.fromJson<int?>(json['unitCostCop4']),
      referenceType: serializer.fromJson<String?>(json['referenceType']),
      referenceId: serializer.fromJson<String?>(json['referenceId']),
      reason: serializer.fromJson<String?>(json['reason']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'productId': serializer.toJson<String>(productId),
      'movementDate': serializer.toJson<String>(movementDate),
      'movementType': serializer.toJson<String>(movementType),
      'quantityDeltaMilli': serializer.toJson<int>(quantityDeltaMilli),
      'unitCostCop4': serializer.toJson<int?>(unitCostCop4),
      'referenceType': serializer.toJson<String?>(referenceType),
      'referenceId': serializer.toJson<String?>(referenceId),
      'reason': serializer.toJson<String?>(reason),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  InventoryMovement copyWith({
    String? id,
    String? productId,
    String? movementDate,
    String? movementType,
    int? quantityDeltaMilli,
    Value<int?> unitCostCop4 = const Value.absent(),
    Value<String?> referenceType = const Value.absent(),
    Value<String?> referenceId = const Value.absent(),
    Value<String?> reason = const Value.absent(),
    String? createdAt,
  }) => InventoryMovement(
    id: id ?? this.id,
    productId: productId ?? this.productId,
    movementDate: movementDate ?? this.movementDate,
    movementType: movementType ?? this.movementType,
    quantityDeltaMilli: quantityDeltaMilli ?? this.quantityDeltaMilli,
    unitCostCop4: unitCostCop4.present ? unitCostCop4.value : this.unitCostCop4,
    referenceType: referenceType.present
        ? referenceType.value
        : this.referenceType,
    referenceId: referenceId.present ? referenceId.value : this.referenceId,
    reason: reason.present ? reason.value : this.reason,
    createdAt: createdAt ?? this.createdAt,
  );
  InventoryMovement copyWithCompanion(InventoryMovementsCompanion data) {
    return InventoryMovement(
      id: data.id.present ? data.id.value : this.id,
      productId: data.productId.present ? data.productId.value : this.productId,
      movementDate: data.movementDate.present
          ? data.movementDate.value
          : this.movementDate,
      movementType: data.movementType.present
          ? data.movementType.value
          : this.movementType,
      quantityDeltaMilli: data.quantityDeltaMilli.present
          ? data.quantityDeltaMilli.value
          : this.quantityDeltaMilli,
      unitCostCop4: data.unitCostCop4.present
          ? data.unitCostCop4.value
          : this.unitCostCop4,
      referenceType: data.referenceType.present
          ? data.referenceType.value
          : this.referenceType,
      referenceId: data.referenceId.present
          ? data.referenceId.value
          : this.referenceId,
      reason: data.reason.present ? data.reason.value : this.reason,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryMovement(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('movementDate: $movementDate, ')
          ..write('movementType: $movementType, ')
          ..write('quantityDeltaMilli: $quantityDeltaMilli, ')
          ..write('unitCostCop4: $unitCostCop4, ')
          ..write('referenceType: $referenceType, ')
          ..write('referenceId: $referenceId, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    productId,
    movementDate,
    movementType,
    quantityDeltaMilli,
    unitCostCop4,
    referenceType,
    referenceId,
    reason,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryMovement &&
          other.id == this.id &&
          other.productId == this.productId &&
          other.movementDate == this.movementDate &&
          other.movementType == this.movementType &&
          other.quantityDeltaMilli == this.quantityDeltaMilli &&
          other.unitCostCop4 == this.unitCostCop4 &&
          other.referenceType == this.referenceType &&
          other.referenceId == this.referenceId &&
          other.reason == this.reason &&
          other.createdAt == this.createdAt);
}

class InventoryMovementsCompanion extends UpdateCompanion<InventoryMovement> {
  final Value<String> id;
  final Value<String> productId;
  final Value<String> movementDate;
  final Value<String> movementType;
  final Value<int> quantityDeltaMilli;
  final Value<int?> unitCostCop4;
  final Value<String?> referenceType;
  final Value<String?> referenceId;
  final Value<String?> reason;
  final Value<String> createdAt;
  final Value<int> rowid;
  const InventoryMovementsCompanion({
    this.id = const Value.absent(),
    this.productId = const Value.absent(),
    this.movementDate = const Value.absent(),
    this.movementType = const Value.absent(),
    this.quantityDeltaMilli = const Value.absent(),
    this.unitCostCop4 = const Value.absent(),
    this.referenceType = const Value.absent(),
    this.referenceId = const Value.absent(),
    this.reason = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InventoryMovementsCompanion.insert({
    required String id,
    required String productId,
    required String movementDate,
    required String movementType,
    required int quantityDeltaMilli,
    this.unitCostCop4 = const Value.absent(),
    this.referenceType = const Value.absent(),
    this.referenceId = const Value.absent(),
    this.reason = const Value.absent(),
    required String createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       productId = Value(productId),
       movementDate = Value(movementDate),
       movementType = Value(movementType),
       quantityDeltaMilli = Value(quantityDeltaMilli),
       createdAt = Value(createdAt);
  static Insertable<InventoryMovement> custom({
    Expression<String>? id,
    Expression<String>? productId,
    Expression<String>? movementDate,
    Expression<String>? movementType,
    Expression<int>? quantityDeltaMilli,
    Expression<int>? unitCostCop4,
    Expression<String>? referenceType,
    Expression<String>? referenceId,
    Expression<String>? reason,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (productId != null) 'product_id': productId,
      if (movementDate != null) 'movement_date': movementDate,
      if (movementType != null) 'movement_type': movementType,
      if (quantityDeltaMilli != null)
        'quantity_delta_milli': quantityDeltaMilli,
      if (unitCostCop4 != null) 'unit_cost_cop4': unitCostCop4,
      if (referenceType != null) 'reference_type': referenceType,
      if (referenceId != null) 'reference_id': referenceId,
      if (reason != null) 'reason': reason,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InventoryMovementsCompanion copyWith({
    Value<String>? id,
    Value<String>? productId,
    Value<String>? movementDate,
    Value<String>? movementType,
    Value<int>? quantityDeltaMilli,
    Value<int?>? unitCostCop4,
    Value<String?>? referenceType,
    Value<String?>? referenceId,
    Value<String?>? reason,
    Value<String>? createdAt,
    Value<int>? rowid,
  }) {
    return InventoryMovementsCompanion(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      movementDate: movementDate ?? this.movementDate,
      movementType: movementType ?? this.movementType,
      quantityDeltaMilli: quantityDeltaMilli ?? this.quantityDeltaMilli,
      unitCostCop4: unitCostCop4 ?? this.unitCostCop4,
      referenceType: referenceType ?? this.referenceType,
      referenceId: referenceId ?? this.referenceId,
      reason: reason ?? this.reason,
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
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (movementDate.present) {
      map['movement_date'] = Variable<String>(movementDate.value);
    }
    if (movementType.present) {
      map['movement_type'] = Variable<String>(movementType.value);
    }
    if (quantityDeltaMilli.present) {
      map['quantity_delta_milli'] = Variable<int>(quantityDeltaMilli.value);
    }
    if (unitCostCop4.present) {
      map['unit_cost_cop4'] = Variable<int>(unitCostCop4.value);
    }
    if (referenceType.present) {
      map['reference_type'] = Variable<String>(referenceType.value);
    }
    if (referenceId.present) {
      map['reference_id'] = Variable<String>(referenceId.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryMovementsCompanion(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('movementDate: $movementDate, ')
          ..write('movementType: $movementType, ')
          ..write('quantityDeltaMilli: $quantityDeltaMilli, ')
          ..write('unitCostCop4: $unitCostCop4, ')
          ..write('referenceType: $referenceType, ')
          ..write('referenceId: $referenceId, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PhysicalCountsTable extends PhysicalCounts
    with TableInfo<$PhysicalCountsTable, PhysicalCount> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PhysicalCountsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _countDateMeta = const VerificationMeta(
    'countDate',
  );
  @override
  late final GeneratedColumn<String> countDate = GeneratedColumn<String>(
    'count_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expectedStockMilliMeta =
      const VerificationMeta('expectedStockMilli');
  @override
  late final GeneratedColumn<int> expectedStockMilli = GeneratedColumn<int>(
    'expected_stock_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _countedStockMilliMeta = const VerificationMeta(
    'countedStockMilli',
  );
  @override
  late final GeneratedColumn<int> countedStockMilli = GeneratedColumn<int>(
    'counted_stock_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _differenceMilliMeta = const VerificationMeta(
    'differenceMilli',
  );
  @override
  late final GeneratedColumn<int> differenceMilli = GeneratedColumn<int>(
    'difference_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resolutionStatusMeta = const VerificationMeta(
    'resolutionStatus',
  );
  @override
  late final GeneratedColumn<String> resolutionStatus = GeneratedColumn<String>(
    'resolution_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _adjustmentMovementIdMeta =
      const VerificationMeta('adjustmentMovementId');
  @override
  late final GeneratedColumn<String> adjustmentMovementId =
      GeneratedColumn<String>(
        'adjustment_movement_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES inventory_movements (id)',
        ),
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
    countDate,
    expectedStockMilli,
    countedStockMilli,
    differenceMilli,
    resolutionStatus,
    notes,
    adjustmentMovementId,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'physical_counts';
  @override
  VerificationContext validateIntegrity(
    Insertable<PhysicalCount> instance, {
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
    if (data.containsKey('count_date')) {
      context.handle(
        _countDateMeta,
        countDate.isAcceptableOrUnknown(data['count_date']!, _countDateMeta),
      );
    } else if (isInserting) {
      context.missing(_countDateMeta);
    }
    if (data.containsKey('expected_stock_milli')) {
      context.handle(
        _expectedStockMilliMeta,
        expectedStockMilli.isAcceptableOrUnknown(
          data['expected_stock_milli']!,
          _expectedStockMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expectedStockMilliMeta);
    }
    if (data.containsKey('counted_stock_milli')) {
      context.handle(
        _countedStockMilliMeta,
        countedStockMilli.isAcceptableOrUnknown(
          data['counted_stock_milli']!,
          _countedStockMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_countedStockMilliMeta);
    }
    if (data.containsKey('difference_milli')) {
      context.handle(
        _differenceMilliMeta,
        differenceMilli.isAcceptableOrUnknown(
          data['difference_milli']!,
          _differenceMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_differenceMilliMeta);
    }
    if (data.containsKey('resolution_status')) {
      context.handle(
        _resolutionStatusMeta,
        resolutionStatus.isAcceptableOrUnknown(
          data['resolution_status']!,
          _resolutionStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_resolutionStatusMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('adjustment_movement_id')) {
      context.handle(
        _adjustmentMovementIdMeta,
        adjustmentMovementId.isAcceptableOrUnknown(
          data['adjustment_movement_id']!,
          _adjustmentMovementIdMeta,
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
  PhysicalCount map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PhysicalCount(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      )!,
      countDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}count_date'],
      )!,
      expectedStockMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expected_stock_milli'],
      )!,
      countedStockMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}counted_stock_milli'],
      )!,
      differenceMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}difference_milli'],
      )!,
      resolutionStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resolution_status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      adjustmentMovementId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}adjustment_movement_id'],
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
  $PhysicalCountsTable createAlias(String alias) {
    return $PhysicalCountsTable(attachedDatabase, alias);
  }
}

class PhysicalCount extends DataClass implements Insertable<PhysicalCount> {
  final String id;
  final String productId;
  final String countDate;
  final int expectedStockMilli;
  final int countedStockMilli;
  final int differenceMilli;
  final String resolutionStatus;
  final String? notes;
  final String? adjustmentMovementId;
  final String createdAt;
  final String updatedAt;
  const PhysicalCount({
    required this.id,
    required this.productId,
    required this.countDate,
    required this.expectedStockMilli,
    required this.countedStockMilli,
    required this.differenceMilli,
    required this.resolutionStatus,
    this.notes,
    this.adjustmentMovementId,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['product_id'] = Variable<String>(productId);
    map['count_date'] = Variable<String>(countDate);
    map['expected_stock_milli'] = Variable<int>(expectedStockMilli);
    map['counted_stock_milli'] = Variable<int>(countedStockMilli);
    map['difference_milli'] = Variable<int>(differenceMilli);
    map['resolution_status'] = Variable<String>(resolutionStatus);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || adjustmentMovementId != null) {
      map['adjustment_movement_id'] = Variable<String>(adjustmentMovementId);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  PhysicalCountsCompanion toCompanion(bool nullToAbsent) {
    return PhysicalCountsCompanion(
      id: Value(id),
      productId: Value(productId),
      countDate: Value(countDate),
      expectedStockMilli: Value(expectedStockMilli),
      countedStockMilli: Value(countedStockMilli),
      differenceMilli: Value(differenceMilli),
      resolutionStatus: Value(resolutionStatus),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      adjustmentMovementId: adjustmentMovementId == null && nullToAbsent
          ? const Value.absent()
          : Value(adjustmentMovementId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PhysicalCount.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PhysicalCount(
      id: serializer.fromJson<String>(json['id']),
      productId: serializer.fromJson<String>(json['productId']),
      countDate: serializer.fromJson<String>(json['countDate']),
      expectedStockMilli: serializer.fromJson<int>(json['expectedStockMilli']),
      countedStockMilli: serializer.fromJson<int>(json['countedStockMilli']),
      differenceMilli: serializer.fromJson<int>(json['differenceMilli']),
      resolutionStatus: serializer.fromJson<String>(json['resolutionStatus']),
      notes: serializer.fromJson<String?>(json['notes']),
      adjustmentMovementId: serializer.fromJson<String?>(
        json['adjustmentMovementId'],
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
      'productId': serializer.toJson<String>(productId),
      'countDate': serializer.toJson<String>(countDate),
      'expectedStockMilli': serializer.toJson<int>(expectedStockMilli),
      'countedStockMilli': serializer.toJson<int>(countedStockMilli),
      'differenceMilli': serializer.toJson<int>(differenceMilli),
      'resolutionStatus': serializer.toJson<String>(resolutionStatus),
      'notes': serializer.toJson<String?>(notes),
      'adjustmentMovementId': serializer.toJson<String?>(adjustmentMovementId),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  PhysicalCount copyWith({
    String? id,
    String? productId,
    String? countDate,
    int? expectedStockMilli,
    int? countedStockMilli,
    int? differenceMilli,
    String? resolutionStatus,
    Value<String?> notes = const Value.absent(),
    Value<String?> adjustmentMovementId = const Value.absent(),
    String? createdAt,
    String? updatedAt,
  }) => PhysicalCount(
    id: id ?? this.id,
    productId: productId ?? this.productId,
    countDate: countDate ?? this.countDate,
    expectedStockMilli: expectedStockMilli ?? this.expectedStockMilli,
    countedStockMilli: countedStockMilli ?? this.countedStockMilli,
    differenceMilli: differenceMilli ?? this.differenceMilli,
    resolutionStatus: resolutionStatus ?? this.resolutionStatus,
    notes: notes.present ? notes.value : this.notes,
    adjustmentMovementId: adjustmentMovementId.present
        ? adjustmentMovementId.value
        : this.adjustmentMovementId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PhysicalCount copyWithCompanion(PhysicalCountsCompanion data) {
    return PhysicalCount(
      id: data.id.present ? data.id.value : this.id,
      productId: data.productId.present ? data.productId.value : this.productId,
      countDate: data.countDate.present ? data.countDate.value : this.countDate,
      expectedStockMilli: data.expectedStockMilli.present
          ? data.expectedStockMilli.value
          : this.expectedStockMilli,
      countedStockMilli: data.countedStockMilli.present
          ? data.countedStockMilli.value
          : this.countedStockMilli,
      differenceMilli: data.differenceMilli.present
          ? data.differenceMilli.value
          : this.differenceMilli,
      resolutionStatus: data.resolutionStatus.present
          ? data.resolutionStatus.value
          : this.resolutionStatus,
      notes: data.notes.present ? data.notes.value : this.notes,
      adjustmentMovementId: data.adjustmentMovementId.present
          ? data.adjustmentMovementId.value
          : this.adjustmentMovementId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PhysicalCount(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('countDate: $countDate, ')
          ..write('expectedStockMilli: $expectedStockMilli, ')
          ..write('countedStockMilli: $countedStockMilli, ')
          ..write('differenceMilli: $differenceMilli, ')
          ..write('resolutionStatus: $resolutionStatus, ')
          ..write('notes: $notes, ')
          ..write('adjustmentMovementId: $adjustmentMovementId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    productId,
    countDate,
    expectedStockMilli,
    countedStockMilli,
    differenceMilli,
    resolutionStatus,
    notes,
    adjustmentMovementId,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PhysicalCount &&
          other.id == this.id &&
          other.productId == this.productId &&
          other.countDate == this.countDate &&
          other.expectedStockMilli == this.expectedStockMilli &&
          other.countedStockMilli == this.countedStockMilli &&
          other.differenceMilli == this.differenceMilli &&
          other.resolutionStatus == this.resolutionStatus &&
          other.notes == this.notes &&
          other.adjustmentMovementId == this.adjustmentMovementId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PhysicalCountsCompanion extends UpdateCompanion<PhysicalCount> {
  final Value<String> id;
  final Value<String> productId;
  final Value<String> countDate;
  final Value<int> expectedStockMilli;
  final Value<int> countedStockMilli;
  final Value<int> differenceMilli;
  final Value<String> resolutionStatus;
  final Value<String?> notes;
  final Value<String?> adjustmentMovementId;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const PhysicalCountsCompanion({
    this.id = const Value.absent(),
    this.productId = const Value.absent(),
    this.countDate = const Value.absent(),
    this.expectedStockMilli = const Value.absent(),
    this.countedStockMilli = const Value.absent(),
    this.differenceMilli = const Value.absent(),
    this.resolutionStatus = const Value.absent(),
    this.notes = const Value.absent(),
    this.adjustmentMovementId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PhysicalCountsCompanion.insert({
    required String id,
    required String productId,
    required String countDate,
    required int expectedStockMilli,
    required int countedStockMilli,
    required int differenceMilli,
    required String resolutionStatus,
    this.notes = const Value.absent(),
    this.adjustmentMovementId = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       productId = Value(productId),
       countDate = Value(countDate),
       expectedStockMilli = Value(expectedStockMilli),
       countedStockMilli = Value(countedStockMilli),
       differenceMilli = Value(differenceMilli),
       resolutionStatus = Value(resolutionStatus),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PhysicalCount> custom({
    Expression<String>? id,
    Expression<String>? productId,
    Expression<String>? countDate,
    Expression<int>? expectedStockMilli,
    Expression<int>? countedStockMilli,
    Expression<int>? differenceMilli,
    Expression<String>? resolutionStatus,
    Expression<String>? notes,
    Expression<String>? adjustmentMovementId,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (productId != null) 'product_id': productId,
      if (countDate != null) 'count_date': countDate,
      if (expectedStockMilli != null)
        'expected_stock_milli': expectedStockMilli,
      if (countedStockMilli != null) 'counted_stock_milli': countedStockMilli,
      if (differenceMilli != null) 'difference_milli': differenceMilli,
      if (resolutionStatus != null) 'resolution_status': resolutionStatus,
      if (notes != null) 'notes': notes,
      if (adjustmentMovementId != null)
        'adjustment_movement_id': adjustmentMovementId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PhysicalCountsCompanion copyWith({
    Value<String>? id,
    Value<String>? productId,
    Value<String>? countDate,
    Value<int>? expectedStockMilli,
    Value<int>? countedStockMilli,
    Value<int>? differenceMilli,
    Value<String>? resolutionStatus,
    Value<String?>? notes,
    Value<String?>? adjustmentMovementId,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return PhysicalCountsCompanion(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      countDate: countDate ?? this.countDate,
      expectedStockMilli: expectedStockMilli ?? this.expectedStockMilli,
      countedStockMilli: countedStockMilli ?? this.countedStockMilli,
      differenceMilli: differenceMilli ?? this.differenceMilli,
      resolutionStatus: resolutionStatus ?? this.resolutionStatus,
      notes: notes ?? this.notes,
      adjustmentMovementId: adjustmentMovementId ?? this.adjustmentMovementId,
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
    if (countDate.present) {
      map['count_date'] = Variable<String>(countDate.value);
    }
    if (expectedStockMilli.present) {
      map['expected_stock_milli'] = Variable<int>(expectedStockMilli.value);
    }
    if (countedStockMilli.present) {
      map['counted_stock_milli'] = Variable<int>(countedStockMilli.value);
    }
    if (differenceMilli.present) {
      map['difference_milli'] = Variable<int>(differenceMilli.value);
    }
    if (resolutionStatus.present) {
      map['resolution_status'] = Variable<String>(resolutionStatus.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (adjustmentMovementId.present) {
      map['adjustment_movement_id'] = Variable<String>(
        adjustmentMovementId.value,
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
    return (StringBuffer('PhysicalCountsCompanion(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('countDate: $countDate, ')
          ..write('expectedStockMilli: $expectedStockMilli, ')
          ..write('countedStockMilli: $countedStockMilli, ')
          ..write('differenceMilli: $differenceMilli, ')
          ..write('resolutionStatus: $resolutionStatus, ')
          ..write('notes: $notes, ')
          ..write('adjustmentMovementId: $adjustmentMovementId, ')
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
  late final $ProductCostHistoriesTable productCostHistories =
      $ProductCostHistoriesTable(this);
  late final $InventoryImportsTable inventoryImports = $InventoryImportsTable(
    this,
  );
  late final $InventoryMovementsTable inventoryMovements =
      $InventoryMovementsTable(this);
  late final $PhysicalCountsTable physicalCounts = $PhysicalCountsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    businessProfiles,
    categories,
    products,
    productPresentations,
    productCostHistories,
    inventoryImports,
    inventoryMovements,
    physicalCounts,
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

  static MultiTypedResultKey<
    $ProductCostHistoriesTable,
    List<ProductCostHistory>
  >
  _productCostHistoriesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.productCostHistories,
        aliasName: 'products__id__product_cost_histories__product_id',
      );

  $$ProductCostHistoriesTableProcessedTableManager
  get productCostHistoriesRefs {
    final manager = $$ProductCostHistoriesTableTableManager(
      $_db,
      $_db.productCostHistories,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _productCostHistoriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InventoryMovementsTable, List<InventoryMovement>>
  _inventoryMovementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inventoryMovements,
        aliasName: 'products__id__inventory_movements__product_id',
      );

  $$InventoryMovementsTableProcessedTableManager get inventoryMovementsRefs {
    final manager = $$InventoryMovementsTableTableManager(
      $_db,
      $_db.inventoryMovements,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inventoryMovementsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PhysicalCountsTable, List<PhysicalCount>>
  _physicalCountsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.physicalCounts,
    aliasName: 'products__id__physical_counts__product_id',
  );

  $$PhysicalCountsTableProcessedTableManager get physicalCountsRefs {
    final manager = $$PhysicalCountsTableTableManager(
      $_db,
      $_db.physicalCounts,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_physicalCountsRefsTable($_db));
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

  Expression<bool> productCostHistoriesRefs(
    Expression<bool> Function($$ProductCostHistoriesTableFilterComposer f) f,
  ) {
    final $$ProductCostHistoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productCostHistories,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductCostHistoriesTableFilterComposer(
            $db: $db,
            $table: $db.productCostHistories,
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

  Expression<bool> physicalCountsRefs(
    Expression<bool> Function($$PhysicalCountsTableFilterComposer f) f,
  ) {
    final $$PhysicalCountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.physicalCounts,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhysicalCountsTableFilterComposer(
            $db: $db,
            $table: $db.physicalCounts,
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

  Expression<T> productCostHistoriesRefs<T extends Object>(
    Expression<T> Function($$ProductCostHistoriesTableAnnotationComposer a) f,
  ) {
    final $$ProductCostHistoriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.productCostHistories,
          getReferencedColumn: (t) => t.productId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProductCostHistoriesTableAnnotationComposer(
                $db: $db,
                $table: $db.productCostHistories,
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

  Expression<T> physicalCountsRefs<T extends Object>(
    Expression<T> Function($$PhysicalCountsTableAnnotationComposer a) f,
  ) {
    final $$PhysicalCountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.physicalCounts,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhysicalCountsTableAnnotationComposer(
            $db: $db,
            $table: $db.physicalCounts,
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
            bool productCostHistoriesRefs,
            bool inventoryMovementsRefs,
            bool physicalCountsRefs,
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
              ({
                categoryId = false,
                productPresentationsRefs = false,
                productCostHistoriesRefs = false,
                inventoryMovementsRefs = false,
                physicalCountsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (productPresentationsRefs) db.productPresentations,
                    if (productCostHistoriesRefs) db.productCostHistories,
                    if (inventoryMovementsRefs) db.inventoryMovements,
                    if (physicalCountsRefs) db.physicalCounts,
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
                      if (productCostHistoriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          ProductCostHistory,
                          $ProductCostHistoriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._productCostHistoriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).productCostHistoriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                      if (inventoryMovementsRefs)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          InventoryMovement,
                          $InventoryMovementsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._inventoryMovementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).inventoryMovementsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                      if (physicalCountsRefs)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          PhysicalCount,
                          $PhysicalCountsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._physicalCountsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).physicalCountsRefs,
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
      PrefetchHooks Function({
        bool categoryId,
        bool productPresentationsRefs,
        bool productCostHistoriesRefs,
        bool inventoryMovementsRefs,
        bool physicalCountsRefs,
      })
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
typedef $$ProductCostHistoriesTableCreateCompanionBuilder =
    ProductCostHistoriesCompanion Function({
      required String id,
      required String productId,
      required int unitCostCop4,
      Value<int?> previousUnitCostCop4,
      required String sourceType,
      Value<String?> sourceRefId,
      required String effectiveDate,
      required String createdAt,
      Value<int> rowid,
    });
typedef $$ProductCostHistoriesTableUpdateCompanionBuilder =
    ProductCostHistoriesCompanion Function({
      Value<String> id,
      Value<String> productId,
      Value<int> unitCostCop4,
      Value<int?> previousUnitCostCop4,
      Value<String> sourceType,
      Value<String?> sourceRefId,
      Value<String> effectiveDate,
      Value<String> createdAt,
      Value<int> rowid,
    });

final class $$ProductCostHistoriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProductCostHistoriesTable,
          ProductCostHistory
        > {
  $$ProductCostHistoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProductsTable _productIdTable(_$AppDatabase db) => db.products
      .createAlias('product_cost_histories__product_id__products__id');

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

class $$ProductCostHistoriesTableFilterComposer
    extends Composer<_$AppDatabase, $ProductCostHistoriesTable> {
  $$ProductCostHistoriesTableFilterComposer({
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

  ColumnFilters<int> get unitCostCop4 => $composableBuilder(
    column: $table.unitCostCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get previousUnitCostCop4 => $composableBuilder(
    column: $table.previousUnitCostCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceRefId => $composableBuilder(
    column: $table.sourceRefId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get effectiveDate => $composableBuilder(
    column: $table.effectiveDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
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

class $$ProductCostHistoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductCostHistoriesTable> {
  $$ProductCostHistoriesTableOrderingComposer({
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

  ColumnOrderings<int> get unitCostCop4 => $composableBuilder(
    column: $table.unitCostCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get previousUnitCostCop4 => $composableBuilder(
    column: $table.previousUnitCostCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceRefId => $composableBuilder(
    column: $table.sourceRefId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get effectiveDate => $composableBuilder(
    column: $table.effectiveDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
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

class $$ProductCostHistoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductCostHistoriesTable> {
  $$ProductCostHistoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get unitCostCop4 => $composableBuilder(
    column: $table.unitCostCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get previousUnitCostCop4 => $composableBuilder(
    column: $table.previousUnitCostCop4,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceRefId => $composableBuilder(
    column: $table.sourceRefId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get effectiveDate => $composableBuilder(
    column: $table.effectiveDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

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

class $$ProductCostHistoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductCostHistoriesTable,
          ProductCostHistory,
          $$ProductCostHistoriesTableFilterComposer,
          $$ProductCostHistoriesTableOrderingComposer,
          $$ProductCostHistoriesTableAnnotationComposer,
          $$ProductCostHistoriesTableCreateCompanionBuilder,
          $$ProductCostHistoriesTableUpdateCompanionBuilder,
          (ProductCostHistory, $$ProductCostHistoriesTableReferences),
          ProductCostHistory,
          PrefetchHooks Function({bool productId})
        > {
  $$ProductCostHistoriesTableTableManager(
    _$AppDatabase db,
    $ProductCostHistoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductCostHistoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductCostHistoriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ProductCostHistoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> productId = const Value.absent(),
                Value<int> unitCostCop4 = const Value.absent(),
                Value<int?> previousUnitCostCop4 = const Value.absent(),
                Value<String> sourceType = const Value.absent(),
                Value<String?> sourceRefId = const Value.absent(),
                Value<String> effectiveDate = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductCostHistoriesCompanion(
                id: id,
                productId: productId,
                unitCostCop4: unitCostCop4,
                previousUnitCostCop4: previousUnitCostCop4,
                sourceType: sourceType,
                sourceRefId: sourceRefId,
                effectiveDate: effectiveDate,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String productId,
                required int unitCostCop4,
                Value<int?> previousUnitCostCop4 = const Value.absent(),
                required String sourceType,
                Value<String?> sourceRefId = const Value.absent(),
                required String effectiveDate,
                required String createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ProductCostHistoriesCompanion.insert(
                id: id,
                productId: productId,
                unitCostCop4: unitCostCop4,
                previousUnitCostCop4: previousUnitCostCop4,
                sourceType: sourceType,
                sourceRefId: sourceRefId,
                effectiveDate: effectiveDate,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductCostHistoriesTable, ProductCostHistory>(
                    table,
                  ),
                  $$ProductCostHistoriesTableReferences(db, table, e),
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
                        referencedTable: $$ProductCostHistoriesTableReferences
                            ._productIdTable(db),
                        referencedColumn: $$ProductCostHistoriesTableReferences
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

typedef $$ProductCostHistoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductCostHistoriesTable,
      ProductCostHistory,
      $$ProductCostHistoriesTableFilterComposer,
      $$ProductCostHistoriesTableOrderingComposer,
      $$ProductCostHistoriesTableAnnotationComposer,
      $$ProductCostHistoriesTableCreateCompanionBuilder,
      $$ProductCostHistoriesTableUpdateCompanionBuilder,
      (ProductCostHistory, $$ProductCostHistoriesTableReferences),
      ProductCostHistory,
      PrefetchHooks Function({bool productId})
    >;
typedef $$InventoryImportsTableCreateCompanionBuilder =
    InventoryImportsCompanion Function({
      required String id,
      required String operationKey,
      required String importType,
      required String sourceFilename,
      required String countDate,
      required int totalRows,
      required int importedRows,
      required int skippedRows,
      required String createdAt,
      Value<int> rowid,
    });
typedef $$InventoryImportsTableUpdateCompanionBuilder =
    InventoryImportsCompanion Function({
      Value<String> id,
      Value<String> operationKey,
      Value<String> importType,
      Value<String> sourceFilename,
      Value<String> countDate,
      Value<int> totalRows,
      Value<int> importedRows,
      Value<int> skippedRows,
      Value<String> createdAt,
      Value<int> rowid,
    });

class $$InventoryImportsTableFilterComposer
    extends Composer<_$AppDatabase, $InventoryImportsTable> {
  $$InventoryImportsTableFilterComposer({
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

  ColumnFilters<String> get operationKey => $composableBuilder(
    column: $table.operationKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get importType => $composableBuilder(
    column: $table.importType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceFilename => $composableBuilder(
    column: $table.sourceFilename,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get countDate => $composableBuilder(
    column: $table.countDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalRows => $composableBuilder(
    column: $table.totalRows,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedRows => $composableBuilder(
    column: $table.importedRows,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get skippedRows => $composableBuilder(
    column: $table.skippedRows,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InventoryImportsTableOrderingComposer
    extends Composer<_$AppDatabase, $InventoryImportsTable> {
  $$InventoryImportsTableOrderingComposer({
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

  ColumnOrderings<String> get operationKey => $composableBuilder(
    column: $table.operationKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get importType => $composableBuilder(
    column: $table.importType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceFilename => $composableBuilder(
    column: $table.sourceFilename,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get countDate => $composableBuilder(
    column: $table.countDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalRows => $composableBuilder(
    column: $table.totalRows,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedRows => $composableBuilder(
    column: $table.importedRows,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get skippedRows => $composableBuilder(
    column: $table.skippedRows,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InventoryImportsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryImportsTable> {
  $$InventoryImportsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get operationKey => $composableBuilder(
    column: $table.operationKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get importType => $composableBuilder(
    column: $table.importType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceFilename => $composableBuilder(
    column: $table.sourceFilename,
    builder: (column) => column,
  );

  GeneratedColumn<String> get countDate =>
      $composableBuilder(column: $table.countDate, builder: (column) => column);

  GeneratedColumn<int> get totalRows =>
      $composableBuilder(column: $table.totalRows, builder: (column) => column);

  GeneratedColumn<int> get importedRows => $composableBuilder(
    column: $table.importedRows,
    builder: (column) => column,
  );

  GeneratedColumn<int> get skippedRows => $composableBuilder(
    column: $table.skippedRows,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$InventoryImportsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InventoryImportsTable,
          InventoryImport,
          $$InventoryImportsTableFilterComposer,
          $$InventoryImportsTableOrderingComposer,
          $$InventoryImportsTableAnnotationComposer,
          $$InventoryImportsTableCreateCompanionBuilder,
          $$InventoryImportsTableUpdateCompanionBuilder,
          (
            InventoryImport,
            BaseReferences<
              _$AppDatabase,
              $InventoryImportsTable,
              InventoryImport
            >,
          ),
          InventoryImport,
          PrefetchHooks Function()
        > {
  $$InventoryImportsTableTableManager(
    _$AppDatabase db,
    $InventoryImportsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InventoryImportsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InventoryImportsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InventoryImportsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> operationKey = const Value.absent(),
                Value<String> importType = const Value.absent(),
                Value<String> sourceFilename = const Value.absent(),
                Value<String> countDate = const Value.absent(),
                Value<int> totalRows = const Value.absent(),
                Value<int> importedRows = const Value.absent(),
                Value<int> skippedRows = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InventoryImportsCompanion(
                id: id,
                operationKey: operationKey,
                importType: importType,
                sourceFilename: sourceFilename,
                countDate: countDate,
                totalRows: totalRows,
                importedRows: importedRows,
                skippedRows: skippedRows,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String operationKey,
                required String importType,
                required String sourceFilename,
                required String countDate,
                required int totalRows,
                required int importedRows,
                required int skippedRows,
                required String createdAt,
                Value<int> rowid = const Value.absent(),
              }) => InventoryImportsCompanion.insert(
                id: id,
                operationKey: operationKey,
                importType: importType,
                sourceFilename: sourceFilename,
                countDate: countDate,
                totalRows: totalRows,
                importedRows: importedRows,
                skippedRows: skippedRows,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InventoryImportsTable, InventoryImport>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $InventoryImportsTable,
                    InventoryImport
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InventoryImportsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InventoryImportsTable,
      InventoryImport,
      $$InventoryImportsTableFilterComposer,
      $$InventoryImportsTableOrderingComposer,
      $$InventoryImportsTableAnnotationComposer,
      $$InventoryImportsTableCreateCompanionBuilder,
      $$InventoryImportsTableUpdateCompanionBuilder,
      (
        InventoryImport,
        BaseReferences<_$AppDatabase, $InventoryImportsTable, InventoryImport>,
      ),
      InventoryImport,
      PrefetchHooks Function()
    >;
typedef $$InventoryMovementsTableCreateCompanionBuilder =
    InventoryMovementsCompanion Function({
      required String id,
      required String productId,
      required String movementDate,
      required String movementType,
      required int quantityDeltaMilli,
      Value<int?> unitCostCop4,
      Value<String?> referenceType,
      Value<String?> referenceId,
      Value<String?> reason,
      required String createdAt,
      Value<int> rowid,
    });
typedef $$InventoryMovementsTableUpdateCompanionBuilder =
    InventoryMovementsCompanion Function({
      Value<String> id,
      Value<String> productId,
      Value<String> movementDate,
      Value<String> movementType,
      Value<int> quantityDeltaMilli,
      Value<int?> unitCostCop4,
      Value<String?> referenceType,
      Value<String?> referenceId,
      Value<String?> reason,
      Value<String> createdAt,
      Value<int> rowid,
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

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('inventory_movements__product_id__products__id');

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

  static MultiTypedResultKey<$PhysicalCountsTable, List<PhysicalCount>>
  _physicalCountsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.physicalCounts,
    aliasName:
        'inventory_movements__id__physical_counts__adjustment_movement_id',
  );

  $$PhysicalCountsTableProcessedTableManager get physicalCountsRefs {
    final manager = $$PhysicalCountsTableTableManager($_db, $_db.physicalCounts)
        .filter(
          (f) =>
              f.adjustmentMovementId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(_physicalCountsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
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
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get movementDate => $composableBuilder(
    column: $table.movementDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get movementType => $composableBuilder(
    column: $table.movementType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantityDeltaMilli => $composableBuilder(
    column: $table.quantityDeltaMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitCostCop4 => $composableBuilder(
    column: $table.unitCostCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenceType => $composableBuilder(
    column: $table.referenceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenceId => $composableBuilder(
    column: $table.referenceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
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

  Expression<bool> physicalCountsRefs(
    Expression<bool> Function($$PhysicalCountsTableFilterComposer f) f,
  ) {
    final $$PhysicalCountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.physicalCounts,
      getReferencedColumn: (t) => t.adjustmentMovementId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhysicalCountsTableFilterComposer(
            $db: $db,
            $table: $db.physicalCounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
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
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get movementDate => $composableBuilder(
    column: $table.movementDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get movementType => $composableBuilder(
    column: $table.movementType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantityDeltaMilli => $composableBuilder(
    column: $table.quantityDeltaMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitCostCop4 => $composableBuilder(
    column: $table.unitCostCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceType => $composableBuilder(
    column: $table.referenceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceId => $composableBuilder(
    column: $table.referenceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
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

class $$InventoryMovementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryMovementsTable> {
  $$InventoryMovementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get movementDate => $composableBuilder(
    column: $table.movementDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get movementType => $composableBuilder(
    column: $table.movementType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantityDeltaMilli => $composableBuilder(
    column: $table.quantityDeltaMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unitCostCop4 => $composableBuilder(
    column: $table.unitCostCop4,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referenceType => $composableBuilder(
    column: $table.referenceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referenceId => $composableBuilder(
    column: $table.referenceId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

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

  Expression<T> physicalCountsRefs<T extends Object>(
    Expression<T> Function($$PhysicalCountsTableAnnotationComposer a) f,
  ) {
    final $$PhysicalCountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.physicalCounts,
      getReferencedColumn: (t) => t.adjustmentMovementId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhysicalCountsTableAnnotationComposer(
            $db: $db,
            $table: $db.physicalCounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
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
          PrefetchHooks Function({bool productId, bool physicalCountsRefs})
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
                Value<String> id = const Value.absent(),
                Value<String> productId = const Value.absent(),
                Value<String> movementDate = const Value.absent(),
                Value<String> movementType = const Value.absent(),
                Value<int> quantityDeltaMilli = const Value.absent(),
                Value<int?> unitCostCop4 = const Value.absent(),
                Value<String?> referenceType = const Value.absent(),
                Value<String?> referenceId = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InventoryMovementsCompanion(
                id: id,
                productId: productId,
                movementDate: movementDate,
                movementType: movementType,
                quantityDeltaMilli: quantityDeltaMilli,
                unitCostCop4: unitCostCop4,
                referenceType: referenceType,
                referenceId: referenceId,
                reason: reason,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String productId,
                required String movementDate,
                required String movementType,
                required int quantityDeltaMilli,
                Value<int?> unitCostCop4 = const Value.absent(),
                Value<String?> referenceType = const Value.absent(),
                Value<String?> referenceId = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                required String createdAt,
                Value<int> rowid = const Value.absent(),
              }) => InventoryMovementsCompanion.insert(
                id: id,
                productId: productId,
                movementDate: movementDate,
                movementType: movementType,
                quantityDeltaMilli: quantityDeltaMilli,
                unitCostCop4: unitCostCop4,
                referenceType: referenceType,
                referenceId: referenceId,
                reason: reason,
                createdAt: createdAt,
                rowid: rowid,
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
              ({productId = false, physicalCountsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (physicalCountsRefs) db.physicalCounts,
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
                            referencedTable: $$InventoryMovementsTableReferences
                                ._productIdTable(db),
                            referencedColumn:
                                $$InventoryMovementsTableReferences
                                    ._productIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (physicalCountsRefs)
                        await $_getPrefetchedDataByColumns<
                          InventoryMovement,
                          $InventoryMovementsTable,
                          PhysicalCount,
                          $PhysicalCountsTable
                        >(
                          currentTable: table,
                          referencedTable: $$InventoryMovementsTableReferences
                              ._physicalCountsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InventoryMovementsTableReferences(
                                db,
                                table,
                                p0,
                              ).physicalCountsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'adjustment_movement_id',
                          typedResults: items,
                        ),
                    ];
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
      PrefetchHooks Function({bool productId, bool physicalCountsRefs})
    >;
typedef $$PhysicalCountsTableCreateCompanionBuilder =
    PhysicalCountsCompanion Function({
      required String id,
      required String productId,
      required String countDate,
      required int expectedStockMilli,
      required int countedStockMilli,
      required int differenceMilli,
      required String resolutionStatus,
      Value<String?> notes,
      Value<String?> adjustmentMovementId,
      required String createdAt,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$PhysicalCountsTableUpdateCompanionBuilder =
    PhysicalCountsCompanion Function({
      Value<String> id,
      Value<String> productId,
      Value<String> countDate,
      Value<int> expectedStockMilli,
      Value<int> countedStockMilli,
      Value<int> differenceMilli,
      Value<String> resolutionStatus,
      Value<String?> notes,
      Value<String?> adjustmentMovementId,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<int> rowid,
    });

final class $$PhysicalCountsTableReferences
    extends BaseReferences<_$AppDatabase, $PhysicalCountsTable, PhysicalCount> {
  $$PhysicalCountsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('physical_counts__product_id__products__id');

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

  static $InventoryMovementsTable _adjustmentMovementIdTable(
    _$AppDatabase db,
  ) => db.inventoryMovements.createAlias(
    'physical_counts__adjustment_movement_id__inventory_movements__id',
  );

  $$InventoryMovementsTableProcessedTableManager? get adjustmentMovementId {
    final $_column = $_itemColumn<String>('adjustment_movement_id');
    if ($_column == null) return null;
    final manager = $$InventoryMovementsTableTableManager(
      $_db,
      $_db.inventoryMovements,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _adjustmentMovementIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PhysicalCountsTableFilterComposer
    extends Composer<_$AppDatabase, $PhysicalCountsTable> {
  $$PhysicalCountsTableFilterComposer({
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

  ColumnFilters<String> get countDate => $composableBuilder(
    column: $table.countDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expectedStockMilli => $composableBuilder(
    column: $table.expectedStockMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get countedStockMilli => $composableBuilder(
    column: $table.countedStockMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get differenceMilli => $composableBuilder(
    column: $table.differenceMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resolutionStatus => $composableBuilder(
    column: $table.resolutionStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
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

  $$InventoryMovementsTableFilterComposer get adjustmentMovementId {
    final $$InventoryMovementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.adjustmentMovementId,
      referencedTable: $db.inventoryMovements,
      getReferencedColumn: (t) => t.id,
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
    return composer;
  }
}

class $$PhysicalCountsTableOrderingComposer
    extends Composer<_$AppDatabase, $PhysicalCountsTable> {
  $$PhysicalCountsTableOrderingComposer({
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

  ColumnOrderings<String> get countDate => $composableBuilder(
    column: $table.countDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expectedStockMilli => $composableBuilder(
    column: $table.expectedStockMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get countedStockMilli => $composableBuilder(
    column: $table.countedStockMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get differenceMilli => $composableBuilder(
    column: $table.differenceMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resolutionStatus => $composableBuilder(
    column: $table.resolutionStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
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

  $$InventoryMovementsTableOrderingComposer get adjustmentMovementId {
    final $$InventoryMovementsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.adjustmentMovementId,
      referencedTable: $db.inventoryMovements,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InventoryMovementsTableOrderingComposer(
            $db: $db,
            $table: $db.inventoryMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PhysicalCountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PhysicalCountsTable> {
  $$PhysicalCountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get countDate =>
      $composableBuilder(column: $table.countDate, builder: (column) => column);

  GeneratedColumn<int> get expectedStockMilli => $composableBuilder(
    column: $table.expectedStockMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get countedStockMilli => $composableBuilder(
    column: $table.countedStockMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get differenceMilli => $composableBuilder(
    column: $table.differenceMilli,
    builder: (column) => column,
  );

  GeneratedColumn<String> get resolutionStatus => $composableBuilder(
    column: $table.resolutionStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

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

  $$InventoryMovementsTableAnnotationComposer get adjustmentMovementId {
    final $$InventoryMovementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.adjustmentMovementId,
          referencedTable: $db.inventoryMovements,
          getReferencedColumn: (t) => t.id,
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
    return composer;
  }
}

class $$PhysicalCountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PhysicalCountsTable,
          PhysicalCount,
          $$PhysicalCountsTableFilterComposer,
          $$PhysicalCountsTableOrderingComposer,
          $$PhysicalCountsTableAnnotationComposer,
          $$PhysicalCountsTableCreateCompanionBuilder,
          $$PhysicalCountsTableUpdateCompanionBuilder,
          (PhysicalCount, $$PhysicalCountsTableReferences),
          PhysicalCount,
          PrefetchHooks Function({bool productId, bool adjustmentMovementId})
        > {
  $$PhysicalCountsTableTableManager(
    _$AppDatabase db,
    $PhysicalCountsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PhysicalCountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PhysicalCountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PhysicalCountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> productId = const Value.absent(),
                Value<String> countDate = const Value.absent(),
                Value<int> expectedStockMilli = const Value.absent(),
                Value<int> countedStockMilli = const Value.absent(),
                Value<int> differenceMilli = const Value.absent(),
                Value<String> resolutionStatus = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> adjustmentMovementId = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PhysicalCountsCompanion(
                id: id,
                productId: productId,
                countDate: countDate,
                expectedStockMilli: expectedStockMilli,
                countedStockMilli: countedStockMilli,
                differenceMilli: differenceMilli,
                resolutionStatus: resolutionStatus,
                notes: notes,
                adjustmentMovementId: adjustmentMovementId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String productId,
                required String countDate,
                required int expectedStockMilli,
                required int countedStockMilli,
                required int differenceMilli,
                required String resolutionStatus,
                Value<String?> notes = const Value.absent(),
                Value<String?> adjustmentMovementId = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => PhysicalCountsCompanion.insert(
                id: id,
                productId: productId,
                countDate: countDate,
                expectedStockMilli: expectedStockMilli,
                countedStockMilli: countedStockMilli,
                differenceMilli: differenceMilli,
                resolutionStatus: resolutionStatus,
                notes: notes,
                adjustmentMovementId: adjustmentMovementId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PhysicalCountsTable, PhysicalCount>(table),
                  $$PhysicalCountsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({productId = false, adjustmentMovementId = false}) {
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
                            referencedTable: $$PhysicalCountsTableReferences
                                ._productIdTable(db),
                            referencedColumn: $$PhysicalCountsTableReferences
                                ._productIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (adjustmentMovementId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.adjustmentMovementId,
                            referencedTable: $$PhysicalCountsTableReferences
                                ._adjustmentMovementIdTable(db),
                            referencedColumn: $$PhysicalCountsTableReferences
                                ._adjustmentMovementIdTable(db)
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

typedef $$PhysicalCountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PhysicalCountsTable,
      PhysicalCount,
      $$PhysicalCountsTableFilterComposer,
      $$PhysicalCountsTableOrderingComposer,
      $$PhysicalCountsTableAnnotationComposer,
      $$PhysicalCountsTableCreateCompanionBuilder,
      $$PhysicalCountsTableUpdateCompanionBuilder,
      (PhysicalCount, $$PhysicalCountsTableReferences),
      PhysicalCount,
      PrefetchHooks Function({bool productId, bool adjustmentMovementId})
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
  $$ProductCostHistoriesTableTableManager get productCostHistories =>
      $$ProductCostHistoriesTableTableManager(_db, _db.productCostHistories);
  $$InventoryImportsTableTableManager get inventoryImports =>
      $$InventoryImportsTableTableManager(_db, _db.inventoryImports);
  $$InventoryMovementsTableTableManager get inventoryMovements =>
      $$InventoryMovementsTableTableManager(_db, _db.inventoryMovements);
  $$PhysicalCountsTableTableManager get physicalCounts =>
      $$PhysicalCountsTableTableManager(_db, _db.physicalCounts);
}
