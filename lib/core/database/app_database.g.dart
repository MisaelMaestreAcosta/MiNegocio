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

class $SuppliersTable extends Suppliers
    with TableInfo<$SuppliersTable, Supplier> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SuppliersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _productLineMeta = const VerificationMeta(
    'productLine',
  );
  @override
  late final GeneratedColumn<String> productLine = GeneratedColumn<String>(
    'product_line',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contactNameMeta = const VerificationMeta(
    'contactName',
  );
  @override
  late final GeneratedColumn<String> contactName = GeneratedColumn<String>(
    'contact_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    productLine,
    contactName,
    phone,
    notes,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'suppliers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Supplier> instance, {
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
    if (data.containsKey('product_line')) {
      context.handle(
        _productLineMeta,
        productLine.isAcceptableOrUnknown(
          data['product_line']!,
          _productLineMeta,
        ),
      );
    }
    if (data.containsKey('contact_name')) {
      context.handle(
        _contactNameMeta,
        contactName.isAcceptableOrUnknown(
          data['contact_name']!,
          _contactNameMeta,
        ),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
  Supplier map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Supplier(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      productLine: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_line'],
      ),
      contactName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_name'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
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
  $SuppliersTable createAlias(String alias) {
    return $SuppliersTable(attachedDatabase, alias);
  }
}

class Supplier extends DataClass implements Insertable<Supplier> {
  final String id;
  final String name;
  final String? productLine;
  final String? contactName;
  final String? phone;
  final String? notes;
  final bool isActive;
  final String createdAt;
  final String updatedAt;
  const Supplier({
    required this.id,
    required this.name,
    this.productLine,
    this.contactName,
    this.phone,
    this.notes,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || productLine != null) {
      map['product_line'] = Variable<String>(productLine);
    }
    if (!nullToAbsent || contactName != null) {
      map['contact_name'] = Variable<String>(contactName);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  SuppliersCompanion toCompanion(bool nullToAbsent) {
    return SuppliersCompanion(
      id: Value(id),
      name: Value(name),
      productLine: productLine == null && nullToAbsent
          ? const Value.absent()
          : Value(productLine),
      contactName: contactName == null && nullToAbsent
          ? const Value.absent()
          : Value(contactName),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Supplier.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Supplier(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      productLine: serializer.fromJson<String?>(json['productLine']),
      contactName: serializer.fromJson<String?>(json['contactName']),
      phone: serializer.fromJson<String?>(json['phone']),
      notes: serializer.fromJson<String?>(json['notes']),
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
      'productLine': serializer.toJson<String?>(productLine),
      'contactName': serializer.toJson<String?>(contactName),
      'phone': serializer.toJson<String?>(phone),
      'notes': serializer.toJson<String?>(notes),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  Supplier copyWith({
    String? id,
    String? name,
    Value<String?> productLine = const Value.absent(),
    Value<String?> contactName = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isActive,
    String? createdAt,
    String? updatedAt,
  }) => Supplier(
    id: id ?? this.id,
    name: name ?? this.name,
    productLine: productLine.present ? productLine.value : this.productLine,
    contactName: contactName.present ? contactName.value : this.contactName,
    phone: phone.present ? phone.value : this.phone,
    notes: notes.present ? notes.value : this.notes,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Supplier copyWithCompanion(SuppliersCompanion data) {
    return Supplier(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      productLine: data.productLine.present
          ? data.productLine.value
          : this.productLine,
      contactName: data.contactName.present
          ? data.contactName.value
          : this.contactName,
      phone: data.phone.present ? data.phone.value : this.phone,
      notes: data.notes.present ? data.notes.value : this.notes,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Supplier(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('productLine: $productLine, ')
          ..write('contactName: $contactName, ')
          ..write('phone: $phone, ')
          ..write('notes: $notes, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    productLine,
    contactName,
    phone,
    notes,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Supplier &&
          other.id == this.id &&
          other.name == this.name &&
          other.productLine == this.productLine &&
          other.contactName == this.contactName &&
          other.phone == this.phone &&
          other.notes == this.notes &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SuppliersCompanion extends UpdateCompanion<Supplier> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> productLine;
  final Value<String?> contactName;
  final Value<String?> phone;
  final Value<String?> notes;
  final Value<bool> isActive;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const SuppliersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.productLine = const Value.absent(),
    this.contactName = const Value.absent(),
    this.phone = const Value.absent(),
    this.notes = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SuppliersCompanion.insert({
    required String id,
    required String name,
    this.productLine = const Value.absent(),
    this.contactName = const Value.absent(),
    this.phone = const Value.absent(),
    this.notes = const Value.absent(),
    this.isActive = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Supplier> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? productLine,
    Expression<String>? contactName,
    Expression<String>? phone,
    Expression<String>? notes,
    Expression<bool>? isActive,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (productLine != null) 'product_line': productLine,
      if (contactName != null) 'contact_name': contactName,
      if (phone != null) 'phone': phone,
      if (notes != null) 'notes': notes,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SuppliersCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? productLine,
    Value<String?>? contactName,
    Value<String?>? phone,
    Value<String?>? notes,
    Value<bool>? isActive,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return SuppliersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      productLine: productLine ?? this.productLine,
      contactName: contactName ?? this.contactName,
      phone: phone ?? this.phone,
      notes: notes ?? this.notes,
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
    if (productLine.present) {
      map['product_line'] = Variable<String>(productLine.value);
    }
    if (contactName.present) {
      map['contact_name'] = Variable<String>(contactName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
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
    return (StringBuffer('SuppliersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('productLine: $productLine, ')
          ..write('contactName: $contactName, ')
          ..write('phone: $phone, ')
          ..write('notes: $notes, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PurchasesTable extends Purchases
    with TableInfo<$PurchasesTable, Purchase> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PurchasesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
    'supplier_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers (id)',
    ),
  );
  static const VerificationMeta _purchaseDateMeta = const VerificationMeta(
    'purchaseDate',
  );
  @override
  late final GeneratedColumn<String> purchaseDate = GeneratedColumn<String>(
    'purchase_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _invoiceRefMeta = const VerificationMeta(
    'invoiceRef',
  );
  @override
  late final GeneratedColumn<String> invoiceRef = GeneratedColumn<String>(
    'invoice_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subtotalCop4Meta = const VerificationMeta(
    'subtotalCop4',
  );
  @override
  late final GeneratedColumn<int> subtotalCop4 = GeneratedColumn<int>(
    'subtotal_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _additionalCostsCop4Meta =
      const VerificationMeta('additionalCostsCop4');
  @override
  late final GeneratedColumn<int> additionalCostsCop4 = GeneratedColumn<int>(
    'additional_costs_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _additionalCostAllocationMeta =
      const VerificationMeta('additionalCostAllocation');
  @override
  late final GeneratedColumn<String> additionalCostAllocation =
      GeneratedColumn<String>(
        'additional_cost_allocation',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('PRORATED_TO_COST'),
      );
  static const VerificationMeta _totalCop4Meta = const VerificationMeta(
    'totalCop4',
  );
  @override
  late final GeneratedColumn<int> totalCop4 = GeneratedColumn<int>(
    'total_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentMethodMeta = const VerificationMeta(
    'paymentMethod',
  );
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
    'payment_method',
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
    supplierId,
    purchaseDate,
    invoiceRef,
    subtotalCop4,
    additionalCostsCop4,
    additionalCostAllocation,
    totalCop4,
    paymentMethod,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'purchases';
  @override
  VerificationContext validateIntegrity(
    Insertable<Purchase> instance, {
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
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
        _purchaseDateMeta,
        purchaseDate.isAcceptableOrUnknown(
          data['purchase_date']!,
          _purchaseDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchaseDateMeta);
    }
    if (data.containsKey('invoice_ref')) {
      context.handle(
        _invoiceRefMeta,
        invoiceRef.isAcceptableOrUnknown(data['invoice_ref']!, _invoiceRefMeta),
      );
    }
    if (data.containsKey('subtotal_cop4')) {
      context.handle(
        _subtotalCop4Meta,
        subtotalCop4.isAcceptableOrUnknown(
          data['subtotal_cop4']!,
          _subtotalCop4Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_subtotalCop4Meta);
    }
    if (data.containsKey('additional_costs_cop4')) {
      context.handle(
        _additionalCostsCop4Meta,
        additionalCostsCop4.isAcceptableOrUnknown(
          data['additional_costs_cop4']!,
          _additionalCostsCop4Meta,
        ),
      );
    }
    if (data.containsKey('additional_cost_allocation')) {
      context.handle(
        _additionalCostAllocationMeta,
        additionalCostAllocation.isAcceptableOrUnknown(
          data['additional_cost_allocation']!,
          _additionalCostAllocationMeta,
        ),
      );
    }
    if (data.containsKey('total_cop4')) {
      context.handle(
        _totalCop4Meta,
        totalCop4.isAcceptableOrUnknown(data['total_cop4']!, _totalCop4Meta),
      );
    } else if (isInserting) {
      context.missing(_totalCop4Meta);
    }
    if (data.containsKey('payment_method')) {
      context.handle(
        _paymentMethodMeta,
        paymentMethod.isAcceptableOrUnknown(
          data['payment_method']!,
          _paymentMethodMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentMethodMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
  Purchase map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Purchase(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      operationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_key'],
      )!,
      supplierId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supplier_id'],
      ),
      purchaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purchase_date'],
      )!,
      invoiceRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invoice_ref'],
      ),
      subtotalCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subtotal_cop4'],
      )!,
      additionalCostsCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}additional_costs_cop4'],
      )!,
      additionalCostAllocation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}additional_cost_allocation'],
      )!,
      totalCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_cop4'],
      )!,
      paymentMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_method'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PurchasesTable createAlias(String alias) {
    return $PurchasesTable(attachedDatabase, alias);
  }
}

class Purchase extends DataClass implements Insertable<Purchase> {
  final String id;
  final String operationKey;
  final String? supplierId;
  final String purchaseDate;
  final String? invoiceRef;
  final int subtotalCop4;
  final int additionalCostsCop4;
  final String additionalCostAllocation;
  final int totalCop4;
  final String paymentMethod;
  final String? notes;
  final String createdAt;
  const Purchase({
    required this.id,
    required this.operationKey,
    this.supplierId,
    required this.purchaseDate,
    this.invoiceRef,
    required this.subtotalCop4,
    required this.additionalCostsCop4,
    required this.additionalCostAllocation,
    required this.totalCop4,
    required this.paymentMethod,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['operation_key'] = Variable<String>(operationKey);
    if (!nullToAbsent || supplierId != null) {
      map['supplier_id'] = Variable<String>(supplierId);
    }
    map['purchase_date'] = Variable<String>(purchaseDate);
    if (!nullToAbsent || invoiceRef != null) {
      map['invoice_ref'] = Variable<String>(invoiceRef);
    }
    map['subtotal_cop4'] = Variable<int>(subtotalCop4);
    map['additional_costs_cop4'] = Variable<int>(additionalCostsCop4);
    map['additional_cost_allocation'] = Variable<String>(
      additionalCostAllocation,
    );
    map['total_cop4'] = Variable<int>(totalCop4);
    map['payment_method'] = Variable<String>(paymentMethod);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  PurchasesCompanion toCompanion(bool nullToAbsent) {
    return PurchasesCompanion(
      id: Value(id),
      operationKey: Value(operationKey),
      supplierId: supplierId == null && nullToAbsent
          ? const Value.absent()
          : Value(supplierId),
      purchaseDate: Value(purchaseDate),
      invoiceRef: invoiceRef == null && nullToAbsent
          ? const Value.absent()
          : Value(invoiceRef),
      subtotalCop4: Value(subtotalCop4),
      additionalCostsCop4: Value(additionalCostsCop4),
      additionalCostAllocation: Value(additionalCostAllocation),
      totalCop4: Value(totalCop4),
      paymentMethod: Value(paymentMethod),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory Purchase.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Purchase(
      id: serializer.fromJson<String>(json['id']),
      operationKey: serializer.fromJson<String>(json['operationKey']),
      supplierId: serializer.fromJson<String?>(json['supplierId']),
      purchaseDate: serializer.fromJson<String>(json['purchaseDate']),
      invoiceRef: serializer.fromJson<String?>(json['invoiceRef']),
      subtotalCop4: serializer.fromJson<int>(json['subtotalCop4']),
      additionalCostsCop4: serializer.fromJson<int>(
        json['additionalCostsCop4'],
      ),
      additionalCostAllocation: serializer.fromJson<String>(
        json['additionalCostAllocation'],
      ),
      totalCop4: serializer.fromJson<int>(json['totalCop4']),
      paymentMethod: serializer.fromJson<String>(json['paymentMethod']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'operationKey': serializer.toJson<String>(operationKey),
      'supplierId': serializer.toJson<String?>(supplierId),
      'purchaseDate': serializer.toJson<String>(purchaseDate),
      'invoiceRef': serializer.toJson<String?>(invoiceRef),
      'subtotalCop4': serializer.toJson<int>(subtotalCop4),
      'additionalCostsCop4': serializer.toJson<int>(additionalCostsCop4),
      'additionalCostAllocation': serializer.toJson<String>(
        additionalCostAllocation,
      ),
      'totalCop4': serializer.toJson<int>(totalCop4),
      'paymentMethod': serializer.toJson<String>(paymentMethod),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  Purchase copyWith({
    String? id,
    String? operationKey,
    Value<String?> supplierId = const Value.absent(),
    String? purchaseDate,
    Value<String?> invoiceRef = const Value.absent(),
    int? subtotalCop4,
    int? additionalCostsCop4,
    String? additionalCostAllocation,
    int? totalCop4,
    String? paymentMethod,
    Value<String?> notes = const Value.absent(),
    String? createdAt,
  }) => Purchase(
    id: id ?? this.id,
    operationKey: operationKey ?? this.operationKey,
    supplierId: supplierId.present ? supplierId.value : this.supplierId,
    purchaseDate: purchaseDate ?? this.purchaseDate,
    invoiceRef: invoiceRef.present ? invoiceRef.value : this.invoiceRef,
    subtotalCop4: subtotalCop4 ?? this.subtotalCop4,
    additionalCostsCop4: additionalCostsCop4 ?? this.additionalCostsCop4,
    additionalCostAllocation:
        additionalCostAllocation ?? this.additionalCostAllocation,
    totalCop4: totalCop4 ?? this.totalCop4,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  Purchase copyWithCompanion(PurchasesCompanion data) {
    return Purchase(
      id: data.id.present ? data.id.value : this.id,
      operationKey: data.operationKey.present
          ? data.operationKey.value
          : this.operationKey,
      supplierId: data.supplierId.present
          ? data.supplierId.value
          : this.supplierId,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      invoiceRef: data.invoiceRef.present
          ? data.invoiceRef.value
          : this.invoiceRef,
      subtotalCop4: data.subtotalCop4.present
          ? data.subtotalCop4.value
          : this.subtotalCop4,
      additionalCostsCop4: data.additionalCostsCop4.present
          ? data.additionalCostsCop4.value
          : this.additionalCostsCop4,
      additionalCostAllocation: data.additionalCostAllocation.present
          ? data.additionalCostAllocation.value
          : this.additionalCostAllocation,
      totalCop4: data.totalCop4.present ? data.totalCop4.value : this.totalCop4,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Purchase(')
          ..write('id: $id, ')
          ..write('operationKey: $operationKey, ')
          ..write('supplierId: $supplierId, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('invoiceRef: $invoiceRef, ')
          ..write('subtotalCop4: $subtotalCop4, ')
          ..write('additionalCostsCop4: $additionalCostsCop4, ')
          ..write('additionalCostAllocation: $additionalCostAllocation, ')
          ..write('totalCop4: $totalCop4, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    operationKey,
    supplierId,
    purchaseDate,
    invoiceRef,
    subtotalCop4,
    additionalCostsCop4,
    additionalCostAllocation,
    totalCop4,
    paymentMethod,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Purchase &&
          other.id == this.id &&
          other.operationKey == this.operationKey &&
          other.supplierId == this.supplierId &&
          other.purchaseDate == this.purchaseDate &&
          other.invoiceRef == this.invoiceRef &&
          other.subtotalCop4 == this.subtotalCop4 &&
          other.additionalCostsCop4 == this.additionalCostsCop4 &&
          other.additionalCostAllocation == this.additionalCostAllocation &&
          other.totalCop4 == this.totalCop4 &&
          other.paymentMethod == this.paymentMethod &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class PurchasesCompanion extends UpdateCompanion<Purchase> {
  final Value<String> id;
  final Value<String> operationKey;
  final Value<String?> supplierId;
  final Value<String> purchaseDate;
  final Value<String?> invoiceRef;
  final Value<int> subtotalCop4;
  final Value<int> additionalCostsCop4;
  final Value<String> additionalCostAllocation;
  final Value<int> totalCop4;
  final Value<String> paymentMethod;
  final Value<String?> notes;
  final Value<String> createdAt;
  final Value<int> rowid;
  const PurchasesCompanion({
    this.id = const Value.absent(),
    this.operationKey = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.invoiceRef = const Value.absent(),
    this.subtotalCop4 = const Value.absent(),
    this.additionalCostsCop4 = const Value.absent(),
    this.additionalCostAllocation = const Value.absent(),
    this.totalCop4 = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PurchasesCompanion.insert({
    required String id,
    required String operationKey,
    this.supplierId = const Value.absent(),
    required String purchaseDate,
    this.invoiceRef = const Value.absent(),
    required int subtotalCop4,
    this.additionalCostsCop4 = const Value.absent(),
    this.additionalCostAllocation = const Value.absent(),
    required int totalCop4,
    required String paymentMethod,
    this.notes = const Value.absent(),
    required String createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       operationKey = Value(operationKey),
       purchaseDate = Value(purchaseDate),
       subtotalCop4 = Value(subtotalCop4),
       totalCop4 = Value(totalCop4),
       paymentMethod = Value(paymentMethod),
       createdAt = Value(createdAt);
  static Insertable<Purchase> custom({
    Expression<String>? id,
    Expression<String>? operationKey,
    Expression<String>? supplierId,
    Expression<String>? purchaseDate,
    Expression<String>? invoiceRef,
    Expression<int>? subtotalCop4,
    Expression<int>? additionalCostsCop4,
    Expression<String>? additionalCostAllocation,
    Expression<int>? totalCop4,
    Expression<String>? paymentMethod,
    Expression<String>? notes,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (operationKey != null) 'operation_key': operationKey,
      if (supplierId != null) 'supplier_id': supplierId,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (invoiceRef != null) 'invoice_ref': invoiceRef,
      if (subtotalCop4 != null) 'subtotal_cop4': subtotalCop4,
      if (additionalCostsCop4 != null)
        'additional_costs_cop4': additionalCostsCop4,
      if (additionalCostAllocation != null)
        'additional_cost_allocation': additionalCostAllocation,
      if (totalCop4 != null) 'total_cop4': totalCop4,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PurchasesCompanion copyWith({
    Value<String>? id,
    Value<String>? operationKey,
    Value<String?>? supplierId,
    Value<String>? purchaseDate,
    Value<String?>? invoiceRef,
    Value<int>? subtotalCop4,
    Value<int>? additionalCostsCop4,
    Value<String>? additionalCostAllocation,
    Value<int>? totalCop4,
    Value<String>? paymentMethod,
    Value<String?>? notes,
    Value<String>? createdAt,
    Value<int>? rowid,
  }) {
    return PurchasesCompanion(
      id: id ?? this.id,
      operationKey: operationKey ?? this.operationKey,
      supplierId: supplierId ?? this.supplierId,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      invoiceRef: invoiceRef ?? this.invoiceRef,
      subtotalCop4: subtotalCop4 ?? this.subtotalCop4,
      additionalCostsCop4: additionalCostsCop4 ?? this.additionalCostsCop4,
      additionalCostAllocation:
          additionalCostAllocation ?? this.additionalCostAllocation,
      totalCop4: totalCop4 ?? this.totalCop4,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      notes: notes ?? this.notes,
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
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<String>(purchaseDate.value);
    }
    if (invoiceRef.present) {
      map['invoice_ref'] = Variable<String>(invoiceRef.value);
    }
    if (subtotalCop4.present) {
      map['subtotal_cop4'] = Variable<int>(subtotalCop4.value);
    }
    if (additionalCostsCop4.present) {
      map['additional_costs_cop4'] = Variable<int>(additionalCostsCop4.value);
    }
    if (additionalCostAllocation.present) {
      map['additional_cost_allocation'] = Variable<String>(
        additionalCostAllocation.value,
      );
    }
    if (totalCop4.present) {
      map['total_cop4'] = Variable<int>(totalCop4.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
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
    return (StringBuffer('PurchasesCompanion(')
          ..write('id: $id, ')
          ..write('operationKey: $operationKey, ')
          ..write('supplierId: $supplierId, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('invoiceRef: $invoiceRef, ')
          ..write('subtotalCop4: $subtotalCop4, ')
          ..write('additionalCostsCop4: $additionalCostsCop4, ')
          ..write('additionalCostAllocation: $additionalCostAllocation, ')
          ..write('totalCop4: $totalCop4, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PurchaseItemsTable extends PurchaseItems
    with TableInfo<$PurchaseItemsTable, PurchaseItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PurchaseItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchaseIdMeta = const VerificationMeta(
    'purchaseId',
  );
  @override
  late final GeneratedColumn<String> purchaseId = GeneratedColumn<String>(
    'purchase_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES purchases (id)',
    ),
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
  static const VerificationMeta _presentationIdMeta = const VerificationMeta(
    'presentationId',
  );
  @override
  late final GeneratedColumn<String> presentationId = GeneratedColumn<String>(
    'presentation_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES product_presentations (id)',
    ),
  );
  static const VerificationMeta _presentationNameSnapshotMeta =
      const VerificationMeta('presentationNameSnapshot');
  @override
  late final GeneratedColumn<String> presentationNameSnapshot =
      GeneratedColumn<String>(
        'presentation_name_snapshot',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _presentationQtyMilliMeta =
      const VerificationMeta('presentationQtyMilli');
  @override
  late final GeneratedColumn<int> presentationQtyMilli = GeneratedColumn<int>(
    'presentation_qty_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _totalBaseUnitsMilliMeta =
      const VerificationMeta('totalBaseUnitsMilli');
  @override
  late final GeneratedColumn<int> totalBaseUnitsMilli = GeneratedColumn<int>(
    'total_base_units_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lineCostCop4Meta = const VerificationMeta(
    'lineCostCop4',
  );
  @override
  late final GeneratedColumn<int> lineCostCop4 = GeneratedColumn<int>(
    'line_cost_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _allocatedExtraCostCop4Meta =
      const VerificationMeta('allocatedExtraCostCop4');
  @override
  late final GeneratedColumn<int> allocatedExtraCostCop4 = GeneratedColumn<int>(
    'allocated_extra_cost_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _computedUnitCostCop4Meta =
      const VerificationMeta('computedUnitCostCop4');
  @override
  late final GeneratedColumn<int> computedUnitCostCop4 = GeneratedColumn<int>(
    'computed_unit_cost_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    purchaseId,
    productId,
    presentationId,
    presentationNameSnapshot,
    presentationQtyMilli,
    unitsPerPresentationMilli,
    totalBaseUnitsMilli,
    lineCostCop4,
    allocatedExtraCostCop4,
    computedUnitCostCop4,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'purchase_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<PurchaseItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('purchase_id')) {
      context.handle(
        _purchaseIdMeta,
        purchaseId.isAcceptableOrUnknown(data['purchase_id']!, _purchaseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_purchaseIdMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('presentation_id')) {
      context.handle(
        _presentationIdMeta,
        presentationId.isAcceptableOrUnknown(
          data['presentation_id']!,
          _presentationIdMeta,
        ),
      );
    }
    if (data.containsKey('presentation_name_snapshot')) {
      context.handle(
        _presentationNameSnapshotMeta,
        presentationNameSnapshot.isAcceptableOrUnknown(
          data['presentation_name_snapshot']!,
          _presentationNameSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('presentation_qty_milli')) {
      context.handle(
        _presentationQtyMilliMeta,
        presentationQtyMilli.isAcceptableOrUnknown(
          data['presentation_qty_milli']!,
          _presentationQtyMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_presentationQtyMilliMeta);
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
    if (data.containsKey('total_base_units_milli')) {
      context.handle(
        _totalBaseUnitsMilliMeta,
        totalBaseUnitsMilli.isAcceptableOrUnknown(
          data['total_base_units_milli']!,
          _totalBaseUnitsMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalBaseUnitsMilliMeta);
    }
    if (data.containsKey('line_cost_cop4')) {
      context.handle(
        _lineCostCop4Meta,
        lineCostCop4.isAcceptableOrUnknown(
          data['line_cost_cop4']!,
          _lineCostCop4Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lineCostCop4Meta);
    }
    if (data.containsKey('allocated_extra_cost_cop4')) {
      context.handle(
        _allocatedExtraCostCop4Meta,
        allocatedExtraCostCop4.isAcceptableOrUnknown(
          data['allocated_extra_cost_cop4']!,
          _allocatedExtraCostCop4Meta,
        ),
      );
    }
    if (data.containsKey('computed_unit_cost_cop4')) {
      context.handle(
        _computedUnitCostCop4Meta,
        computedUnitCostCop4.isAcceptableOrUnknown(
          data['computed_unit_cost_cop4']!,
          _computedUnitCostCop4Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_computedUnitCostCop4Meta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PurchaseItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PurchaseItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      purchaseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purchase_id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      )!,
      presentationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}presentation_id'],
      ),
      presentationNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}presentation_name_snapshot'],
      ),
      presentationQtyMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}presentation_qty_milli'],
      )!,
      unitsPerPresentationMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}units_per_presentation_milli'],
      )!,
      totalBaseUnitsMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_base_units_milli'],
      )!,
      lineCostCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}line_cost_cop4'],
      )!,
      allocatedExtraCostCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}allocated_extra_cost_cop4'],
      )!,
      computedUnitCostCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}computed_unit_cost_cop4'],
      )!,
    );
  }

  @override
  $PurchaseItemsTable createAlias(String alias) {
    return $PurchaseItemsTable(attachedDatabase, alias);
  }
}

class PurchaseItem extends DataClass implements Insertable<PurchaseItem> {
  final String id;
  final String purchaseId;
  final String productId;
  final String? presentationId;
  final String? presentationNameSnapshot;
  final int presentationQtyMilli;
  final int unitsPerPresentationMilli;
  final int totalBaseUnitsMilli;
  final int lineCostCop4;
  final int allocatedExtraCostCop4;
  final int computedUnitCostCop4;
  const PurchaseItem({
    required this.id,
    required this.purchaseId,
    required this.productId,
    this.presentationId,
    this.presentationNameSnapshot,
    required this.presentationQtyMilli,
    required this.unitsPerPresentationMilli,
    required this.totalBaseUnitsMilli,
    required this.lineCostCop4,
    required this.allocatedExtraCostCop4,
    required this.computedUnitCostCop4,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['purchase_id'] = Variable<String>(purchaseId);
    map['product_id'] = Variable<String>(productId);
    if (!nullToAbsent || presentationId != null) {
      map['presentation_id'] = Variable<String>(presentationId);
    }
    if (!nullToAbsent || presentationNameSnapshot != null) {
      map['presentation_name_snapshot'] = Variable<String>(
        presentationNameSnapshot,
      );
    }
    map['presentation_qty_milli'] = Variable<int>(presentationQtyMilli);
    map['units_per_presentation_milli'] = Variable<int>(
      unitsPerPresentationMilli,
    );
    map['total_base_units_milli'] = Variable<int>(totalBaseUnitsMilli);
    map['line_cost_cop4'] = Variable<int>(lineCostCop4);
    map['allocated_extra_cost_cop4'] = Variable<int>(allocatedExtraCostCop4);
    map['computed_unit_cost_cop4'] = Variable<int>(computedUnitCostCop4);
    return map;
  }

  PurchaseItemsCompanion toCompanion(bool nullToAbsent) {
    return PurchaseItemsCompanion(
      id: Value(id),
      purchaseId: Value(purchaseId),
      productId: Value(productId),
      presentationId: presentationId == null && nullToAbsent
          ? const Value.absent()
          : Value(presentationId),
      presentationNameSnapshot: presentationNameSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(presentationNameSnapshot),
      presentationQtyMilli: Value(presentationQtyMilli),
      unitsPerPresentationMilli: Value(unitsPerPresentationMilli),
      totalBaseUnitsMilli: Value(totalBaseUnitsMilli),
      lineCostCop4: Value(lineCostCop4),
      allocatedExtraCostCop4: Value(allocatedExtraCostCop4),
      computedUnitCostCop4: Value(computedUnitCostCop4),
    );
  }

  factory PurchaseItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PurchaseItem(
      id: serializer.fromJson<String>(json['id']),
      purchaseId: serializer.fromJson<String>(json['purchaseId']),
      productId: serializer.fromJson<String>(json['productId']),
      presentationId: serializer.fromJson<String?>(json['presentationId']),
      presentationNameSnapshot: serializer.fromJson<String?>(
        json['presentationNameSnapshot'],
      ),
      presentationQtyMilli: serializer.fromJson<int>(
        json['presentationQtyMilli'],
      ),
      unitsPerPresentationMilli: serializer.fromJson<int>(
        json['unitsPerPresentationMilli'],
      ),
      totalBaseUnitsMilli: serializer.fromJson<int>(
        json['totalBaseUnitsMilli'],
      ),
      lineCostCop4: serializer.fromJson<int>(json['lineCostCop4']),
      allocatedExtraCostCop4: serializer.fromJson<int>(
        json['allocatedExtraCostCop4'],
      ),
      computedUnitCostCop4: serializer.fromJson<int>(
        json['computedUnitCostCop4'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'purchaseId': serializer.toJson<String>(purchaseId),
      'productId': serializer.toJson<String>(productId),
      'presentationId': serializer.toJson<String?>(presentationId),
      'presentationNameSnapshot': serializer.toJson<String?>(
        presentationNameSnapshot,
      ),
      'presentationQtyMilli': serializer.toJson<int>(presentationQtyMilli),
      'unitsPerPresentationMilli': serializer.toJson<int>(
        unitsPerPresentationMilli,
      ),
      'totalBaseUnitsMilli': serializer.toJson<int>(totalBaseUnitsMilli),
      'lineCostCop4': serializer.toJson<int>(lineCostCop4),
      'allocatedExtraCostCop4': serializer.toJson<int>(allocatedExtraCostCop4),
      'computedUnitCostCop4': serializer.toJson<int>(computedUnitCostCop4),
    };
  }

  PurchaseItem copyWith({
    String? id,
    String? purchaseId,
    String? productId,
    Value<String?> presentationId = const Value.absent(),
    Value<String?> presentationNameSnapshot = const Value.absent(),
    int? presentationQtyMilli,
    int? unitsPerPresentationMilli,
    int? totalBaseUnitsMilli,
    int? lineCostCop4,
    int? allocatedExtraCostCop4,
    int? computedUnitCostCop4,
  }) => PurchaseItem(
    id: id ?? this.id,
    purchaseId: purchaseId ?? this.purchaseId,
    productId: productId ?? this.productId,
    presentationId: presentationId.present
        ? presentationId.value
        : this.presentationId,
    presentationNameSnapshot: presentationNameSnapshot.present
        ? presentationNameSnapshot.value
        : this.presentationNameSnapshot,
    presentationQtyMilli: presentationQtyMilli ?? this.presentationQtyMilli,
    unitsPerPresentationMilli:
        unitsPerPresentationMilli ?? this.unitsPerPresentationMilli,
    totalBaseUnitsMilli: totalBaseUnitsMilli ?? this.totalBaseUnitsMilli,
    lineCostCop4: lineCostCop4 ?? this.lineCostCop4,
    allocatedExtraCostCop4:
        allocatedExtraCostCop4 ?? this.allocatedExtraCostCop4,
    computedUnitCostCop4: computedUnitCostCop4 ?? this.computedUnitCostCop4,
  );
  PurchaseItem copyWithCompanion(PurchaseItemsCompanion data) {
    return PurchaseItem(
      id: data.id.present ? data.id.value : this.id,
      purchaseId: data.purchaseId.present
          ? data.purchaseId.value
          : this.purchaseId,
      productId: data.productId.present ? data.productId.value : this.productId,
      presentationId: data.presentationId.present
          ? data.presentationId.value
          : this.presentationId,
      presentationNameSnapshot: data.presentationNameSnapshot.present
          ? data.presentationNameSnapshot.value
          : this.presentationNameSnapshot,
      presentationQtyMilli: data.presentationQtyMilli.present
          ? data.presentationQtyMilli.value
          : this.presentationQtyMilli,
      unitsPerPresentationMilli: data.unitsPerPresentationMilli.present
          ? data.unitsPerPresentationMilli.value
          : this.unitsPerPresentationMilli,
      totalBaseUnitsMilli: data.totalBaseUnitsMilli.present
          ? data.totalBaseUnitsMilli.value
          : this.totalBaseUnitsMilli,
      lineCostCop4: data.lineCostCop4.present
          ? data.lineCostCop4.value
          : this.lineCostCop4,
      allocatedExtraCostCop4: data.allocatedExtraCostCop4.present
          ? data.allocatedExtraCostCop4.value
          : this.allocatedExtraCostCop4,
      computedUnitCostCop4: data.computedUnitCostCop4.present
          ? data.computedUnitCostCop4.value
          : this.computedUnitCostCop4,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PurchaseItem(')
          ..write('id: $id, ')
          ..write('purchaseId: $purchaseId, ')
          ..write('productId: $productId, ')
          ..write('presentationId: $presentationId, ')
          ..write('presentationNameSnapshot: $presentationNameSnapshot, ')
          ..write('presentationQtyMilli: $presentationQtyMilli, ')
          ..write('unitsPerPresentationMilli: $unitsPerPresentationMilli, ')
          ..write('totalBaseUnitsMilli: $totalBaseUnitsMilli, ')
          ..write('lineCostCop4: $lineCostCop4, ')
          ..write('allocatedExtraCostCop4: $allocatedExtraCostCop4, ')
          ..write('computedUnitCostCop4: $computedUnitCostCop4')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    purchaseId,
    productId,
    presentationId,
    presentationNameSnapshot,
    presentationQtyMilli,
    unitsPerPresentationMilli,
    totalBaseUnitsMilli,
    lineCostCop4,
    allocatedExtraCostCop4,
    computedUnitCostCop4,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PurchaseItem &&
          other.id == this.id &&
          other.purchaseId == this.purchaseId &&
          other.productId == this.productId &&
          other.presentationId == this.presentationId &&
          other.presentationNameSnapshot == this.presentationNameSnapshot &&
          other.presentationQtyMilli == this.presentationQtyMilli &&
          other.unitsPerPresentationMilli == this.unitsPerPresentationMilli &&
          other.totalBaseUnitsMilli == this.totalBaseUnitsMilli &&
          other.lineCostCop4 == this.lineCostCop4 &&
          other.allocatedExtraCostCop4 == this.allocatedExtraCostCop4 &&
          other.computedUnitCostCop4 == this.computedUnitCostCop4);
}

class PurchaseItemsCompanion extends UpdateCompanion<PurchaseItem> {
  final Value<String> id;
  final Value<String> purchaseId;
  final Value<String> productId;
  final Value<String?> presentationId;
  final Value<String?> presentationNameSnapshot;
  final Value<int> presentationQtyMilli;
  final Value<int> unitsPerPresentationMilli;
  final Value<int> totalBaseUnitsMilli;
  final Value<int> lineCostCop4;
  final Value<int> allocatedExtraCostCop4;
  final Value<int> computedUnitCostCop4;
  final Value<int> rowid;
  const PurchaseItemsCompanion({
    this.id = const Value.absent(),
    this.purchaseId = const Value.absent(),
    this.productId = const Value.absent(),
    this.presentationId = const Value.absent(),
    this.presentationNameSnapshot = const Value.absent(),
    this.presentationQtyMilli = const Value.absent(),
    this.unitsPerPresentationMilli = const Value.absent(),
    this.totalBaseUnitsMilli = const Value.absent(),
    this.lineCostCop4 = const Value.absent(),
    this.allocatedExtraCostCop4 = const Value.absent(),
    this.computedUnitCostCop4 = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PurchaseItemsCompanion.insert({
    required String id,
    required String purchaseId,
    required String productId,
    this.presentationId = const Value.absent(),
    this.presentationNameSnapshot = const Value.absent(),
    required int presentationQtyMilli,
    required int unitsPerPresentationMilli,
    required int totalBaseUnitsMilli,
    required int lineCostCop4,
    this.allocatedExtraCostCop4 = const Value.absent(),
    required int computedUnitCostCop4,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       purchaseId = Value(purchaseId),
       productId = Value(productId),
       presentationQtyMilli = Value(presentationQtyMilli),
       unitsPerPresentationMilli = Value(unitsPerPresentationMilli),
       totalBaseUnitsMilli = Value(totalBaseUnitsMilli),
       lineCostCop4 = Value(lineCostCop4),
       computedUnitCostCop4 = Value(computedUnitCostCop4);
  static Insertable<PurchaseItem> custom({
    Expression<String>? id,
    Expression<String>? purchaseId,
    Expression<String>? productId,
    Expression<String>? presentationId,
    Expression<String>? presentationNameSnapshot,
    Expression<int>? presentationQtyMilli,
    Expression<int>? unitsPerPresentationMilli,
    Expression<int>? totalBaseUnitsMilli,
    Expression<int>? lineCostCop4,
    Expression<int>? allocatedExtraCostCop4,
    Expression<int>? computedUnitCostCop4,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (purchaseId != null) 'purchase_id': purchaseId,
      if (productId != null) 'product_id': productId,
      if (presentationId != null) 'presentation_id': presentationId,
      if (presentationNameSnapshot != null)
        'presentation_name_snapshot': presentationNameSnapshot,
      if (presentationQtyMilli != null)
        'presentation_qty_milli': presentationQtyMilli,
      if (unitsPerPresentationMilli != null)
        'units_per_presentation_milli': unitsPerPresentationMilli,
      if (totalBaseUnitsMilli != null)
        'total_base_units_milli': totalBaseUnitsMilli,
      if (lineCostCop4 != null) 'line_cost_cop4': lineCostCop4,
      if (allocatedExtraCostCop4 != null)
        'allocated_extra_cost_cop4': allocatedExtraCostCop4,
      if (computedUnitCostCop4 != null)
        'computed_unit_cost_cop4': computedUnitCostCop4,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PurchaseItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? purchaseId,
    Value<String>? productId,
    Value<String?>? presentationId,
    Value<String?>? presentationNameSnapshot,
    Value<int>? presentationQtyMilli,
    Value<int>? unitsPerPresentationMilli,
    Value<int>? totalBaseUnitsMilli,
    Value<int>? lineCostCop4,
    Value<int>? allocatedExtraCostCop4,
    Value<int>? computedUnitCostCop4,
    Value<int>? rowid,
  }) {
    return PurchaseItemsCompanion(
      id: id ?? this.id,
      purchaseId: purchaseId ?? this.purchaseId,
      productId: productId ?? this.productId,
      presentationId: presentationId ?? this.presentationId,
      presentationNameSnapshot:
          presentationNameSnapshot ?? this.presentationNameSnapshot,
      presentationQtyMilli: presentationQtyMilli ?? this.presentationQtyMilli,
      unitsPerPresentationMilli:
          unitsPerPresentationMilli ?? this.unitsPerPresentationMilli,
      totalBaseUnitsMilli: totalBaseUnitsMilli ?? this.totalBaseUnitsMilli,
      lineCostCop4: lineCostCop4 ?? this.lineCostCop4,
      allocatedExtraCostCop4:
          allocatedExtraCostCop4 ?? this.allocatedExtraCostCop4,
      computedUnitCostCop4: computedUnitCostCop4 ?? this.computedUnitCostCop4,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (purchaseId.present) {
      map['purchase_id'] = Variable<String>(purchaseId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (presentationId.present) {
      map['presentation_id'] = Variable<String>(presentationId.value);
    }
    if (presentationNameSnapshot.present) {
      map['presentation_name_snapshot'] = Variable<String>(
        presentationNameSnapshot.value,
      );
    }
    if (presentationQtyMilli.present) {
      map['presentation_qty_milli'] = Variable<int>(presentationQtyMilli.value);
    }
    if (unitsPerPresentationMilli.present) {
      map['units_per_presentation_milli'] = Variable<int>(
        unitsPerPresentationMilli.value,
      );
    }
    if (totalBaseUnitsMilli.present) {
      map['total_base_units_milli'] = Variable<int>(totalBaseUnitsMilli.value);
    }
    if (lineCostCop4.present) {
      map['line_cost_cop4'] = Variable<int>(lineCostCop4.value);
    }
    if (allocatedExtraCostCop4.present) {
      map['allocated_extra_cost_cop4'] = Variable<int>(
        allocatedExtraCostCop4.value,
      );
    }
    if (computedUnitCostCop4.present) {
      map['computed_unit_cost_cop4'] = Variable<int>(
        computedUnitCostCop4.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PurchaseItemsCompanion(')
          ..write('id: $id, ')
          ..write('purchaseId: $purchaseId, ')
          ..write('productId: $productId, ')
          ..write('presentationId: $presentationId, ')
          ..write('presentationNameSnapshot: $presentationNameSnapshot, ')
          ..write('presentationQtyMilli: $presentationQtyMilli, ')
          ..write('unitsPerPresentationMilli: $unitsPerPresentationMilli, ')
          ..write('totalBaseUnitsMilli: $totalBaseUnitsMilli, ')
          ..write('lineCostCop4: $lineCostCop4, ')
          ..write('allocatedExtraCostCop4: $allocatedExtraCostCop4, ')
          ..write('computedUnitCostCop4: $computedUnitCostCop4, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShoppingListItemsTable extends ShoppingListItems
    with TableInfo<$ShoppingListItemsTable, ShoppingListItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShoppingListItemsTable(this.attachedDatabase, [this._alias]);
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id)',
    ),
  );
  static const VerificationMeta _customItemNameMeta = const VerificationMeta(
    'customItemName',
  );
  @override
  late final GeneratedColumn<String> customItemName = GeneratedColumn<String>(
    'custom_item_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _presentationIdMeta = const VerificationMeta(
    'presentationId',
  );
  @override
  late final GeneratedColumn<String> presentationId = GeneratedColumn<String>(
    'presentation_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES product_presentations (id)',
    ),
  );
  static const VerificationMeta _plannedQtyMilliMeta = const VerificationMeta(
    'plannedQtyMilli',
  );
  @override
  late final GeneratedColumn<int> plannedQtyMilli = GeneratedColumn<int>(
    'planned_qty_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estimatedLineCostCop4Meta =
      const VerificationMeta('estimatedLineCostCop4');
  @override
  late final GeneratedColumn<int> estimatedLineCostCop4 = GeneratedColumn<int>(
    'estimated_line_cost_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PLANNED'),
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
    customItemName,
    presentationId,
    plannedQtyMilli,
    estimatedLineCostCop4,
    status,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shopping_list_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShoppingListItem> instance, {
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
    }
    if (data.containsKey('custom_item_name')) {
      context.handle(
        _customItemNameMeta,
        customItemName.isAcceptableOrUnknown(
          data['custom_item_name']!,
          _customItemNameMeta,
        ),
      );
    }
    if (data.containsKey('presentation_id')) {
      context.handle(
        _presentationIdMeta,
        presentationId.isAcceptableOrUnknown(
          data['presentation_id']!,
          _presentationIdMeta,
        ),
      );
    }
    if (data.containsKey('planned_qty_milli')) {
      context.handle(
        _plannedQtyMilliMeta,
        plannedQtyMilli.isAcceptableOrUnknown(
          data['planned_qty_milli']!,
          _plannedQtyMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_plannedQtyMilliMeta);
    }
    if (data.containsKey('estimated_line_cost_cop4')) {
      context.handle(
        _estimatedLineCostCop4Meta,
        estimatedLineCostCop4.isAcceptableOrUnknown(
          data['estimated_line_cost_cop4']!,
          _estimatedLineCostCop4Meta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
  ShoppingListItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShoppingListItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      ),
      customItemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_item_name'],
      ),
      presentationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}presentation_id'],
      ),
      plannedQtyMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}planned_qty_milli'],
      )!,
      estimatedLineCostCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estimated_line_cost_cop4'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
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
  $ShoppingListItemsTable createAlias(String alias) {
    return $ShoppingListItemsTable(attachedDatabase, alias);
  }
}

class ShoppingListItem extends DataClass
    implements Insertable<ShoppingListItem> {
  final String id;
  final String? productId;
  final String? customItemName;
  final String? presentationId;
  final int plannedQtyMilli;
  final int estimatedLineCostCop4;
  final String status;
  final String? notes;
  final String createdAt;
  final String updatedAt;
  const ShoppingListItem({
    required this.id,
    this.productId,
    this.customItemName,
    this.presentationId,
    required this.plannedQtyMilli,
    required this.estimatedLineCostCop4,
    required this.status,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || productId != null) {
      map['product_id'] = Variable<String>(productId);
    }
    if (!nullToAbsent || customItemName != null) {
      map['custom_item_name'] = Variable<String>(customItemName);
    }
    if (!nullToAbsent || presentationId != null) {
      map['presentation_id'] = Variable<String>(presentationId);
    }
    map['planned_qty_milli'] = Variable<int>(plannedQtyMilli);
    map['estimated_line_cost_cop4'] = Variable<int>(estimatedLineCostCop4);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  ShoppingListItemsCompanion toCompanion(bool nullToAbsent) {
    return ShoppingListItemsCompanion(
      id: Value(id),
      productId: productId == null && nullToAbsent
          ? const Value.absent()
          : Value(productId),
      customItemName: customItemName == null && nullToAbsent
          ? const Value.absent()
          : Value(customItemName),
      presentationId: presentationId == null && nullToAbsent
          ? const Value.absent()
          : Value(presentationId),
      plannedQtyMilli: Value(plannedQtyMilli),
      estimatedLineCostCop4: Value(estimatedLineCostCop4),
      status: Value(status),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ShoppingListItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShoppingListItem(
      id: serializer.fromJson<String>(json['id']),
      productId: serializer.fromJson<String?>(json['productId']),
      customItemName: serializer.fromJson<String?>(json['customItemName']),
      presentationId: serializer.fromJson<String?>(json['presentationId']),
      plannedQtyMilli: serializer.fromJson<int>(json['plannedQtyMilli']),
      estimatedLineCostCop4: serializer.fromJson<int>(
        json['estimatedLineCostCop4'],
      ),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'productId': serializer.toJson<String?>(productId),
      'customItemName': serializer.toJson<String?>(customItemName),
      'presentationId': serializer.toJson<String?>(presentationId),
      'plannedQtyMilli': serializer.toJson<int>(plannedQtyMilli),
      'estimatedLineCostCop4': serializer.toJson<int>(estimatedLineCostCop4),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  ShoppingListItem copyWith({
    String? id,
    Value<String?> productId = const Value.absent(),
    Value<String?> customItemName = const Value.absent(),
    Value<String?> presentationId = const Value.absent(),
    int? plannedQtyMilli,
    int? estimatedLineCostCop4,
    String? status,
    Value<String?> notes = const Value.absent(),
    String? createdAt,
    String? updatedAt,
  }) => ShoppingListItem(
    id: id ?? this.id,
    productId: productId.present ? productId.value : this.productId,
    customItemName: customItemName.present
        ? customItemName.value
        : this.customItemName,
    presentationId: presentationId.present
        ? presentationId.value
        : this.presentationId,
    plannedQtyMilli: plannedQtyMilli ?? this.plannedQtyMilli,
    estimatedLineCostCop4: estimatedLineCostCop4 ?? this.estimatedLineCostCop4,
    status: status ?? this.status,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ShoppingListItem copyWithCompanion(ShoppingListItemsCompanion data) {
    return ShoppingListItem(
      id: data.id.present ? data.id.value : this.id,
      productId: data.productId.present ? data.productId.value : this.productId,
      customItemName: data.customItemName.present
          ? data.customItemName.value
          : this.customItemName,
      presentationId: data.presentationId.present
          ? data.presentationId.value
          : this.presentationId,
      plannedQtyMilli: data.plannedQtyMilli.present
          ? data.plannedQtyMilli.value
          : this.plannedQtyMilli,
      estimatedLineCostCop4: data.estimatedLineCostCop4.present
          ? data.estimatedLineCostCop4.value
          : this.estimatedLineCostCop4,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShoppingListItem(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('customItemName: $customItemName, ')
          ..write('presentationId: $presentationId, ')
          ..write('plannedQtyMilli: $plannedQtyMilli, ')
          ..write('estimatedLineCostCop4: $estimatedLineCostCop4, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    productId,
    customItemName,
    presentationId,
    plannedQtyMilli,
    estimatedLineCostCop4,
    status,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShoppingListItem &&
          other.id == this.id &&
          other.productId == this.productId &&
          other.customItemName == this.customItemName &&
          other.presentationId == this.presentationId &&
          other.plannedQtyMilli == this.plannedQtyMilli &&
          other.estimatedLineCostCop4 == this.estimatedLineCostCop4 &&
          other.status == this.status &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ShoppingListItemsCompanion extends UpdateCompanion<ShoppingListItem> {
  final Value<String> id;
  final Value<String?> productId;
  final Value<String?> customItemName;
  final Value<String?> presentationId;
  final Value<int> plannedQtyMilli;
  final Value<int> estimatedLineCostCop4;
  final Value<String> status;
  final Value<String?> notes;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const ShoppingListItemsCompanion({
    this.id = const Value.absent(),
    this.productId = const Value.absent(),
    this.customItemName = const Value.absent(),
    this.presentationId = const Value.absent(),
    this.plannedQtyMilli = const Value.absent(),
    this.estimatedLineCostCop4 = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShoppingListItemsCompanion.insert({
    required String id,
    this.productId = const Value.absent(),
    this.customItemName = const Value.absent(),
    this.presentationId = const Value.absent(),
    required int plannedQtyMilli,
    this.estimatedLineCostCop4 = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       plannedQtyMilli = Value(plannedQtyMilli),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ShoppingListItem> custom({
    Expression<String>? id,
    Expression<String>? productId,
    Expression<String>? customItemName,
    Expression<String>? presentationId,
    Expression<int>? plannedQtyMilli,
    Expression<int>? estimatedLineCostCop4,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (productId != null) 'product_id': productId,
      if (customItemName != null) 'custom_item_name': customItemName,
      if (presentationId != null) 'presentation_id': presentationId,
      if (plannedQtyMilli != null) 'planned_qty_milli': plannedQtyMilli,
      if (estimatedLineCostCop4 != null)
        'estimated_line_cost_cop4': estimatedLineCostCop4,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShoppingListItemsCompanion copyWith({
    Value<String>? id,
    Value<String?>? productId,
    Value<String?>? customItemName,
    Value<String?>? presentationId,
    Value<int>? plannedQtyMilli,
    Value<int>? estimatedLineCostCop4,
    Value<String>? status,
    Value<String?>? notes,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return ShoppingListItemsCompanion(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      customItemName: customItemName ?? this.customItemName,
      presentationId: presentationId ?? this.presentationId,
      plannedQtyMilli: plannedQtyMilli ?? this.plannedQtyMilli,
      estimatedLineCostCop4:
          estimatedLineCostCop4 ?? this.estimatedLineCostCop4,
      status: status ?? this.status,
      notes: notes ?? this.notes,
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
    if (customItemName.present) {
      map['custom_item_name'] = Variable<String>(customItemName.value);
    }
    if (presentationId.present) {
      map['presentation_id'] = Variable<String>(presentationId.value);
    }
    if (plannedQtyMilli.present) {
      map['planned_qty_milli'] = Variable<int>(plannedQtyMilli.value);
    }
    if (estimatedLineCostCop4.present) {
      map['estimated_line_cost_cop4'] = Variable<int>(
        estimatedLineCostCop4.value,
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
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
    return (StringBuffer('ShoppingListItemsCompanion(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('customItemName: $customItemName, ')
          ..write('presentationId: $presentationId, ')
          ..write('plannedQtyMilli: $plannedQtyMilli, ')
          ..write('estimatedLineCostCop4: $estimatedLineCostCop4, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MoneyMovementsTable extends MoneyMovements
    with TableInfo<$MoneyMovementsTable, MoneyMovement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MoneyMovementsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _movementTimestampMeta = const VerificationMeta(
    'movementTimestamp',
  );
  @override
  late final GeneratedColumn<String> movementTimestamp =
      GeneratedColumn<String>(
        'movement_timestamp',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _accountMeta = const VerificationMeta(
    'account',
  );
  @override
  late final GeneratedColumn<String> account = GeneratedColumn<String>(
    'account',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _directionMeta = const VerificationMeta(
    'direction',
  );
  @override
  late final GeneratedColumn<String> direction = GeneratedColumn<String>(
    'direction',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountCop4Meta = const VerificationMeta(
    'amountCop4',
  );
  @override
  late final GeneratedColumn<int> amountCop4 = GeneratedColumn<int>(
    'amount_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _transferGroupIdMeta = const VerificationMeta(
    'transferGroupId',
  );
  @override
  late final GeneratedColumn<String> transferGroupId = GeneratedColumn<String>(
    'transfer_group_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isReconciledMeta = const VerificationMeta(
    'isReconciled',
  );
  @override
  late final GeneratedColumn<bool> isReconciled = GeneratedColumn<bool>(
    'is_reconciled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_reconciled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
    movementDate,
    movementTimestamp,
    account,
    direction,
    category,
    amountCop4,
    referenceType,
    referenceId,
    transferGroupId,
    isReconciled,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'money_movements';
  @override
  VerificationContext validateIntegrity(
    Insertable<MoneyMovement> instance, {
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
    if (data.containsKey('movement_timestamp')) {
      context.handle(
        _movementTimestampMeta,
        movementTimestamp.isAcceptableOrUnknown(
          data['movement_timestamp']!,
          _movementTimestampMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_movementTimestampMeta);
    }
    if (data.containsKey('account')) {
      context.handle(
        _accountMeta,
        account.isAcceptableOrUnknown(data['account']!, _accountMeta),
      );
    } else if (isInserting) {
      context.missing(_accountMeta);
    }
    if (data.containsKey('direction')) {
      context.handle(
        _directionMeta,
        direction.isAcceptableOrUnknown(data['direction']!, _directionMeta),
      );
    } else if (isInserting) {
      context.missing(_directionMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('amount_cop4')) {
      context.handle(
        _amountCop4Meta,
        amountCop4.isAcceptableOrUnknown(data['amount_cop4']!, _amountCop4Meta),
      );
    } else if (isInserting) {
      context.missing(_amountCop4Meta);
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
    if (data.containsKey('transfer_group_id')) {
      context.handle(
        _transferGroupIdMeta,
        transferGroupId.isAcceptableOrUnknown(
          data['transfer_group_id']!,
          _transferGroupIdMeta,
        ),
      );
    }
    if (data.containsKey('is_reconciled')) {
      context.handle(
        _isReconciledMeta,
        isReconciled.isAcceptableOrUnknown(
          data['is_reconciled']!,
          _isReconciledMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
  MoneyMovement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MoneyMovement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      operationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_key'],
      )!,
      movementDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}movement_date'],
      )!,
      movementTimestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}movement_timestamp'],
      )!,
      account: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account'],
      )!,
      direction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direction'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      amountCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_cop4'],
      )!,
      referenceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_type'],
      ),
      referenceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_id'],
      ),
      transferGroupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transfer_group_id'],
      ),
      isReconciled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_reconciled'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MoneyMovementsTable createAlias(String alias) {
    return $MoneyMovementsTable(attachedDatabase, alias);
  }
}

class MoneyMovement extends DataClass implements Insertable<MoneyMovement> {
  final String id;
  final String operationKey;
  final String movementDate;
  final String movementTimestamp;
  final String account;
  final String direction;
  final String category;
  final int amountCop4;
  final String? referenceType;
  final String? referenceId;
  final String? transferGroupId;
  final bool isReconciled;
  final String? notes;
  final String createdAt;
  const MoneyMovement({
    required this.id,
    required this.operationKey,
    required this.movementDate,
    required this.movementTimestamp,
    required this.account,
    required this.direction,
    required this.category,
    required this.amountCop4,
    this.referenceType,
    this.referenceId,
    this.transferGroupId,
    required this.isReconciled,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['operation_key'] = Variable<String>(operationKey);
    map['movement_date'] = Variable<String>(movementDate);
    map['movement_timestamp'] = Variable<String>(movementTimestamp);
    map['account'] = Variable<String>(account);
    map['direction'] = Variable<String>(direction);
    map['category'] = Variable<String>(category);
    map['amount_cop4'] = Variable<int>(amountCop4);
    if (!nullToAbsent || referenceType != null) {
      map['reference_type'] = Variable<String>(referenceType);
    }
    if (!nullToAbsent || referenceId != null) {
      map['reference_id'] = Variable<String>(referenceId);
    }
    if (!nullToAbsent || transferGroupId != null) {
      map['transfer_group_id'] = Variable<String>(transferGroupId);
    }
    map['is_reconciled'] = Variable<bool>(isReconciled);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  MoneyMovementsCompanion toCompanion(bool nullToAbsent) {
    return MoneyMovementsCompanion(
      id: Value(id),
      operationKey: Value(operationKey),
      movementDate: Value(movementDate),
      movementTimestamp: Value(movementTimestamp),
      account: Value(account),
      direction: Value(direction),
      category: Value(category),
      amountCop4: Value(amountCop4),
      referenceType: referenceType == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceType),
      referenceId: referenceId == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceId),
      transferGroupId: transferGroupId == null && nullToAbsent
          ? const Value.absent()
          : Value(transferGroupId),
      isReconciled: Value(isReconciled),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory MoneyMovement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MoneyMovement(
      id: serializer.fromJson<String>(json['id']),
      operationKey: serializer.fromJson<String>(json['operationKey']),
      movementDate: serializer.fromJson<String>(json['movementDate']),
      movementTimestamp: serializer.fromJson<String>(json['movementTimestamp']),
      account: serializer.fromJson<String>(json['account']),
      direction: serializer.fromJson<String>(json['direction']),
      category: serializer.fromJson<String>(json['category']),
      amountCop4: serializer.fromJson<int>(json['amountCop4']),
      referenceType: serializer.fromJson<String?>(json['referenceType']),
      referenceId: serializer.fromJson<String?>(json['referenceId']),
      transferGroupId: serializer.fromJson<String?>(json['transferGroupId']),
      isReconciled: serializer.fromJson<bool>(json['isReconciled']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'operationKey': serializer.toJson<String>(operationKey),
      'movementDate': serializer.toJson<String>(movementDate),
      'movementTimestamp': serializer.toJson<String>(movementTimestamp),
      'account': serializer.toJson<String>(account),
      'direction': serializer.toJson<String>(direction),
      'category': serializer.toJson<String>(category),
      'amountCop4': serializer.toJson<int>(amountCop4),
      'referenceType': serializer.toJson<String?>(referenceType),
      'referenceId': serializer.toJson<String?>(referenceId),
      'transferGroupId': serializer.toJson<String?>(transferGroupId),
      'isReconciled': serializer.toJson<bool>(isReconciled),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  MoneyMovement copyWith({
    String? id,
    String? operationKey,
    String? movementDate,
    String? movementTimestamp,
    String? account,
    String? direction,
    String? category,
    int? amountCop4,
    Value<String?> referenceType = const Value.absent(),
    Value<String?> referenceId = const Value.absent(),
    Value<String?> transferGroupId = const Value.absent(),
    bool? isReconciled,
    Value<String?> notes = const Value.absent(),
    String? createdAt,
  }) => MoneyMovement(
    id: id ?? this.id,
    operationKey: operationKey ?? this.operationKey,
    movementDate: movementDate ?? this.movementDate,
    movementTimestamp: movementTimestamp ?? this.movementTimestamp,
    account: account ?? this.account,
    direction: direction ?? this.direction,
    category: category ?? this.category,
    amountCop4: amountCop4 ?? this.amountCop4,
    referenceType: referenceType.present
        ? referenceType.value
        : this.referenceType,
    referenceId: referenceId.present ? referenceId.value : this.referenceId,
    transferGroupId: transferGroupId.present
        ? transferGroupId.value
        : this.transferGroupId,
    isReconciled: isReconciled ?? this.isReconciled,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  MoneyMovement copyWithCompanion(MoneyMovementsCompanion data) {
    return MoneyMovement(
      id: data.id.present ? data.id.value : this.id,
      operationKey: data.operationKey.present
          ? data.operationKey.value
          : this.operationKey,
      movementDate: data.movementDate.present
          ? data.movementDate.value
          : this.movementDate,
      movementTimestamp: data.movementTimestamp.present
          ? data.movementTimestamp.value
          : this.movementTimestamp,
      account: data.account.present ? data.account.value : this.account,
      direction: data.direction.present ? data.direction.value : this.direction,
      category: data.category.present ? data.category.value : this.category,
      amountCop4: data.amountCop4.present
          ? data.amountCop4.value
          : this.amountCop4,
      referenceType: data.referenceType.present
          ? data.referenceType.value
          : this.referenceType,
      referenceId: data.referenceId.present
          ? data.referenceId.value
          : this.referenceId,
      transferGroupId: data.transferGroupId.present
          ? data.transferGroupId.value
          : this.transferGroupId,
      isReconciled: data.isReconciled.present
          ? data.isReconciled.value
          : this.isReconciled,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MoneyMovement(')
          ..write('id: $id, ')
          ..write('operationKey: $operationKey, ')
          ..write('movementDate: $movementDate, ')
          ..write('movementTimestamp: $movementTimestamp, ')
          ..write('account: $account, ')
          ..write('direction: $direction, ')
          ..write('category: $category, ')
          ..write('amountCop4: $amountCop4, ')
          ..write('referenceType: $referenceType, ')
          ..write('referenceId: $referenceId, ')
          ..write('transferGroupId: $transferGroupId, ')
          ..write('isReconciled: $isReconciled, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    operationKey,
    movementDate,
    movementTimestamp,
    account,
    direction,
    category,
    amountCop4,
    referenceType,
    referenceId,
    transferGroupId,
    isReconciled,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MoneyMovement &&
          other.id == this.id &&
          other.operationKey == this.operationKey &&
          other.movementDate == this.movementDate &&
          other.movementTimestamp == this.movementTimestamp &&
          other.account == this.account &&
          other.direction == this.direction &&
          other.category == this.category &&
          other.amountCop4 == this.amountCop4 &&
          other.referenceType == this.referenceType &&
          other.referenceId == this.referenceId &&
          other.transferGroupId == this.transferGroupId &&
          other.isReconciled == this.isReconciled &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class MoneyMovementsCompanion extends UpdateCompanion<MoneyMovement> {
  final Value<String> id;
  final Value<String> operationKey;
  final Value<String> movementDate;
  final Value<String> movementTimestamp;
  final Value<String> account;
  final Value<String> direction;
  final Value<String> category;
  final Value<int> amountCop4;
  final Value<String?> referenceType;
  final Value<String?> referenceId;
  final Value<String?> transferGroupId;
  final Value<bool> isReconciled;
  final Value<String?> notes;
  final Value<String> createdAt;
  final Value<int> rowid;
  const MoneyMovementsCompanion({
    this.id = const Value.absent(),
    this.operationKey = const Value.absent(),
    this.movementDate = const Value.absent(),
    this.movementTimestamp = const Value.absent(),
    this.account = const Value.absent(),
    this.direction = const Value.absent(),
    this.category = const Value.absent(),
    this.amountCop4 = const Value.absent(),
    this.referenceType = const Value.absent(),
    this.referenceId = const Value.absent(),
    this.transferGroupId = const Value.absent(),
    this.isReconciled = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MoneyMovementsCompanion.insert({
    required String id,
    required String operationKey,
    required String movementDate,
    required String movementTimestamp,
    required String account,
    required String direction,
    required String category,
    required int amountCop4,
    this.referenceType = const Value.absent(),
    this.referenceId = const Value.absent(),
    this.transferGroupId = const Value.absent(),
    this.isReconciled = const Value.absent(),
    this.notes = const Value.absent(),
    required String createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       operationKey = Value(operationKey),
       movementDate = Value(movementDate),
       movementTimestamp = Value(movementTimestamp),
       account = Value(account),
       direction = Value(direction),
       category = Value(category),
       amountCop4 = Value(amountCop4),
       createdAt = Value(createdAt);
  static Insertable<MoneyMovement> custom({
    Expression<String>? id,
    Expression<String>? operationKey,
    Expression<String>? movementDate,
    Expression<String>? movementTimestamp,
    Expression<String>? account,
    Expression<String>? direction,
    Expression<String>? category,
    Expression<int>? amountCop4,
    Expression<String>? referenceType,
    Expression<String>? referenceId,
    Expression<String>? transferGroupId,
    Expression<bool>? isReconciled,
    Expression<String>? notes,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (operationKey != null) 'operation_key': operationKey,
      if (movementDate != null) 'movement_date': movementDate,
      if (movementTimestamp != null) 'movement_timestamp': movementTimestamp,
      if (account != null) 'account': account,
      if (direction != null) 'direction': direction,
      if (category != null) 'category': category,
      if (amountCop4 != null) 'amount_cop4': amountCop4,
      if (referenceType != null) 'reference_type': referenceType,
      if (referenceId != null) 'reference_id': referenceId,
      if (transferGroupId != null) 'transfer_group_id': transferGroupId,
      if (isReconciled != null) 'is_reconciled': isReconciled,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MoneyMovementsCompanion copyWith({
    Value<String>? id,
    Value<String>? operationKey,
    Value<String>? movementDate,
    Value<String>? movementTimestamp,
    Value<String>? account,
    Value<String>? direction,
    Value<String>? category,
    Value<int>? amountCop4,
    Value<String?>? referenceType,
    Value<String?>? referenceId,
    Value<String?>? transferGroupId,
    Value<bool>? isReconciled,
    Value<String?>? notes,
    Value<String>? createdAt,
    Value<int>? rowid,
  }) {
    return MoneyMovementsCompanion(
      id: id ?? this.id,
      operationKey: operationKey ?? this.operationKey,
      movementDate: movementDate ?? this.movementDate,
      movementTimestamp: movementTimestamp ?? this.movementTimestamp,
      account: account ?? this.account,
      direction: direction ?? this.direction,
      category: category ?? this.category,
      amountCop4: amountCop4 ?? this.amountCop4,
      referenceType: referenceType ?? this.referenceType,
      referenceId: referenceId ?? this.referenceId,
      transferGroupId: transferGroupId ?? this.transferGroupId,
      isReconciled: isReconciled ?? this.isReconciled,
      notes: notes ?? this.notes,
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
    if (movementDate.present) {
      map['movement_date'] = Variable<String>(movementDate.value);
    }
    if (movementTimestamp.present) {
      map['movement_timestamp'] = Variable<String>(movementTimestamp.value);
    }
    if (account.present) {
      map['account'] = Variable<String>(account.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>(direction.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (amountCop4.present) {
      map['amount_cop4'] = Variable<int>(amountCop4.value);
    }
    if (referenceType.present) {
      map['reference_type'] = Variable<String>(referenceType.value);
    }
    if (referenceId.present) {
      map['reference_id'] = Variable<String>(referenceId.value);
    }
    if (transferGroupId.present) {
      map['transfer_group_id'] = Variable<String>(transferGroupId.value);
    }
    if (isReconciled.present) {
      map['is_reconciled'] = Variable<bool>(isReconciled.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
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
    return (StringBuffer('MoneyMovementsCompanion(')
          ..write('id: $id, ')
          ..write('operationKey: $operationKey, ')
          ..write('movementDate: $movementDate, ')
          ..write('movementTimestamp: $movementTimestamp, ')
          ..write('account: $account, ')
          ..write('direction: $direction, ')
          ..write('category: $category, ')
          ..write('amountCop4: $amountCop4, ')
          ..write('referenceType: $referenceType, ')
          ..write('referenceId: $referenceId, ')
          ..write('transferGroupId: $transferGroupId, ')
          ..write('isReconciled: $isReconciled, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ServiceDefinitionsTable extends ServiceDefinitions
    with TableInfo<$ServiceDefinitionsTable, ServiceDefinition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServiceDefinitionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _defaultPriceCop4Meta = const VerificationMeta(
    'defaultPriceCop4',
  );
  @override
  late final GeneratedColumn<int> defaultPriceCop4 = GeneratedColumn<int>(
    'default_price_cop4',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estimatedUnitCostCop4Meta =
      const VerificationMeta('estimatedUnitCostCop4');
  @override
  late final GeneratedColumn<int> estimatedUnitCostCop4 = GeneratedColumn<int>(
    'estimated_unit_cost_cop4',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
    defaultPriceCop4,
    estimatedUnitCostCop4,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'service_definitions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServiceDefinition> instance, {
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
    if (data.containsKey('default_price_cop4')) {
      context.handle(
        _defaultPriceCop4Meta,
        defaultPriceCop4.isAcceptableOrUnknown(
          data['default_price_cop4']!,
          _defaultPriceCop4Meta,
        ),
      );
    }
    if (data.containsKey('estimated_unit_cost_cop4')) {
      context.handle(
        _estimatedUnitCostCop4Meta,
        estimatedUnitCostCop4.isAcceptableOrUnknown(
          data['estimated_unit_cost_cop4']!,
          _estimatedUnitCostCop4Meta,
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
  ServiceDefinition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServiceDefinition(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      defaultPriceCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_price_cop4'],
      ),
      estimatedUnitCostCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estimated_unit_cost_cop4'],
      ),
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
  $ServiceDefinitionsTable createAlias(String alias) {
    return $ServiceDefinitionsTable(attachedDatabase, alias);
  }
}

class ServiceDefinition extends DataClass
    implements Insertable<ServiceDefinition> {
  final String id;
  final String name;
  final int? defaultPriceCop4;
  final int? estimatedUnitCostCop4;
  final bool isActive;
  final String createdAt;
  final String updatedAt;
  const ServiceDefinition({
    required this.id,
    required this.name,
    this.defaultPriceCop4,
    this.estimatedUnitCostCop4,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || defaultPriceCop4 != null) {
      map['default_price_cop4'] = Variable<int>(defaultPriceCop4);
    }
    if (!nullToAbsent || estimatedUnitCostCop4 != null) {
      map['estimated_unit_cost_cop4'] = Variable<int>(estimatedUnitCostCop4);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  ServiceDefinitionsCompanion toCompanion(bool nullToAbsent) {
    return ServiceDefinitionsCompanion(
      id: Value(id),
      name: Value(name),
      defaultPriceCop4: defaultPriceCop4 == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultPriceCop4),
      estimatedUnitCostCop4: estimatedUnitCostCop4 == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedUnitCostCop4),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ServiceDefinition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServiceDefinition(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      defaultPriceCop4: serializer.fromJson<int?>(json['defaultPriceCop4']),
      estimatedUnitCostCop4: serializer.fromJson<int?>(
        json['estimatedUnitCostCop4'],
      ),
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
      'defaultPriceCop4': serializer.toJson<int?>(defaultPriceCop4),
      'estimatedUnitCostCop4': serializer.toJson<int?>(estimatedUnitCostCop4),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  ServiceDefinition copyWith({
    String? id,
    String? name,
    Value<int?> defaultPriceCop4 = const Value.absent(),
    Value<int?> estimatedUnitCostCop4 = const Value.absent(),
    bool? isActive,
    String? createdAt,
    String? updatedAt,
  }) => ServiceDefinition(
    id: id ?? this.id,
    name: name ?? this.name,
    defaultPriceCop4: defaultPriceCop4.present
        ? defaultPriceCop4.value
        : this.defaultPriceCop4,
    estimatedUnitCostCop4: estimatedUnitCostCop4.present
        ? estimatedUnitCostCop4.value
        : this.estimatedUnitCostCop4,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ServiceDefinition copyWithCompanion(ServiceDefinitionsCompanion data) {
    return ServiceDefinition(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      defaultPriceCop4: data.defaultPriceCop4.present
          ? data.defaultPriceCop4.value
          : this.defaultPriceCop4,
      estimatedUnitCostCop4: data.estimatedUnitCostCop4.present
          ? data.estimatedUnitCostCop4.value
          : this.estimatedUnitCostCop4,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServiceDefinition(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('defaultPriceCop4: $defaultPriceCop4, ')
          ..write('estimatedUnitCostCop4: $estimatedUnitCostCop4, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    defaultPriceCop4,
    estimatedUnitCostCop4,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServiceDefinition &&
          other.id == this.id &&
          other.name == this.name &&
          other.defaultPriceCop4 == this.defaultPriceCop4 &&
          other.estimatedUnitCostCop4 == this.estimatedUnitCostCop4 &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ServiceDefinitionsCompanion extends UpdateCompanion<ServiceDefinition> {
  final Value<String> id;
  final Value<String> name;
  final Value<int?> defaultPriceCop4;
  final Value<int?> estimatedUnitCostCop4;
  final Value<bool> isActive;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const ServiceDefinitionsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.defaultPriceCop4 = const Value.absent(),
    this.estimatedUnitCostCop4 = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServiceDefinitionsCompanion.insert({
    required String id,
    required String name,
    this.defaultPriceCop4 = const Value.absent(),
    this.estimatedUnitCostCop4 = const Value.absent(),
    this.isActive = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ServiceDefinition> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? defaultPriceCop4,
    Expression<int>? estimatedUnitCostCop4,
    Expression<bool>? isActive,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (defaultPriceCop4 != null) 'default_price_cop4': defaultPriceCop4,
      if (estimatedUnitCostCop4 != null)
        'estimated_unit_cost_cop4': estimatedUnitCostCop4,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServiceDefinitionsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int?>? defaultPriceCop4,
    Value<int?>? estimatedUnitCostCop4,
    Value<bool>? isActive,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return ServiceDefinitionsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      defaultPriceCop4: defaultPriceCop4 ?? this.defaultPriceCop4,
      estimatedUnitCostCop4:
          estimatedUnitCostCop4 ?? this.estimatedUnitCostCop4,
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
    if (defaultPriceCop4.present) {
      map['default_price_cop4'] = Variable<int>(defaultPriceCop4.value);
    }
    if (estimatedUnitCostCop4.present) {
      map['estimated_unit_cost_cop4'] = Variable<int>(
        estimatedUnitCostCop4.value,
      );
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
    return (StringBuffer('ServiceDefinitionsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('defaultPriceCop4: $defaultPriceCop4, ')
          ..write('estimatedUnitCostCop4: $estimatedUnitCostCop4, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SalesTable extends Sales with TableInfo<$SalesTable, Sale> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _receiptNumberMeta = const VerificationMeta(
    'receiptNumber',
  );
  @override
  late final GeneratedColumn<String> receiptNumber = GeneratedColumn<String>(
    'receipt_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _saleDateMeta = const VerificationMeta(
    'saleDate',
  );
  @override
  late final GeneratedColumn<String> saleDate = GeneratedColumn<String>(
    'sale_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saleTimestampMeta = const VerificationMeta(
    'saleTimestamp',
  );
  @override
  late final GeneratedColumn<String> saleTimestamp = GeneratedColumn<String>(
    'sale_timestamp',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('CONFIRMED'),
  );
  static const VerificationMeta _grossTotalCop4Meta = const VerificationMeta(
    'grossTotalCop4',
  );
  @override
  late final GeneratedColumn<int> grossTotalCop4 = GeneratedColumn<int>(
    'gross_total_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _returnedTotalCop4Meta = const VerificationMeta(
    'returnedTotalCop4',
  );
  @override
  late final GeneratedColumn<int> returnedTotalCop4 = GeneratedColumn<int>(
    'returned_total_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _netTotalCop4Meta = const VerificationMeta(
    'netTotalCop4',
  );
  @override
  late final GeneratedColumn<int> netTotalCop4 = GeneratedColumn<int>(
    'net_total_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentMethodMeta = const VerificationMeta(
    'paymentMethod',
  );
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
    'payment_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cashReceivedCop4Meta = const VerificationMeta(
    'cashReceivedCop4',
  );
  @override
  late final GeneratedColumn<int> cashReceivedCop4 = GeneratedColumn<int>(
    'cash_received_cop4',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _changeGivenCop4Meta = const VerificationMeta(
    'changeGivenCop4',
  );
  @override
  late final GeneratedColumn<int> changeGivenCop4 = GeneratedColumn<int>(
    'change_given_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _closureInclusionMeta = const VerificationMeta(
    'closureInclusion',
  );
  @override
  late final GeneratedColumn<String> closureInclusion = GeneratedColumn<String>(
    'closure_inclusion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('INCLUDED_IN_DECLARED'),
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
    operationKey,
    receiptNumber,
    saleDate,
    saleTimestamp,
    status,
    grossTotalCop4,
    returnedTotalCop4,
    netTotalCop4,
    paymentMethod,
    cashReceivedCop4,
    changeGivenCop4,
    closureInclusion,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sales';
  @override
  VerificationContext validateIntegrity(
    Insertable<Sale> instance, {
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
    if (data.containsKey('receipt_number')) {
      context.handle(
        _receiptNumberMeta,
        receiptNumber.isAcceptableOrUnknown(
          data['receipt_number']!,
          _receiptNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_receiptNumberMeta);
    }
    if (data.containsKey('sale_date')) {
      context.handle(
        _saleDateMeta,
        saleDate.isAcceptableOrUnknown(data['sale_date']!, _saleDateMeta),
      );
    } else if (isInserting) {
      context.missing(_saleDateMeta);
    }
    if (data.containsKey('sale_timestamp')) {
      context.handle(
        _saleTimestampMeta,
        saleTimestamp.isAcceptableOrUnknown(
          data['sale_timestamp']!,
          _saleTimestampMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_saleTimestampMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('gross_total_cop4')) {
      context.handle(
        _grossTotalCop4Meta,
        grossTotalCop4.isAcceptableOrUnknown(
          data['gross_total_cop4']!,
          _grossTotalCop4Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_grossTotalCop4Meta);
    }
    if (data.containsKey('returned_total_cop4')) {
      context.handle(
        _returnedTotalCop4Meta,
        returnedTotalCop4.isAcceptableOrUnknown(
          data['returned_total_cop4']!,
          _returnedTotalCop4Meta,
        ),
      );
    }
    if (data.containsKey('net_total_cop4')) {
      context.handle(
        _netTotalCop4Meta,
        netTotalCop4.isAcceptableOrUnknown(
          data['net_total_cop4']!,
          _netTotalCop4Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_netTotalCop4Meta);
    }
    if (data.containsKey('payment_method')) {
      context.handle(
        _paymentMethodMeta,
        paymentMethod.isAcceptableOrUnknown(
          data['payment_method']!,
          _paymentMethodMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentMethodMeta);
    }
    if (data.containsKey('cash_received_cop4')) {
      context.handle(
        _cashReceivedCop4Meta,
        cashReceivedCop4.isAcceptableOrUnknown(
          data['cash_received_cop4']!,
          _cashReceivedCop4Meta,
        ),
      );
    }
    if (data.containsKey('change_given_cop4')) {
      context.handle(
        _changeGivenCop4Meta,
        changeGivenCop4.isAcceptableOrUnknown(
          data['change_given_cop4']!,
          _changeGivenCop4Meta,
        ),
      );
    }
    if (data.containsKey('closure_inclusion')) {
      context.handle(
        _closureInclusionMeta,
        closureInclusion.isAcceptableOrUnknown(
          data['closure_inclusion']!,
          _closureInclusionMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
  Sale map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Sale(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      operationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_key'],
      )!,
      receiptNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_number'],
      )!,
      saleDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sale_date'],
      )!,
      saleTimestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sale_timestamp'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      grossTotalCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gross_total_cop4'],
      )!,
      returnedTotalCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}returned_total_cop4'],
      )!,
      netTotalCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}net_total_cop4'],
      )!,
      paymentMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_method'],
      )!,
      cashReceivedCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cash_received_cop4'],
      ),
      changeGivenCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}change_given_cop4'],
      )!,
      closureInclusion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}closure_inclusion'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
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
  $SalesTable createAlias(String alias) {
    return $SalesTable(attachedDatabase, alias);
  }
}

class Sale extends DataClass implements Insertable<Sale> {
  final String id;
  final String operationKey;
  final String receiptNumber;
  final String saleDate;
  final String saleTimestamp;
  final String status;
  final int grossTotalCop4;
  final int returnedTotalCop4;
  final int netTotalCop4;
  final String paymentMethod;
  final int? cashReceivedCop4;
  final int changeGivenCop4;
  final String closureInclusion;
  final String? notes;
  final String createdAt;
  final String updatedAt;
  const Sale({
    required this.id,
    required this.operationKey,
    required this.receiptNumber,
    required this.saleDate,
    required this.saleTimestamp,
    required this.status,
    required this.grossTotalCop4,
    required this.returnedTotalCop4,
    required this.netTotalCop4,
    required this.paymentMethod,
    this.cashReceivedCop4,
    required this.changeGivenCop4,
    required this.closureInclusion,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['operation_key'] = Variable<String>(operationKey);
    map['receipt_number'] = Variable<String>(receiptNumber);
    map['sale_date'] = Variable<String>(saleDate);
    map['sale_timestamp'] = Variable<String>(saleTimestamp);
    map['status'] = Variable<String>(status);
    map['gross_total_cop4'] = Variable<int>(grossTotalCop4);
    map['returned_total_cop4'] = Variable<int>(returnedTotalCop4);
    map['net_total_cop4'] = Variable<int>(netTotalCop4);
    map['payment_method'] = Variable<String>(paymentMethod);
    if (!nullToAbsent || cashReceivedCop4 != null) {
      map['cash_received_cop4'] = Variable<int>(cashReceivedCop4);
    }
    map['change_given_cop4'] = Variable<int>(changeGivenCop4);
    map['closure_inclusion'] = Variable<String>(closureInclusion);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  SalesCompanion toCompanion(bool nullToAbsent) {
    return SalesCompanion(
      id: Value(id),
      operationKey: Value(operationKey),
      receiptNumber: Value(receiptNumber),
      saleDate: Value(saleDate),
      saleTimestamp: Value(saleTimestamp),
      status: Value(status),
      grossTotalCop4: Value(grossTotalCop4),
      returnedTotalCop4: Value(returnedTotalCop4),
      netTotalCop4: Value(netTotalCop4),
      paymentMethod: Value(paymentMethod),
      cashReceivedCop4: cashReceivedCop4 == null && nullToAbsent
          ? const Value.absent()
          : Value(cashReceivedCop4),
      changeGivenCop4: Value(changeGivenCop4),
      closureInclusion: Value(closureInclusion),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Sale.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Sale(
      id: serializer.fromJson<String>(json['id']),
      operationKey: serializer.fromJson<String>(json['operationKey']),
      receiptNumber: serializer.fromJson<String>(json['receiptNumber']),
      saleDate: serializer.fromJson<String>(json['saleDate']),
      saleTimestamp: serializer.fromJson<String>(json['saleTimestamp']),
      status: serializer.fromJson<String>(json['status']),
      grossTotalCop4: serializer.fromJson<int>(json['grossTotalCop4']),
      returnedTotalCop4: serializer.fromJson<int>(json['returnedTotalCop4']),
      netTotalCop4: serializer.fromJson<int>(json['netTotalCop4']),
      paymentMethod: serializer.fromJson<String>(json['paymentMethod']),
      cashReceivedCop4: serializer.fromJson<int?>(json['cashReceivedCop4']),
      changeGivenCop4: serializer.fromJson<int>(json['changeGivenCop4']),
      closureInclusion: serializer.fromJson<String>(json['closureInclusion']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'operationKey': serializer.toJson<String>(operationKey),
      'receiptNumber': serializer.toJson<String>(receiptNumber),
      'saleDate': serializer.toJson<String>(saleDate),
      'saleTimestamp': serializer.toJson<String>(saleTimestamp),
      'status': serializer.toJson<String>(status),
      'grossTotalCop4': serializer.toJson<int>(grossTotalCop4),
      'returnedTotalCop4': serializer.toJson<int>(returnedTotalCop4),
      'netTotalCop4': serializer.toJson<int>(netTotalCop4),
      'paymentMethod': serializer.toJson<String>(paymentMethod),
      'cashReceivedCop4': serializer.toJson<int?>(cashReceivedCop4),
      'changeGivenCop4': serializer.toJson<int>(changeGivenCop4),
      'closureInclusion': serializer.toJson<String>(closureInclusion),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  Sale copyWith({
    String? id,
    String? operationKey,
    String? receiptNumber,
    String? saleDate,
    String? saleTimestamp,
    String? status,
    int? grossTotalCop4,
    int? returnedTotalCop4,
    int? netTotalCop4,
    String? paymentMethod,
    Value<int?> cashReceivedCop4 = const Value.absent(),
    int? changeGivenCop4,
    String? closureInclusion,
    Value<String?> notes = const Value.absent(),
    String? createdAt,
    String? updatedAt,
  }) => Sale(
    id: id ?? this.id,
    operationKey: operationKey ?? this.operationKey,
    receiptNumber: receiptNumber ?? this.receiptNumber,
    saleDate: saleDate ?? this.saleDate,
    saleTimestamp: saleTimestamp ?? this.saleTimestamp,
    status: status ?? this.status,
    grossTotalCop4: grossTotalCop4 ?? this.grossTotalCop4,
    returnedTotalCop4: returnedTotalCop4 ?? this.returnedTotalCop4,
    netTotalCop4: netTotalCop4 ?? this.netTotalCop4,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    cashReceivedCop4: cashReceivedCop4.present
        ? cashReceivedCop4.value
        : this.cashReceivedCop4,
    changeGivenCop4: changeGivenCop4 ?? this.changeGivenCop4,
    closureInclusion: closureInclusion ?? this.closureInclusion,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Sale copyWithCompanion(SalesCompanion data) {
    return Sale(
      id: data.id.present ? data.id.value : this.id,
      operationKey: data.operationKey.present
          ? data.operationKey.value
          : this.operationKey,
      receiptNumber: data.receiptNumber.present
          ? data.receiptNumber.value
          : this.receiptNumber,
      saleDate: data.saleDate.present ? data.saleDate.value : this.saleDate,
      saleTimestamp: data.saleTimestamp.present
          ? data.saleTimestamp.value
          : this.saleTimestamp,
      status: data.status.present ? data.status.value : this.status,
      grossTotalCop4: data.grossTotalCop4.present
          ? data.grossTotalCop4.value
          : this.grossTotalCop4,
      returnedTotalCop4: data.returnedTotalCop4.present
          ? data.returnedTotalCop4.value
          : this.returnedTotalCop4,
      netTotalCop4: data.netTotalCop4.present
          ? data.netTotalCop4.value
          : this.netTotalCop4,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      cashReceivedCop4: data.cashReceivedCop4.present
          ? data.cashReceivedCop4.value
          : this.cashReceivedCop4,
      changeGivenCop4: data.changeGivenCop4.present
          ? data.changeGivenCop4.value
          : this.changeGivenCop4,
      closureInclusion: data.closureInclusion.present
          ? data.closureInclusion.value
          : this.closureInclusion,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Sale(')
          ..write('id: $id, ')
          ..write('operationKey: $operationKey, ')
          ..write('receiptNumber: $receiptNumber, ')
          ..write('saleDate: $saleDate, ')
          ..write('saleTimestamp: $saleTimestamp, ')
          ..write('status: $status, ')
          ..write('grossTotalCop4: $grossTotalCop4, ')
          ..write('returnedTotalCop4: $returnedTotalCop4, ')
          ..write('netTotalCop4: $netTotalCop4, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('cashReceivedCop4: $cashReceivedCop4, ')
          ..write('changeGivenCop4: $changeGivenCop4, ')
          ..write('closureInclusion: $closureInclusion, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    operationKey,
    receiptNumber,
    saleDate,
    saleTimestamp,
    status,
    grossTotalCop4,
    returnedTotalCop4,
    netTotalCop4,
    paymentMethod,
    cashReceivedCop4,
    changeGivenCop4,
    closureInclusion,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Sale &&
          other.id == this.id &&
          other.operationKey == this.operationKey &&
          other.receiptNumber == this.receiptNumber &&
          other.saleDate == this.saleDate &&
          other.saleTimestamp == this.saleTimestamp &&
          other.status == this.status &&
          other.grossTotalCop4 == this.grossTotalCop4 &&
          other.returnedTotalCop4 == this.returnedTotalCop4 &&
          other.netTotalCop4 == this.netTotalCop4 &&
          other.paymentMethod == this.paymentMethod &&
          other.cashReceivedCop4 == this.cashReceivedCop4 &&
          other.changeGivenCop4 == this.changeGivenCop4 &&
          other.closureInclusion == this.closureInclusion &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SalesCompanion extends UpdateCompanion<Sale> {
  final Value<String> id;
  final Value<String> operationKey;
  final Value<String> receiptNumber;
  final Value<String> saleDate;
  final Value<String> saleTimestamp;
  final Value<String> status;
  final Value<int> grossTotalCop4;
  final Value<int> returnedTotalCop4;
  final Value<int> netTotalCop4;
  final Value<String> paymentMethod;
  final Value<int?> cashReceivedCop4;
  final Value<int> changeGivenCop4;
  final Value<String> closureInclusion;
  final Value<String?> notes;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const SalesCompanion({
    this.id = const Value.absent(),
    this.operationKey = const Value.absent(),
    this.receiptNumber = const Value.absent(),
    this.saleDate = const Value.absent(),
    this.saleTimestamp = const Value.absent(),
    this.status = const Value.absent(),
    this.grossTotalCop4 = const Value.absent(),
    this.returnedTotalCop4 = const Value.absent(),
    this.netTotalCop4 = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.cashReceivedCop4 = const Value.absent(),
    this.changeGivenCop4 = const Value.absent(),
    this.closureInclusion = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SalesCompanion.insert({
    required String id,
    required String operationKey,
    required String receiptNumber,
    required String saleDate,
    required String saleTimestamp,
    this.status = const Value.absent(),
    required int grossTotalCop4,
    this.returnedTotalCop4 = const Value.absent(),
    required int netTotalCop4,
    required String paymentMethod,
    this.cashReceivedCop4 = const Value.absent(),
    this.changeGivenCop4 = const Value.absent(),
    this.closureInclusion = const Value.absent(),
    this.notes = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       operationKey = Value(operationKey),
       receiptNumber = Value(receiptNumber),
       saleDate = Value(saleDate),
       saleTimestamp = Value(saleTimestamp),
       grossTotalCop4 = Value(grossTotalCop4),
       netTotalCop4 = Value(netTotalCop4),
       paymentMethod = Value(paymentMethod),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Sale> custom({
    Expression<String>? id,
    Expression<String>? operationKey,
    Expression<String>? receiptNumber,
    Expression<String>? saleDate,
    Expression<String>? saleTimestamp,
    Expression<String>? status,
    Expression<int>? grossTotalCop4,
    Expression<int>? returnedTotalCop4,
    Expression<int>? netTotalCop4,
    Expression<String>? paymentMethod,
    Expression<int>? cashReceivedCop4,
    Expression<int>? changeGivenCop4,
    Expression<String>? closureInclusion,
    Expression<String>? notes,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (operationKey != null) 'operation_key': operationKey,
      if (receiptNumber != null) 'receipt_number': receiptNumber,
      if (saleDate != null) 'sale_date': saleDate,
      if (saleTimestamp != null) 'sale_timestamp': saleTimestamp,
      if (status != null) 'status': status,
      if (grossTotalCop4 != null) 'gross_total_cop4': grossTotalCop4,
      if (returnedTotalCop4 != null) 'returned_total_cop4': returnedTotalCop4,
      if (netTotalCop4 != null) 'net_total_cop4': netTotalCop4,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (cashReceivedCop4 != null) 'cash_received_cop4': cashReceivedCop4,
      if (changeGivenCop4 != null) 'change_given_cop4': changeGivenCop4,
      if (closureInclusion != null) 'closure_inclusion': closureInclusion,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SalesCompanion copyWith({
    Value<String>? id,
    Value<String>? operationKey,
    Value<String>? receiptNumber,
    Value<String>? saleDate,
    Value<String>? saleTimestamp,
    Value<String>? status,
    Value<int>? grossTotalCop4,
    Value<int>? returnedTotalCop4,
    Value<int>? netTotalCop4,
    Value<String>? paymentMethod,
    Value<int?>? cashReceivedCop4,
    Value<int>? changeGivenCop4,
    Value<String>? closureInclusion,
    Value<String?>? notes,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return SalesCompanion(
      id: id ?? this.id,
      operationKey: operationKey ?? this.operationKey,
      receiptNumber: receiptNumber ?? this.receiptNumber,
      saleDate: saleDate ?? this.saleDate,
      saleTimestamp: saleTimestamp ?? this.saleTimestamp,
      status: status ?? this.status,
      grossTotalCop4: grossTotalCop4 ?? this.grossTotalCop4,
      returnedTotalCop4: returnedTotalCop4 ?? this.returnedTotalCop4,
      netTotalCop4: netTotalCop4 ?? this.netTotalCop4,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      cashReceivedCop4: cashReceivedCop4 ?? this.cashReceivedCop4,
      changeGivenCop4: changeGivenCop4 ?? this.changeGivenCop4,
      closureInclusion: closureInclusion ?? this.closureInclusion,
      notes: notes ?? this.notes,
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
    if (operationKey.present) {
      map['operation_key'] = Variable<String>(operationKey.value);
    }
    if (receiptNumber.present) {
      map['receipt_number'] = Variable<String>(receiptNumber.value);
    }
    if (saleDate.present) {
      map['sale_date'] = Variable<String>(saleDate.value);
    }
    if (saleTimestamp.present) {
      map['sale_timestamp'] = Variable<String>(saleTimestamp.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (grossTotalCop4.present) {
      map['gross_total_cop4'] = Variable<int>(grossTotalCop4.value);
    }
    if (returnedTotalCop4.present) {
      map['returned_total_cop4'] = Variable<int>(returnedTotalCop4.value);
    }
    if (netTotalCop4.present) {
      map['net_total_cop4'] = Variable<int>(netTotalCop4.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (cashReceivedCop4.present) {
      map['cash_received_cop4'] = Variable<int>(cashReceivedCop4.value);
    }
    if (changeGivenCop4.present) {
      map['change_given_cop4'] = Variable<int>(changeGivenCop4.value);
    }
    if (closureInclusion.present) {
      map['closure_inclusion'] = Variable<String>(closureInclusion.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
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
    return (StringBuffer('SalesCompanion(')
          ..write('id: $id, ')
          ..write('operationKey: $operationKey, ')
          ..write('receiptNumber: $receiptNumber, ')
          ..write('saleDate: $saleDate, ')
          ..write('saleTimestamp: $saleTimestamp, ')
          ..write('status: $status, ')
          ..write('grossTotalCop4: $grossTotalCop4, ')
          ..write('returnedTotalCop4: $returnedTotalCop4, ')
          ..write('netTotalCop4: $netTotalCop4, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('cashReceivedCop4: $cashReceivedCop4, ')
          ..write('changeGivenCop4: $changeGivenCop4, ')
          ..write('closureInclusion: $closureInclusion, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SaleItemsTable extends SaleItems
    with TableInfo<$SaleItemsTable, SaleItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SaleItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saleIdMeta = const VerificationMeta('saleId');
  @override
  late final GeneratedColumn<String> saleId = GeneratedColumn<String>(
    'sale_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sales (id)',
    ),
  );
  static const VerificationMeta _lineTypeMeta = const VerificationMeta(
    'lineType',
  );
  @override
  late final GeneratedColumn<String> lineType = GeneratedColumn<String>(
    'line_type',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id)',
    ),
  );
  static const VerificationMeta _serviceIdMeta = const VerificationMeta(
    'serviceId',
  );
  @override
  late final GeneratedColumn<String> serviceId = GeneratedColumn<String>(
    'service_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES service_definitions (id)',
    ),
  );
  static const VerificationMeta _itemNameSnapshotMeta = const VerificationMeta(
    'itemNameSnapshot',
  );
  @override
  late final GeneratedColumn<String> itemNameSnapshot = GeneratedColumn<String>(
    'item_name_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _unitPriceCop4Meta = const VerificationMeta(
    'unitPriceCop4',
  );
  @override
  late final GeneratedColumn<int> unitPriceCop4 = GeneratedColumn<int>(
    'unit_price_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lineSubtotalCop4Meta = const VerificationMeta(
    'lineSubtotalCop4',
  );
  @override
  late final GeneratedColumn<int> lineSubtotalCop4 = GeneratedColumn<int>(
    'line_subtotal_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitCostSnapshotCop4Meta =
      const VerificationMeta('unitCostSnapshotCop4');
  @override
  late final GeneratedColumn<int> unitCostSnapshotCop4 = GeneratedColumn<int>(
    'unit_cost_snapshot_cop4',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _costStatusMeta = const VerificationMeta(
    'costStatus',
  );
  @override
  late final GeneratedColumn<String> costStatus = GeneratedColumn<String>(
    'cost_status',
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
    saleId,
    lineType,
    productId,
    serviceId,
    itemNameSnapshot,
    quantityMilli,
    unitPriceCop4,
    lineSubtotalCop4,
    unitCostSnapshotCop4,
    costStatus,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sale_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<SaleItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sale_id')) {
      context.handle(
        _saleIdMeta,
        saleId.isAcceptableOrUnknown(data['sale_id']!, _saleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_saleIdMeta);
    }
    if (data.containsKey('line_type')) {
      context.handle(
        _lineTypeMeta,
        lineType.isAcceptableOrUnknown(data['line_type']!, _lineTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_lineTypeMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    }
    if (data.containsKey('service_id')) {
      context.handle(
        _serviceIdMeta,
        serviceId.isAcceptableOrUnknown(data['service_id']!, _serviceIdMeta),
      );
    }
    if (data.containsKey('item_name_snapshot')) {
      context.handle(
        _itemNameSnapshotMeta,
        itemNameSnapshot.isAcceptableOrUnknown(
          data['item_name_snapshot']!,
          _itemNameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_itemNameSnapshotMeta);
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
    if (data.containsKey('unit_price_cop4')) {
      context.handle(
        _unitPriceCop4Meta,
        unitPriceCop4.isAcceptableOrUnknown(
          data['unit_price_cop4']!,
          _unitPriceCop4Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitPriceCop4Meta);
    }
    if (data.containsKey('line_subtotal_cop4')) {
      context.handle(
        _lineSubtotalCop4Meta,
        lineSubtotalCop4.isAcceptableOrUnknown(
          data['line_subtotal_cop4']!,
          _lineSubtotalCop4Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lineSubtotalCop4Meta);
    }
    if (data.containsKey('unit_cost_snapshot_cop4')) {
      context.handle(
        _unitCostSnapshotCop4Meta,
        unitCostSnapshotCop4.isAcceptableOrUnknown(
          data['unit_cost_snapshot_cop4']!,
          _unitCostSnapshotCop4Meta,
        ),
      );
    }
    if (data.containsKey('cost_status')) {
      context.handle(
        _costStatusMeta,
        costStatus.isAcceptableOrUnknown(data['cost_status']!, _costStatusMeta),
      );
    } else if (isInserting) {
      context.missing(_costStatusMeta);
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
  SaleItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SaleItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      saleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sale_id'],
      )!,
      lineType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}line_type'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      ),
      serviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}service_id'],
      ),
      itemNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name_snapshot'],
      )!,
      quantityMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity_milli'],
      )!,
      unitPriceCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_price_cop4'],
      )!,
      lineSubtotalCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}line_subtotal_cop4'],
      )!,
      unitCostSnapshotCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_cost_snapshot_cop4'],
      ),
      costStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cost_status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SaleItemsTable createAlias(String alias) {
    return $SaleItemsTable(attachedDatabase, alias);
  }
}

class SaleItem extends DataClass implements Insertable<SaleItem> {
  final String id;
  final String saleId;
  final String lineType;
  final String? productId;
  final String? serviceId;
  final String itemNameSnapshot;
  final int quantityMilli;
  final int unitPriceCop4;
  final int lineSubtotalCop4;
  final int? unitCostSnapshotCop4;
  final String costStatus;
  final String createdAt;
  const SaleItem({
    required this.id,
    required this.saleId,
    required this.lineType,
    this.productId,
    this.serviceId,
    required this.itemNameSnapshot,
    required this.quantityMilli,
    required this.unitPriceCop4,
    required this.lineSubtotalCop4,
    this.unitCostSnapshotCop4,
    required this.costStatus,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sale_id'] = Variable<String>(saleId);
    map['line_type'] = Variable<String>(lineType);
    if (!nullToAbsent || productId != null) {
      map['product_id'] = Variable<String>(productId);
    }
    if (!nullToAbsent || serviceId != null) {
      map['service_id'] = Variable<String>(serviceId);
    }
    map['item_name_snapshot'] = Variable<String>(itemNameSnapshot);
    map['quantity_milli'] = Variable<int>(quantityMilli);
    map['unit_price_cop4'] = Variable<int>(unitPriceCop4);
    map['line_subtotal_cop4'] = Variable<int>(lineSubtotalCop4);
    if (!nullToAbsent || unitCostSnapshotCop4 != null) {
      map['unit_cost_snapshot_cop4'] = Variable<int>(unitCostSnapshotCop4);
    }
    map['cost_status'] = Variable<String>(costStatus);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  SaleItemsCompanion toCompanion(bool nullToAbsent) {
    return SaleItemsCompanion(
      id: Value(id),
      saleId: Value(saleId),
      lineType: Value(lineType),
      productId: productId == null && nullToAbsent
          ? const Value.absent()
          : Value(productId),
      serviceId: serviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(serviceId),
      itemNameSnapshot: Value(itemNameSnapshot),
      quantityMilli: Value(quantityMilli),
      unitPriceCop4: Value(unitPriceCop4),
      lineSubtotalCop4: Value(lineSubtotalCop4),
      unitCostSnapshotCop4: unitCostSnapshotCop4 == null && nullToAbsent
          ? const Value.absent()
          : Value(unitCostSnapshotCop4),
      costStatus: Value(costStatus),
      createdAt: Value(createdAt),
    );
  }

  factory SaleItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SaleItem(
      id: serializer.fromJson<String>(json['id']),
      saleId: serializer.fromJson<String>(json['saleId']),
      lineType: serializer.fromJson<String>(json['lineType']),
      productId: serializer.fromJson<String?>(json['productId']),
      serviceId: serializer.fromJson<String?>(json['serviceId']),
      itemNameSnapshot: serializer.fromJson<String>(json['itemNameSnapshot']),
      quantityMilli: serializer.fromJson<int>(json['quantityMilli']),
      unitPriceCop4: serializer.fromJson<int>(json['unitPriceCop4']),
      lineSubtotalCop4: serializer.fromJson<int>(json['lineSubtotalCop4']),
      unitCostSnapshotCop4: serializer.fromJson<int?>(
        json['unitCostSnapshotCop4'],
      ),
      costStatus: serializer.fromJson<String>(json['costStatus']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'saleId': serializer.toJson<String>(saleId),
      'lineType': serializer.toJson<String>(lineType),
      'productId': serializer.toJson<String?>(productId),
      'serviceId': serializer.toJson<String?>(serviceId),
      'itemNameSnapshot': serializer.toJson<String>(itemNameSnapshot),
      'quantityMilli': serializer.toJson<int>(quantityMilli),
      'unitPriceCop4': serializer.toJson<int>(unitPriceCop4),
      'lineSubtotalCop4': serializer.toJson<int>(lineSubtotalCop4),
      'unitCostSnapshotCop4': serializer.toJson<int?>(unitCostSnapshotCop4),
      'costStatus': serializer.toJson<String>(costStatus),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  SaleItem copyWith({
    String? id,
    String? saleId,
    String? lineType,
    Value<String?> productId = const Value.absent(),
    Value<String?> serviceId = const Value.absent(),
    String? itemNameSnapshot,
    int? quantityMilli,
    int? unitPriceCop4,
    int? lineSubtotalCop4,
    Value<int?> unitCostSnapshotCop4 = const Value.absent(),
    String? costStatus,
    String? createdAt,
  }) => SaleItem(
    id: id ?? this.id,
    saleId: saleId ?? this.saleId,
    lineType: lineType ?? this.lineType,
    productId: productId.present ? productId.value : this.productId,
    serviceId: serviceId.present ? serviceId.value : this.serviceId,
    itemNameSnapshot: itemNameSnapshot ?? this.itemNameSnapshot,
    quantityMilli: quantityMilli ?? this.quantityMilli,
    unitPriceCop4: unitPriceCop4 ?? this.unitPriceCop4,
    lineSubtotalCop4: lineSubtotalCop4 ?? this.lineSubtotalCop4,
    unitCostSnapshotCop4: unitCostSnapshotCop4.present
        ? unitCostSnapshotCop4.value
        : this.unitCostSnapshotCop4,
    costStatus: costStatus ?? this.costStatus,
    createdAt: createdAt ?? this.createdAt,
  );
  SaleItem copyWithCompanion(SaleItemsCompanion data) {
    return SaleItem(
      id: data.id.present ? data.id.value : this.id,
      saleId: data.saleId.present ? data.saleId.value : this.saleId,
      lineType: data.lineType.present ? data.lineType.value : this.lineType,
      productId: data.productId.present ? data.productId.value : this.productId,
      serviceId: data.serviceId.present ? data.serviceId.value : this.serviceId,
      itemNameSnapshot: data.itemNameSnapshot.present
          ? data.itemNameSnapshot.value
          : this.itemNameSnapshot,
      quantityMilli: data.quantityMilli.present
          ? data.quantityMilli.value
          : this.quantityMilli,
      unitPriceCop4: data.unitPriceCop4.present
          ? data.unitPriceCop4.value
          : this.unitPriceCop4,
      lineSubtotalCop4: data.lineSubtotalCop4.present
          ? data.lineSubtotalCop4.value
          : this.lineSubtotalCop4,
      unitCostSnapshotCop4: data.unitCostSnapshotCop4.present
          ? data.unitCostSnapshotCop4.value
          : this.unitCostSnapshotCop4,
      costStatus: data.costStatus.present
          ? data.costStatus.value
          : this.costStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SaleItem(')
          ..write('id: $id, ')
          ..write('saleId: $saleId, ')
          ..write('lineType: $lineType, ')
          ..write('productId: $productId, ')
          ..write('serviceId: $serviceId, ')
          ..write('itemNameSnapshot: $itemNameSnapshot, ')
          ..write('quantityMilli: $quantityMilli, ')
          ..write('unitPriceCop4: $unitPriceCop4, ')
          ..write('lineSubtotalCop4: $lineSubtotalCop4, ')
          ..write('unitCostSnapshotCop4: $unitCostSnapshotCop4, ')
          ..write('costStatus: $costStatus, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    saleId,
    lineType,
    productId,
    serviceId,
    itemNameSnapshot,
    quantityMilli,
    unitPriceCop4,
    lineSubtotalCop4,
    unitCostSnapshotCop4,
    costStatus,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SaleItem &&
          other.id == this.id &&
          other.saleId == this.saleId &&
          other.lineType == this.lineType &&
          other.productId == this.productId &&
          other.serviceId == this.serviceId &&
          other.itemNameSnapshot == this.itemNameSnapshot &&
          other.quantityMilli == this.quantityMilli &&
          other.unitPriceCop4 == this.unitPriceCop4 &&
          other.lineSubtotalCop4 == this.lineSubtotalCop4 &&
          other.unitCostSnapshotCop4 == this.unitCostSnapshotCop4 &&
          other.costStatus == this.costStatus &&
          other.createdAt == this.createdAt);
}

class SaleItemsCompanion extends UpdateCompanion<SaleItem> {
  final Value<String> id;
  final Value<String> saleId;
  final Value<String> lineType;
  final Value<String?> productId;
  final Value<String?> serviceId;
  final Value<String> itemNameSnapshot;
  final Value<int> quantityMilli;
  final Value<int> unitPriceCop4;
  final Value<int> lineSubtotalCop4;
  final Value<int?> unitCostSnapshotCop4;
  final Value<String> costStatus;
  final Value<String> createdAt;
  final Value<int> rowid;
  const SaleItemsCompanion({
    this.id = const Value.absent(),
    this.saleId = const Value.absent(),
    this.lineType = const Value.absent(),
    this.productId = const Value.absent(),
    this.serviceId = const Value.absent(),
    this.itemNameSnapshot = const Value.absent(),
    this.quantityMilli = const Value.absent(),
    this.unitPriceCop4 = const Value.absent(),
    this.lineSubtotalCop4 = const Value.absent(),
    this.unitCostSnapshotCop4 = const Value.absent(),
    this.costStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SaleItemsCompanion.insert({
    required String id,
    required String saleId,
    required String lineType,
    this.productId = const Value.absent(),
    this.serviceId = const Value.absent(),
    required String itemNameSnapshot,
    required int quantityMilli,
    required int unitPriceCop4,
    required int lineSubtotalCop4,
    this.unitCostSnapshotCop4 = const Value.absent(),
    required String costStatus,
    required String createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       saleId = Value(saleId),
       lineType = Value(lineType),
       itemNameSnapshot = Value(itemNameSnapshot),
       quantityMilli = Value(quantityMilli),
       unitPriceCop4 = Value(unitPriceCop4),
       lineSubtotalCop4 = Value(lineSubtotalCop4),
       costStatus = Value(costStatus),
       createdAt = Value(createdAt);
  static Insertable<SaleItem> custom({
    Expression<String>? id,
    Expression<String>? saleId,
    Expression<String>? lineType,
    Expression<String>? productId,
    Expression<String>? serviceId,
    Expression<String>? itemNameSnapshot,
    Expression<int>? quantityMilli,
    Expression<int>? unitPriceCop4,
    Expression<int>? lineSubtotalCop4,
    Expression<int>? unitCostSnapshotCop4,
    Expression<String>? costStatus,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (saleId != null) 'sale_id': saleId,
      if (lineType != null) 'line_type': lineType,
      if (productId != null) 'product_id': productId,
      if (serviceId != null) 'service_id': serviceId,
      if (itemNameSnapshot != null) 'item_name_snapshot': itemNameSnapshot,
      if (quantityMilli != null) 'quantity_milli': quantityMilli,
      if (unitPriceCop4 != null) 'unit_price_cop4': unitPriceCop4,
      if (lineSubtotalCop4 != null) 'line_subtotal_cop4': lineSubtotalCop4,
      if (unitCostSnapshotCop4 != null)
        'unit_cost_snapshot_cop4': unitCostSnapshotCop4,
      if (costStatus != null) 'cost_status': costStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SaleItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? saleId,
    Value<String>? lineType,
    Value<String?>? productId,
    Value<String?>? serviceId,
    Value<String>? itemNameSnapshot,
    Value<int>? quantityMilli,
    Value<int>? unitPriceCop4,
    Value<int>? lineSubtotalCop4,
    Value<int?>? unitCostSnapshotCop4,
    Value<String>? costStatus,
    Value<String>? createdAt,
    Value<int>? rowid,
  }) {
    return SaleItemsCompanion(
      id: id ?? this.id,
      saleId: saleId ?? this.saleId,
      lineType: lineType ?? this.lineType,
      productId: productId ?? this.productId,
      serviceId: serviceId ?? this.serviceId,
      itemNameSnapshot: itemNameSnapshot ?? this.itemNameSnapshot,
      quantityMilli: quantityMilli ?? this.quantityMilli,
      unitPriceCop4: unitPriceCop4 ?? this.unitPriceCop4,
      lineSubtotalCop4: lineSubtotalCop4 ?? this.lineSubtotalCop4,
      unitCostSnapshotCop4: unitCostSnapshotCop4 ?? this.unitCostSnapshotCop4,
      costStatus: costStatus ?? this.costStatus,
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
    if (saleId.present) {
      map['sale_id'] = Variable<String>(saleId.value);
    }
    if (lineType.present) {
      map['line_type'] = Variable<String>(lineType.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (serviceId.present) {
      map['service_id'] = Variable<String>(serviceId.value);
    }
    if (itemNameSnapshot.present) {
      map['item_name_snapshot'] = Variable<String>(itemNameSnapshot.value);
    }
    if (quantityMilli.present) {
      map['quantity_milli'] = Variable<int>(quantityMilli.value);
    }
    if (unitPriceCop4.present) {
      map['unit_price_cop4'] = Variable<int>(unitPriceCop4.value);
    }
    if (lineSubtotalCop4.present) {
      map['line_subtotal_cop4'] = Variable<int>(lineSubtotalCop4.value);
    }
    if (unitCostSnapshotCop4.present) {
      map['unit_cost_snapshot_cop4'] = Variable<int>(
        unitCostSnapshotCop4.value,
      );
    }
    if (costStatus.present) {
      map['cost_status'] = Variable<String>(costStatus.value);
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
    return (StringBuffer('SaleItemsCompanion(')
          ..write('id: $id, ')
          ..write('saleId: $saleId, ')
          ..write('lineType: $lineType, ')
          ..write('productId: $productId, ')
          ..write('serviceId: $serviceId, ')
          ..write('itemNameSnapshot: $itemNameSnapshot, ')
          ..write('quantityMilli: $quantityMilli, ')
          ..write('unitPriceCop4: $unitPriceCop4, ')
          ..write('lineSubtotalCop4: $lineSubtotalCop4, ')
          ..write('unitCostSnapshotCop4: $unitCostSnapshotCop4, ')
          ..write('costStatus: $costStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SaleReturnsTable extends SaleReturns
    with TableInfo<$SaleReturnsTable, SaleReturn> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SaleReturnsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _originalSaleIdMeta = const VerificationMeta(
    'originalSaleId',
  );
  @override
  late final GeneratedColumn<String> originalSaleId = GeneratedColumn<String>(
    'original_sale_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sales (id)',
    ),
  );
  static const VerificationMeta _returnDateMeta = const VerificationMeta(
    'returnDate',
  );
  @override
  late final GeneratedColumn<String> returnDate = GeneratedColumn<String>(
    'return_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _returnTypeMeta = const VerificationMeta(
    'returnType',
  );
  @override
  late final GeneratedColumn<String> returnType = GeneratedColumn<String>(
    'return_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refundMethodMeta = const VerificationMeta(
    'refundMethod',
  );
  @override
  late final GeneratedColumn<String> refundMethod = GeneratedColumn<String>(
    'refund_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refundAmountCop4Meta = const VerificationMeta(
    'refundAmountCop4',
  );
  @override
  late final GeneratedColumn<int> refundAmountCop4 = GeneratedColumn<int>(
    'refund_amount_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _replacementSaleIdMeta = const VerificationMeta(
    'replacementSaleId',
  );
  @override
  late final GeneratedColumn<String> replacementSaleId =
      GeneratedColumn<String>(
        'replacement_sale_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES sales (id)',
        ),
      );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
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
    operationKey,
    originalSaleId,
    returnDate,
    returnType,
    refundMethod,
    refundAmountCop4,
    replacementSaleId,
    reason,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sale_returns';
  @override
  VerificationContext validateIntegrity(
    Insertable<SaleReturn> instance, {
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
    if (data.containsKey('original_sale_id')) {
      context.handle(
        _originalSaleIdMeta,
        originalSaleId.isAcceptableOrUnknown(
          data['original_sale_id']!,
          _originalSaleIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originalSaleIdMeta);
    }
    if (data.containsKey('return_date')) {
      context.handle(
        _returnDateMeta,
        returnDate.isAcceptableOrUnknown(data['return_date']!, _returnDateMeta),
      );
    } else if (isInserting) {
      context.missing(_returnDateMeta);
    }
    if (data.containsKey('return_type')) {
      context.handle(
        _returnTypeMeta,
        returnType.isAcceptableOrUnknown(data['return_type']!, _returnTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_returnTypeMeta);
    }
    if (data.containsKey('refund_method')) {
      context.handle(
        _refundMethodMeta,
        refundMethod.isAcceptableOrUnknown(
          data['refund_method']!,
          _refundMethodMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_refundMethodMeta);
    }
    if (data.containsKey('refund_amount_cop4')) {
      context.handle(
        _refundAmountCop4Meta,
        refundAmountCop4.isAcceptableOrUnknown(
          data['refund_amount_cop4']!,
          _refundAmountCop4Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_refundAmountCop4Meta);
    }
    if (data.containsKey('replacement_sale_id')) {
      context.handle(
        _replacementSaleIdMeta,
        replacementSaleId.isAcceptableOrUnknown(
          data['replacement_sale_id']!,
          _replacementSaleIdMeta,
        ),
      );
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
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
  SaleReturn map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SaleReturn(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      operationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_key'],
      )!,
      originalSaleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_sale_id'],
      )!,
      returnDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}return_date'],
      )!,
      returnType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}return_type'],
      )!,
      refundMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}refund_method'],
      )!,
      refundAmountCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}refund_amount_cop4'],
      )!,
      replacementSaleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}replacement_sale_id'],
      ),
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SaleReturnsTable createAlias(String alias) {
    return $SaleReturnsTable(attachedDatabase, alias);
  }
}

class SaleReturn extends DataClass implements Insertable<SaleReturn> {
  final String id;
  final String operationKey;
  final String originalSaleId;
  final String returnDate;
  final String returnType;
  final String refundMethod;
  final int refundAmountCop4;
  final String? replacementSaleId;
  final String reason;
  final String createdAt;
  const SaleReturn({
    required this.id,
    required this.operationKey,
    required this.originalSaleId,
    required this.returnDate,
    required this.returnType,
    required this.refundMethod,
    required this.refundAmountCop4,
    this.replacementSaleId,
    required this.reason,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['operation_key'] = Variable<String>(operationKey);
    map['original_sale_id'] = Variable<String>(originalSaleId);
    map['return_date'] = Variable<String>(returnDate);
    map['return_type'] = Variable<String>(returnType);
    map['refund_method'] = Variable<String>(refundMethod);
    map['refund_amount_cop4'] = Variable<int>(refundAmountCop4);
    if (!nullToAbsent || replacementSaleId != null) {
      map['replacement_sale_id'] = Variable<String>(replacementSaleId);
    }
    map['reason'] = Variable<String>(reason);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  SaleReturnsCompanion toCompanion(bool nullToAbsent) {
    return SaleReturnsCompanion(
      id: Value(id),
      operationKey: Value(operationKey),
      originalSaleId: Value(originalSaleId),
      returnDate: Value(returnDate),
      returnType: Value(returnType),
      refundMethod: Value(refundMethod),
      refundAmountCop4: Value(refundAmountCop4),
      replacementSaleId: replacementSaleId == null && nullToAbsent
          ? const Value.absent()
          : Value(replacementSaleId),
      reason: Value(reason),
      createdAt: Value(createdAt),
    );
  }

  factory SaleReturn.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SaleReturn(
      id: serializer.fromJson<String>(json['id']),
      operationKey: serializer.fromJson<String>(json['operationKey']),
      originalSaleId: serializer.fromJson<String>(json['originalSaleId']),
      returnDate: serializer.fromJson<String>(json['returnDate']),
      returnType: serializer.fromJson<String>(json['returnType']),
      refundMethod: serializer.fromJson<String>(json['refundMethod']),
      refundAmountCop4: serializer.fromJson<int>(json['refundAmountCop4']),
      replacementSaleId: serializer.fromJson<String?>(
        json['replacementSaleId'],
      ),
      reason: serializer.fromJson<String>(json['reason']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'operationKey': serializer.toJson<String>(operationKey),
      'originalSaleId': serializer.toJson<String>(originalSaleId),
      'returnDate': serializer.toJson<String>(returnDate),
      'returnType': serializer.toJson<String>(returnType),
      'refundMethod': serializer.toJson<String>(refundMethod),
      'refundAmountCop4': serializer.toJson<int>(refundAmountCop4),
      'replacementSaleId': serializer.toJson<String?>(replacementSaleId),
      'reason': serializer.toJson<String>(reason),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  SaleReturn copyWith({
    String? id,
    String? operationKey,
    String? originalSaleId,
    String? returnDate,
    String? returnType,
    String? refundMethod,
    int? refundAmountCop4,
    Value<String?> replacementSaleId = const Value.absent(),
    String? reason,
    String? createdAt,
  }) => SaleReturn(
    id: id ?? this.id,
    operationKey: operationKey ?? this.operationKey,
    originalSaleId: originalSaleId ?? this.originalSaleId,
    returnDate: returnDate ?? this.returnDate,
    returnType: returnType ?? this.returnType,
    refundMethod: refundMethod ?? this.refundMethod,
    refundAmountCop4: refundAmountCop4 ?? this.refundAmountCop4,
    replacementSaleId: replacementSaleId.present
        ? replacementSaleId.value
        : this.replacementSaleId,
    reason: reason ?? this.reason,
    createdAt: createdAt ?? this.createdAt,
  );
  SaleReturn copyWithCompanion(SaleReturnsCompanion data) {
    return SaleReturn(
      id: data.id.present ? data.id.value : this.id,
      operationKey: data.operationKey.present
          ? data.operationKey.value
          : this.operationKey,
      originalSaleId: data.originalSaleId.present
          ? data.originalSaleId.value
          : this.originalSaleId,
      returnDate: data.returnDate.present
          ? data.returnDate.value
          : this.returnDate,
      returnType: data.returnType.present
          ? data.returnType.value
          : this.returnType,
      refundMethod: data.refundMethod.present
          ? data.refundMethod.value
          : this.refundMethod,
      refundAmountCop4: data.refundAmountCop4.present
          ? data.refundAmountCop4.value
          : this.refundAmountCop4,
      replacementSaleId: data.replacementSaleId.present
          ? data.replacementSaleId.value
          : this.replacementSaleId,
      reason: data.reason.present ? data.reason.value : this.reason,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SaleReturn(')
          ..write('id: $id, ')
          ..write('operationKey: $operationKey, ')
          ..write('originalSaleId: $originalSaleId, ')
          ..write('returnDate: $returnDate, ')
          ..write('returnType: $returnType, ')
          ..write('refundMethod: $refundMethod, ')
          ..write('refundAmountCop4: $refundAmountCop4, ')
          ..write('replacementSaleId: $replacementSaleId, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    operationKey,
    originalSaleId,
    returnDate,
    returnType,
    refundMethod,
    refundAmountCop4,
    replacementSaleId,
    reason,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SaleReturn &&
          other.id == this.id &&
          other.operationKey == this.operationKey &&
          other.originalSaleId == this.originalSaleId &&
          other.returnDate == this.returnDate &&
          other.returnType == this.returnType &&
          other.refundMethod == this.refundMethod &&
          other.refundAmountCop4 == this.refundAmountCop4 &&
          other.replacementSaleId == this.replacementSaleId &&
          other.reason == this.reason &&
          other.createdAt == this.createdAt);
}

class SaleReturnsCompanion extends UpdateCompanion<SaleReturn> {
  final Value<String> id;
  final Value<String> operationKey;
  final Value<String> originalSaleId;
  final Value<String> returnDate;
  final Value<String> returnType;
  final Value<String> refundMethod;
  final Value<int> refundAmountCop4;
  final Value<String?> replacementSaleId;
  final Value<String> reason;
  final Value<String> createdAt;
  final Value<int> rowid;
  const SaleReturnsCompanion({
    this.id = const Value.absent(),
    this.operationKey = const Value.absent(),
    this.originalSaleId = const Value.absent(),
    this.returnDate = const Value.absent(),
    this.returnType = const Value.absent(),
    this.refundMethod = const Value.absent(),
    this.refundAmountCop4 = const Value.absent(),
    this.replacementSaleId = const Value.absent(),
    this.reason = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SaleReturnsCompanion.insert({
    required String id,
    required String operationKey,
    required String originalSaleId,
    required String returnDate,
    required String returnType,
    required String refundMethod,
    required int refundAmountCop4,
    this.replacementSaleId = const Value.absent(),
    required String reason,
    required String createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       operationKey = Value(operationKey),
       originalSaleId = Value(originalSaleId),
       returnDate = Value(returnDate),
       returnType = Value(returnType),
       refundMethod = Value(refundMethod),
       refundAmountCop4 = Value(refundAmountCop4),
       reason = Value(reason),
       createdAt = Value(createdAt);
  static Insertable<SaleReturn> custom({
    Expression<String>? id,
    Expression<String>? operationKey,
    Expression<String>? originalSaleId,
    Expression<String>? returnDate,
    Expression<String>? returnType,
    Expression<String>? refundMethod,
    Expression<int>? refundAmountCop4,
    Expression<String>? replacementSaleId,
    Expression<String>? reason,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (operationKey != null) 'operation_key': operationKey,
      if (originalSaleId != null) 'original_sale_id': originalSaleId,
      if (returnDate != null) 'return_date': returnDate,
      if (returnType != null) 'return_type': returnType,
      if (refundMethod != null) 'refund_method': refundMethod,
      if (refundAmountCop4 != null) 'refund_amount_cop4': refundAmountCop4,
      if (replacementSaleId != null) 'replacement_sale_id': replacementSaleId,
      if (reason != null) 'reason': reason,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SaleReturnsCompanion copyWith({
    Value<String>? id,
    Value<String>? operationKey,
    Value<String>? originalSaleId,
    Value<String>? returnDate,
    Value<String>? returnType,
    Value<String>? refundMethod,
    Value<int>? refundAmountCop4,
    Value<String?>? replacementSaleId,
    Value<String>? reason,
    Value<String>? createdAt,
    Value<int>? rowid,
  }) {
    return SaleReturnsCompanion(
      id: id ?? this.id,
      operationKey: operationKey ?? this.operationKey,
      originalSaleId: originalSaleId ?? this.originalSaleId,
      returnDate: returnDate ?? this.returnDate,
      returnType: returnType ?? this.returnType,
      refundMethod: refundMethod ?? this.refundMethod,
      refundAmountCop4: refundAmountCop4 ?? this.refundAmountCop4,
      replacementSaleId: replacementSaleId ?? this.replacementSaleId,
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
    if (operationKey.present) {
      map['operation_key'] = Variable<String>(operationKey.value);
    }
    if (originalSaleId.present) {
      map['original_sale_id'] = Variable<String>(originalSaleId.value);
    }
    if (returnDate.present) {
      map['return_date'] = Variable<String>(returnDate.value);
    }
    if (returnType.present) {
      map['return_type'] = Variable<String>(returnType.value);
    }
    if (refundMethod.present) {
      map['refund_method'] = Variable<String>(refundMethod.value);
    }
    if (refundAmountCop4.present) {
      map['refund_amount_cop4'] = Variable<int>(refundAmountCop4.value);
    }
    if (replacementSaleId.present) {
      map['replacement_sale_id'] = Variable<String>(replacementSaleId.value);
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
    return (StringBuffer('SaleReturnsCompanion(')
          ..write('id: $id, ')
          ..write('operationKey: $operationKey, ')
          ..write('originalSaleId: $originalSaleId, ')
          ..write('returnDate: $returnDate, ')
          ..write('returnType: $returnType, ')
          ..write('refundMethod: $refundMethod, ')
          ..write('refundAmountCop4: $refundAmountCop4, ')
          ..write('replacementSaleId: $replacementSaleId, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SaleReturnItemsTable extends SaleReturnItems
    with TableInfo<$SaleReturnItemsTable, SaleReturnItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SaleReturnItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saleReturnIdMeta = const VerificationMeta(
    'saleReturnId',
  );
  @override
  late final GeneratedColumn<String> saleReturnId = GeneratedColumn<String>(
    'sale_return_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sale_returns (id)',
    ),
  );
  static const VerificationMeta _originalSaleItemIdMeta =
      const VerificationMeta('originalSaleItemId');
  @override
  late final GeneratedColumn<String> originalSaleItemId =
      GeneratedColumn<String>(
        'original_sale_item_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES sale_items (id)',
        ),
      );
  static const VerificationMeta _quantityReturnedMilliMeta =
      const VerificationMeta('quantityReturnedMilli');
  @override
  late final GeneratedColumn<int> quantityReturnedMilli = GeneratedColumn<int>(
    'quantity_returned_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemConditionMeta = const VerificationMeta(
    'itemCondition',
  );
  @override
  late final GeneratedColumn<String> itemCondition = GeneratedColumn<String>(
    'item_condition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refundLineCop4Meta = const VerificationMeta(
    'refundLineCop4',
  );
  @override
  late final GeneratedColumn<int> refundLineCop4 = GeneratedColumn<int>(
    'refund_line_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reversedUnitCostCop4Meta =
      const VerificationMeta('reversedUnitCostCop4');
  @override
  late final GeneratedColumn<int> reversedUnitCostCop4 = GeneratedColumn<int>(
    'reversed_unit_cost_cop4',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    saleReturnId,
    originalSaleItemId,
    quantityReturnedMilli,
    itemCondition,
    refundLineCop4,
    reversedUnitCostCop4,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sale_return_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<SaleReturnItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sale_return_id')) {
      context.handle(
        _saleReturnIdMeta,
        saleReturnId.isAcceptableOrUnknown(
          data['sale_return_id']!,
          _saleReturnIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_saleReturnIdMeta);
    }
    if (data.containsKey('original_sale_item_id')) {
      context.handle(
        _originalSaleItemIdMeta,
        originalSaleItemId.isAcceptableOrUnknown(
          data['original_sale_item_id']!,
          _originalSaleItemIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originalSaleItemIdMeta);
    }
    if (data.containsKey('quantity_returned_milli')) {
      context.handle(
        _quantityReturnedMilliMeta,
        quantityReturnedMilli.isAcceptableOrUnknown(
          data['quantity_returned_milli']!,
          _quantityReturnedMilliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_quantityReturnedMilliMeta);
    }
    if (data.containsKey('item_condition')) {
      context.handle(
        _itemConditionMeta,
        itemCondition.isAcceptableOrUnknown(
          data['item_condition']!,
          _itemConditionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_itemConditionMeta);
    }
    if (data.containsKey('refund_line_cop4')) {
      context.handle(
        _refundLineCop4Meta,
        refundLineCop4.isAcceptableOrUnknown(
          data['refund_line_cop4']!,
          _refundLineCop4Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_refundLineCop4Meta);
    }
    if (data.containsKey('reversed_unit_cost_cop4')) {
      context.handle(
        _reversedUnitCostCop4Meta,
        reversedUnitCostCop4.isAcceptableOrUnknown(
          data['reversed_unit_cost_cop4']!,
          _reversedUnitCostCop4Meta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SaleReturnItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SaleReturnItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      saleReturnId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sale_return_id'],
      )!,
      originalSaleItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_sale_item_id'],
      )!,
      quantityReturnedMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity_returned_milli'],
      )!,
      itemCondition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_condition'],
      )!,
      refundLineCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}refund_line_cop4'],
      )!,
      reversedUnitCostCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reversed_unit_cost_cop4'],
      ),
    );
  }

  @override
  $SaleReturnItemsTable createAlias(String alias) {
    return $SaleReturnItemsTable(attachedDatabase, alias);
  }
}

class SaleReturnItem extends DataClass implements Insertable<SaleReturnItem> {
  final String id;
  final String saleReturnId;
  final String originalSaleItemId;
  final int quantityReturnedMilli;
  final String itemCondition;
  final int refundLineCop4;
  final int? reversedUnitCostCop4;
  const SaleReturnItem({
    required this.id,
    required this.saleReturnId,
    required this.originalSaleItemId,
    required this.quantityReturnedMilli,
    required this.itemCondition,
    required this.refundLineCop4,
    this.reversedUnitCostCop4,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sale_return_id'] = Variable<String>(saleReturnId);
    map['original_sale_item_id'] = Variable<String>(originalSaleItemId);
    map['quantity_returned_milli'] = Variable<int>(quantityReturnedMilli);
    map['item_condition'] = Variable<String>(itemCondition);
    map['refund_line_cop4'] = Variable<int>(refundLineCop4);
    if (!nullToAbsent || reversedUnitCostCop4 != null) {
      map['reversed_unit_cost_cop4'] = Variable<int>(reversedUnitCostCop4);
    }
    return map;
  }

  SaleReturnItemsCompanion toCompanion(bool nullToAbsent) {
    return SaleReturnItemsCompanion(
      id: Value(id),
      saleReturnId: Value(saleReturnId),
      originalSaleItemId: Value(originalSaleItemId),
      quantityReturnedMilli: Value(quantityReturnedMilli),
      itemCondition: Value(itemCondition),
      refundLineCop4: Value(refundLineCop4),
      reversedUnitCostCop4: reversedUnitCostCop4 == null && nullToAbsent
          ? const Value.absent()
          : Value(reversedUnitCostCop4),
    );
  }

  factory SaleReturnItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SaleReturnItem(
      id: serializer.fromJson<String>(json['id']),
      saleReturnId: serializer.fromJson<String>(json['saleReturnId']),
      originalSaleItemId: serializer.fromJson<String>(
        json['originalSaleItemId'],
      ),
      quantityReturnedMilli: serializer.fromJson<int>(
        json['quantityReturnedMilli'],
      ),
      itemCondition: serializer.fromJson<String>(json['itemCondition']),
      refundLineCop4: serializer.fromJson<int>(json['refundLineCop4']),
      reversedUnitCostCop4: serializer.fromJson<int?>(
        json['reversedUnitCostCop4'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'saleReturnId': serializer.toJson<String>(saleReturnId),
      'originalSaleItemId': serializer.toJson<String>(originalSaleItemId),
      'quantityReturnedMilli': serializer.toJson<int>(quantityReturnedMilli),
      'itemCondition': serializer.toJson<String>(itemCondition),
      'refundLineCop4': serializer.toJson<int>(refundLineCop4),
      'reversedUnitCostCop4': serializer.toJson<int?>(reversedUnitCostCop4),
    };
  }

  SaleReturnItem copyWith({
    String? id,
    String? saleReturnId,
    String? originalSaleItemId,
    int? quantityReturnedMilli,
    String? itemCondition,
    int? refundLineCop4,
    Value<int?> reversedUnitCostCop4 = const Value.absent(),
  }) => SaleReturnItem(
    id: id ?? this.id,
    saleReturnId: saleReturnId ?? this.saleReturnId,
    originalSaleItemId: originalSaleItemId ?? this.originalSaleItemId,
    quantityReturnedMilli: quantityReturnedMilli ?? this.quantityReturnedMilli,
    itemCondition: itemCondition ?? this.itemCondition,
    refundLineCop4: refundLineCop4 ?? this.refundLineCop4,
    reversedUnitCostCop4: reversedUnitCostCop4.present
        ? reversedUnitCostCop4.value
        : this.reversedUnitCostCop4,
  );
  SaleReturnItem copyWithCompanion(SaleReturnItemsCompanion data) {
    return SaleReturnItem(
      id: data.id.present ? data.id.value : this.id,
      saleReturnId: data.saleReturnId.present
          ? data.saleReturnId.value
          : this.saleReturnId,
      originalSaleItemId: data.originalSaleItemId.present
          ? data.originalSaleItemId.value
          : this.originalSaleItemId,
      quantityReturnedMilli: data.quantityReturnedMilli.present
          ? data.quantityReturnedMilli.value
          : this.quantityReturnedMilli,
      itemCondition: data.itemCondition.present
          ? data.itemCondition.value
          : this.itemCondition,
      refundLineCop4: data.refundLineCop4.present
          ? data.refundLineCop4.value
          : this.refundLineCop4,
      reversedUnitCostCop4: data.reversedUnitCostCop4.present
          ? data.reversedUnitCostCop4.value
          : this.reversedUnitCostCop4,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SaleReturnItem(')
          ..write('id: $id, ')
          ..write('saleReturnId: $saleReturnId, ')
          ..write('originalSaleItemId: $originalSaleItemId, ')
          ..write('quantityReturnedMilli: $quantityReturnedMilli, ')
          ..write('itemCondition: $itemCondition, ')
          ..write('refundLineCop4: $refundLineCop4, ')
          ..write('reversedUnitCostCop4: $reversedUnitCostCop4')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    saleReturnId,
    originalSaleItemId,
    quantityReturnedMilli,
    itemCondition,
    refundLineCop4,
    reversedUnitCostCop4,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SaleReturnItem &&
          other.id == this.id &&
          other.saleReturnId == this.saleReturnId &&
          other.originalSaleItemId == this.originalSaleItemId &&
          other.quantityReturnedMilli == this.quantityReturnedMilli &&
          other.itemCondition == this.itemCondition &&
          other.refundLineCop4 == this.refundLineCop4 &&
          other.reversedUnitCostCop4 == this.reversedUnitCostCop4);
}

class SaleReturnItemsCompanion extends UpdateCompanion<SaleReturnItem> {
  final Value<String> id;
  final Value<String> saleReturnId;
  final Value<String> originalSaleItemId;
  final Value<int> quantityReturnedMilli;
  final Value<String> itemCondition;
  final Value<int> refundLineCop4;
  final Value<int?> reversedUnitCostCop4;
  final Value<int> rowid;
  const SaleReturnItemsCompanion({
    this.id = const Value.absent(),
    this.saleReturnId = const Value.absent(),
    this.originalSaleItemId = const Value.absent(),
    this.quantityReturnedMilli = const Value.absent(),
    this.itemCondition = const Value.absent(),
    this.refundLineCop4 = const Value.absent(),
    this.reversedUnitCostCop4 = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SaleReturnItemsCompanion.insert({
    required String id,
    required String saleReturnId,
    required String originalSaleItemId,
    required int quantityReturnedMilli,
    required String itemCondition,
    required int refundLineCop4,
    this.reversedUnitCostCop4 = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       saleReturnId = Value(saleReturnId),
       originalSaleItemId = Value(originalSaleItemId),
       quantityReturnedMilli = Value(quantityReturnedMilli),
       itemCondition = Value(itemCondition),
       refundLineCop4 = Value(refundLineCop4);
  static Insertable<SaleReturnItem> custom({
    Expression<String>? id,
    Expression<String>? saleReturnId,
    Expression<String>? originalSaleItemId,
    Expression<int>? quantityReturnedMilli,
    Expression<String>? itemCondition,
    Expression<int>? refundLineCop4,
    Expression<int>? reversedUnitCostCop4,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (saleReturnId != null) 'sale_return_id': saleReturnId,
      if (originalSaleItemId != null)
        'original_sale_item_id': originalSaleItemId,
      if (quantityReturnedMilli != null)
        'quantity_returned_milli': quantityReturnedMilli,
      if (itemCondition != null) 'item_condition': itemCondition,
      if (refundLineCop4 != null) 'refund_line_cop4': refundLineCop4,
      if (reversedUnitCostCop4 != null)
        'reversed_unit_cost_cop4': reversedUnitCostCop4,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SaleReturnItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? saleReturnId,
    Value<String>? originalSaleItemId,
    Value<int>? quantityReturnedMilli,
    Value<String>? itemCondition,
    Value<int>? refundLineCop4,
    Value<int?>? reversedUnitCostCop4,
    Value<int>? rowid,
  }) {
    return SaleReturnItemsCompanion(
      id: id ?? this.id,
      saleReturnId: saleReturnId ?? this.saleReturnId,
      originalSaleItemId: originalSaleItemId ?? this.originalSaleItemId,
      quantityReturnedMilli:
          quantityReturnedMilli ?? this.quantityReturnedMilli,
      itemCondition: itemCondition ?? this.itemCondition,
      refundLineCop4: refundLineCop4 ?? this.refundLineCop4,
      reversedUnitCostCop4: reversedUnitCostCop4 ?? this.reversedUnitCostCop4,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (saleReturnId.present) {
      map['sale_return_id'] = Variable<String>(saleReturnId.value);
    }
    if (originalSaleItemId.present) {
      map['original_sale_item_id'] = Variable<String>(originalSaleItemId.value);
    }
    if (quantityReturnedMilli.present) {
      map['quantity_returned_milli'] = Variable<int>(
        quantityReturnedMilli.value,
      );
    }
    if (itemCondition.present) {
      map['item_condition'] = Variable<String>(itemCondition.value);
    }
    if (refundLineCop4.present) {
      map['refund_line_cop4'] = Variable<int>(refundLineCop4.value);
    }
    if (reversedUnitCostCop4.present) {
      map['reversed_unit_cost_cop4'] = Variable<int>(
        reversedUnitCostCop4.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SaleReturnItemsCompanion(')
          ..write('id: $id, ')
          ..write('saleReturnId: $saleReturnId, ')
          ..write('originalSaleItemId: $originalSaleItemId, ')
          ..write('quantityReturnedMilli: $quantityReturnedMilli, ')
          ..write('itemCondition: $itemCondition, ')
          ..write('refundLineCop4: $refundLineCop4, ')
          ..write('reversedUnitCostCop4: $reversedUnitCostCop4, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DailyClosuresTable extends DailyClosures
    with TableInfo<$DailyClosuresTable, DailyClosure> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyClosuresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _businessDateMeta = const VerificationMeta(
    'businessDate',
  );
  @override
  late final GeneratedColumn<String> businessDate = GeneratedColumn<String>(
    'business_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionNumberMeta = const VerificationMeta(
    'versionNumber',
  );
  @override
  late final GeneratedColumn<int> versionNumber = GeneratedColumn<int>(
    'version_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _isCurrentMeta = const VerificationMeta(
    'isCurrent',
  );
  @override
  late final GeneratedColumn<bool> isCurrent = GeneratedColumn<bool>(
    'is_current',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_current" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _previousClosureIdMeta = const VerificationMeta(
    'previousClosureId',
  );
  @override
  late final GeneratedColumn<String> previousClosureId =
      GeneratedColumn<String>(
        'previous_closure_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES daily_closures (id)',
        ),
      );
  static const VerificationMeta _reopenReasonMeta = const VerificationMeta(
    'reopenReason',
  );
  @override
  late final GeneratedColumn<String> reopenReason = GeneratedColumn<String>(
    'reopen_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _closureStatusMeta = const VerificationMeta(
    'closureStatus',
  );
  @override
  late final GeneratedColumn<String> closureStatus = GeneratedColumn<String>(
    'closure_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _declarationScopeMeta = const VerificationMeta(
    'declarationScope',
  );
  @override
  late final GeneratedColumn<String> declarationScope = GeneratedColumn<String>(
    'declaration_scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _declaredSalesCop4Meta = const VerificationMeta(
    'declaredSalesCop4',
  );
  @override
  late final GeneratedColumn<int> declaredSalesCop4 = GeneratedColumn<int>(
    'declared_sales_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _itemizedSalesCop4Meta = const VerificationMeta(
    'itemizedSalesCop4',
  );
  @override
  late final GeneratedColumn<int> itemizedSalesCop4 = GeneratedColumn<int>(
    'itemized_sales_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _unitemizedSalesCop4Meta =
      const VerificationMeta('unitemizedSalesCop4');
  @override
  late final GeneratedColumn<int> unitemizedSalesCop4 = GeneratedColumn<int>(
    'unitemized_sales_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _countedCashCop4Meta = const VerificationMeta(
    'countedCashCop4',
  );
  @override
  late final GeneratedColumn<int> countedCashCop4 = GeneratedColumn<int>(
    'counted_cash_cop4',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _expectedCashCop4Meta = const VerificationMeta(
    'expectedCashCop4',
  );
  @override
  late final GeneratedColumn<int> expectedCashCop4 = GeneratedColumn<int>(
    'expected_cash_cop4',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cashDifferenceCop4Meta =
      const VerificationMeta('cashDifferenceCop4');
  @override
  late final GeneratedColumn<int> cashDifferenceCop4 = GeneratedColumn<int>(
    'cash_difference_cop4',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _confirmedNequiSalesCop4Meta =
      const VerificationMeta('confirmedNequiSalesCop4');
  @override
  late final GeneratedColumn<int> confirmedNequiSalesCop4 =
      GeneratedColumn<int>(
        'confirmed_nequi_sales_cop4',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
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
  static const VerificationMeta _closedAtMeta = const VerificationMeta(
    'closedAt',
  );
  @override
  late final GeneratedColumn<String> closedAt = GeneratedColumn<String>(
    'closed_at',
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
    businessDate,
    versionNumber,
    isCurrent,
    previousClosureId,
    reopenReason,
    closureStatus,
    declarationScope,
    declaredSalesCop4,
    itemizedSalesCop4,
    unitemizedSalesCop4,
    countedCashCop4,
    expectedCashCop4,
    cashDifferenceCop4,
    confirmedNequiSalesCop4,
    notes,
    closedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_closures';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyClosure> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('version_number')) {
      context.handle(
        _versionNumberMeta,
        versionNumber.isAcceptableOrUnknown(
          data['version_number']!,
          _versionNumberMeta,
        ),
      );
    }
    if (data.containsKey('is_current')) {
      context.handle(
        _isCurrentMeta,
        isCurrent.isAcceptableOrUnknown(data['is_current']!, _isCurrentMeta),
      );
    }
    if (data.containsKey('previous_closure_id')) {
      context.handle(
        _previousClosureIdMeta,
        previousClosureId.isAcceptableOrUnknown(
          data['previous_closure_id']!,
          _previousClosureIdMeta,
        ),
      );
    }
    if (data.containsKey('reopen_reason')) {
      context.handle(
        _reopenReasonMeta,
        reopenReason.isAcceptableOrUnknown(
          data['reopen_reason']!,
          _reopenReasonMeta,
        ),
      );
    }
    if (data.containsKey('closure_status')) {
      context.handle(
        _closureStatusMeta,
        closureStatus.isAcceptableOrUnknown(
          data['closure_status']!,
          _closureStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_closureStatusMeta);
    }
    if (data.containsKey('declaration_scope')) {
      context.handle(
        _declarationScopeMeta,
        declarationScope.isAcceptableOrUnknown(
          data['declaration_scope']!,
          _declarationScopeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_declarationScopeMeta);
    }
    if (data.containsKey('declared_sales_cop4')) {
      context.handle(
        _declaredSalesCop4Meta,
        declaredSalesCop4.isAcceptableOrUnknown(
          data['declared_sales_cop4']!,
          _declaredSalesCop4Meta,
        ),
      );
    }
    if (data.containsKey('itemized_sales_cop4')) {
      context.handle(
        _itemizedSalesCop4Meta,
        itemizedSalesCop4.isAcceptableOrUnknown(
          data['itemized_sales_cop4']!,
          _itemizedSalesCop4Meta,
        ),
      );
    }
    if (data.containsKey('unitemized_sales_cop4')) {
      context.handle(
        _unitemizedSalesCop4Meta,
        unitemizedSalesCop4.isAcceptableOrUnknown(
          data['unitemized_sales_cop4']!,
          _unitemizedSalesCop4Meta,
        ),
      );
    }
    if (data.containsKey('counted_cash_cop4')) {
      context.handle(
        _countedCashCop4Meta,
        countedCashCop4.isAcceptableOrUnknown(
          data['counted_cash_cop4']!,
          _countedCashCop4Meta,
        ),
      );
    }
    if (data.containsKey('expected_cash_cop4')) {
      context.handle(
        _expectedCashCop4Meta,
        expectedCashCop4.isAcceptableOrUnknown(
          data['expected_cash_cop4']!,
          _expectedCashCop4Meta,
        ),
      );
    }
    if (data.containsKey('cash_difference_cop4')) {
      context.handle(
        _cashDifferenceCop4Meta,
        cashDifferenceCop4.isAcceptableOrUnknown(
          data['cash_difference_cop4']!,
          _cashDifferenceCop4Meta,
        ),
      );
    }
    if (data.containsKey('confirmed_nequi_sales_cop4')) {
      context.handle(
        _confirmedNequiSalesCop4Meta,
        confirmedNequiSalesCop4.isAcceptableOrUnknown(
          data['confirmed_nequi_sales_cop4']!,
          _confirmedNequiSalesCop4Meta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('closed_at')) {
      context.handle(
        _closedAtMeta,
        closedAt.isAcceptableOrUnknown(data['closed_at']!, _closedAtMeta),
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
  DailyClosure map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyClosure(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      businessDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}business_date'],
      )!,
      versionNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version_number'],
      )!,
      isCurrent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_current'],
      )!,
      previousClosureId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}previous_closure_id'],
      ),
      reopenReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reopen_reason'],
      ),
      closureStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}closure_status'],
      )!,
      declarationScope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}declaration_scope'],
      )!,
      declaredSalesCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}declared_sales_cop4'],
      )!,
      itemizedSalesCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}itemized_sales_cop4'],
      )!,
      unitemizedSalesCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unitemized_sales_cop4'],
      )!,
      countedCashCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}counted_cash_cop4'],
      ),
      expectedCashCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expected_cash_cop4'],
      ),
      cashDifferenceCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cash_difference_cop4'],
      ),
      confirmedNequiSalesCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}confirmed_nequi_sales_cop4'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      closedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}closed_at'],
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
  $DailyClosuresTable createAlias(String alias) {
    return $DailyClosuresTable(attachedDatabase, alias);
  }
}

class DailyClosure extends DataClass implements Insertable<DailyClosure> {
  final String id;
  final String businessDate;
  final int versionNumber;
  final bool isCurrent;
  final String? previousClosureId;
  final String? reopenReason;
  final String closureStatus;
  final String declarationScope;
  final int declaredSalesCop4;
  final int itemizedSalesCop4;
  final int unitemizedSalesCop4;
  final int? countedCashCop4;
  final int? expectedCashCop4;
  final int? cashDifferenceCop4;
  final int? confirmedNequiSalesCop4;
  final String? notes;
  final String? closedAt;
  final String createdAt;
  final String updatedAt;
  const DailyClosure({
    required this.id,
    required this.businessDate,
    required this.versionNumber,
    required this.isCurrent,
    this.previousClosureId,
    this.reopenReason,
    required this.closureStatus,
    required this.declarationScope,
    required this.declaredSalesCop4,
    required this.itemizedSalesCop4,
    required this.unitemizedSalesCop4,
    this.countedCashCop4,
    this.expectedCashCop4,
    this.cashDifferenceCop4,
    this.confirmedNequiSalesCop4,
    this.notes,
    this.closedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['business_date'] = Variable<String>(businessDate);
    map['version_number'] = Variable<int>(versionNumber);
    map['is_current'] = Variable<bool>(isCurrent);
    if (!nullToAbsent || previousClosureId != null) {
      map['previous_closure_id'] = Variable<String>(previousClosureId);
    }
    if (!nullToAbsent || reopenReason != null) {
      map['reopen_reason'] = Variable<String>(reopenReason);
    }
    map['closure_status'] = Variable<String>(closureStatus);
    map['declaration_scope'] = Variable<String>(declarationScope);
    map['declared_sales_cop4'] = Variable<int>(declaredSalesCop4);
    map['itemized_sales_cop4'] = Variable<int>(itemizedSalesCop4);
    map['unitemized_sales_cop4'] = Variable<int>(unitemizedSalesCop4);
    if (!nullToAbsent || countedCashCop4 != null) {
      map['counted_cash_cop4'] = Variable<int>(countedCashCop4);
    }
    if (!nullToAbsent || expectedCashCop4 != null) {
      map['expected_cash_cop4'] = Variable<int>(expectedCashCop4);
    }
    if (!nullToAbsent || cashDifferenceCop4 != null) {
      map['cash_difference_cop4'] = Variable<int>(cashDifferenceCop4);
    }
    if (!nullToAbsent || confirmedNequiSalesCop4 != null) {
      map['confirmed_nequi_sales_cop4'] = Variable<int>(
        confirmedNequiSalesCop4,
      );
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || closedAt != null) {
      map['closed_at'] = Variable<String>(closedAt);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  DailyClosuresCompanion toCompanion(bool nullToAbsent) {
    return DailyClosuresCompanion(
      id: Value(id),
      businessDate: Value(businessDate),
      versionNumber: Value(versionNumber),
      isCurrent: Value(isCurrent),
      previousClosureId: previousClosureId == null && nullToAbsent
          ? const Value.absent()
          : Value(previousClosureId),
      reopenReason: reopenReason == null && nullToAbsent
          ? const Value.absent()
          : Value(reopenReason),
      closureStatus: Value(closureStatus),
      declarationScope: Value(declarationScope),
      declaredSalesCop4: Value(declaredSalesCop4),
      itemizedSalesCop4: Value(itemizedSalesCop4),
      unitemizedSalesCop4: Value(unitemizedSalesCop4),
      countedCashCop4: countedCashCop4 == null && nullToAbsent
          ? const Value.absent()
          : Value(countedCashCop4),
      expectedCashCop4: expectedCashCop4 == null && nullToAbsent
          ? const Value.absent()
          : Value(expectedCashCop4),
      cashDifferenceCop4: cashDifferenceCop4 == null && nullToAbsent
          ? const Value.absent()
          : Value(cashDifferenceCop4),
      confirmedNequiSalesCop4: confirmedNequiSalesCop4 == null && nullToAbsent
          ? const Value.absent()
          : Value(confirmedNequiSalesCop4),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      closedAt: closedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(closedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DailyClosure.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyClosure(
      id: serializer.fromJson<String>(json['id']),
      businessDate: serializer.fromJson<String>(json['businessDate']),
      versionNumber: serializer.fromJson<int>(json['versionNumber']),
      isCurrent: serializer.fromJson<bool>(json['isCurrent']),
      previousClosureId: serializer.fromJson<String?>(
        json['previousClosureId'],
      ),
      reopenReason: serializer.fromJson<String?>(json['reopenReason']),
      closureStatus: serializer.fromJson<String>(json['closureStatus']),
      declarationScope: serializer.fromJson<String>(json['declarationScope']),
      declaredSalesCop4: serializer.fromJson<int>(json['declaredSalesCop4']),
      itemizedSalesCop4: serializer.fromJson<int>(json['itemizedSalesCop4']),
      unitemizedSalesCop4: serializer.fromJson<int>(
        json['unitemizedSalesCop4'],
      ),
      countedCashCop4: serializer.fromJson<int?>(json['countedCashCop4']),
      expectedCashCop4: serializer.fromJson<int?>(json['expectedCashCop4']),
      cashDifferenceCop4: serializer.fromJson<int?>(json['cashDifferenceCop4']),
      confirmedNequiSalesCop4: serializer.fromJson<int?>(
        json['confirmedNequiSalesCop4'],
      ),
      notes: serializer.fromJson<String?>(json['notes']),
      closedAt: serializer.fromJson<String?>(json['closedAt']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'businessDate': serializer.toJson<String>(businessDate),
      'versionNumber': serializer.toJson<int>(versionNumber),
      'isCurrent': serializer.toJson<bool>(isCurrent),
      'previousClosureId': serializer.toJson<String?>(previousClosureId),
      'reopenReason': serializer.toJson<String?>(reopenReason),
      'closureStatus': serializer.toJson<String>(closureStatus),
      'declarationScope': serializer.toJson<String>(declarationScope),
      'declaredSalesCop4': serializer.toJson<int>(declaredSalesCop4),
      'itemizedSalesCop4': serializer.toJson<int>(itemizedSalesCop4),
      'unitemizedSalesCop4': serializer.toJson<int>(unitemizedSalesCop4),
      'countedCashCop4': serializer.toJson<int?>(countedCashCop4),
      'expectedCashCop4': serializer.toJson<int?>(expectedCashCop4),
      'cashDifferenceCop4': serializer.toJson<int?>(cashDifferenceCop4),
      'confirmedNequiSalesCop4': serializer.toJson<int?>(
        confirmedNequiSalesCop4,
      ),
      'notes': serializer.toJson<String?>(notes),
      'closedAt': serializer.toJson<String?>(closedAt),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  DailyClosure copyWith({
    String? id,
    String? businessDate,
    int? versionNumber,
    bool? isCurrent,
    Value<String?> previousClosureId = const Value.absent(),
    Value<String?> reopenReason = const Value.absent(),
    String? closureStatus,
    String? declarationScope,
    int? declaredSalesCop4,
    int? itemizedSalesCop4,
    int? unitemizedSalesCop4,
    Value<int?> countedCashCop4 = const Value.absent(),
    Value<int?> expectedCashCop4 = const Value.absent(),
    Value<int?> cashDifferenceCop4 = const Value.absent(),
    Value<int?> confirmedNequiSalesCop4 = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<String?> closedAt = const Value.absent(),
    String? createdAt,
    String? updatedAt,
  }) => DailyClosure(
    id: id ?? this.id,
    businessDate: businessDate ?? this.businessDate,
    versionNumber: versionNumber ?? this.versionNumber,
    isCurrent: isCurrent ?? this.isCurrent,
    previousClosureId: previousClosureId.present
        ? previousClosureId.value
        : this.previousClosureId,
    reopenReason: reopenReason.present ? reopenReason.value : this.reopenReason,
    closureStatus: closureStatus ?? this.closureStatus,
    declarationScope: declarationScope ?? this.declarationScope,
    declaredSalesCop4: declaredSalesCop4 ?? this.declaredSalesCop4,
    itemizedSalesCop4: itemizedSalesCop4 ?? this.itemizedSalesCop4,
    unitemizedSalesCop4: unitemizedSalesCop4 ?? this.unitemizedSalesCop4,
    countedCashCop4: countedCashCop4.present
        ? countedCashCop4.value
        : this.countedCashCop4,
    expectedCashCop4: expectedCashCop4.present
        ? expectedCashCop4.value
        : this.expectedCashCop4,
    cashDifferenceCop4: cashDifferenceCop4.present
        ? cashDifferenceCop4.value
        : this.cashDifferenceCop4,
    confirmedNequiSalesCop4: confirmedNequiSalesCop4.present
        ? confirmedNequiSalesCop4.value
        : this.confirmedNequiSalesCop4,
    notes: notes.present ? notes.value : this.notes,
    closedAt: closedAt.present ? closedAt.value : this.closedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DailyClosure copyWithCompanion(DailyClosuresCompanion data) {
    return DailyClosure(
      id: data.id.present ? data.id.value : this.id,
      businessDate: data.businessDate.present
          ? data.businessDate.value
          : this.businessDate,
      versionNumber: data.versionNumber.present
          ? data.versionNumber.value
          : this.versionNumber,
      isCurrent: data.isCurrent.present ? data.isCurrent.value : this.isCurrent,
      previousClosureId: data.previousClosureId.present
          ? data.previousClosureId.value
          : this.previousClosureId,
      reopenReason: data.reopenReason.present
          ? data.reopenReason.value
          : this.reopenReason,
      closureStatus: data.closureStatus.present
          ? data.closureStatus.value
          : this.closureStatus,
      declarationScope: data.declarationScope.present
          ? data.declarationScope.value
          : this.declarationScope,
      declaredSalesCop4: data.declaredSalesCop4.present
          ? data.declaredSalesCop4.value
          : this.declaredSalesCop4,
      itemizedSalesCop4: data.itemizedSalesCop4.present
          ? data.itemizedSalesCop4.value
          : this.itemizedSalesCop4,
      unitemizedSalesCop4: data.unitemizedSalesCop4.present
          ? data.unitemizedSalesCop4.value
          : this.unitemizedSalesCop4,
      countedCashCop4: data.countedCashCop4.present
          ? data.countedCashCop4.value
          : this.countedCashCop4,
      expectedCashCop4: data.expectedCashCop4.present
          ? data.expectedCashCop4.value
          : this.expectedCashCop4,
      cashDifferenceCop4: data.cashDifferenceCop4.present
          ? data.cashDifferenceCop4.value
          : this.cashDifferenceCop4,
      confirmedNequiSalesCop4: data.confirmedNequiSalesCop4.present
          ? data.confirmedNequiSalesCop4.value
          : this.confirmedNequiSalesCop4,
      notes: data.notes.present ? data.notes.value : this.notes,
      closedAt: data.closedAt.present ? data.closedAt.value : this.closedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyClosure(')
          ..write('id: $id, ')
          ..write('businessDate: $businessDate, ')
          ..write('versionNumber: $versionNumber, ')
          ..write('isCurrent: $isCurrent, ')
          ..write('previousClosureId: $previousClosureId, ')
          ..write('reopenReason: $reopenReason, ')
          ..write('closureStatus: $closureStatus, ')
          ..write('declarationScope: $declarationScope, ')
          ..write('declaredSalesCop4: $declaredSalesCop4, ')
          ..write('itemizedSalesCop4: $itemizedSalesCop4, ')
          ..write('unitemizedSalesCop4: $unitemizedSalesCop4, ')
          ..write('countedCashCop4: $countedCashCop4, ')
          ..write('expectedCashCop4: $expectedCashCop4, ')
          ..write('cashDifferenceCop4: $cashDifferenceCop4, ')
          ..write('confirmedNequiSalesCop4: $confirmedNequiSalesCop4, ')
          ..write('notes: $notes, ')
          ..write('closedAt: $closedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    businessDate,
    versionNumber,
    isCurrent,
    previousClosureId,
    reopenReason,
    closureStatus,
    declarationScope,
    declaredSalesCop4,
    itemizedSalesCop4,
    unitemizedSalesCop4,
    countedCashCop4,
    expectedCashCop4,
    cashDifferenceCop4,
    confirmedNequiSalesCop4,
    notes,
    closedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyClosure &&
          other.id == this.id &&
          other.businessDate == this.businessDate &&
          other.versionNumber == this.versionNumber &&
          other.isCurrent == this.isCurrent &&
          other.previousClosureId == this.previousClosureId &&
          other.reopenReason == this.reopenReason &&
          other.closureStatus == this.closureStatus &&
          other.declarationScope == this.declarationScope &&
          other.declaredSalesCop4 == this.declaredSalesCop4 &&
          other.itemizedSalesCop4 == this.itemizedSalesCop4 &&
          other.unitemizedSalesCop4 == this.unitemizedSalesCop4 &&
          other.countedCashCop4 == this.countedCashCop4 &&
          other.expectedCashCop4 == this.expectedCashCop4 &&
          other.cashDifferenceCop4 == this.cashDifferenceCop4 &&
          other.confirmedNequiSalesCop4 == this.confirmedNequiSalesCop4 &&
          other.notes == this.notes &&
          other.closedAt == this.closedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DailyClosuresCompanion extends UpdateCompanion<DailyClosure> {
  final Value<String> id;
  final Value<String> businessDate;
  final Value<int> versionNumber;
  final Value<bool> isCurrent;
  final Value<String?> previousClosureId;
  final Value<String?> reopenReason;
  final Value<String> closureStatus;
  final Value<String> declarationScope;
  final Value<int> declaredSalesCop4;
  final Value<int> itemizedSalesCop4;
  final Value<int> unitemizedSalesCop4;
  final Value<int?> countedCashCop4;
  final Value<int?> expectedCashCop4;
  final Value<int?> cashDifferenceCop4;
  final Value<int?> confirmedNequiSalesCop4;
  final Value<String?> notes;
  final Value<String?> closedAt;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const DailyClosuresCompanion({
    this.id = const Value.absent(),
    this.businessDate = const Value.absent(),
    this.versionNumber = const Value.absent(),
    this.isCurrent = const Value.absent(),
    this.previousClosureId = const Value.absent(),
    this.reopenReason = const Value.absent(),
    this.closureStatus = const Value.absent(),
    this.declarationScope = const Value.absent(),
    this.declaredSalesCop4 = const Value.absent(),
    this.itemizedSalesCop4 = const Value.absent(),
    this.unitemizedSalesCop4 = const Value.absent(),
    this.countedCashCop4 = const Value.absent(),
    this.expectedCashCop4 = const Value.absent(),
    this.cashDifferenceCop4 = const Value.absent(),
    this.confirmedNequiSalesCop4 = const Value.absent(),
    this.notes = const Value.absent(),
    this.closedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyClosuresCompanion.insert({
    required String id,
    required String businessDate,
    this.versionNumber = const Value.absent(),
    this.isCurrent = const Value.absent(),
    this.previousClosureId = const Value.absent(),
    this.reopenReason = const Value.absent(),
    required String closureStatus,
    required String declarationScope,
    this.declaredSalesCop4 = const Value.absent(),
    this.itemizedSalesCop4 = const Value.absent(),
    this.unitemizedSalesCop4 = const Value.absent(),
    this.countedCashCop4 = const Value.absent(),
    this.expectedCashCop4 = const Value.absent(),
    this.cashDifferenceCop4 = const Value.absent(),
    this.confirmedNequiSalesCop4 = const Value.absent(),
    this.notes = const Value.absent(),
    this.closedAt = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       businessDate = Value(businessDate),
       closureStatus = Value(closureStatus),
       declarationScope = Value(declarationScope),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DailyClosure> custom({
    Expression<String>? id,
    Expression<String>? businessDate,
    Expression<int>? versionNumber,
    Expression<bool>? isCurrent,
    Expression<String>? previousClosureId,
    Expression<String>? reopenReason,
    Expression<String>? closureStatus,
    Expression<String>? declarationScope,
    Expression<int>? declaredSalesCop4,
    Expression<int>? itemizedSalesCop4,
    Expression<int>? unitemizedSalesCop4,
    Expression<int>? countedCashCop4,
    Expression<int>? expectedCashCop4,
    Expression<int>? cashDifferenceCop4,
    Expression<int>? confirmedNequiSalesCop4,
    Expression<String>? notes,
    Expression<String>? closedAt,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (businessDate != null) 'business_date': businessDate,
      if (versionNumber != null) 'version_number': versionNumber,
      if (isCurrent != null) 'is_current': isCurrent,
      if (previousClosureId != null) 'previous_closure_id': previousClosureId,
      if (reopenReason != null) 'reopen_reason': reopenReason,
      if (closureStatus != null) 'closure_status': closureStatus,
      if (declarationScope != null) 'declaration_scope': declarationScope,
      if (declaredSalesCop4 != null) 'declared_sales_cop4': declaredSalesCop4,
      if (itemizedSalesCop4 != null) 'itemized_sales_cop4': itemizedSalesCop4,
      if (unitemizedSalesCop4 != null)
        'unitemized_sales_cop4': unitemizedSalesCop4,
      if (countedCashCop4 != null) 'counted_cash_cop4': countedCashCop4,
      if (expectedCashCop4 != null) 'expected_cash_cop4': expectedCashCop4,
      if (cashDifferenceCop4 != null)
        'cash_difference_cop4': cashDifferenceCop4,
      if (confirmedNequiSalesCop4 != null)
        'confirmed_nequi_sales_cop4': confirmedNequiSalesCop4,
      if (notes != null) 'notes': notes,
      if (closedAt != null) 'closed_at': closedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyClosuresCompanion copyWith({
    Value<String>? id,
    Value<String>? businessDate,
    Value<int>? versionNumber,
    Value<bool>? isCurrent,
    Value<String?>? previousClosureId,
    Value<String?>? reopenReason,
    Value<String>? closureStatus,
    Value<String>? declarationScope,
    Value<int>? declaredSalesCop4,
    Value<int>? itemizedSalesCop4,
    Value<int>? unitemizedSalesCop4,
    Value<int?>? countedCashCop4,
    Value<int?>? expectedCashCop4,
    Value<int?>? cashDifferenceCop4,
    Value<int?>? confirmedNequiSalesCop4,
    Value<String?>? notes,
    Value<String?>? closedAt,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return DailyClosuresCompanion(
      id: id ?? this.id,
      businessDate: businessDate ?? this.businessDate,
      versionNumber: versionNumber ?? this.versionNumber,
      isCurrent: isCurrent ?? this.isCurrent,
      previousClosureId: previousClosureId ?? this.previousClosureId,
      reopenReason: reopenReason ?? this.reopenReason,
      closureStatus: closureStatus ?? this.closureStatus,
      declarationScope: declarationScope ?? this.declarationScope,
      declaredSalesCop4: declaredSalesCop4 ?? this.declaredSalesCop4,
      itemizedSalesCop4: itemizedSalesCop4 ?? this.itemizedSalesCop4,
      unitemizedSalesCop4: unitemizedSalesCop4 ?? this.unitemizedSalesCop4,
      countedCashCop4: countedCashCop4 ?? this.countedCashCop4,
      expectedCashCop4: expectedCashCop4 ?? this.expectedCashCop4,
      cashDifferenceCop4: cashDifferenceCop4 ?? this.cashDifferenceCop4,
      confirmedNequiSalesCop4:
          confirmedNequiSalesCop4 ?? this.confirmedNequiSalesCop4,
      notes: notes ?? this.notes,
      closedAt: closedAt ?? this.closedAt,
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
    if (businessDate.present) {
      map['business_date'] = Variable<String>(businessDate.value);
    }
    if (versionNumber.present) {
      map['version_number'] = Variable<int>(versionNumber.value);
    }
    if (isCurrent.present) {
      map['is_current'] = Variable<bool>(isCurrent.value);
    }
    if (previousClosureId.present) {
      map['previous_closure_id'] = Variable<String>(previousClosureId.value);
    }
    if (reopenReason.present) {
      map['reopen_reason'] = Variable<String>(reopenReason.value);
    }
    if (closureStatus.present) {
      map['closure_status'] = Variable<String>(closureStatus.value);
    }
    if (declarationScope.present) {
      map['declaration_scope'] = Variable<String>(declarationScope.value);
    }
    if (declaredSalesCop4.present) {
      map['declared_sales_cop4'] = Variable<int>(declaredSalesCop4.value);
    }
    if (itemizedSalesCop4.present) {
      map['itemized_sales_cop4'] = Variable<int>(itemizedSalesCop4.value);
    }
    if (unitemizedSalesCop4.present) {
      map['unitemized_sales_cop4'] = Variable<int>(unitemizedSalesCop4.value);
    }
    if (countedCashCop4.present) {
      map['counted_cash_cop4'] = Variable<int>(countedCashCop4.value);
    }
    if (expectedCashCop4.present) {
      map['expected_cash_cop4'] = Variable<int>(expectedCashCop4.value);
    }
    if (cashDifferenceCop4.present) {
      map['cash_difference_cop4'] = Variable<int>(cashDifferenceCop4.value);
    }
    if (confirmedNequiSalesCop4.present) {
      map['confirmed_nequi_sales_cop4'] = Variable<int>(
        confirmedNequiSalesCop4.value,
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (closedAt.present) {
      map['closed_at'] = Variable<String>(closedAt.value);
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
    return (StringBuffer('DailyClosuresCompanion(')
          ..write('id: $id, ')
          ..write('businessDate: $businessDate, ')
          ..write('versionNumber: $versionNumber, ')
          ..write('isCurrent: $isCurrent, ')
          ..write('previousClosureId: $previousClosureId, ')
          ..write('reopenReason: $reopenReason, ')
          ..write('closureStatus: $closureStatus, ')
          ..write('declarationScope: $declarationScope, ')
          ..write('declaredSalesCop4: $declaredSalesCop4, ')
          ..write('itemizedSalesCop4: $itemizedSalesCop4, ')
          ..write('unitemizedSalesCop4: $unitemizedSalesCop4, ')
          ..write('countedCashCop4: $countedCashCop4, ')
          ..write('expectedCashCop4: $expectedCashCop4, ')
          ..write('cashDifferenceCop4: $cashDifferenceCop4, ')
          ..write('confirmedNequiSalesCop4: $confirmedNequiSalesCop4, ')
          ..write('notes: $notes, ')
          ..write('closedAt: $closedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExpenseCategoriesTable extends ExpenseCategories
    with TableInfo<$ExpenseCategoriesTable, ExpenseCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpenseCategoriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _isSharedByDefaultMeta = const VerificationMeta(
    'isSharedByDefault',
  );
  @override
  late final GeneratedColumn<bool> isSharedByDefault = GeneratedColumn<bool>(
    'is_shared_by_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_shared_by_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _defaultBusinessShareBpsMeta =
      const VerificationMeta('defaultBusinessShareBps');
  @override
  late final GeneratedColumn<int> defaultBusinessShareBps =
      GeneratedColumn<int>(
        'default_business_share_bps',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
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
    isSharedByDefault,
    defaultBusinessShareBps,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expense_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExpenseCategory> instance, {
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
    if (data.containsKey('is_shared_by_default')) {
      context.handle(
        _isSharedByDefaultMeta,
        isSharedByDefault.isAcceptableOrUnknown(
          data['is_shared_by_default']!,
          _isSharedByDefaultMeta,
        ),
      );
    }
    if (data.containsKey('default_business_share_bps')) {
      context.handle(
        _defaultBusinessShareBpsMeta,
        defaultBusinessShareBps.isAcceptableOrUnknown(
          data['default_business_share_bps']!,
          _defaultBusinessShareBpsMeta,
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
  ExpenseCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExpenseCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isSharedByDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_shared_by_default'],
      )!,
      defaultBusinessShareBps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_business_share_bps'],
      ),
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
  $ExpenseCategoriesTable createAlias(String alias) {
    return $ExpenseCategoriesTable(attachedDatabase, alias);
  }
}

class ExpenseCategory extends DataClass implements Insertable<ExpenseCategory> {
  final String id;
  final String name;
  final bool isSharedByDefault;
  final int? defaultBusinessShareBps;
  final bool isActive;
  final String createdAt;
  final String updatedAt;
  const ExpenseCategory({
    required this.id,
    required this.name,
    required this.isSharedByDefault,
    this.defaultBusinessShareBps,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['is_shared_by_default'] = Variable<bool>(isSharedByDefault);
    if (!nullToAbsent || defaultBusinessShareBps != null) {
      map['default_business_share_bps'] = Variable<int>(
        defaultBusinessShareBps,
      );
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  ExpenseCategoriesCompanion toCompanion(bool nullToAbsent) {
    return ExpenseCategoriesCompanion(
      id: Value(id),
      name: Value(name),
      isSharedByDefault: Value(isSharedByDefault),
      defaultBusinessShareBps: defaultBusinessShareBps == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultBusinessShareBps),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ExpenseCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExpenseCategory(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      isSharedByDefault: serializer.fromJson<bool>(json['isSharedByDefault']),
      defaultBusinessShareBps: serializer.fromJson<int?>(
        json['defaultBusinessShareBps'],
      ),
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
      'isSharedByDefault': serializer.toJson<bool>(isSharedByDefault),
      'defaultBusinessShareBps': serializer.toJson<int?>(
        defaultBusinessShareBps,
      ),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  ExpenseCategory copyWith({
    String? id,
    String? name,
    bool? isSharedByDefault,
    Value<int?> defaultBusinessShareBps = const Value.absent(),
    bool? isActive,
    String? createdAt,
    String? updatedAt,
  }) => ExpenseCategory(
    id: id ?? this.id,
    name: name ?? this.name,
    isSharedByDefault: isSharedByDefault ?? this.isSharedByDefault,
    defaultBusinessShareBps: defaultBusinessShareBps.present
        ? defaultBusinessShareBps.value
        : this.defaultBusinessShareBps,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ExpenseCategory copyWithCompanion(ExpenseCategoriesCompanion data) {
    return ExpenseCategory(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      isSharedByDefault: data.isSharedByDefault.present
          ? data.isSharedByDefault.value
          : this.isSharedByDefault,
      defaultBusinessShareBps: data.defaultBusinessShareBps.present
          ? data.defaultBusinessShareBps.value
          : this.defaultBusinessShareBps,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseCategory(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isSharedByDefault: $isSharedByDefault, ')
          ..write('defaultBusinessShareBps: $defaultBusinessShareBps, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    isSharedByDefault,
    defaultBusinessShareBps,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExpenseCategory &&
          other.id == this.id &&
          other.name == this.name &&
          other.isSharedByDefault == this.isSharedByDefault &&
          other.defaultBusinessShareBps == this.defaultBusinessShareBps &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ExpenseCategoriesCompanion extends UpdateCompanion<ExpenseCategory> {
  final Value<String> id;
  final Value<String> name;
  final Value<bool> isSharedByDefault;
  final Value<int?> defaultBusinessShareBps;
  final Value<bool> isActive;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const ExpenseCategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.isSharedByDefault = const Value.absent(),
    this.defaultBusinessShareBps = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExpenseCategoriesCompanion.insert({
    required String id,
    required String name,
    this.isSharedByDefault = const Value.absent(),
    this.defaultBusinessShareBps = const Value.absent(),
    this.isActive = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ExpenseCategory> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<bool>? isSharedByDefault,
    Expression<int>? defaultBusinessShareBps,
    Expression<bool>? isActive,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (isSharedByDefault != null) 'is_shared_by_default': isSharedByDefault,
      if (defaultBusinessShareBps != null)
        'default_business_share_bps': defaultBusinessShareBps,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExpenseCategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<bool>? isSharedByDefault,
    Value<int?>? defaultBusinessShareBps,
    Value<bool>? isActive,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return ExpenseCategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      isSharedByDefault: isSharedByDefault ?? this.isSharedByDefault,
      defaultBusinessShareBps:
          defaultBusinessShareBps ?? this.defaultBusinessShareBps,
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
    if (isSharedByDefault.present) {
      map['is_shared_by_default'] = Variable<bool>(isSharedByDefault.value);
    }
    if (defaultBusinessShareBps.present) {
      map['default_business_share_bps'] = Variable<int>(
        defaultBusinessShareBps.value,
      );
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
    return (StringBuffer('ExpenseCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isSharedByDefault: $isSharedByDefault, ')
          ..write('defaultBusinessShareBps: $defaultBusinessShareBps, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExpensesTable extends Expenses with TableInfo<$ExpensesTable, Expense> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpensesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES expense_categories (id)',
    ),
  );
  static const VerificationMeta _expenseDateMeta = const VerificationMeta(
    'expenseDate',
  );
  @override
  late final GeneratedColumn<String> expenseDate = GeneratedColumn<String>(
    'expense_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodLabelMeta = const VerificationMeta(
    'periodLabel',
  );
  @override
  late final GeneratedColumn<String> periodLabel = GeneratedColumn<String>(
    'period_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalBillCop4Meta = const VerificationMeta(
    'totalBillCop4',
  );
  @override
  late final GeneratedColumn<int> totalBillCop4 = GeneratedColumn<int>(
    'total_bill_cop4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _businessShareBpsMeta = const VerificationMeta(
    'businessShareBps',
  );
  @override
  late final GeneratedColumn<int> businessShareBps = GeneratedColumn<int>(
    'business_share_bps',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _businessAmountCop4Meta =
      const VerificationMeta('businessAmountCop4');
  @override
  late final GeneratedColumn<int> businessAmountCop4 = GeneratedColumn<int>(
    'business_amount_cop4',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _allocationStatusMeta = const VerificationMeta(
    'allocationStatus',
  );
  @override
  late final GeneratedColumn<String> allocationStatus = GeneratedColumn<String>(
    'allocation_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _allocationBasisMeta = const VerificationMeta(
    'allocationBasis',
  );
  @override
  late final GeneratedColumn<String> allocationBasis = GeneratedColumn<String>(
    'allocation_basis',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paidFromMeta = const VerificationMeta(
    'paidFrom',
  );
  @override
  late final GeneratedColumn<String> paidFrom = GeneratedColumn<String>(
    'paid_from',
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
    operationKey,
    categoryId,
    expenseDate,
    periodLabel,
    description,
    totalBillCop4,
    businessShareBps,
    businessAmountCop4,
    allocationStatus,
    allocationBasis,
    paidFrom,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expenses';
  @override
  VerificationContext validateIntegrity(
    Insertable<Expense> instance, {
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
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('expense_date')) {
      context.handle(
        _expenseDateMeta,
        expenseDate.isAcceptableOrUnknown(
          data['expense_date']!,
          _expenseDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expenseDateMeta);
    }
    if (data.containsKey('period_label')) {
      context.handle(
        _periodLabelMeta,
        periodLabel.isAcceptableOrUnknown(
          data['period_label']!,
          _periodLabelMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('total_bill_cop4')) {
      context.handle(
        _totalBillCop4Meta,
        totalBillCop4.isAcceptableOrUnknown(
          data['total_bill_cop4']!,
          _totalBillCop4Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalBillCop4Meta);
    }
    if (data.containsKey('business_share_bps')) {
      context.handle(
        _businessShareBpsMeta,
        businessShareBps.isAcceptableOrUnknown(
          data['business_share_bps']!,
          _businessShareBpsMeta,
        ),
      );
    }
    if (data.containsKey('business_amount_cop4')) {
      context.handle(
        _businessAmountCop4Meta,
        businessAmountCop4.isAcceptableOrUnknown(
          data['business_amount_cop4']!,
          _businessAmountCop4Meta,
        ),
      );
    }
    if (data.containsKey('allocation_status')) {
      context.handle(
        _allocationStatusMeta,
        allocationStatus.isAcceptableOrUnknown(
          data['allocation_status']!,
          _allocationStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_allocationStatusMeta);
    }
    if (data.containsKey('allocation_basis')) {
      context.handle(
        _allocationBasisMeta,
        allocationBasis.isAcceptableOrUnknown(
          data['allocation_basis']!,
          _allocationBasisMeta,
        ),
      );
    }
    if (data.containsKey('paid_from')) {
      context.handle(
        _paidFromMeta,
        paidFrom.isAcceptableOrUnknown(data['paid_from']!, _paidFromMeta),
      );
    } else if (isInserting) {
      context.missing(_paidFromMeta);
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
  Expense map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Expense(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      operationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_key'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      expenseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expense_date'],
      )!,
      periodLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period_label'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      totalBillCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_bill_cop4'],
      )!,
      businessShareBps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}business_share_bps'],
      ),
      businessAmountCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}business_amount_cop4'],
      ),
      allocationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allocation_status'],
      )!,
      allocationBasis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allocation_basis'],
      ),
      paidFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}paid_from'],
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
  $ExpensesTable createAlias(String alias) {
    return $ExpensesTable(attachedDatabase, alias);
  }
}

class Expense extends DataClass implements Insertable<Expense> {
  final String id;
  final String operationKey;
  final String categoryId;
  final String expenseDate;
  final String? periodLabel;
  final String description;
  final int totalBillCop4;
  final int? businessShareBps;
  final int? businessAmountCop4;
  final String allocationStatus;
  final String? allocationBasis;
  final String paidFrom;
  final String createdAt;
  final String updatedAt;
  const Expense({
    required this.id,
    required this.operationKey,
    required this.categoryId,
    required this.expenseDate,
    this.periodLabel,
    required this.description,
    required this.totalBillCop4,
    this.businessShareBps,
    this.businessAmountCop4,
    required this.allocationStatus,
    this.allocationBasis,
    required this.paidFrom,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['operation_key'] = Variable<String>(operationKey);
    map['category_id'] = Variable<String>(categoryId);
    map['expense_date'] = Variable<String>(expenseDate);
    if (!nullToAbsent || periodLabel != null) {
      map['period_label'] = Variable<String>(periodLabel);
    }
    map['description'] = Variable<String>(description);
    map['total_bill_cop4'] = Variable<int>(totalBillCop4);
    if (!nullToAbsent || businessShareBps != null) {
      map['business_share_bps'] = Variable<int>(businessShareBps);
    }
    if (!nullToAbsent || businessAmountCop4 != null) {
      map['business_amount_cop4'] = Variable<int>(businessAmountCop4);
    }
    map['allocation_status'] = Variable<String>(allocationStatus);
    if (!nullToAbsent || allocationBasis != null) {
      map['allocation_basis'] = Variable<String>(allocationBasis);
    }
    map['paid_from'] = Variable<String>(paidFrom);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  ExpensesCompanion toCompanion(bool nullToAbsent) {
    return ExpensesCompanion(
      id: Value(id),
      operationKey: Value(operationKey),
      categoryId: Value(categoryId),
      expenseDate: Value(expenseDate),
      periodLabel: periodLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(periodLabel),
      description: Value(description),
      totalBillCop4: Value(totalBillCop4),
      businessShareBps: businessShareBps == null && nullToAbsent
          ? const Value.absent()
          : Value(businessShareBps),
      businessAmountCop4: businessAmountCop4 == null && nullToAbsent
          ? const Value.absent()
          : Value(businessAmountCop4),
      allocationStatus: Value(allocationStatus),
      allocationBasis: allocationBasis == null && nullToAbsent
          ? const Value.absent()
          : Value(allocationBasis),
      paidFrom: Value(paidFrom),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Expense.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Expense(
      id: serializer.fromJson<String>(json['id']),
      operationKey: serializer.fromJson<String>(json['operationKey']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      expenseDate: serializer.fromJson<String>(json['expenseDate']),
      periodLabel: serializer.fromJson<String?>(json['periodLabel']),
      description: serializer.fromJson<String>(json['description']),
      totalBillCop4: serializer.fromJson<int>(json['totalBillCop4']),
      businessShareBps: serializer.fromJson<int?>(json['businessShareBps']),
      businessAmountCop4: serializer.fromJson<int?>(json['businessAmountCop4']),
      allocationStatus: serializer.fromJson<String>(json['allocationStatus']),
      allocationBasis: serializer.fromJson<String?>(json['allocationBasis']),
      paidFrom: serializer.fromJson<String>(json['paidFrom']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'operationKey': serializer.toJson<String>(operationKey),
      'categoryId': serializer.toJson<String>(categoryId),
      'expenseDate': serializer.toJson<String>(expenseDate),
      'periodLabel': serializer.toJson<String?>(periodLabel),
      'description': serializer.toJson<String>(description),
      'totalBillCop4': serializer.toJson<int>(totalBillCop4),
      'businessShareBps': serializer.toJson<int?>(businessShareBps),
      'businessAmountCop4': serializer.toJson<int?>(businessAmountCop4),
      'allocationStatus': serializer.toJson<String>(allocationStatus),
      'allocationBasis': serializer.toJson<String?>(allocationBasis),
      'paidFrom': serializer.toJson<String>(paidFrom),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  Expense copyWith({
    String? id,
    String? operationKey,
    String? categoryId,
    String? expenseDate,
    Value<String?> periodLabel = const Value.absent(),
    String? description,
    int? totalBillCop4,
    Value<int?> businessShareBps = const Value.absent(),
    Value<int?> businessAmountCop4 = const Value.absent(),
    String? allocationStatus,
    Value<String?> allocationBasis = const Value.absent(),
    String? paidFrom,
    String? createdAt,
    String? updatedAt,
  }) => Expense(
    id: id ?? this.id,
    operationKey: operationKey ?? this.operationKey,
    categoryId: categoryId ?? this.categoryId,
    expenseDate: expenseDate ?? this.expenseDate,
    periodLabel: periodLabel.present ? periodLabel.value : this.periodLabel,
    description: description ?? this.description,
    totalBillCop4: totalBillCop4 ?? this.totalBillCop4,
    businessShareBps: businessShareBps.present
        ? businessShareBps.value
        : this.businessShareBps,
    businessAmountCop4: businessAmountCop4.present
        ? businessAmountCop4.value
        : this.businessAmountCop4,
    allocationStatus: allocationStatus ?? this.allocationStatus,
    allocationBasis: allocationBasis.present
        ? allocationBasis.value
        : this.allocationBasis,
    paidFrom: paidFrom ?? this.paidFrom,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Expense copyWithCompanion(ExpensesCompanion data) {
    return Expense(
      id: data.id.present ? data.id.value : this.id,
      operationKey: data.operationKey.present
          ? data.operationKey.value
          : this.operationKey,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      expenseDate: data.expenseDate.present
          ? data.expenseDate.value
          : this.expenseDate,
      periodLabel: data.periodLabel.present
          ? data.periodLabel.value
          : this.periodLabel,
      description: data.description.present
          ? data.description.value
          : this.description,
      totalBillCop4: data.totalBillCop4.present
          ? data.totalBillCop4.value
          : this.totalBillCop4,
      businessShareBps: data.businessShareBps.present
          ? data.businessShareBps.value
          : this.businessShareBps,
      businessAmountCop4: data.businessAmountCop4.present
          ? data.businessAmountCop4.value
          : this.businessAmountCop4,
      allocationStatus: data.allocationStatus.present
          ? data.allocationStatus.value
          : this.allocationStatus,
      allocationBasis: data.allocationBasis.present
          ? data.allocationBasis.value
          : this.allocationBasis,
      paidFrom: data.paidFrom.present ? data.paidFrom.value : this.paidFrom,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Expense(')
          ..write('id: $id, ')
          ..write('operationKey: $operationKey, ')
          ..write('categoryId: $categoryId, ')
          ..write('expenseDate: $expenseDate, ')
          ..write('periodLabel: $periodLabel, ')
          ..write('description: $description, ')
          ..write('totalBillCop4: $totalBillCop4, ')
          ..write('businessShareBps: $businessShareBps, ')
          ..write('businessAmountCop4: $businessAmountCop4, ')
          ..write('allocationStatus: $allocationStatus, ')
          ..write('allocationBasis: $allocationBasis, ')
          ..write('paidFrom: $paidFrom, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    operationKey,
    categoryId,
    expenseDate,
    periodLabel,
    description,
    totalBillCop4,
    businessShareBps,
    businessAmountCop4,
    allocationStatus,
    allocationBasis,
    paidFrom,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Expense &&
          other.id == this.id &&
          other.operationKey == this.operationKey &&
          other.categoryId == this.categoryId &&
          other.expenseDate == this.expenseDate &&
          other.periodLabel == this.periodLabel &&
          other.description == this.description &&
          other.totalBillCop4 == this.totalBillCop4 &&
          other.businessShareBps == this.businessShareBps &&
          other.businessAmountCop4 == this.businessAmountCop4 &&
          other.allocationStatus == this.allocationStatus &&
          other.allocationBasis == this.allocationBasis &&
          other.paidFrom == this.paidFrom &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ExpensesCompanion extends UpdateCompanion<Expense> {
  final Value<String> id;
  final Value<String> operationKey;
  final Value<String> categoryId;
  final Value<String> expenseDate;
  final Value<String?> periodLabel;
  final Value<String> description;
  final Value<int> totalBillCop4;
  final Value<int?> businessShareBps;
  final Value<int?> businessAmountCop4;
  final Value<String> allocationStatus;
  final Value<String?> allocationBasis;
  final Value<String> paidFrom;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const ExpensesCompanion({
    this.id = const Value.absent(),
    this.operationKey = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.expenseDate = const Value.absent(),
    this.periodLabel = const Value.absent(),
    this.description = const Value.absent(),
    this.totalBillCop4 = const Value.absent(),
    this.businessShareBps = const Value.absent(),
    this.businessAmountCop4 = const Value.absent(),
    this.allocationStatus = const Value.absent(),
    this.allocationBasis = const Value.absent(),
    this.paidFrom = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExpensesCompanion.insert({
    required String id,
    required String operationKey,
    required String categoryId,
    required String expenseDate,
    this.periodLabel = const Value.absent(),
    required String description,
    required int totalBillCop4,
    this.businessShareBps = const Value.absent(),
    this.businessAmountCop4 = const Value.absent(),
    required String allocationStatus,
    this.allocationBasis = const Value.absent(),
    required String paidFrom,
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       operationKey = Value(operationKey),
       categoryId = Value(categoryId),
       expenseDate = Value(expenseDate),
       description = Value(description),
       totalBillCop4 = Value(totalBillCop4),
       allocationStatus = Value(allocationStatus),
       paidFrom = Value(paidFrom),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Expense> custom({
    Expression<String>? id,
    Expression<String>? operationKey,
    Expression<String>? categoryId,
    Expression<String>? expenseDate,
    Expression<String>? periodLabel,
    Expression<String>? description,
    Expression<int>? totalBillCop4,
    Expression<int>? businessShareBps,
    Expression<int>? businessAmountCop4,
    Expression<String>? allocationStatus,
    Expression<String>? allocationBasis,
    Expression<String>? paidFrom,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (operationKey != null) 'operation_key': operationKey,
      if (categoryId != null) 'category_id': categoryId,
      if (expenseDate != null) 'expense_date': expenseDate,
      if (periodLabel != null) 'period_label': periodLabel,
      if (description != null) 'description': description,
      if (totalBillCop4 != null) 'total_bill_cop4': totalBillCop4,
      if (businessShareBps != null) 'business_share_bps': businessShareBps,
      if (businessAmountCop4 != null)
        'business_amount_cop4': businessAmountCop4,
      if (allocationStatus != null) 'allocation_status': allocationStatus,
      if (allocationBasis != null) 'allocation_basis': allocationBasis,
      if (paidFrom != null) 'paid_from': paidFrom,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExpensesCompanion copyWith({
    Value<String>? id,
    Value<String>? operationKey,
    Value<String>? categoryId,
    Value<String>? expenseDate,
    Value<String?>? periodLabel,
    Value<String>? description,
    Value<int>? totalBillCop4,
    Value<int?>? businessShareBps,
    Value<int?>? businessAmountCop4,
    Value<String>? allocationStatus,
    Value<String?>? allocationBasis,
    Value<String>? paidFrom,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return ExpensesCompanion(
      id: id ?? this.id,
      operationKey: operationKey ?? this.operationKey,
      categoryId: categoryId ?? this.categoryId,
      expenseDate: expenseDate ?? this.expenseDate,
      periodLabel: periodLabel ?? this.periodLabel,
      description: description ?? this.description,
      totalBillCop4: totalBillCop4 ?? this.totalBillCop4,
      businessShareBps: businessShareBps ?? this.businessShareBps,
      businessAmountCop4: businessAmountCop4 ?? this.businessAmountCop4,
      allocationStatus: allocationStatus ?? this.allocationStatus,
      allocationBasis: allocationBasis ?? this.allocationBasis,
      paidFrom: paidFrom ?? this.paidFrom,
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
    if (operationKey.present) {
      map['operation_key'] = Variable<String>(operationKey.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (expenseDate.present) {
      map['expense_date'] = Variable<String>(expenseDate.value);
    }
    if (periodLabel.present) {
      map['period_label'] = Variable<String>(periodLabel.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (totalBillCop4.present) {
      map['total_bill_cop4'] = Variable<int>(totalBillCop4.value);
    }
    if (businessShareBps.present) {
      map['business_share_bps'] = Variable<int>(businessShareBps.value);
    }
    if (businessAmountCop4.present) {
      map['business_amount_cop4'] = Variable<int>(businessAmountCop4.value);
    }
    if (allocationStatus.present) {
      map['allocation_status'] = Variable<String>(allocationStatus.value);
    }
    if (allocationBasis.present) {
      map['allocation_basis'] = Variable<String>(allocationBasis.value);
    }
    if (paidFrom.present) {
      map['paid_from'] = Variable<String>(paidFrom.value);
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
    return (StringBuffer('ExpensesCompanion(')
          ..write('id: $id, ')
          ..write('operationKey: $operationKey, ')
          ..write('categoryId: $categoryId, ')
          ..write('expenseDate: $expenseDate, ')
          ..write('periodLabel: $periodLabel, ')
          ..write('description: $description, ')
          ..write('totalBillCop4: $totalBillCop4, ')
          ..write('businessShareBps: $businessShareBps, ')
          ..write('businessAmountCop4: $businessAmountCop4, ')
          ..write('allocationStatus: $allocationStatus, ')
          ..write('allocationBasis: $allocationBasis, ')
          ..write('paidFrom: $paidFrom, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OrdersTable extends Orders with TableInfo<$OrdersTable, Order> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrdersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _orderKindMeta = const VerificationMeta(
    'orderKind',
  );
  @override
  late final GeneratedColumn<String> orderKind = GeneratedColumn<String>(
    'order_kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerNameMeta = const VerificationMeta(
    'customerName',
  );
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contactRefMeta = const VerificationMeta(
    'contactRef',
  );
  @override
  late final GeneratedColumn<String> contactRef = GeneratedColumn<String>(
    'contact_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<String> dueDate = GeneratedColumn<String>(
    'due_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _agreedPriceCop4Meta = const VerificationMeta(
    'agreedPriceCop4',
  );
  @override
  late final GeneratedColumn<int> agreedPriceCop4 = GeneratedColumn<int>(
    'agreed_price_cop4',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _linkedSaleIdMeta = const VerificationMeta(
    'linkedSaleId',
  );
  @override
  late final GeneratedColumn<String> linkedSaleId = GeneratedColumn<String>(
    'linked_sale_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sales (id)',
    ),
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
    operationKey,
    orderKind,
    customerName,
    contactRef,
    description,
    dueDate,
    agreedPriceCop4,
    status,
    linkedSaleId,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'orders';
  @override
  VerificationContext validateIntegrity(
    Insertable<Order> instance, {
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
    if (data.containsKey('order_kind')) {
      context.handle(
        _orderKindMeta,
        orderKind.isAcceptableOrUnknown(data['order_kind']!, _orderKindMeta),
      );
    } else if (isInserting) {
      context.missing(_orderKindMeta);
    }
    if (data.containsKey('customer_name')) {
      context.handle(
        _customerNameMeta,
        customerName.isAcceptableOrUnknown(
          data['customer_name']!,
          _customerNameMeta,
        ),
      );
    }
    if (data.containsKey('contact_ref')) {
      context.handle(
        _contactRefMeta,
        contactRef.isAcceptableOrUnknown(data['contact_ref']!, _contactRefMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    }
    if (data.containsKey('agreed_price_cop4')) {
      context.handle(
        _agreedPriceCop4Meta,
        agreedPriceCop4.isAcceptableOrUnknown(
          data['agreed_price_cop4']!,
          _agreedPriceCop4Meta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('linked_sale_id')) {
      context.handle(
        _linkedSaleIdMeta,
        linkedSaleId.isAcceptableOrUnknown(
          data['linked_sale_id']!,
          _linkedSaleIdMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
  Order map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Order(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      operationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_key'],
      )!,
      orderKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_kind'],
      )!,
      customerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_name'],
      ),
      contactRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_ref'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_date'],
      ),
      agreedPriceCop4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}agreed_price_cop4'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      linkedSaleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_sale_id'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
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
  $OrdersTable createAlias(String alias) {
    return $OrdersTable(attachedDatabase, alias);
  }
}

class Order extends DataClass implements Insertable<Order> {
  final String id;
  final String operationKey;
  final String orderKind;
  final String? customerName;
  final String? contactRef;
  final String description;
  final String? dueDate;
  final int? agreedPriceCop4;
  final String status;
  final String? linkedSaleId;
  final String? notes;
  final String createdAt;
  final String updatedAt;
  const Order({
    required this.id,
    required this.operationKey,
    required this.orderKind,
    this.customerName,
    this.contactRef,
    required this.description,
    this.dueDate,
    this.agreedPriceCop4,
    required this.status,
    this.linkedSaleId,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['operation_key'] = Variable<String>(operationKey);
    map['order_kind'] = Variable<String>(orderKind);
    if (!nullToAbsent || customerName != null) {
      map['customer_name'] = Variable<String>(customerName);
    }
    if (!nullToAbsent || contactRef != null) {
      map['contact_ref'] = Variable<String>(contactRef);
    }
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<String>(dueDate);
    }
    if (!nullToAbsent || agreedPriceCop4 != null) {
      map['agreed_price_cop4'] = Variable<int>(agreedPriceCop4);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || linkedSaleId != null) {
      map['linked_sale_id'] = Variable<String>(linkedSaleId);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  OrdersCompanion toCompanion(bool nullToAbsent) {
    return OrdersCompanion(
      id: Value(id),
      operationKey: Value(operationKey),
      orderKind: Value(orderKind),
      customerName: customerName == null && nullToAbsent
          ? const Value.absent()
          : Value(customerName),
      contactRef: contactRef == null && nullToAbsent
          ? const Value.absent()
          : Value(contactRef),
      description: Value(description),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
      agreedPriceCop4: agreedPriceCop4 == null && nullToAbsent
          ? const Value.absent()
          : Value(agreedPriceCop4),
      status: Value(status),
      linkedSaleId: linkedSaleId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedSaleId),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Order.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Order(
      id: serializer.fromJson<String>(json['id']),
      operationKey: serializer.fromJson<String>(json['operationKey']),
      orderKind: serializer.fromJson<String>(json['orderKind']),
      customerName: serializer.fromJson<String?>(json['customerName']),
      contactRef: serializer.fromJson<String?>(json['contactRef']),
      description: serializer.fromJson<String>(json['description']),
      dueDate: serializer.fromJson<String?>(json['dueDate']),
      agreedPriceCop4: serializer.fromJson<int?>(json['agreedPriceCop4']),
      status: serializer.fromJson<String>(json['status']),
      linkedSaleId: serializer.fromJson<String?>(json['linkedSaleId']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'operationKey': serializer.toJson<String>(operationKey),
      'orderKind': serializer.toJson<String>(orderKind),
      'customerName': serializer.toJson<String?>(customerName),
      'contactRef': serializer.toJson<String?>(contactRef),
      'description': serializer.toJson<String>(description),
      'dueDate': serializer.toJson<String?>(dueDate),
      'agreedPriceCop4': serializer.toJson<int?>(agreedPriceCop4),
      'status': serializer.toJson<String>(status),
      'linkedSaleId': serializer.toJson<String?>(linkedSaleId),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  Order copyWith({
    String? id,
    String? operationKey,
    String? orderKind,
    Value<String?> customerName = const Value.absent(),
    Value<String?> contactRef = const Value.absent(),
    String? description,
    Value<String?> dueDate = const Value.absent(),
    Value<int?> agreedPriceCop4 = const Value.absent(),
    String? status,
    Value<String?> linkedSaleId = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    String? createdAt,
    String? updatedAt,
  }) => Order(
    id: id ?? this.id,
    operationKey: operationKey ?? this.operationKey,
    orderKind: orderKind ?? this.orderKind,
    customerName: customerName.present ? customerName.value : this.customerName,
    contactRef: contactRef.present ? contactRef.value : this.contactRef,
    description: description ?? this.description,
    dueDate: dueDate.present ? dueDate.value : this.dueDate,
    agreedPriceCop4: agreedPriceCop4.present
        ? agreedPriceCop4.value
        : this.agreedPriceCop4,
    status: status ?? this.status,
    linkedSaleId: linkedSaleId.present ? linkedSaleId.value : this.linkedSaleId,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Order copyWithCompanion(OrdersCompanion data) {
    return Order(
      id: data.id.present ? data.id.value : this.id,
      operationKey: data.operationKey.present
          ? data.operationKey.value
          : this.operationKey,
      orderKind: data.orderKind.present ? data.orderKind.value : this.orderKind,
      customerName: data.customerName.present
          ? data.customerName.value
          : this.customerName,
      contactRef: data.contactRef.present
          ? data.contactRef.value
          : this.contactRef,
      description: data.description.present
          ? data.description.value
          : this.description,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      agreedPriceCop4: data.agreedPriceCop4.present
          ? data.agreedPriceCop4.value
          : this.agreedPriceCop4,
      status: data.status.present ? data.status.value : this.status,
      linkedSaleId: data.linkedSaleId.present
          ? data.linkedSaleId.value
          : this.linkedSaleId,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Order(')
          ..write('id: $id, ')
          ..write('operationKey: $operationKey, ')
          ..write('orderKind: $orderKind, ')
          ..write('customerName: $customerName, ')
          ..write('contactRef: $contactRef, ')
          ..write('description: $description, ')
          ..write('dueDate: $dueDate, ')
          ..write('agreedPriceCop4: $agreedPriceCop4, ')
          ..write('status: $status, ')
          ..write('linkedSaleId: $linkedSaleId, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    operationKey,
    orderKind,
    customerName,
    contactRef,
    description,
    dueDate,
    agreedPriceCop4,
    status,
    linkedSaleId,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Order &&
          other.id == this.id &&
          other.operationKey == this.operationKey &&
          other.orderKind == this.orderKind &&
          other.customerName == this.customerName &&
          other.contactRef == this.contactRef &&
          other.description == this.description &&
          other.dueDate == this.dueDate &&
          other.agreedPriceCop4 == this.agreedPriceCop4 &&
          other.status == this.status &&
          other.linkedSaleId == this.linkedSaleId &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class OrdersCompanion extends UpdateCompanion<Order> {
  final Value<String> id;
  final Value<String> operationKey;
  final Value<String> orderKind;
  final Value<String?> customerName;
  final Value<String?> contactRef;
  final Value<String> description;
  final Value<String?> dueDate;
  final Value<int?> agreedPriceCop4;
  final Value<String> status;
  final Value<String?> linkedSaleId;
  final Value<String?> notes;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const OrdersCompanion({
    this.id = const Value.absent(),
    this.operationKey = const Value.absent(),
    this.orderKind = const Value.absent(),
    this.customerName = const Value.absent(),
    this.contactRef = const Value.absent(),
    this.description = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.agreedPriceCop4 = const Value.absent(),
    this.status = const Value.absent(),
    this.linkedSaleId = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OrdersCompanion.insert({
    required String id,
    required String operationKey,
    required String orderKind,
    this.customerName = const Value.absent(),
    this.contactRef = const Value.absent(),
    required String description,
    this.dueDate = const Value.absent(),
    this.agreedPriceCop4 = const Value.absent(),
    this.status = const Value.absent(),
    this.linkedSaleId = const Value.absent(),
    this.notes = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       operationKey = Value(operationKey),
       orderKind = Value(orderKind),
       description = Value(description),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Order> custom({
    Expression<String>? id,
    Expression<String>? operationKey,
    Expression<String>? orderKind,
    Expression<String>? customerName,
    Expression<String>? contactRef,
    Expression<String>? description,
    Expression<String>? dueDate,
    Expression<int>? agreedPriceCop4,
    Expression<String>? status,
    Expression<String>? linkedSaleId,
    Expression<String>? notes,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (operationKey != null) 'operation_key': operationKey,
      if (orderKind != null) 'order_kind': orderKind,
      if (customerName != null) 'customer_name': customerName,
      if (contactRef != null) 'contact_ref': contactRef,
      if (description != null) 'description': description,
      if (dueDate != null) 'due_date': dueDate,
      if (agreedPriceCop4 != null) 'agreed_price_cop4': agreedPriceCop4,
      if (status != null) 'status': status,
      if (linkedSaleId != null) 'linked_sale_id': linkedSaleId,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OrdersCompanion copyWith({
    Value<String>? id,
    Value<String>? operationKey,
    Value<String>? orderKind,
    Value<String?>? customerName,
    Value<String?>? contactRef,
    Value<String>? description,
    Value<String?>? dueDate,
    Value<int?>? agreedPriceCop4,
    Value<String>? status,
    Value<String?>? linkedSaleId,
    Value<String?>? notes,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return OrdersCompanion(
      id: id ?? this.id,
      operationKey: operationKey ?? this.operationKey,
      orderKind: orderKind ?? this.orderKind,
      customerName: customerName ?? this.customerName,
      contactRef: contactRef ?? this.contactRef,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      agreedPriceCop4: agreedPriceCop4 ?? this.agreedPriceCop4,
      status: status ?? this.status,
      linkedSaleId: linkedSaleId ?? this.linkedSaleId,
      notes: notes ?? this.notes,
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
    if (operationKey.present) {
      map['operation_key'] = Variable<String>(operationKey.value);
    }
    if (orderKind.present) {
      map['order_kind'] = Variable<String>(orderKind.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (contactRef.present) {
      map['contact_ref'] = Variable<String>(contactRef.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<String>(dueDate.value);
    }
    if (agreedPriceCop4.present) {
      map['agreed_price_cop4'] = Variable<int>(agreedPriceCop4.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (linkedSaleId.present) {
      map['linked_sale_id'] = Variable<String>(linkedSaleId.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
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
    return (StringBuffer('OrdersCompanion(')
          ..write('id: $id, ')
          ..write('operationKey: $operationKey, ')
          ..write('orderKind: $orderKind, ')
          ..write('customerName: $customerName, ')
          ..write('contactRef: $contactRef, ')
          ..write('description: $description, ')
          ..write('dueDate: $dueDate, ')
          ..write('agreedPriceCop4: $agreedPriceCop4, ')
          ..write('status: $status, ')
          ..write('linkedSaleId: $linkedSaleId, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BackupRecordsTable extends BackupRecords
    with TableInfo<$BackupRecordsTable, BackupRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BackupRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _environmentMeta = const VerificationMeta(
    'environment',
  );
  @override
  late final GeneratedColumn<String> environment = GeneratedColumn<String>(
    'environment',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _secondaryFilePathMeta = const VerificationMeta(
    'secondaryFilePath',
  );
  @override
  late final GeneratedColumn<String> secondaryFilePath =
      GeneratedColumn<String>(
        'secondary_file_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _fileSizeBytesMeta = const VerificationMeta(
    'fileSizeBytes',
  );
  @override
  late final GeneratedColumn<int> fileSizeBytes = GeneratedColumn<int>(
    'file_size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sha256ChecksumMeta = const VerificationMeta(
    'sha256Checksum',
  );
  @override
  late final GeneratedColumn<String> sha256Checksum = GeneratedColumn<String>(
    'sha256_checksum',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _schemaVersionAtBackupMeta =
      const VerificationMeta('schemaVersionAtBackup');
  @override
  late final GeneratedColumn<int> schemaVersionAtBackup = GeneratedColumn<int>(
    'schema_version_at_backup',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _backupKindMeta = const VerificationMeta(
    'backupKind',
  );
  @override
  late final GeneratedColumn<String> backupKind = GeneratedColumn<String>(
    'backup_kind',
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
    environment,
    filePath,
    secondaryFilePath,
    fileSizeBytes,
    sha256Checksum,
    schemaVersionAtBackup,
    backupKind,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'backup_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<BackupRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('environment')) {
      context.handle(
        _environmentMeta,
        environment.isAcceptableOrUnknown(
          data['environment']!,
          _environmentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_environmentMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('secondary_file_path')) {
      context.handle(
        _secondaryFilePathMeta,
        secondaryFilePath.isAcceptableOrUnknown(
          data['secondary_file_path']!,
          _secondaryFilePathMeta,
        ),
      );
    }
    if (data.containsKey('file_size_bytes')) {
      context.handle(
        _fileSizeBytesMeta,
        fileSizeBytes.isAcceptableOrUnknown(
          data['file_size_bytes']!,
          _fileSizeBytesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fileSizeBytesMeta);
    }
    if (data.containsKey('sha256_checksum')) {
      context.handle(
        _sha256ChecksumMeta,
        sha256Checksum.isAcceptableOrUnknown(
          data['sha256_checksum']!,
          _sha256ChecksumMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sha256ChecksumMeta);
    }
    if (data.containsKey('schema_version_at_backup')) {
      context.handle(
        _schemaVersionAtBackupMeta,
        schemaVersionAtBackup.isAcceptableOrUnknown(
          data['schema_version_at_backup']!,
          _schemaVersionAtBackupMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_schemaVersionAtBackupMeta);
    }
    if (data.containsKey('backup_kind')) {
      context.handle(
        _backupKindMeta,
        backupKind.isAcceptableOrUnknown(data['backup_kind']!, _backupKindMeta),
      );
    } else if (isInserting) {
      context.missing(_backupKindMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
  BackupRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BackupRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      environment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}environment'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      )!,
      secondaryFilePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}secondary_file_path'],
      ),
      fileSizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}file_size_bytes'],
      )!,
      sha256Checksum: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sha256_checksum'],
      )!,
      schemaVersionAtBackup: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version_at_backup'],
      )!,
      backupKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backup_kind'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BackupRecordsTable createAlias(String alias) {
    return $BackupRecordsTable(attachedDatabase, alias);
  }
}

class BackupRecord extends DataClass implements Insertable<BackupRecord> {
  final String id;
  final String environment;
  final String filePath;
  final String? secondaryFilePath;
  final int fileSizeBytes;
  final String sha256Checksum;
  final int schemaVersionAtBackup;
  final String backupKind;
  final String? notes;
  final String createdAt;
  const BackupRecord({
    required this.id,
    required this.environment,
    required this.filePath,
    this.secondaryFilePath,
    required this.fileSizeBytes,
    required this.sha256Checksum,
    required this.schemaVersionAtBackup,
    required this.backupKind,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['environment'] = Variable<String>(environment);
    map['file_path'] = Variable<String>(filePath);
    if (!nullToAbsent || secondaryFilePath != null) {
      map['secondary_file_path'] = Variable<String>(secondaryFilePath);
    }
    map['file_size_bytes'] = Variable<int>(fileSizeBytes);
    map['sha256_checksum'] = Variable<String>(sha256Checksum);
    map['schema_version_at_backup'] = Variable<int>(schemaVersionAtBackup);
    map['backup_kind'] = Variable<String>(backupKind);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  BackupRecordsCompanion toCompanion(bool nullToAbsent) {
    return BackupRecordsCompanion(
      id: Value(id),
      environment: Value(environment),
      filePath: Value(filePath),
      secondaryFilePath: secondaryFilePath == null && nullToAbsent
          ? const Value.absent()
          : Value(secondaryFilePath),
      fileSizeBytes: Value(fileSizeBytes),
      sha256Checksum: Value(sha256Checksum),
      schemaVersionAtBackup: Value(schemaVersionAtBackup),
      backupKind: Value(backupKind),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory BackupRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BackupRecord(
      id: serializer.fromJson<String>(json['id']),
      environment: serializer.fromJson<String>(json['environment']),
      filePath: serializer.fromJson<String>(json['filePath']),
      secondaryFilePath: serializer.fromJson<String?>(
        json['secondaryFilePath'],
      ),
      fileSizeBytes: serializer.fromJson<int>(json['fileSizeBytes']),
      sha256Checksum: serializer.fromJson<String>(json['sha256Checksum']),
      schemaVersionAtBackup: serializer.fromJson<int>(
        json['schemaVersionAtBackup'],
      ),
      backupKind: serializer.fromJson<String>(json['backupKind']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'environment': serializer.toJson<String>(environment),
      'filePath': serializer.toJson<String>(filePath),
      'secondaryFilePath': serializer.toJson<String?>(secondaryFilePath),
      'fileSizeBytes': serializer.toJson<int>(fileSizeBytes),
      'sha256Checksum': serializer.toJson<String>(sha256Checksum),
      'schemaVersionAtBackup': serializer.toJson<int>(schemaVersionAtBackup),
      'backupKind': serializer.toJson<String>(backupKind),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  BackupRecord copyWith({
    String? id,
    String? environment,
    String? filePath,
    Value<String?> secondaryFilePath = const Value.absent(),
    int? fileSizeBytes,
    String? sha256Checksum,
    int? schemaVersionAtBackup,
    String? backupKind,
    Value<String?> notes = const Value.absent(),
    String? createdAt,
  }) => BackupRecord(
    id: id ?? this.id,
    environment: environment ?? this.environment,
    filePath: filePath ?? this.filePath,
    secondaryFilePath: secondaryFilePath.present
        ? secondaryFilePath.value
        : this.secondaryFilePath,
    fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
    sha256Checksum: sha256Checksum ?? this.sha256Checksum,
    schemaVersionAtBackup: schemaVersionAtBackup ?? this.schemaVersionAtBackup,
    backupKind: backupKind ?? this.backupKind,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  BackupRecord copyWithCompanion(BackupRecordsCompanion data) {
    return BackupRecord(
      id: data.id.present ? data.id.value : this.id,
      environment: data.environment.present
          ? data.environment.value
          : this.environment,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      secondaryFilePath: data.secondaryFilePath.present
          ? data.secondaryFilePath.value
          : this.secondaryFilePath,
      fileSizeBytes: data.fileSizeBytes.present
          ? data.fileSizeBytes.value
          : this.fileSizeBytes,
      sha256Checksum: data.sha256Checksum.present
          ? data.sha256Checksum.value
          : this.sha256Checksum,
      schemaVersionAtBackup: data.schemaVersionAtBackup.present
          ? data.schemaVersionAtBackup.value
          : this.schemaVersionAtBackup,
      backupKind: data.backupKind.present
          ? data.backupKind.value
          : this.backupKind,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BackupRecord(')
          ..write('id: $id, ')
          ..write('environment: $environment, ')
          ..write('filePath: $filePath, ')
          ..write('secondaryFilePath: $secondaryFilePath, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('sha256Checksum: $sha256Checksum, ')
          ..write('schemaVersionAtBackup: $schemaVersionAtBackup, ')
          ..write('backupKind: $backupKind, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    environment,
    filePath,
    secondaryFilePath,
    fileSizeBytes,
    sha256Checksum,
    schemaVersionAtBackup,
    backupKind,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackupRecord &&
          other.id == this.id &&
          other.environment == this.environment &&
          other.filePath == this.filePath &&
          other.secondaryFilePath == this.secondaryFilePath &&
          other.fileSizeBytes == this.fileSizeBytes &&
          other.sha256Checksum == this.sha256Checksum &&
          other.schemaVersionAtBackup == this.schemaVersionAtBackup &&
          other.backupKind == this.backupKind &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class BackupRecordsCompanion extends UpdateCompanion<BackupRecord> {
  final Value<String> id;
  final Value<String> environment;
  final Value<String> filePath;
  final Value<String?> secondaryFilePath;
  final Value<int> fileSizeBytes;
  final Value<String> sha256Checksum;
  final Value<int> schemaVersionAtBackup;
  final Value<String> backupKind;
  final Value<String?> notes;
  final Value<String> createdAt;
  final Value<int> rowid;
  const BackupRecordsCompanion({
    this.id = const Value.absent(),
    this.environment = const Value.absent(),
    this.filePath = const Value.absent(),
    this.secondaryFilePath = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.sha256Checksum = const Value.absent(),
    this.schemaVersionAtBackup = const Value.absent(),
    this.backupKind = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BackupRecordsCompanion.insert({
    required String id,
    required String environment,
    required String filePath,
    this.secondaryFilePath = const Value.absent(),
    required int fileSizeBytes,
    required String sha256Checksum,
    required int schemaVersionAtBackup,
    required String backupKind,
    this.notes = const Value.absent(),
    required String createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       environment = Value(environment),
       filePath = Value(filePath),
       fileSizeBytes = Value(fileSizeBytes),
       sha256Checksum = Value(sha256Checksum),
       schemaVersionAtBackup = Value(schemaVersionAtBackup),
       backupKind = Value(backupKind),
       createdAt = Value(createdAt);
  static Insertable<BackupRecord> custom({
    Expression<String>? id,
    Expression<String>? environment,
    Expression<String>? filePath,
    Expression<String>? secondaryFilePath,
    Expression<int>? fileSizeBytes,
    Expression<String>? sha256Checksum,
    Expression<int>? schemaVersionAtBackup,
    Expression<String>? backupKind,
    Expression<String>? notes,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (environment != null) 'environment': environment,
      if (filePath != null) 'file_path': filePath,
      if (secondaryFilePath != null) 'secondary_file_path': secondaryFilePath,
      if (fileSizeBytes != null) 'file_size_bytes': fileSizeBytes,
      if (sha256Checksum != null) 'sha256_checksum': sha256Checksum,
      if (schemaVersionAtBackup != null)
        'schema_version_at_backup': schemaVersionAtBackup,
      if (backupKind != null) 'backup_kind': backupKind,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BackupRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? environment,
    Value<String>? filePath,
    Value<String?>? secondaryFilePath,
    Value<int>? fileSizeBytes,
    Value<String>? sha256Checksum,
    Value<int>? schemaVersionAtBackup,
    Value<String>? backupKind,
    Value<String?>? notes,
    Value<String>? createdAt,
    Value<int>? rowid,
  }) {
    return BackupRecordsCompanion(
      id: id ?? this.id,
      environment: environment ?? this.environment,
      filePath: filePath ?? this.filePath,
      secondaryFilePath: secondaryFilePath ?? this.secondaryFilePath,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      sha256Checksum: sha256Checksum ?? this.sha256Checksum,
      schemaVersionAtBackup:
          schemaVersionAtBackup ?? this.schemaVersionAtBackup,
      backupKind: backupKind ?? this.backupKind,
      notes: notes ?? this.notes,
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
    if (environment.present) {
      map['environment'] = Variable<String>(environment.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (secondaryFilePath.present) {
      map['secondary_file_path'] = Variable<String>(secondaryFilePath.value);
    }
    if (fileSizeBytes.present) {
      map['file_size_bytes'] = Variable<int>(fileSizeBytes.value);
    }
    if (sha256Checksum.present) {
      map['sha256_checksum'] = Variable<String>(sha256Checksum.value);
    }
    if (schemaVersionAtBackup.present) {
      map['schema_version_at_backup'] = Variable<int>(
        schemaVersionAtBackup.value,
      );
    }
    if (backupKind.present) {
      map['backup_kind'] = Variable<String>(backupKind.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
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
    return (StringBuffer('BackupRecordsCompanion(')
          ..write('id: $id, ')
          ..write('environment: $environment, ')
          ..write('filePath: $filePath, ')
          ..write('secondaryFilePath: $secondaryFilePath, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('sha256Checksum: $sha256Checksum, ')
          ..write('schemaVersionAtBackup: $schemaVersionAtBackup, ')
          ..write('backupKind: $backupKind, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSecurityConfigsTable extends AppSecurityConfigs
    with TableInfo<$AppSecurityConfigsTable, AppSecurityConfig> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSecurityConfigsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pinEnabledMeta = const VerificationMeta(
    'pinEnabled',
  );
  @override
  late final GeneratedColumn<bool> pinEnabled = GeneratedColumn<bool>(
    'pin_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pin_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _pinSaltMeta = const VerificationMeta(
    'pinSalt',
  );
  @override
  late final GeneratedColumn<String> pinSalt = GeneratedColumn<String>(
    'pin_salt',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinHashMeta = const VerificationMeta(
    'pinHash',
  );
  @override
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
    'pin_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeRoleMeta = const VerificationMeta(
    'activeRole',
  );
  @override
  late final GeneratedColumn<String> activeRole = GeneratedColumn<String>(
    'active_role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('OWNER'),
  );
  static const VerificationMeta _sellerCanViewCostsMeta =
      const VerificationMeta('sellerCanViewCosts');
  @override
  late final GeneratedColumn<bool> sellerCanViewCosts = GeneratedColumn<bool>(
    'seller_can_view_costs',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("seller_can_view_costs" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sellerCanViewReportsMeta =
      const VerificationMeta('sellerCanViewReports');
  @override
  late final GeneratedColumn<bool> sellerCanViewReports = GeneratedColumn<bool>(
    'seller_can_view_reports',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("seller_can_view_reports" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
    pinEnabled,
    pinSalt,
    pinHash,
    activeRole,
    sellerCanViewCosts,
    sellerCanViewReports,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_security_configs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSecurityConfig> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('pin_enabled')) {
      context.handle(
        _pinEnabledMeta,
        pinEnabled.isAcceptableOrUnknown(data['pin_enabled']!, _pinEnabledMeta),
      );
    }
    if (data.containsKey('pin_salt')) {
      context.handle(
        _pinSaltMeta,
        pinSalt.isAcceptableOrUnknown(data['pin_salt']!, _pinSaltMeta),
      );
    }
    if (data.containsKey('pin_hash')) {
      context.handle(
        _pinHashMeta,
        pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta),
      );
    }
    if (data.containsKey('active_role')) {
      context.handle(
        _activeRoleMeta,
        activeRole.isAcceptableOrUnknown(data['active_role']!, _activeRoleMeta),
      );
    }
    if (data.containsKey('seller_can_view_costs')) {
      context.handle(
        _sellerCanViewCostsMeta,
        sellerCanViewCosts.isAcceptableOrUnknown(
          data['seller_can_view_costs']!,
          _sellerCanViewCostsMeta,
        ),
      );
    }
    if (data.containsKey('seller_can_view_reports')) {
      context.handle(
        _sellerCanViewReportsMeta,
        sellerCanViewReports.isAcceptableOrUnknown(
          data['seller_can_view_reports']!,
          _sellerCanViewReportsMeta,
        ),
      );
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
  AppSecurityConfig map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSecurityConfig(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      pinEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pin_enabled'],
      )!,
      pinSalt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_salt'],
      ),
      pinHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_hash'],
      ),
      activeRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}active_role'],
      )!,
      sellerCanViewCosts: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}seller_can_view_costs'],
      )!,
      sellerCanViewReports: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}seller_can_view_reports'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AppSecurityConfigsTable createAlias(String alias) {
    return $AppSecurityConfigsTable(attachedDatabase, alias);
  }
}

class AppSecurityConfig extends DataClass
    implements Insertable<AppSecurityConfig> {
  final String id;
  final bool pinEnabled;
  final String? pinSalt;
  final String? pinHash;
  final String activeRole;
  final bool sellerCanViewCosts;
  final bool sellerCanViewReports;
  final String updatedAt;
  const AppSecurityConfig({
    required this.id,
    required this.pinEnabled,
    this.pinSalt,
    this.pinHash,
    required this.activeRole,
    required this.sellerCanViewCosts,
    required this.sellerCanViewReports,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['pin_enabled'] = Variable<bool>(pinEnabled);
    if (!nullToAbsent || pinSalt != null) {
      map['pin_salt'] = Variable<String>(pinSalt);
    }
    if (!nullToAbsent || pinHash != null) {
      map['pin_hash'] = Variable<String>(pinHash);
    }
    map['active_role'] = Variable<String>(activeRole);
    map['seller_can_view_costs'] = Variable<bool>(sellerCanViewCosts);
    map['seller_can_view_reports'] = Variable<bool>(sellerCanViewReports);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AppSecurityConfigsCompanion toCompanion(bool nullToAbsent) {
    return AppSecurityConfigsCompanion(
      id: Value(id),
      pinEnabled: Value(pinEnabled),
      pinSalt: pinSalt == null && nullToAbsent
          ? const Value.absent()
          : Value(pinSalt),
      pinHash: pinHash == null && nullToAbsent
          ? const Value.absent()
          : Value(pinHash),
      activeRole: Value(activeRole),
      sellerCanViewCosts: Value(sellerCanViewCosts),
      sellerCanViewReports: Value(sellerCanViewReports),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppSecurityConfig.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSecurityConfig(
      id: serializer.fromJson<String>(json['id']),
      pinEnabled: serializer.fromJson<bool>(json['pinEnabled']),
      pinSalt: serializer.fromJson<String?>(json['pinSalt']),
      pinHash: serializer.fromJson<String?>(json['pinHash']),
      activeRole: serializer.fromJson<String>(json['activeRole']),
      sellerCanViewCosts: serializer.fromJson<bool>(json['sellerCanViewCosts']),
      sellerCanViewReports: serializer.fromJson<bool>(
        json['sellerCanViewReports'],
      ),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'pinEnabled': serializer.toJson<bool>(pinEnabled),
      'pinSalt': serializer.toJson<String?>(pinSalt),
      'pinHash': serializer.toJson<String?>(pinHash),
      'activeRole': serializer.toJson<String>(activeRole),
      'sellerCanViewCosts': serializer.toJson<bool>(sellerCanViewCosts),
      'sellerCanViewReports': serializer.toJson<bool>(sellerCanViewReports),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AppSecurityConfig copyWith({
    String? id,
    bool? pinEnabled,
    Value<String?> pinSalt = const Value.absent(),
    Value<String?> pinHash = const Value.absent(),
    String? activeRole,
    bool? sellerCanViewCosts,
    bool? sellerCanViewReports,
    String? updatedAt,
  }) => AppSecurityConfig(
    id: id ?? this.id,
    pinEnabled: pinEnabled ?? this.pinEnabled,
    pinSalt: pinSalt.present ? pinSalt.value : this.pinSalt,
    pinHash: pinHash.present ? pinHash.value : this.pinHash,
    activeRole: activeRole ?? this.activeRole,
    sellerCanViewCosts: sellerCanViewCosts ?? this.sellerCanViewCosts,
    sellerCanViewReports: sellerCanViewReports ?? this.sellerCanViewReports,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AppSecurityConfig copyWithCompanion(AppSecurityConfigsCompanion data) {
    return AppSecurityConfig(
      id: data.id.present ? data.id.value : this.id,
      pinEnabled: data.pinEnabled.present
          ? data.pinEnabled.value
          : this.pinEnabled,
      pinSalt: data.pinSalt.present ? data.pinSalt.value : this.pinSalt,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      activeRole: data.activeRole.present
          ? data.activeRole.value
          : this.activeRole,
      sellerCanViewCosts: data.sellerCanViewCosts.present
          ? data.sellerCanViewCosts.value
          : this.sellerCanViewCosts,
      sellerCanViewReports: data.sellerCanViewReports.present
          ? data.sellerCanViewReports.value
          : this.sellerCanViewReports,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSecurityConfig(')
          ..write('id: $id, ')
          ..write('pinEnabled: $pinEnabled, ')
          ..write('pinSalt: $pinSalt, ')
          ..write('pinHash: $pinHash, ')
          ..write('activeRole: $activeRole, ')
          ..write('sellerCanViewCosts: $sellerCanViewCosts, ')
          ..write('sellerCanViewReports: $sellerCanViewReports, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    pinEnabled,
    pinSalt,
    pinHash,
    activeRole,
    sellerCanViewCosts,
    sellerCanViewReports,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSecurityConfig &&
          other.id == this.id &&
          other.pinEnabled == this.pinEnabled &&
          other.pinSalt == this.pinSalt &&
          other.pinHash == this.pinHash &&
          other.activeRole == this.activeRole &&
          other.sellerCanViewCosts == this.sellerCanViewCosts &&
          other.sellerCanViewReports == this.sellerCanViewReports &&
          other.updatedAt == this.updatedAt);
}

class AppSecurityConfigsCompanion extends UpdateCompanion<AppSecurityConfig> {
  final Value<String> id;
  final Value<bool> pinEnabled;
  final Value<String?> pinSalt;
  final Value<String?> pinHash;
  final Value<String> activeRole;
  final Value<bool> sellerCanViewCosts;
  final Value<bool> sellerCanViewReports;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AppSecurityConfigsCompanion({
    this.id = const Value.absent(),
    this.pinEnabled = const Value.absent(),
    this.pinSalt = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.activeRole = const Value.absent(),
    this.sellerCanViewCosts = const Value.absent(),
    this.sellerCanViewReports = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSecurityConfigsCompanion.insert({
    required String id,
    this.pinEnabled = const Value.absent(),
    this.pinSalt = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.activeRole = const Value.absent(),
    this.sellerCanViewCosts = const Value.absent(),
    this.sellerCanViewReports = const Value.absent(),
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt);
  static Insertable<AppSecurityConfig> custom({
    Expression<String>? id,
    Expression<bool>? pinEnabled,
    Expression<String>? pinSalt,
    Expression<String>? pinHash,
    Expression<String>? activeRole,
    Expression<bool>? sellerCanViewCosts,
    Expression<bool>? sellerCanViewReports,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (pinEnabled != null) 'pin_enabled': pinEnabled,
      if (pinSalt != null) 'pin_salt': pinSalt,
      if (pinHash != null) 'pin_hash': pinHash,
      if (activeRole != null) 'active_role': activeRole,
      if (sellerCanViewCosts != null)
        'seller_can_view_costs': sellerCanViewCosts,
      if (sellerCanViewReports != null)
        'seller_can_view_reports': sellerCanViewReports,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSecurityConfigsCompanion copyWith({
    Value<String>? id,
    Value<bool>? pinEnabled,
    Value<String?>? pinSalt,
    Value<String?>? pinHash,
    Value<String>? activeRole,
    Value<bool>? sellerCanViewCosts,
    Value<bool>? sellerCanViewReports,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return AppSecurityConfigsCompanion(
      id: id ?? this.id,
      pinEnabled: pinEnabled ?? this.pinEnabled,
      pinSalt: pinSalt ?? this.pinSalt,
      pinHash: pinHash ?? this.pinHash,
      activeRole: activeRole ?? this.activeRole,
      sellerCanViewCosts: sellerCanViewCosts ?? this.sellerCanViewCosts,
      sellerCanViewReports: sellerCanViewReports ?? this.sellerCanViewReports,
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
    if (pinEnabled.present) {
      map['pin_enabled'] = Variable<bool>(pinEnabled.value);
    }
    if (pinSalt.present) {
      map['pin_salt'] = Variable<String>(pinSalt.value);
    }
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (activeRole.present) {
      map['active_role'] = Variable<String>(activeRole.value);
    }
    if (sellerCanViewCosts.present) {
      map['seller_can_view_costs'] = Variable<bool>(sellerCanViewCosts.value);
    }
    if (sellerCanViewReports.present) {
      map['seller_can_view_reports'] = Variable<bool>(
        sellerCanViewReports.value,
      );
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
    return (StringBuffer('AppSecurityConfigsCompanion(')
          ..write('id: $id, ')
          ..write('pinEnabled: $pinEnabled, ')
          ..write('pinSalt: $pinSalt, ')
          ..write('pinHash: $pinHash, ')
          ..write('activeRole: $activeRole, ')
          ..write('sellerCanViewCosts: $sellerCanViewCosts, ')
          ..write('sellerCanViewReports: $sellerCanViewReports, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTable extends AuditLogs
    with TableInfo<$AuditLogsTable, AuditLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eventTypeMeta = const VerificationMeta(
    'eventType',
  );
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actorRoleMeta = const VerificationMeta(
    'actorRole',
  );
  @override
  late final GeneratedColumn<String> actorRole = GeneratedColumn<String>(
    'actor_role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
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
    eventType,
    actorRole,
    summary,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('event_type')) {
      context.handle(
        _eventTypeMeta,
        eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('actor_role')) {
      context.handle(
        _actorRoleMeta,
        actorRole.isAcceptableOrUnknown(data['actor_role']!, _actorRoleMeta),
      );
    } else if (isInserting) {
      context.missing(_actorRoleMeta);
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    } else if (isInserting) {
      context.missing(_summaryMeta);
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
  AuditLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      eventType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_type'],
      )!,
      actorRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_role'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AuditLogsTable createAlias(String alias) {
    return $AuditLogsTable(attachedDatabase, alias);
  }
}

class AuditLog extends DataClass implements Insertable<AuditLog> {
  final String id;
  final String eventType;
  final String actorRole;
  final String summary;
  final String createdAt;
  const AuditLog({
    required this.id,
    required this.eventType,
    required this.actorRole,
    required this.summary,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['event_type'] = Variable<String>(eventType);
    map['actor_role'] = Variable<String>(actorRole);
    map['summary'] = Variable<String>(summary);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      id: Value(id),
      eventType: Value(eventType),
      actorRole: Value(actorRole),
      summary: Value(summary),
      createdAt: Value(createdAt),
    );
  }

  factory AuditLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLog(
      id: serializer.fromJson<String>(json['id']),
      eventType: serializer.fromJson<String>(json['eventType']),
      actorRole: serializer.fromJson<String>(json['actorRole']),
      summary: serializer.fromJson<String>(json['summary']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'eventType': serializer.toJson<String>(eventType),
      'actorRole': serializer.toJson<String>(actorRole),
      'summary': serializer.toJson<String>(summary),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  AuditLog copyWith({
    String? id,
    String? eventType,
    String? actorRole,
    String? summary,
    String? createdAt,
  }) => AuditLog(
    id: id ?? this.id,
    eventType: eventType ?? this.eventType,
    actorRole: actorRole ?? this.actorRole,
    summary: summary ?? this.summary,
    createdAt: createdAt ?? this.createdAt,
  );
  AuditLog copyWithCompanion(AuditLogsCompanion data) {
    return AuditLog(
      id: data.id.present ? data.id.value : this.id,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      actorRole: data.actorRole.present ? data.actorRole.value : this.actorRole,
      summary: data.summary.present ? data.summary.value : this.summary,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLog(')
          ..write('id: $id, ')
          ..write('eventType: $eventType, ')
          ..write('actorRole: $actorRole, ')
          ..write('summary: $summary, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, eventType, actorRole, summary, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLog &&
          other.id == this.id &&
          other.eventType == this.eventType &&
          other.actorRole == this.actorRole &&
          other.summary == this.summary &&
          other.createdAt == this.createdAt);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLog> {
  final Value<String> id;
  final Value<String> eventType;
  final Value<String> actorRole;
  final Value<String> summary;
  final Value<String> createdAt;
  final Value<int> rowid;
  const AuditLogsCompanion({
    this.id = const Value.absent(),
    this.eventType = const Value.absent(),
    this.actorRole = const Value.absent(),
    this.summary = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    required String id,
    required String eventType,
    required String actorRole,
    required String summary,
    required String createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       eventType = Value(eventType),
       actorRole = Value(actorRole),
       summary = Value(summary),
       createdAt = Value(createdAt);
  static Insertable<AuditLog> custom({
    Expression<String>? id,
    Expression<String>? eventType,
    Expression<String>? actorRole,
    Expression<String>? summary,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (eventType != null) 'event_type': eventType,
      if (actorRole != null) 'actor_role': actorRole,
      if (summary != null) 'summary': summary,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? eventType,
    Value<String>? actorRole,
    Value<String>? summary,
    Value<String>? createdAt,
    Value<int>? rowid,
  }) {
    return AuditLogsCompanion(
      id: id ?? this.id,
      eventType: eventType ?? this.eventType,
      actorRole: actorRole ?? this.actorRole,
      summary: summary ?? this.summary,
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
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (actorRole.present) {
      map['actor_role'] = Variable<String>(actorRole.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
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
    return (StringBuffer('AuditLogsCompanion(')
          ..write('id: $id, ')
          ..write('eventType: $eventType, ')
          ..write('actorRole: $actorRole, ')
          ..write('summary: $summary, ')
          ..write('createdAt: $createdAt, ')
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
  late final $SuppliersTable suppliers = $SuppliersTable(this);
  late final $PurchasesTable purchases = $PurchasesTable(this);
  late final $PurchaseItemsTable purchaseItems = $PurchaseItemsTable(this);
  late final $ShoppingListItemsTable shoppingListItems =
      $ShoppingListItemsTable(this);
  late final $MoneyMovementsTable moneyMovements = $MoneyMovementsTable(this);
  late final $ServiceDefinitionsTable serviceDefinitions =
      $ServiceDefinitionsTable(this);
  late final $SalesTable sales = $SalesTable(this);
  late final $SaleItemsTable saleItems = $SaleItemsTable(this);
  late final $SaleReturnsTable saleReturns = $SaleReturnsTable(this);
  late final $SaleReturnItemsTable saleReturnItems = $SaleReturnItemsTable(
    this,
  );
  late final $DailyClosuresTable dailyClosures = $DailyClosuresTable(this);
  late final $ExpenseCategoriesTable expenseCategories =
      $ExpenseCategoriesTable(this);
  late final $ExpensesTable expenses = $ExpensesTable(this);
  late final $OrdersTable orders = $OrdersTable(this);
  late final $BackupRecordsTable backupRecords = $BackupRecordsTable(this);
  late final $AppSecurityConfigsTable appSecurityConfigs =
      $AppSecurityConfigsTable(this);
  late final $AuditLogsTable auditLogs = $AuditLogsTable(this);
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
    suppliers,
    purchases,
    purchaseItems,
    shoppingListItems,
    moneyMovements,
    serviceDefinitions,
    sales,
    saleItems,
    saleReturns,
    saleReturnItems,
    dailyClosures,
    expenseCategories,
    expenses,
    orders,
    backupRecords,
    appSecurityConfigs,
    auditLogs,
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

  static MultiTypedResultKey<$PurchaseItemsTable, List<PurchaseItem>>
  _purchaseItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.purchaseItems,
    aliasName: 'products__id__purchase_items__product_id',
  );

  $$PurchaseItemsTableProcessedTableManager get purchaseItemsRefs {
    final manager = $$PurchaseItemsTableTableManager(
      $_db,
      $_db.purchaseItems,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_purchaseItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ShoppingListItemsTable, List<ShoppingListItem>>
  _shoppingListItemsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.shoppingListItems,
        aliasName: 'products__id__shopping_list_items__product_id',
      );

  $$ShoppingListItemsTableProcessedTableManager get shoppingListItemsRefs {
    final manager = $$ShoppingListItemsTableTableManager(
      $_db,
      $_db.shoppingListItems,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _shoppingListItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SaleItemsTable, List<SaleItem>>
  _saleItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.saleItems,
    aliasName: 'products__id__sale_items__product_id',
  );

  $$SaleItemsTableProcessedTableManager get saleItemsRefs {
    final manager = $$SaleItemsTableTableManager(
      $_db,
      $_db.saleItems,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_saleItemsRefsTable($_db));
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

  Expression<bool> purchaseItemsRefs(
    Expression<bool> Function($$PurchaseItemsTableFilterComposer f) f,
  ) {
    final $$PurchaseItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseItems,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseItemsTableFilterComposer(
            $db: $db,
            $table: $db.purchaseItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> shoppingListItemsRefs(
    Expression<bool> Function($$ShoppingListItemsTableFilterComposer f) f,
  ) {
    final $$ShoppingListItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shoppingListItems,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShoppingListItemsTableFilterComposer(
            $db: $db,
            $table: $db.shoppingListItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> saleItemsRefs(
    Expression<bool> Function($$SaleItemsTableFilterComposer f) f,
  ) {
    final $$SaleItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableFilterComposer(
            $db: $db,
            $table: $db.saleItems,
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

  Expression<T> purchaseItemsRefs<T extends Object>(
    Expression<T> Function($$PurchaseItemsTableAnnotationComposer a) f,
  ) {
    final $$PurchaseItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseItems,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.purchaseItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> shoppingListItemsRefs<T extends Object>(
    Expression<T> Function($$ShoppingListItemsTableAnnotationComposer a) f,
  ) {
    final $$ShoppingListItemsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.shoppingListItems,
          getReferencedColumn: (t) => t.productId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ShoppingListItemsTableAnnotationComposer(
                $db: $db,
                $table: $db.shoppingListItems,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> saleItemsRefs<T extends Object>(
    Expression<T> Function($$SaleItemsTableAnnotationComposer a) f,
  ) {
    final $$SaleItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.saleItems,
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
            bool purchaseItemsRefs,
            bool shoppingListItemsRefs,
            bool saleItemsRefs,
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
                purchaseItemsRefs = false,
                shoppingListItemsRefs = false,
                saleItemsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (productPresentationsRefs) db.productPresentations,
                    if (productCostHistoriesRefs) db.productCostHistories,
                    if (inventoryMovementsRefs) db.inventoryMovements,
                    if (physicalCountsRefs) db.physicalCounts,
                    if (purchaseItemsRefs) db.purchaseItems,
                    if (shoppingListItemsRefs) db.shoppingListItems,
                    if (saleItemsRefs) db.saleItems,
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
                      if (purchaseItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          PurchaseItem,
                          $PurchaseItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._purchaseItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).purchaseItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                      if (shoppingListItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          ShoppingListItem,
                          $ShoppingListItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._shoppingListItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).shoppingListItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                      if (saleItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          SaleItem,
                          $SaleItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._saleItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).saleItemsRefs,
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
        bool purchaseItemsRefs,
        bool shoppingListItemsRefs,
        bool saleItemsRefs,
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

  static MultiTypedResultKey<$PurchaseItemsTable, List<PurchaseItem>>
  _purchaseItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.purchaseItems,
    aliasName: 'product_presentations__id__purchase_items__presentation_id',
  );

  $$PurchaseItemsTableProcessedTableManager get purchaseItemsRefs {
    final manager = $$PurchaseItemsTableTableManager(
      $_db,
      $_db.purchaseItems,
    ).filter((f) => f.presentationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_purchaseItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ShoppingListItemsTable, List<ShoppingListItem>>
  _shoppingListItemsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.shoppingListItems,
        aliasName:
            'product_presentations__id__shopping_list_items__presentation_id',
      );

  $$ShoppingListItemsTableProcessedTableManager get shoppingListItemsRefs {
    final manager = $$ShoppingListItemsTableTableManager(
      $_db,
      $_db.shoppingListItems,
    ).filter((f) => f.presentationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _shoppingListItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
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

  Expression<bool> purchaseItemsRefs(
    Expression<bool> Function($$PurchaseItemsTableFilterComposer f) f,
  ) {
    final $$PurchaseItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseItems,
      getReferencedColumn: (t) => t.presentationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseItemsTableFilterComposer(
            $db: $db,
            $table: $db.purchaseItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> shoppingListItemsRefs(
    Expression<bool> Function($$ShoppingListItemsTableFilterComposer f) f,
  ) {
    final $$ShoppingListItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shoppingListItems,
      getReferencedColumn: (t) => t.presentationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShoppingListItemsTableFilterComposer(
            $db: $db,
            $table: $db.shoppingListItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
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

  Expression<T> purchaseItemsRefs<T extends Object>(
    Expression<T> Function($$PurchaseItemsTableAnnotationComposer a) f,
  ) {
    final $$PurchaseItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseItems,
      getReferencedColumn: (t) => t.presentationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.purchaseItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> shoppingListItemsRefs<T extends Object>(
    Expression<T> Function($$ShoppingListItemsTableAnnotationComposer a) f,
  ) {
    final $$ShoppingListItemsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.shoppingListItems,
          getReferencedColumn: (t) => t.presentationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ShoppingListItemsTableAnnotationComposer(
                $db: $db,
                $table: $db.shoppingListItems,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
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
          PrefetchHooks Function({
            bool productId,
            bool purchaseItemsRefs,
            bool shoppingListItemsRefs,
          })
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
          prefetchHooksCallback:
              ({
                productId = false,
                purchaseItemsRefs = false,
                shoppingListItemsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (purchaseItemsRefs) db.purchaseItems,
                    if (shoppingListItemsRefs) db.shoppingListItems,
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
                                $$ProductPresentationsTableReferences
                                    ._productIdTable(db),
                            referencedColumn:
                                $$ProductPresentationsTableReferences
                                    ._productIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (purchaseItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProductPresentation,
                          $ProductPresentationsTable,
                          PurchaseItem,
                          $PurchaseItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductPresentationsTableReferences
                              ._purchaseItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductPresentationsTableReferences(
                                db,
                                table,
                                p0,
                              ).purchaseItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'presentation_id',
                          typedResults: items,
                        ),
                      if (shoppingListItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProductPresentation,
                          $ProductPresentationsTable,
                          ShoppingListItem,
                          $ShoppingListItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductPresentationsTableReferences
                              ._shoppingListItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductPresentationsTableReferences(
                                db,
                                table,
                                p0,
                              ).shoppingListItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'presentation_id',
                          typedResults: items,
                        ),
                    ];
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
      PrefetchHooks Function({
        bool productId,
        bool purchaseItemsRefs,
        bool shoppingListItemsRefs,
      })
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
typedef $$SuppliersTableCreateCompanionBuilder = SuppliersCompanion Function({
  required String id,
  required String name,
  Value<String?> productLine,
  Value<String?> contactName,
  Value<String?> phone,
  Value<String?> notes,
  Value<bool> isActive,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$SuppliersTableUpdateCompanionBuilder = SuppliersCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String?> productLine,
  Value<String?> contactName,
  Value<String?> phone,
  Value<String?> notes,
  Value<bool> isActive,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$SuppliersTableReferences
    extends BaseReferences<_$AppDatabase, $SuppliersTable, Supplier> {
  $$SuppliersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PurchasesTable, List<Purchase>>
  _purchasesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.purchases,
    aliasName: 'suppliers__id__purchases__supplier_id',
  );

  $$PurchasesTableProcessedTableManager get purchasesRefs {
    final manager = $$PurchasesTableTableManager(
      $_db,
      $_db.purchases,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_purchasesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SuppliersTableFilterComposer
    extends Composer<_$AppDatabase, $SuppliersTable> {
  $$SuppliersTableFilterComposer({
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

  ColumnFilters<String> get productLine => $composableBuilder(
    column: $table.productLine,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactName => $composableBuilder(
    column: $table.contactName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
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

  Expression<bool> purchasesRefs(
    Expression<bool> Function($$PurchasesTableFilterComposer f) f,
  ) {
    final $$PurchasesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchases,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasesTableFilterComposer(
            $db: $db,
            $table: $db.purchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SuppliersTableOrderingComposer
    extends Composer<_$AppDatabase, $SuppliersTable> {
  $$SuppliersTableOrderingComposer({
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

  ColumnOrderings<String> get productLine => $composableBuilder(
    column: $table.productLine,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactName => $composableBuilder(
    column: $table.contactName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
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

class $$SuppliersTableAnnotationComposer
    extends Composer<_$AppDatabase, $SuppliersTable> {
  $$SuppliersTableAnnotationComposer({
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

  GeneratedColumn<String> get productLine => $composableBuilder(
    column: $table.productLine,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactName => $composableBuilder(
    column: $table.contactName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> purchasesRefs<T extends Object>(
    Expression<T> Function($$PurchasesTableAnnotationComposer a) f,
  ) {
    final $$PurchasesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchases,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasesTableAnnotationComposer(
            $db: $db,
            $table: $db.purchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SuppliersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SuppliersTable,
          Supplier,
          $$SuppliersTableFilterComposer,
          $$SuppliersTableOrderingComposer,
          $$SuppliersTableAnnotationComposer,
          $$SuppliersTableCreateCompanionBuilder,
          $$SuppliersTableUpdateCompanionBuilder,
          (Supplier, $$SuppliersTableReferences),
          Supplier,
          PrefetchHooks Function({bool purchasesRefs})
        > {
  $$SuppliersTableTableManager(_$AppDatabase db, $SuppliersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SuppliersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SuppliersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SuppliersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> productLine = const Value.absent(),
                Value<String?> contactName = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SuppliersCompanion(
                id: id,
                name: name,
                productLine: productLine,
                contactName: contactName,
                phone: phone,
                notes: notes,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> productLine = const Value.absent(),
                Value<String?> contactName = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SuppliersCompanion.insert(
                id: id,
                name: name,
                productLine: productLine,
                contactName: contactName,
                phone: phone,
                notes: notes,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SuppliersTable, Supplier>(table),
                  $$SuppliersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({purchasesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (purchasesRefs) db.purchases],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (purchasesRefs)
                    await $_getPrefetchedDataByColumns<
                      Supplier,
                      $SuppliersTable,
                      Purchase,
                      $PurchasesTable
                    >(
                      currentTable: table,
                      referencedTable: $$SuppliersTableReferences
                          ._purchasesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SuppliersTableReferences(
                            db,
                            table,
                            p0,
                          ).purchasesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'supplier_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SuppliersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SuppliersTable,
      Supplier,
      $$SuppliersTableFilterComposer,
      $$SuppliersTableOrderingComposer,
      $$SuppliersTableAnnotationComposer,
      $$SuppliersTableCreateCompanionBuilder,
      $$SuppliersTableUpdateCompanionBuilder,
      (Supplier, $$SuppliersTableReferences),
      Supplier,
      PrefetchHooks Function({bool purchasesRefs})
    >;
typedef $$PurchasesTableCreateCompanionBuilder = PurchasesCompanion Function({
  required String id,
  required String operationKey,
  Value<String?> supplierId,
  required String purchaseDate,
  Value<String?> invoiceRef,
  required int subtotalCop4,
  Value<int> additionalCostsCop4,
  Value<String> additionalCostAllocation,
  required int totalCop4,
  required String paymentMethod,
  Value<String?> notes,
  required String createdAt,
  Value<int> rowid,
});
typedef $$PurchasesTableUpdateCompanionBuilder = PurchasesCompanion Function({
  Value<String> id,
  Value<String> operationKey,
  Value<String?> supplierId,
  Value<String> purchaseDate,
  Value<String?> invoiceRef,
  Value<int> subtotalCop4,
  Value<int> additionalCostsCop4,
  Value<String> additionalCostAllocation,
  Value<int> totalCop4,
  Value<String> paymentMethod,
  Value<String?> notes,
  Value<String> createdAt,
  Value<int> rowid,
});

final class $$PurchasesTableReferences
    extends BaseReferences<_$AppDatabase, $PurchasesTable, Purchase> {
  $$PurchasesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SuppliersTable _supplierIdTable(_$AppDatabase db) =>
      db.suppliers.createAlias('purchases__supplier_id__suppliers__id');

  $$SuppliersTableProcessedTableManager? get supplierId {
    final $_column = $_itemColumn<String>('supplier_id');
    if ($_column == null) return null;
    final manager = $$SuppliersTableTableManager(
      $_db,
      $_db.suppliers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PurchaseItemsTable, List<PurchaseItem>>
  _purchaseItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.purchaseItems,
    aliasName: 'purchases__id__purchase_items__purchase_id',
  );

  $$PurchaseItemsTableProcessedTableManager get purchaseItemsRefs {
    final manager = $$PurchaseItemsTableTableManager(
      $_db,
      $_db.purchaseItems,
    ).filter((f) => f.purchaseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_purchaseItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PurchasesTableFilterComposer
    extends Composer<_$AppDatabase, $PurchasesTable> {
  $$PurchasesTableFilterComposer({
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

  ColumnFilters<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invoiceRef => $composableBuilder(
    column: $table.invoiceRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subtotalCop4 => $composableBuilder(
    column: $table.subtotalCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get additionalCostsCop4 => $composableBuilder(
    column: $table.additionalCostsCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get additionalCostAllocation => $composableBuilder(
    column: $table.additionalCostAllocation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalCop4 => $composableBuilder(
    column: $table.totalCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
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

  $$SuppliersTableFilterComposer get supplierId {
    final $$SuppliersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableFilterComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> purchaseItemsRefs(
    Expression<bool> Function($$PurchaseItemsTableFilterComposer f) f,
  ) {
    final $$PurchaseItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseItems,
      getReferencedColumn: (t) => t.purchaseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseItemsTableFilterComposer(
            $db: $db,
            $table: $db.purchaseItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PurchasesTableOrderingComposer
    extends Composer<_$AppDatabase, $PurchasesTable> {
  $$PurchasesTableOrderingComposer({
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

  ColumnOrderings<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invoiceRef => $composableBuilder(
    column: $table.invoiceRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subtotalCop4 => $composableBuilder(
    column: $table.subtotalCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get additionalCostsCop4 => $composableBuilder(
    column: $table.additionalCostsCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get additionalCostAllocation => $composableBuilder(
    column: $table.additionalCostAllocation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalCop4 => $composableBuilder(
    column: $table.totalCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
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

  $$SuppliersTableOrderingComposer get supplierId {
    final $$SuppliersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableOrderingComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PurchasesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PurchasesTable> {
  $$PurchasesTableAnnotationComposer({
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

  GeneratedColumn<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get invoiceRef => $composableBuilder(
    column: $table.invoiceRef,
    builder: (column) => column,
  );

  GeneratedColumn<int> get subtotalCop4 => $composableBuilder(
    column: $table.subtotalCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get additionalCostsCop4 => $composableBuilder(
    column: $table.additionalCostsCop4,
    builder: (column) => column,
  );

  GeneratedColumn<String> get additionalCostAllocation => $composableBuilder(
    column: $table.additionalCostAllocation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalCop4 =>
      $composableBuilder(column: $table.totalCop4, builder: (column) => column);

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$SuppliersTableAnnotationComposer get supplierId {
    final $$SuppliersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> purchaseItemsRefs<T extends Object>(
    Expression<T> Function($$PurchaseItemsTableAnnotationComposer a) f,
  ) {
    final $$PurchaseItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseItems,
      getReferencedColumn: (t) => t.purchaseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.purchaseItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PurchasesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PurchasesTable,
          Purchase,
          $$PurchasesTableFilterComposer,
          $$PurchasesTableOrderingComposer,
          $$PurchasesTableAnnotationComposer,
          $$PurchasesTableCreateCompanionBuilder,
          $$PurchasesTableUpdateCompanionBuilder,
          (Purchase, $$PurchasesTableReferences),
          Purchase,
          PrefetchHooks Function({bool supplierId, bool purchaseItemsRefs})
        > {
  $$PurchasesTableTableManager(_$AppDatabase db, $PurchasesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PurchasesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PurchasesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PurchasesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> operationKey = const Value.absent(),
                Value<String?> supplierId = const Value.absent(),
                Value<String> purchaseDate = const Value.absent(),
                Value<String?> invoiceRef = const Value.absent(),
                Value<int> subtotalCop4 = const Value.absent(),
                Value<int> additionalCostsCop4 = const Value.absent(),
                Value<String> additionalCostAllocation = const Value.absent(),
                Value<int> totalCop4 = const Value.absent(),
                Value<String> paymentMethod = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PurchasesCompanion(
                id: id,
                operationKey: operationKey,
                supplierId: supplierId,
                purchaseDate: purchaseDate,
                invoiceRef: invoiceRef,
                subtotalCop4: subtotalCop4,
                additionalCostsCop4: additionalCostsCop4,
                additionalCostAllocation: additionalCostAllocation,
                totalCop4: totalCop4,
                paymentMethod: paymentMethod,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String operationKey,
                Value<String?> supplierId = const Value.absent(),
                required String purchaseDate,
                Value<String?> invoiceRef = const Value.absent(),
                required int subtotalCop4,
                Value<int> additionalCostsCop4 = const Value.absent(),
                Value<String> additionalCostAllocation = const Value.absent(),
                required int totalCop4,
                required String paymentMethod,
                Value<String?> notes = const Value.absent(),
                required String createdAt,
                Value<int> rowid = const Value.absent(),
              }) => PurchasesCompanion.insert(
                id: id,
                operationKey: operationKey,
                supplierId: supplierId,
                purchaseDate: purchaseDate,
                invoiceRef: invoiceRef,
                subtotalCop4: subtotalCop4,
                additionalCostsCop4: additionalCostsCop4,
                additionalCostAllocation: additionalCostAllocation,
                totalCop4: totalCop4,
                paymentMethod: paymentMethod,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PurchasesTable, Purchase>(table),
                  $$PurchasesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({supplierId = false, purchaseItemsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (purchaseItemsRefs) db.purchaseItems,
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
                        if (supplierId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.supplierId,
                            referencedTable: $$PurchasesTableReferences
                                ._supplierIdTable(db),
                            referencedColumn: $$PurchasesTableReferences
                                ._supplierIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (purchaseItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Purchase,
                          $PurchasesTable,
                          PurchaseItem,
                          $PurchaseItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PurchasesTableReferences
                              ._purchaseItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PurchasesTableReferences(
                                db,
                                table,
                                p0,
                              ).purchaseItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'purchase_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PurchasesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PurchasesTable,
      Purchase,
      $$PurchasesTableFilterComposer,
      $$PurchasesTableOrderingComposer,
      $$PurchasesTableAnnotationComposer,
      $$PurchasesTableCreateCompanionBuilder,
      $$PurchasesTableUpdateCompanionBuilder,
      (Purchase, $$PurchasesTableReferences),
      Purchase,
      PrefetchHooks Function({bool supplierId, bool purchaseItemsRefs})
    >;
typedef $$PurchaseItemsTableCreateCompanionBuilder =
    PurchaseItemsCompanion Function({
      required String id,
      required String purchaseId,
      required String productId,
      Value<String?> presentationId,
      Value<String?> presentationNameSnapshot,
      required int presentationQtyMilli,
      required int unitsPerPresentationMilli,
      required int totalBaseUnitsMilli,
      required int lineCostCop4,
      Value<int> allocatedExtraCostCop4,
      required int computedUnitCostCop4,
      Value<int> rowid,
    });
typedef $$PurchaseItemsTableUpdateCompanionBuilder =
    PurchaseItemsCompanion Function({
      Value<String> id,
      Value<String> purchaseId,
      Value<String> productId,
      Value<String?> presentationId,
      Value<String?> presentationNameSnapshot,
      Value<int> presentationQtyMilli,
      Value<int> unitsPerPresentationMilli,
      Value<int> totalBaseUnitsMilli,
      Value<int> lineCostCop4,
      Value<int> allocatedExtraCostCop4,
      Value<int> computedUnitCostCop4,
      Value<int> rowid,
    });

final class $$PurchaseItemsTableReferences
    extends BaseReferences<_$AppDatabase, $PurchaseItemsTable, PurchaseItem> {
  $$PurchaseItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PurchasesTable _purchaseIdTable(_$AppDatabase db) =>
      db.purchases.createAlias('purchase_items__purchase_id__purchases__id');

  $$PurchasesTableProcessedTableManager get purchaseId {
    final $_column = $_itemColumn<String>('purchase_id')!;

    final manager = $$PurchasesTableTableManager(
      $_db,
      $_db.purchases,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_purchaseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('purchase_items__product_id__products__id');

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

  static $ProductPresentationsTable _presentationIdTable(_$AppDatabase db) =>
      db.productPresentations.createAlias(
        'purchase_items__presentation_id__product_presentations__id',
      );

  $$ProductPresentationsTableProcessedTableManager? get presentationId {
    final $_column = $_itemColumn<String>('presentation_id');
    if ($_column == null) return null;
    final manager = $$ProductPresentationsTableTableManager(
      $_db,
      $_db.productPresentations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_presentationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PurchaseItemsTableFilterComposer
    extends Composer<_$AppDatabase, $PurchaseItemsTable> {
  $$PurchaseItemsTableFilterComposer({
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

  ColumnFilters<String> get presentationNameSnapshot => $composableBuilder(
    column: $table.presentationNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get presentationQtyMilli => $composableBuilder(
    column: $table.presentationQtyMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitsPerPresentationMilli => $composableBuilder(
    column: $table.unitsPerPresentationMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalBaseUnitsMilli => $composableBuilder(
    column: $table.totalBaseUnitsMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lineCostCop4 => $composableBuilder(
    column: $table.lineCostCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get allocatedExtraCostCop4 => $composableBuilder(
    column: $table.allocatedExtraCostCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get computedUnitCostCop4 => $composableBuilder(
    column: $table.computedUnitCostCop4,
    builder: (column) => ColumnFilters(column),
  );

  $$PurchasesTableFilterComposer get purchaseId {
    final $$PurchasesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseId,
      referencedTable: $db.purchases,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasesTableFilterComposer(
            $db: $db,
            $table: $db.purchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  $$ProductPresentationsTableFilterComposer get presentationId {
    final $$ProductPresentationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.presentationId,
      referencedTable: $db.productPresentations,
      getReferencedColumn: (t) => t.id,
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
    return composer;
  }
}

class $$PurchaseItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $PurchaseItemsTable> {
  $$PurchaseItemsTableOrderingComposer({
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

  ColumnOrderings<String> get presentationNameSnapshot => $composableBuilder(
    column: $table.presentationNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get presentationQtyMilli => $composableBuilder(
    column: $table.presentationQtyMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitsPerPresentationMilli => $composableBuilder(
    column: $table.unitsPerPresentationMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalBaseUnitsMilli => $composableBuilder(
    column: $table.totalBaseUnitsMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lineCostCop4 => $composableBuilder(
    column: $table.lineCostCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get allocatedExtraCostCop4 => $composableBuilder(
    column: $table.allocatedExtraCostCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get computedUnitCostCop4 => $composableBuilder(
    column: $table.computedUnitCostCop4,
    builder: (column) => ColumnOrderings(column),
  );

  $$PurchasesTableOrderingComposer get purchaseId {
    final $$PurchasesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseId,
      referencedTable: $db.purchases,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasesTableOrderingComposer(
            $db: $db,
            $table: $db.purchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  $$ProductPresentationsTableOrderingComposer get presentationId {
    final $$ProductPresentationsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.presentationId,
          referencedTable: $db.productPresentations,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProductPresentationsTableOrderingComposer(
                $db: $db,
                $table: $db.productPresentations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PurchaseItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PurchaseItemsTable> {
  $$PurchaseItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get presentationNameSnapshot => $composableBuilder(
    column: $table.presentationNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get presentationQtyMilli => $composableBuilder(
    column: $table.presentationQtyMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unitsPerPresentationMilli => $composableBuilder(
    column: $table.unitsPerPresentationMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalBaseUnitsMilli => $composableBuilder(
    column: $table.totalBaseUnitsMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lineCostCop4 => $composableBuilder(
    column: $table.lineCostCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get allocatedExtraCostCop4 => $composableBuilder(
    column: $table.allocatedExtraCostCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get computedUnitCostCop4 => $composableBuilder(
    column: $table.computedUnitCostCop4,
    builder: (column) => column,
  );

  $$PurchasesTableAnnotationComposer get purchaseId {
    final $$PurchasesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseId,
      referencedTable: $db.purchases,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasesTableAnnotationComposer(
            $db: $db,
            $table: $db.purchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  $$ProductPresentationsTableAnnotationComposer get presentationId {
    final $$ProductPresentationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.presentationId,
          referencedTable: $db.productPresentations,
          getReferencedColumn: (t) => t.id,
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
    return composer;
  }
}

class $$PurchaseItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PurchaseItemsTable,
          PurchaseItem,
          $$PurchaseItemsTableFilterComposer,
          $$PurchaseItemsTableOrderingComposer,
          $$PurchaseItemsTableAnnotationComposer,
          $$PurchaseItemsTableCreateCompanionBuilder,
          $$PurchaseItemsTableUpdateCompanionBuilder,
          (PurchaseItem, $$PurchaseItemsTableReferences),
          PurchaseItem,
          PrefetchHooks Function({
            bool purchaseId,
            bool productId,
            bool presentationId,
          })
        > {
  $$PurchaseItemsTableTableManager(_$AppDatabase db, $PurchaseItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PurchaseItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PurchaseItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PurchaseItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> purchaseId = const Value.absent(),
                Value<String> productId = const Value.absent(),
                Value<String?> presentationId = const Value.absent(),
                Value<String?> presentationNameSnapshot = const Value.absent(),
                Value<int> presentationQtyMilli = const Value.absent(),
                Value<int> unitsPerPresentationMilli = const Value.absent(),
                Value<int> totalBaseUnitsMilli = const Value.absent(),
                Value<int> lineCostCop4 = const Value.absent(),
                Value<int> allocatedExtraCostCop4 = const Value.absent(),
                Value<int> computedUnitCostCop4 = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PurchaseItemsCompanion(
                id: id,
                purchaseId: purchaseId,
                productId: productId,
                presentationId: presentationId,
                presentationNameSnapshot: presentationNameSnapshot,
                presentationQtyMilli: presentationQtyMilli,
                unitsPerPresentationMilli: unitsPerPresentationMilli,
                totalBaseUnitsMilli: totalBaseUnitsMilli,
                lineCostCop4: lineCostCop4,
                allocatedExtraCostCop4: allocatedExtraCostCop4,
                computedUnitCostCop4: computedUnitCostCop4,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String purchaseId,
                required String productId,
                Value<String?> presentationId = const Value.absent(),
                Value<String?> presentationNameSnapshot = const Value.absent(),
                required int presentationQtyMilli,
                required int unitsPerPresentationMilli,
                required int totalBaseUnitsMilli,
                required int lineCostCop4,
                Value<int> allocatedExtraCostCop4 = const Value.absent(),
                required int computedUnitCostCop4,
                Value<int> rowid = const Value.absent(),
              }) => PurchaseItemsCompanion.insert(
                id: id,
                purchaseId: purchaseId,
                productId: productId,
                presentationId: presentationId,
                presentationNameSnapshot: presentationNameSnapshot,
                presentationQtyMilli: presentationQtyMilli,
                unitsPerPresentationMilli: unitsPerPresentationMilli,
                totalBaseUnitsMilli: totalBaseUnitsMilli,
                lineCostCop4: lineCostCop4,
                allocatedExtraCostCop4: allocatedExtraCostCop4,
                computedUnitCostCop4: computedUnitCostCop4,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PurchaseItemsTable, PurchaseItem>(table),
                  $$PurchaseItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                purchaseId = false,
                productId = false,
                presentationId = false,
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
                        if (purchaseId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.purchaseId,
                            referencedTable: $$PurchaseItemsTableReferences
                                ._purchaseIdTable(db),
                            referencedColumn: $$PurchaseItemsTableReferences
                                ._purchaseIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (productId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.productId,
                            referencedTable: $$PurchaseItemsTableReferences
                                ._productIdTable(db),
                            referencedColumn: $$PurchaseItemsTableReferences
                                ._productIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (presentationId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.presentationId,
                            referencedTable: $$PurchaseItemsTableReferences
                                ._presentationIdTable(db),
                            referencedColumn: $$PurchaseItemsTableReferences
                                ._presentationIdTable(db)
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

typedef $$PurchaseItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PurchaseItemsTable,
      PurchaseItem,
      $$PurchaseItemsTableFilterComposer,
      $$PurchaseItemsTableOrderingComposer,
      $$PurchaseItemsTableAnnotationComposer,
      $$PurchaseItemsTableCreateCompanionBuilder,
      $$PurchaseItemsTableUpdateCompanionBuilder,
      (PurchaseItem, $$PurchaseItemsTableReferences),
      PurchaseItem,
      PrefetchHooks Function({
        bool purchaseId,
        bool productId,
        bool presentationId,
      })
    >;
typedef $$ShoppingListItemsTableCreateCompanionBuilder =
    ShoppingListItemsCompanion Function({
      required String id,
      Value<String?> productId,
      Value<String?> customItemName,
      Value<String?> presentationId,
      required int plannedQtyMilli,
      Value<int> estimatedLineCostCop4,
      Value<String> status,
      Value<String?> notes,
      required String createdAt,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$ShoppingListItemsTableUpdateCompanionBuilder =
    ShoppingListItemsCompanion Function({
      Value<String> id,
      Value<String?> productId,
      Value<String?> customItemName,
      Value<String?> presentationId,
      Value<int> plannedQtyMilli,
      Value<int> estimatedLineCostCop4,
      Value<String> status,
      Value<String?> notes,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<int> rowid,
    });

final class $$ShoppingListItemsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ShoppingListItemsTable,
          ShoppingListItem
        > {
  $$ShoppingListItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('shopping_list_items__product_id__products__id');

  $$ProductsTableProcessedTableManager? get productId {
    final $_column = $_itemColumn<String>('product_id');
    if ($_column == null) return null;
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

  static $ProductPresentationsTable _presentationIdTable(_$AppDatabase db) =>
      db.productPresentations.createAlias(
        'shopping_list_items__presentation_id__product_presentations__id',
      );

  $$ProductPresentationsTableProcessedTableManager? get presentationId {
    final $_column = $_itemColumn<String>('presentation_id');
    if ($_column == null) return null;
    final manager = $$ProductPresentationsTableTableManager(
      $_db,
      $_db.productPresentations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_presentationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ShoppingListItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ShoppingListItemsTable> {
  $$ShoppingListItemsTableFilterComposer({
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

  ColumnFilters<String> get customItemName => $composableBuilder(
    column: $table.customItemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get plannedQtyMilli => $composableBuilder(
    column: $table.plannedQtyMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estimatedLineCostCop4 => $composableBuilder(
    column: $table.estimatedLineCostCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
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

  $$ProductPresentationsTableFilterComposer get presentationId {
    final $$ProductPresentationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.presentationId,
      referencedTable: $db.productPresentations,
      getReferencedColumn: (t) => t.id,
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
    return composer;
  }
}

class $$ShoppingListItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ShoppingListItemsTable> {
  $$ShoppingListItemsTableOrderingComposer({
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

  ColumnOrderings<String> get customItemName => $composableBuilder(
    column: $table.customItemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get plannedQtyMilli => $composableBuilder(
    column: $table.plannedQtyMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estimatedLineCostCop4 => $composableBuilder(
    column: $table.estimatedLineCostCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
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

  $$ProductPresentationsTableOrderingComposer get presentationId {
    final $$ProductPresentationsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.presentationId,
          referencedTable: $db.productPresentations,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProductPresentationsTableOrderingComposer(
                $db: $db,
                $table: $db.productPresentations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ShoppingListItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShoppingListItemsTable> {
  $$ShoppingListItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get customItemName => $composableBuilder(
    column: $table.customItemName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get plannedQtyMilli => $composableBuilder(
    column: $table.plannedQtyMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estimatedLineCostCop4 => $composableBuilder(
    column: $table.estimatedLineCostCop4,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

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

  $$ProductPresentationsTableAnnotationComposer get presentationId {
    final $$ProductPresentationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.presentationId,
          referencedTable: $db.productPresentations,
          getReferencedColumn: (t) => t.id,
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
    return composer;
  }
}

class $$ShoppingListItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShoppingListItemsTable,
          ShoppingListItem,
          $$ShoppingListItemsTableFilterComposer,
          $$ShoppingListItemsTableOrderingComposer,
          $$ShoppingListItemsTableAnnotationComposer,
          $$ShoppingListItemsTableCreateCompanionBuilder,
          $$ShoppingListItemsTableUpdateCompanionBuilder,
          (ShoppingListItem, $$ShoppingListItemsTableReferences),
          ShoppingListItem,
          PrefetchHooks Function({bool productId, bool presentationId})
        > {
  $$ShoppingListItemsTableTableManager(
    _$AppDatabase db,
    $ShoppingListItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShoppingListItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShoppingListItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShoppingListItemsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> productId = const Value.absent(),
                Value<String?> customItemName = const Value.absent(),
                Value<String?> presentationId = const Value.absent(),
                Value<int> plannedQtyMilli = const Value.absent(),
                Value<int> estimatedLineCostCop4 = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShoppingListItemsCompanion(
                id: id,
                productId: productId,
                customItemName: customItemName,
                presentationId: presentationId,
                plannedQtyMilli: plannedQtyMilli,
                estimatedLineCostCop4: estimatedLineCostCop4,
                status: status,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> productId = const Value.absent(),
                Value<String?> customItemName = const Value.absent(),
                Value<String?> presentationId = const Value.absent(),
                required int plannedQtyMilli,
                Value<int> estimatedLineCostCop4 = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ShoppingListItemsCompanion.insert(
                id: id,
                productId: productId,
                customItemName: customItemName,
                presentationId: presentationId,
                plannedQtyMilli: plannedQtyMilli,
                estimatedLineCostCop4: estimatedLineCostCop4,
                status: status,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ShoppingListItemsTable, ShoppingListItem>(table),
                  $$ShoppingListItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productId = false, presentationId = false}) {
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
                        referencedTable: $$ShoppingListItemsTableReferences
                            ._productIdTable(db),
                        referencedColumn: $$ShoppingListItemsTableReferences
                            ._productIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (presentationId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.presentationId,
                        referencedTable: $$ShoppingListItemsTableReferences
                            ._presentationIdTable(db),
                        referencedColumn: $$ShoppingListItemsTableReferences
                            ._presentationIdTable(db)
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

typedef $$ShoppingListItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShoppingListItemsTable,
      ShoppingListItem,
      $$ShoppingListItemsTableFilterComposer,
      $$ShoppingListItemsTableOrderingComposer,
      $$ShoppingListItemsTableAnnotationComposer,
      $$ShoppingListItemsTableCreateCompanionBuilder,
      $$ShoppingListItemsTableUpdateCompanionBuilder,
      (ShoppingListItem, $$ShoppingListItemsTableReferences),
      ShoppingListItem,
      PrefetchHooks Function({bool productId, bool presentationId})
    >;
typedef $$MoneyMovementsTableCreateCompanionBuilder =
    MoneyMovementsCompanion Function({
      required String id,
      required String operationKey,
      required String movementDate,
      required String movementTimestamp,
      required String account,
      required String direction,
      required String category,
      required int amountCop4,
      Value<String?> referenceType,
      Value<String?> referenceId,
      Value<String?> transferGroupId,
      Value<bool> isReconciled,
      Value<String?> notes,
      required String createdAt,
      Value<int> rowid,
    });
typedef $$MoneyMovementsTableUpdateCompanionBuilder =
    MoneyMovementsCompanion Function({
      Value<String> id,
      Value<String> operationKey,
      Value<String> movementDate,
      Value<String> movementTimestamp,
      Value<String> account,
      Value<String> direction,
      Value<String> category,
      Value<int> amountCop4,
      Value<String?> referenceType,
      Value<String?> referenceId,
      Value<String?> transferGroupId,
      Value<bool> isReconciled,
      Value<String?> notes,
      Value<String> createdAt,
      Value<int> rowid,
    });

class $$MoneyMovementsTableFilterComposer
    extends Composer<_$AppDatabase, $MoneyMovementsTable> {
  $$MoneyMovementsTableFilterComposer({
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

  ColumnFilters<String> get movementDate => $composableBuilder(
    column: $table.movementDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get movementTimestamp => $composableBuilder(
    column: $table.movementTimestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get account => $composableBuilder(
    column: $table.account,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountCop4 => $composableBuilder(
    column: $table.amountCop4,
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

  ColumnFilters<String> get transferGroupId => $composableBuilder(
    column: $table.transferGroupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isReconciled => $composableBuilder(
    column: $table.isReconciled,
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
}

class $$MoneyMovementsTableOrderingComposer
    extends Composer<_$AppDatabase, $MoneyMovementsTable> {
  $$MoneyMovementsTableOrderingComposer({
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

  ColumnOrderings<String> get movementDate => $composableBuilder(
    column: $table.movementDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get movementTimestamp => $composableBuilder(
    column: $table.movementTimestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get account => $composableBuilder(
    column: $table.account,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountCop4 => $composableBuilder(
    column: $table.amountCop4,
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

  ColumnOrderings<String> get transferGroupId => $composableBuilder(
    column: $table.transferGroupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isReconciled => $composableBuilder(
    column: $table.isReconciled,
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
}

class $$MoneyMovementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MoneyMovementsTable> {
  $$MoneyMovementsTableAnnotationComposer({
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

  GeneratedColumn<String> get movementDate => $composableBuilder(
    column: $table.movementDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get movementTimestamp => $composableBuilder(
    column: $table.movementTimestamp,
    builder: (column) => column,
  );

  GeneratedColumn<String> get account =>
      $composableBuilder(column: $table.account, builder: (column) => column);

  GeneratedColumn<String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get amountCop4 => $composableBuilder(
    column: $table.amountCop4,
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

  GeneratedColumn<String> get transferGroupId => $composableBuilder(
    column: $table.transferGroupId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isReconciled => $composableBuilder(
    column: $table.isReconciled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$MoneyMovementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MoneyMovementsTable,
          MoneyMovement,
          $$MoneyMovementsTableFilterComposer,
          $$MoneyMovementsTableOrderingComposer,
          $$MoneyMovementsTableAnnotationComposer,
          $$MoneyMovementsTableCreateCompanionBuilder,
          $$MoneyMovementsTableUpdateCompanionBuilder,
          (
            MoneyMovement,
            BaseReferences<_$AppDatabase, $MoneyMovementsTable, MoneyMovement>,
          ),
          MoneyMovement,
          PrefetchHooks Function()
        > {
  $$MoneyMovementsTableTableManager(
    _$AppDatabase db,
    $MoneyMovementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MoneyMovementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MoneyMovementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MoneyMovementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> operationKey = const Value.absent(),
                Value<String> movementDate = const Value.absent(),
                Value<String> movementTimestamp = const Value.absent(),
                Value<String> account = const Value.absent(),
                Value<String> direction = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> amountCop4 = const Value.absent(),
                Value<String?> referenceType = const Value.absent(),
                Value<String?> referenceId = const Value.absent(),
                Value<String?> transferGroupId = const Value.absent(),
                Value<bool> isReconciled = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MoneyMovementsCompanion(
                id: id,
                operationKey: operationKey,
                movementDate: movementDate,
                movementTimestamp: movementTimestamp,
                account: account,
                direction: direction,
                category: category,
                amountCop4: amountCop4,
                referenceType: referenceType,
                referenceId: referenceId,
                transferGroupId: transferGroupId,
                isReconciled: isReconciled,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String operationKey,
                required String movementDate,
                required String movementTimestamp,
                required String account,
                required String direction,
                required String category,
                required int amountCop4,
                Value<String?> referenceType = const Value.absent(),
                Value<String?> referenceId = const Value.absent(),
                Value<String?> transferGroupId = const Value.absent(),
                Value<bool> isReconciled = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required String createdAt,
                Value<int> rowid = const Value.absent(),
              }) => MoneyMovementsCompanion.insert(
                id: id,
                operationKey: operationKey,
                movementDate: movementDate,
                movementTimestamp: movementTimestamp,
                account: account,
                direction: direction,
                category: category,
                amountCop4: amountCop4,
                referenceType: referenceType,
                referenceId: referenceId,
                transferGroupId: transferGroupId,
                isReconciled: isReconciled,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MoneyMovementsTable, MoneyMovement>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MoneyMovementsTable,
                    MoneyMovement
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MoneyMovementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MoneyMovementsTable,
      MoneyMovement,
      $$MoneyMovementsTableFilterComposer,
      $$MoneyMovementsTableOrderingComposer,
      $$MoneyMovementsTableAnnotationComposer,
      $$MoneyMovementsTableCreateCompanionBuilder,
      $$MoneyMovementsTableUpdateCompanionBuilder,
      (
        MoneyMovement,
        BaseReferences<_$AppDatabase, $MoneyMovementsTable, MoneyMovement>,
      ),
      MoneyMovement,
      PrefetchHooks Function()
    >;
typedef $$ServiceDefinitionsTableCreateCompanionBuilder =
    ServiceDefinitionsCompanion Function({
      required String id,
      required String name,
      Value<int?> defaultPriceCop4,
      Value<int?> estimatedUnitCostCop4,
      Value<bool> isActive,
      required String createdAt,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$ServiceDefinitionsTableUpdateCompanionBuilder =
    ServiceDefinitionsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int?> defaultPriceCop4,
      Value<int?> estimatedUnitCostCop4,
      Value<bool> isActive,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<int> rowid,
    });

final class $$ServiceDefinitionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ServiceDefinitionsTable,
          ServiceDefinition
        > {
  $$ServiceDefinitionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$SaleItemsTable, List<SaleItem>>
  _saleItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.saleItems,
    aliasName: 'service_definitions__id__sale_items__service_id',
  );

  $$SaleItemsTableProcessedTableManager get saleItemsRefs {
    final manager = $$SaleItemsTableTableManager(
      $_db,
      $_db.saleItems,
    ).filter((f) => f.serviceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_saleItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ServiceDefinitionsTableFilterComposer
    extends Composer<_$AppDatabase, $ServiceDefinitionsTable> {
  $$ServiceDefinitionsTableFilterComposer({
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

  ColumnFilters<int> get defaultPriceCop4 => $composableBuilder(
    column: $table.defaultPriceCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estimatedUnitCostCop4 => $composableBuilder(
    column: $table.estimatedUnitCostCop4,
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

  Expression<bool> saleItemsRefs(
    Expression<bool> Function($$SaleItemsTableFilterComposer f) f,
  ) {
    final $$SaleItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.serviceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableFilterComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServiceDefinitionsTableOrderingComposer
    extends Composer<_$AppDatabase, $ServiceDefinitionsTable> {
  $$ServiceDefinitionsTableOrderingComposer({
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

  ColumnOrderings<int> get defaultPriceCop4 => $composableBuilder(
    column: $table.defaultPriceCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estimatedUnitCostCop4 => $composableBuilder(
    column: $table.estimatedUnitCostCop4,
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

class $$ServiceDefinitionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServiceDefinitionsTable> {
  $$ServiceDefinitionsTableAnnotationComposer({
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

  GeneratedColumn<int> get defaultPriceCop4 => $composableBuilder(
    column: $table.defaultPriceCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estimatedUnitCostCop4 => $composableBuilder(
    column: $table.estimatedUnitCostCop4,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> saleItemsRefs<T extends Object>(
    Expression<T> Function($$SaleItemsTableAnnotationComposer a) f,
  ) {
    final $$SaleItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.serviceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServiceDefinitionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServiceDefinitionsTable,
          ServiceDefinition,
          $$ServiceDefinitionsTableFilterComposer,
          $$ServiceDefinitionsTableOrderingComposer,
          $$ServiceDefinitionsTableAnnotationComposer,
          $$ServiceDefinitionsTableCreateCompanionBuilder,
          $$ServiceDefinitionsTableUpdateCompanionBuilder,
          (ServiceDefinition, $$ServiceDefinitionsTableReferences),
          ServiceDefinition,
          PrefetchHooks Function({bool saleItemsRefs})
        > {
  $$ServiceDefinitionsTableTableManager(
    _$AppDatabase db,
    $ServiceDefinitionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServiceDefinitionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServiceDefinitionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServiceDefinitionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> defaultPriceCop4 = const Value.absent(),
                Value<int?> estimatedUnitCostCop4 = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServiceDefinitionsCompanion(
                id: id,
                name: name,
                defaultPriceCop4: defaultPriceCop4,
                estimatedUnitCostCop4: estimatedUnitCostCop4,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<int?> defaultPriceCop4 = const Value.absent(),
                Value<int?> estimatedUnitCostCop4 = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ServiceDefinitionsCompanion.insert(
                id: id,
                name: name,
                defaultPriceCop4: defaultPriceCop4,
                estimatedUnitCostCop4: estimatedUnitCostCop4,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ServiceDefinitionsTable, ServiceDefinition>(
                    table,
                  ),
                  $$ServiceDefinitionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({saleItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (saleItemsRefs) db.saleItems],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (saleItemsRefs)
                    await $_getPrefetchedDataByColumns<
                      ServiceDefinition,
                      $ServiceDefinitionsTable,
                      SaleItem,
                      $SaleItemsTable
                    >(
                      currentTable: table,
                      referencedTable: $$ServiceDefinitionsTableReferences
                          ._saleItemsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ServiceDefinitionsTableReferences(
                            db,
                            table,
                            p0,
                          ).saleItemsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'service_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ServiceDefinitionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServiceDefinitionsTable,
      ServiceDefinition,
      $$ServiceDefinitionsTableFilterComposer,
      $$ServiceDefinitionsTableOrderingComposer,
      $$ServiceDefinitionsTableAnnotationComposer,
      $$ServiceDefinitionsTableCreateCompanionBuilder,
      $$ServiceDefinitionsTableUpdateCompanionBuilder,
      (ServiceDefinition, $$ServiceDefinitionsTableReferences),
      ServiceDefinition,
      PrefetchHooks Function({bool saleItemsRefs})
    >;
typedef $$SalesTableCreateCompanionBuilder = SalesCompanion Function({
  required String id,
  required String operationKey,
  required String receiptNumber,
  required String saleDate,
  required String saleTimestamp,
  Value<String> status,
  required int grossTotalCop4,
  Value<int> returnedTotalCop4,
  required int netTotalCop4,
  required String paymentMethod,
  Value<int?> cashReceivedCop4,
  Value<int> changeGivenCop4,
  Value<String> closureInclusion,
  Value<String?> notes,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$SalesTableUpdateCompanionBuilder = SalesCompanion Function({
  Value<String> id,
  Value<String> operationKey,
  Value<String> receiptNumber,
  Value<String> saleDate,
  Value<String> saleTimestamp,
  Value<String> status,
  Value<int> grossTotalCop4,
  Value<int> returnedTotalCop4,
  Value<int> netTotalCop4,
  Value<String> paymentMethod,
  Value<int?> cashReceivedCop4,
  Value<int> changeGivenCop4,
  Value<String> closureInclusion,
  Value<String?> notes,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$SalesTableReferences
    extends BaseReferences<_$AppDatabase, $SalesTable, Sale> {
  $$SalesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SaleItemsTable, List<SaleItem>>
  _saleItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.saleItems,
    aliasName: 'sales__id__sale_items__sale_id',
  );

  $$SaleItemsTableProcessedTableManager get saleItemsRefs {
    final manager = $$SaleItemsTableTableManager(
      $_db,
      $_db.saleItems,
    ).filter((f) => f.saleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_saleItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$OrdersTable, List<Order>> _ordersRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.orders,
    aliasName: 'sales__id__orders__linked_sale_id',
  );

  $$OrdersTableProcessedTableManager get ordersRefs {
    final manager = $$OrdersTableTableManager(
      $_db,
      $_db.orders,
    ).filter((f) => f.linkedSaleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ordersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SalesTableFilterComposer extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableFilterComposer({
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

  ColumnFilters<String> get receiptNumber => $composableBuilder(
    column: $table.receiptNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get saleDate => $composableBuilder(
    column: $table.saleDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get saleTimestamp => $composableBuilder(
    column: $table.saleTimestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get grossTotalCop4 => $composableBuilder(
    column: $table.grossTotalCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get returnedTotalCop4 => $composableBuilder(
    column: $table.returnedTotalCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get netTotalCop4 => $composableBuilder(
    column: $table.netTotalCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cashReceivedCop4 => $composableBuilder(
    column: $table.cashReceivedCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changeGivenCop4 => $composableBuilder(
    column: $table.changeGivenCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get closureInclusion => $composableBuilder(
    column: $table.closureInclusion,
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

  Expression<bool> saleItemsRefs(
    Expression<bool> Function($$SaleItemsTableFilterComposer f) f,
  ) {
    final $$SaleItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.saleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableFilterComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> ordersRefs(
    Expression<bool> Function($$OrdersTableFilterComposer f) f,
  ) {
    final $$OrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.linkedSaleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableFilterComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SalesTableOrderingComposer
    extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableOrderingComposer({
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

  ColumnOrderings<String> get receiptNumber => $composableBuilder(
    column: $table.receiptNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get saleDate => $composableBuilder(
    column: $table.saleDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get saleTimestamp => $composableBuilder(
    column: $table.saleTimestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get grossTotalCop4 => $composableBuilder(
    column: $table.grossTotalCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get returnedTotalCop4 => $composableBuilder(
    column: $table.returnedTotalCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get netTotalCop4 => $composableBuilder(
    column: $table.netTotalCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cashReceivedCop4 => $composableBuilder(
    column: $table.cashReceivedCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changeGivenCop4 => $composableBuilder(
    column: $table.changeGivenCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get closureInclusion => $composableBuilder(
    column: $table.closureInclusion,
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
}

class $$SalesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableAnnotationComposer({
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

  GeneratedColumn<String> get receiptNumber => $composableBuilder(
    column: $table.receiptNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get saleDate =>
      $composableBuilder(column: $table.saleDate, builder: (column) => column);

  GeneratedColumn<String> get saleTimestamp => $composableBuilder(
    column: $table.saleTimestamp,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get grossTotalCop4 => $composableBuilder(
    column: $table.grossTotalCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get returnedTotalCop4 => $composableBuilder(
    column: $table.returnedTotalCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get netTotalCop4 => $composableBuilder(
    column: $table.netTotalCop4,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cashReceivedCop4 => $composableBuilder(
    column: $table.cashReceivedCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get changeGivenCop4 => $composableBuilder(
    column: $table.changeGivenCop4,
    builder: (column) => column,
  );

  GeneratedColumn<String> get closureInclusion => $composableBuilder(
    column: $table.closureInclusion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> saleItemsRefs<T extends Object>(
    Expression<T> Function($$SaleItemsTableAnnotationComposer a) f,
  ) {
    final $$SaleItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.saleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> ordersRefs<T extends Object>(
    Expression<T> Function($$OrdersTableAnnotationComposer a) f,
  ) {
    final $$OrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.linkedSaleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SalesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalesTable,
          Sale,
          $$SalesTableFilterComposer,
          $$SalesTableOrderingComposer,
          $$SalesTableAnnotationComposer,
          $$SalesTableCreateCompanionBuilder,
          $$SalesTableUpdateCompanionBuilder,
          (Sale, $$SalesTableReferences),
          Sale,
          PrefetchHooks Function({bool saleItemsRefs, bool ordersRefs})
        > {
  $$SalesTableTableManager(_$AppDatabase db, $SalesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> operationKey = const Value.absent(),
                Value<String> receiptNumber = const Value.absent(),
                Value<String> saleDate = const Value.absent(),
                Value<String> saleTimestamp = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> grossTotalCop4 = const Value.absent(),
                Value<int> returnedTotalCop4 = const Value.absent(),
                Value<int> netTotalCop4 = const Value.absent(),
                Value<String> paymentMethod = const Value.absent(),
                Value<int?> cashReceivedCop4 = const Value.absent(),
                Value<int> changeGivenCop4 = const Value.absent(),
                Value<String> closureInclusion = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SalesCompanion(
                id: id,
                operationKey: operationKey,
                receiptNumber: receiptNumber,
                saleDate: saleDate,
                saleTimestamp: saleTimestamp,
                status: status,
                grossTotalCop4: grossTotalCop4,
                returnedTotalCop4: returnedTotalCop4,
                netTotalCop4: netTotalCop4,
                paymentMethod: paymentMethod,
                cashReceivedCop4: cashReceivedCop4,
                changeGivenCop4: changeGivenCop4,
                closureInclusion: closureInclusion,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String operationKey,
                required String receiptNumber,
                required String saleDate,
                required String saleTimestamp,
                Value<String> status = const Value.absent(),
                required int grossTotalCop4,
                Value<int> returnedTotalCop4 = const Value.absent(),
                required int netTotalCop4,
                required String paymentMethod,
                Value<int?> cashReceivedCop4 = const Value.absent(),
                Value<int> changeGivenCop4 = const Value.absent(),
                Value<String> closureInclusion = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SalesCompanion.insert(
                id: id,
                operationKey: operationKey,
                receiptNumber: receiptNumber,
                saleDate: saleDate,
                saleTimestamp: saleTimestamp,
                status: status,
                grossTotalCop4: grossTotalCop4,
                returnedTotalCop4: returnedTotalCop4,
                netTotalCop4: netTotalCop4,
                paymentMethod: paymentMethod,
                cashReceivedCop4: cashReceivedCop4,
                changeGivenCop4: changeGivenCop4,
                closureInclusion: closureInclusion,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SalesTable, Sale>(table),
                  $$SalesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({saleItemsRefs = false, ordersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (saleItemsRefs) db.saleItems,
                if (ordersRefs) db.orders,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (saleItemsRefs)
                    await $_getPrefetchedDataByColumns<
                      Sale,
                      $SalesTable,
                      SaleItem,
                      $SaleItemsTable
                    >(
                      currentTable: table,
                      referencedTable: $$SalesTableReferences
                          ._saleItemsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SalesTableReferences(db, table, p0).saleItemsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'sale_id',
                      typedResults: items,
                    ),
                  if (ordersRefs)
                    await $_getPrefetchedDataByColumns<
                      Sale,
                      $SalesTable,
                      Order,
                      $OrdersTable
                    >(
                      currentTable: table,
                      referencedTable: $$SalesTableReferences._ordersRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $$SalesTableReferences(db, table, p0).ordersRefs,
                      currentColumn: 'id',
                      referencedColumn: 'linked_sale_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SalesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalesTable,
      Sale,
      $$SalesTableFilterComposer,
      $$SalesTableOrderingComposer,
      $$SalesTableAnnotationComposer,
      $$SalesTableCreateCompanionBuilder,
      $$SalesTableUpdateCompanionBuilder,
      (Sale, $$SalesTableReferences),
      Sale,
      PrefetchHooks Function({bool saleItemsRefs, bool ordersRefs})
    >;
typedef $$SaleItemsTableCreateCompanionBuilder = SaleItemsCompanion Function({
  required String id,
  required String saleId,
  required String lineType,
  Value<String?> productId,
  Value<String?> serviceId,
  required String itemNameSnapshot,
  required int quantityMilli,
  required int unitPriceCop4,
  required int lineSubtotalCop4,
  Value<int?> unitCostSnapshotCop4,
  required String costStatus,
  required String createdAt,
  Value<int> rowid,
});
typedef $$SaleItemsTableUpdateCompanionBuilder = SaleItemsCompanion Function({
  Value<String> id,
  Value<String> saleId,
  Value<String> lineType,
  Value<String?> productId,
  Value<String?> serviceId,
  Value<String> itemNameSnapshot,
  Value<int> quantityMilli,
  Value<int> unitPriceCop4,
  Value<int> lineSubtotalCop4,
  Value<int?> unitCostSnapshotCop4,
  Value<String> costStatus,
  Value<String> createdAt,
  Value<int> rowid,
});

final class $$SaleItemsTableReferences
    extends BaseReferences<_$AppDatabase, $SaleItemsTable, SaleItem> {
  $$SaleItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SalesTable _saleIdTable(_$AppDatabase db) =>
      db.sales.createAlias('sale_items__sale_id__sales__id');

  $$SalesTableProcessedTableManager get saleId {
    final $_column = $_itemColumn<String>('sale_id')!;

    final manager = $$SalesTableTableManager(
      $_db,
      $_db.sales,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_saleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('sale_items__product_id__products__id');

  $$ProductsTableProcessedTableManager? get productId {
    final $_column = $_itemColumn<String>('product_id');
    if ($_column == null) return null;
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

  static $ServiceDefinitionsTable _serviceIdTable(_$AppDatabase db) => db
      .serviceDefinitions
      .createAlias('sale_items__service_id__service_definitions__id');

  $$ServiceDefinitionsTableProcessedTableManager? get serviceId {
    final $_column = $_itemColumn<String>('service_id');
    if ($_column == null) return null;
    final manager = $$ServiceDefinitionsTableTableManager(
      $_db,
      $_db.serviceDefinitions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_serviceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SaleReturnItemsTable, List<SaleReturnItem>>
  _saleReturnItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.saleReturnItems,
    aliasName: 'sale_items__id__sale_return_items__original_sale_item_id',
  );

  $$SaleReturnItemsTableProcessedTableManager get saleReturnItemsRefs {
    final manager =
        $$SaleReturnItemsTableTableManager($_db, $_db.saleReturnItems).filter(
          (f) => f.originalSaleItemId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _saleReturnItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SaleItemsTableFilterComposer
    extends Composer<_$AppDatabase, $SaleItemsTable> {
  $$SaleItemsTableFilterComposer({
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

  ColumnFilters<String> get lineType => $composableBuilder(
    column: $table.lineType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemNameSnapshot => $composableBuilder(
    column: $table.itemNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitPriceCop4 => $composableBuilder(
    column: $table.unitPriceCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lineSubtotalCop4 => $composableBuilder(
    column: $table.lineSubtotalCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitCostSnapshotCop4 => $composableBuilder(
    column: $table.unitCostSnapshotCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get costStatus => $composableBuilder(
    column: $table.costStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SalesTableFilterComposer get saleId {
    final $$SalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableFilterComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  $$ServiceDefinitionsTableFilterComposer get serviceId {
    final $$ServiceDefinitionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceId,
      referencedTable: $db.serviceDefinitions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceDefinitionsTableFilterComposer(
            $db: $db,
            $table: $db.serviceDefinitions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> saleReturnItemsRefs(
    Expression<bool> Function($$SaleReturnItemsTableFilterComposer f) f,
  ) {
    final $$SaleReturnItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleReturnItems,
      getReferencedColumn: (t) => t.originalSaleItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleReturnItemsTableFilterComposer(
            $db: $db,
            $table: $db.saleReturnItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SaleItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $SaleItemsTable> {
  $$SaleItemsTableOrderingComposer({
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

  ColumnOrderings<String> get lineType => $composableBuilder(
    column: $table.lineType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemNameSnapshot => $composableBuilder(
    column: $table.itemNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitPriceCop4 => $composableBuilder(
    column: $table.unitPriceCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lineSubtotalCop4 => $composableBuilder(
    column: $table.lineSubtotalCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitCostSnapshotCop4 => $composableBuilder(
    column: $table.unitCostSnapshotCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get costStatus => $composableBuilder(
    column: $table.costStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SalesTableOrderingComposer get saleId {
    final $$SalesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableOrderingComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  $$ServiceDefinitionsTableOrderingComposer get serviceId {
    final $$ServiceDefinitionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceId,
      referencedTable: $db.serviceDefinitions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceDefinitionsTableOrderingComposer(
            $db: $db,
            $table: $db.serviceDefinitions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SaleItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SaleItemsTable> {
  $$SaleItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get lineType =>
      $composableBuilder(column: $table.lineType, builder: (column) => column);

  GeneratedColumn<String> get itemNameSnapshot => $composableBuilder(
    column: $table.itemNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unitPriceCop4 => $composableBuilder(
    column: $table.unitPriceCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lineSubtotalCop4 => $composableBuilder(
    column: $table.lineSubtotalCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unitCostSnapshotCop4 => $composableBuilder(
    column: $table.unitCostSnapshotCop4,
    builder: (column) => column,
  );

  GeneratedColumn<String> get costStatus => $composableBuilder(
    column: $table.costStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$SalesTableAnnotationComposer get saleId {
    final $$SalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableAnnotationComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  $$ServiceDefinitionsTableAnnotationComposer get serviceId {
    final $$ServiceDefinitionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.serviceId,
          referencedTable: $db.serviceDefinitions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ServiceDefinitionsTableAnnotationComposer(
                $db: $db,
                $table: $db.serviceDefinitions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> saleReturnItemsRefs<T extends Object>(
    Expression<T> Function($$SaleReturnItemsTableAnnotationComposer a) f,
  ) {
    final $$SaleReturnItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleReturnItems,
      getReferencedColumn: (t) => t.originalSaleItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleReturnItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.saleReturnItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SaleItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SaleItemsTable,
          SaleItem,
          $$SaleItemsTableFilterComposer,
          $$SaleItemsTableOrderingComposer,
          $$SaleItemsTableAnnotationComposer,
          $$SaleItemsTableCreateCompanionBuilder,
          $$SaleItemsTableUpdateCompanionBuilder,
          (SaleItem, $$SaleItemsTableReferences),
          SaleItem,
          PrefetchHooks Function({
            bool saleId,
            bool productId,
            bool serviceId,
            bool saleReturnItemsRefs,
          })
        > {
  $$SaleItemsTableTableManager(_$AppDatabase db, $SaleItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SaleItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SaleItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SaleItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> saleId = const Value.absent(),
                Value<String> lineType = const Value.absent(),
                Value<String?> productId = const Value.absent(),
                Value<String?> serviceId = const Value.absent(),
                Value<String> itemNameSnapshot = const Value.absent(),
                Value<int> quantityMilli = const Value.absent(),
                Value<int> unitPriceCop4 = const Value.absent(),
                Value<int> lineSubtotalCop4 = const Value.absent(),
                Value<int?> unitCostSnapshotCop4 = const Value.absent(),
                Value<String> costStatus = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SaleItemsCompanion(
                id: id,
                saleId: saleId,
                lineType: lineType,
                productId: productId,
                serviceId: serviceId,
                itemNameSnapshot: itemNameSnapshot,
                quantityMilli: quantityMilli,
                unitPriceCop4: unitPriceCop4,
                lineSubtotalCop4: lineSubtotalCop4,
                unitCostSnapshotCop4: unitCostSnapshotCop4,
                costStatus: costStatus,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String saleId,
                required String lineType,
                Value<String?> productId = const Value.absent(),
                Value<String?> serviceId = const Value.absent(),
                required String itemNameSnapshot,
                required int quantityMilli,
                required int unitPriceCop4,
                required int lineSubtotalCop4,
                Value<int?> unitCostSnapshotCop4 = const Value.absent(),
                required String costStatus,
                required String createdAt,
                Value<int> rowid = const Value.absent(),
              }) => SaleItemsCompanion.insert(
                id: id,
                saleId: saleId,
                lineType: lineType,
                productId: productId,
                serviceId: serviceId,
                itemNameSnapshot: itemNameSnapshot,
                quantityMilli: quantityMilli,
                unitPriceCop4: unitPriceCop4,
                lineSubtotalCop4: lineSubtotalCop4,
                unitCostSnapshotCop4: unitCostSnapshotCop4,
                costStatus: costStatus,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SaleItemsTable, SaleItem>(table),
                  $$SaleItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                saleId = false,
                productId = false,
                serviceId = false,
                saleReturnItemsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (saleReturnItemsRefs) db.saleReturnItems,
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
                        if (saleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.saleId,
                            referencedTable: $$SaleItemsTableReferences
                                ._saleIdTable(db),
                            referencedColumn: $$SaleItemsTableReferences
                                ._saleIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (productId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.productId,
                            referencedTable: $$SaleItemsTableReferences
                                ._productIdTable(db),
                            referencedColumn: $$SaleItemsTableReferences
                                ._productIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (serviceId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.serviceId,
                            referencedTable: $$SaleItemsTableReferences
                                ._serviceIdTable(db),
                            referencedColumn: $$SaleItemsTableReferences
                                ._serviceIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (saleReturnItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          SaleItem,
                          $SaleItemsTable,
                          SaleReturnItem,
                          $SaleReturnItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SaleItemsTableReferences
                              ._saleReturnItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SaleItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).saleReturnItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'original_sale_item_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SaleItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SaleItemsTable,
      SaleItem,
      $$SaleItemsTableFilterComposer,
      $$SaleItemsTableOrderingComposer,
      $$SaleItemsTableAnnotationComposer,
      $$SaleItemsTableCreateCompanionBuilder,
      $$SaleItemsTableUpdateCompanionBuilder,
      (SaleItem, $$SaleItemsTableReferences),
      SaleItem,
      PrefetchHooks Function({
        bool saleId,
        bool productId,
        bool serviceId,
        bool saleReturnItemsRefs,
      })
    >;
typedef $$SaleReturnsTableCreateCompanionBuilder =
    SaleReturnsCompanion Function({
      required String id,
      required String operationKey,
      required String originalSaleId,
      required String returnDate,
      required String returnType,
      required String refundMethod,
      required int refundAmountCop4,
      Value<String?> replacementSaleId,
      required String reason,
      required String createdAt,
      Value<int> rowid,
    });
typedef $$SaleReturnsTableUpdateCompanionBuilder =
    SaleReturnsCompanion Function({
      Value<String> id,
      Value<String> operationKey,
      Value<String> originalSaleId,
      Value<String> returnDate,
      Value<String> returnType,
      Value<String> refundMethod,
      Value<int> refundAmountCop4,
      Value<String?> replacementSaleId,
      Value<String> reason,
      Value<String> createdAt,
      Value<int> rowid,
    });

final class $$SaleReturnsTableReferences
    extends BaseReferences<_$AppDatabase, $SaleReturnsTable, SaleReturn> {
  $$SaleReturnsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SalesTable _originalSaleIdTable(_$AppDatabase db) =>
      db.sales.createAlias('sale_returns__original_sale_id__sales__id');

  $$SalesTableProcessedTableManager get originalSaleId {
    final $_column = $_itemColumn<String>('original_sale_id')!;

    final manager = $$SalesTableTableManager(
      $_db,
      $_db.sales,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_originalSaleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SalesTable _replacementSaleIdTable(_$AppDatabase db) =>
      db.sales.createAlias('sale_returns__replacement_sale_id__sales__id');

  $$SalesTableProcessedTableManager? get replacementSaleId {
    final $_column = $_itemColumn<String>('replacement_sale_id');
    if ($_column == null) return null;
    final manager = $$SalesTableTableManager(
      $_db,
      $_db.sales,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_replacementSaleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SaleReturnItemsTable, List<SaleReturnItem>>
  _saleReturnItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.saleReturnItems,
    aliasName: 'sale_returns__id__sale_return_items__sale_return_id',
  );

  $$SaleReturnItemsTableProcessedTableManager get saleReturnItemsRefs {
    final manager = $$SaleReturnItemsTableTableManager(
      $_db,
      $_db.saleReturnItems,
    ).filter((f) => f.saleReturnId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _saleReturnItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SaleReturnsTableFilterComposer
    extends Composer<_$AppDatabase, $SaleReturnsTable> {
  $$SaleReturnsTableFilterComposer({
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

  ColumnFilters<String> get returnDate => $composableBuilder(
    column: $table.returnDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get returnType => $composableBuilder(
    column: $table.returnType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refundMethod => $composableBuilder(
    column: $table.refundMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get refundAmountCop4 => $composableBuilder(
    column: $table.refundAmountCop4,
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

  $$SalesTableFilterComposer get originalSaleId {
    final $$SalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.originalSaleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableFilterComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalesTableFilterComposer get replacementSaleId {
    final $$SalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.replacementSaleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableFilterComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> saleReturnItemsRefs(
    Expression<bool> Function($$SaleReturnItemsTableFilterComposer f) f,
  ) {
    final $$SaleReturnItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleReturnItems,
      getReferencedColumn: (t) => t.saleReturnId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleReturnItemsTableFilterComposer(
            $db: $db,
            $table: $db.saleReturnItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SaleReturnsTableOrderingComposer
    extends Composer<_$AppDatabase, $SaleReturnsTable> {
  $$SaleReturnsTableOrderingComposer({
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

  ColumnOrderings<String> get returnDate => $composableBuilder(
    column: $table.returnDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get returnType => $composableBuilder(
    column: $table.returnType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refundMethod => $composableBuilder(
    column: $table.refundMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get refundAmountCop4 => $composableBuilder(
    column: $table.refundAmountCop4,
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

  $$SalesTableOrderingComposer get originalSaleId {
    final $$SalesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.originalSaleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableOrderingComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalesTableOrderingComposer get replacementSaleId {
    final $$SalesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.replacementSaleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableOrderingComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SaleReturnsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SaleReturnsTable> {
  $$SaleReturnsTableAnnotationComposer({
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

  GeneratedColumn<String> get returnDate => $composableBuilder(
    column: $table.returnDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get returnType => $composableBuilder(
    column: $table.returnType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get refundMethod => $composableBuilder(
    column: $table.refundMethod,
    builder: (column) => column,
  );

  GeneratedColumn<int> get refundAmountCop4 => $composableBuilder(
    column: $table.refundAmountCop4,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$SalesTableAnnotationComposer get originalSaleId {
    final $$SalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.originalSaleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableAnnotationComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalesTableAnnotationComposer get replacementSaleId {
    final $$SalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.replacementSaleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableAnnotationComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> saleReturnItemsRefs<T extends Object>(
    Expression<T> Function($$SaleReturnItemsTableAnnotationComposer a) f,
  ) {
    final $$SaleReturnItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleReturnItems,
      getReferencedColumn: (t) => t.saleReturnId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleReturnItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.saleReturnItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SaleReturnsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SaleReturnsTable,
          SaleReturn,
          $$SaleReturnsTableFilterComposer,
          $$SaleReturnsTableOrderingComposer,
          $$SaleReturnsTableAnnotationComposer,
          $$SaleReturnsTableCreateCompanionBuilder,
          $$SaleReturnsTableUpdateCompanionBuilder,
          (SaleReturn, $$SaleReturnsTableReferences),
          SaleReturn,
          PrefetchHooks Function({
            bool originalSaleId,
            bool replacementSaleId,
            bool saleReturnItemsRefs,
          })
        > {
  $$SaleReturnsTableTableManager(_$AppDatabase db, $SaleReturnsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SaleReturnsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SaleReturnsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SaleReturnsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> operationKey = const Value.absent(),
                Value<String> originalSaleId = const Value.absent(),
                Value<String> returnDate = const Value.absent(),
                Value<String> returnType = const Value.absent(),
                Value<String> refundMethod = const Value.absent(),
                Value<int> refundAmountCop4 = const Value.absent(),
                Value<String?> replacementSaleId = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SaleReturnsCompanion(
                id: id,
                operationKey: operationKey,
                originalSaleId: originalSaleId,
                returnDate: returnDate,
                returnType: returnType,
                refundMethod: refundMethod,
                refundAmountCop4: refundAmountCop4,
                replacementSaleId: replacementSaleId,
                reason: reason,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String operationKey,
                required String originalSaleId,
                required String returnDate,
                required String returnType,
                required String refundMethod,
                required int refundAmountCop4,
                Value<String?> replacementSaleId = const Value.absent(),
                required String reason,
                required String createdAt,
                Value<int> rowid = const Value.absent(),
              }) => SaleReturnsCompanion.insert(
                id: id,
                operationKey: operationKey,
                originalSaleId: originalSaleId,
                returnDate: returnDate,
                returnType: returnType,
                refundMethod: refundMethod,
                refundAmountCop4: refundAmountCop4,
                replacementSaleId: replacementSaleId,
                reason: reason,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SaleReturnsTable, SaleReturn>(table),
                  $$SaleReturnsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                originalSaleId = false,
                replacementSaleId = false,
                saleReturnItemsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (saleReturnItemsRefs) db.saleReturnItems,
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
                        if (originalSaleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.originalSaleId,
                            referencedTable: $$SaleReturnsTableReferences
                                ._originalSaleIdTable(db),
                            referencedColumn: $$SaleReturnsTableReferences
                                ._originalSaleIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (replacementSaleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.replacementSaleId,
                            referencedTable: $$SaleReturnsTableReferences
                                ._replacementSaleIdTable(db),
                            referencedColumn: $$SaleReturnsTableReferences
                                ._replacementSaleIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (saleReturnItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          SaleReturn,
                          $SaleReturnsTable,
                          SaleReturnItem,
                          $SaleReturnItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SaleReturnsTableReferences
                              ._saleReturnItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SaleReturnsTableReferences(
                                db,
                                table,
                                p0,
                              ).saleReturnItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'sale_return_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SaleReturnsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SaleReturnsTable,
      SaleReturn,
      $$SaleReturnsTableFilterComposer,
      $$SaleReturnsTableOrderingComposer,
      $$SaleReturnsTableAnnotationComposer,
      $$SaleReturnsTableCreateCompanionBuilder,
      $$SaleReturnsTableUpdateCompanionBuilder,
      (SaleReturn, $$SaleReturnsTableReferences),
      SaleReturn,
      PrefetchHooks Function({
        bool originalSaleId,
        bool replacementSaleId,
        bool saleReturnItemsRefs,
      })
    >;
typedef $$SaleReturnItemsTableCreateCompanionBuilder =
    SaleReturnItemsCompanion Function({
      required String id,
      required String saleReturnId,
      required String originalSaleItemId,
      required int quantityReturnedMilli,
      required String itemCondition,
      required int refundLineCop4,
      Value<int?> reversedUnitCostCop4,
      Value<int> rowid,
    });
typedef $$SaleReturnItemsTableUpdateCompanionBuilder =
    SaleReturnItemsCompanion Function({
      Value<String> id,
      Value<String> saleReturnId,
      Value<String> originalSaleItemId,
      Value<int> quantityReturnedMilli,
      Value<String> itemCondition,
      Value<int> refundLineCop4,
      Value<int?> reversedUnitCostCop4,
      Value<int> rowid,
    });

final class $$SaleReturnItemsTableReferences
    extends
        BaseReferences<_$AppDatabase, $SaleReturnItemsTable, SaleReturnItem> {
  $$SaleReturnItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SaleReturnsTable _saleReturnIdTable(_$AppDatabase db) => db
      .saleReturns
      .createAlias('sale_return_items__sale_return_id__sale_returns__id');

  $$SaleReturnsTableProcessedTableManager get saleReturnId {
    final $_column = $_itemColumn<String>('sale_return_id')!;

    final manager = $$SaleReturnsTableTableManager(
      $_db,
      $_db.saleReturns,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_saleReturnIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SaleItemsTable _originalSaleItemIdTable(_$AppDatabase db) => db
      .saleItems
      .createAlias('sale_return_items__original_sale_item_id__sale_items__id');

  $$SaleItemsTableProcessedTableManager get originalSaleItemId {
    final $_column = $_itemColumn<String>('original_sale_item_id')!;

    final manager = $$SaleItemsTableTableManager(
      $_db,
      $_db.saleItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_originalSaleItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SaleReturnItemsTableFilterComposer
    extends Composer<_$AppDatabase, $SaleReturnItemsTable> {
  $$SaleReturnItemsTableFilterComposer({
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

  ColumnFilters<int> get quantityReturnedMilli => $composableBuilder(
    column: $table.quantityReturnedMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemCondition => $composableBuilder(
    column: $table.itemCondition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get refundLineCop4 => $composableBuilder(
    column: $table.refundLineCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reversedUnitCostCop4 => $composableBuilder(
    column: $table.reversedUnitCostCop4,
    builder: (column) => ColumnFilters(column),
  );

  $$SaleReturnsTableFilterComposer get saleReturnId {
    final $$SaleReturnsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleReturnId,
      referencedTable: $db.saleReturns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleReturnsTableFilterComposer(
            $db: $db,
            $table: $db.saleReturns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SaleItemsTableFilterComposer get originalSaleItemId {
    final $$SaleItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.originalSaleItemId,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableFilterComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SaleReturnItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $SaleReturnItemsTable> {
  $$SaleReturnItemsTableOrderingComposer({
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

  ColumnOrderings<int> get quantityReturnedMilli => $composableBuilder(
    column: $table.quantityReturnedMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemCondition => $composableBuilder(
    column: $table.itemCondition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get refundLineCop4 => $composableBuilder(
    column: $table.refundLineCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reversedUnitCostCop4 => $composableBuilder(
    column: $table.reversedUnitCostCop4,
    builder: (column) => ColumnOrderings(column),
  );

  $$SaleReturnsTableOrderingComposer get saleReturnId {
    final $$SaleReturnsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleReturnId,
      referencedTable: $db.saleReturns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleReturnsTableOrderingComposer(
            $db: $db,
            $table: $db.saleReturns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SaleItemsTableOrderingComposer get originalSaleItemId {
    final $$SaleItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.originalSaleItemId,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableOrderingComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SaleReturnItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SaleReturnItemsTable> {
  $$SaleReturnItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get quantityReturnedMilli => $composableBuilder(
    column: $table.quantityReturnedMilli,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemCondition => $composableBuilder(
    column: $table.itemCondition,
    builder: (column) => column,
  );

  GeneratedColumn<int> get refundLineCop4 => $composableBuilder(
    column: $table.refundLineCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reversedUnitCostCop4 => $composableBuilder(
    column: $table.reversedUnitCostCop4,
    builder: (column) => column,
  );

  $$SaleReturnsTableAnnotationComposer get saleReturnId {
    final $$SaleReturnsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleReturnId,
      referencedTable: $db.saleReturns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleReturnsTableAnnotationComposer(
            $db: $db,
            $table: $db.saleReturns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SaleItemsTableAnnotationComposer get originalSaleItemId {
    final $$SaleItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.originalSaleItemId,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SaleReturnItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SaleReturnItemsTable,
          SaleReturnItem,
          $$SaleReturnItemsTableFilterComposer,
          $$SaleReturnItemsTableOrderingComposer,
          $$SaleReturnItemsTableAnnotationComposer,
          $$SaleReturnItemsTableCreateCompanionBuilder,
          $$SaleReturnItemsTableUpdateCompanionBuilder,
          (SaleReturnItem, $$SaleReturnItemsTableReferences),
          SaleReturnItem,
          PrefetchHooks Function({bool saleReturnId, bool originalSaleItemId})
        > {
  $$SaleReturnItemsTableTableManager(
    _$AppDatabase db,
    $SaleReturnItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SaleReturnItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SaleReturnItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SaleReturnItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> saleReturnId = const Value.absent(),
                Value<String> originalSaleItemId = const Value.absent(),
                Value<int> quantityReturnedMilli = const Value.absent(),
                Value<String> itemCondition = const Value.absent(),
                Value<int> refundLineCop4 = const Value.absent(),
                Value<int?> reversedUnitCostCop4 = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SaleReturnItemsCompanion(
                id: id,
                saleReturnId: saleReturnId,
                originalSaleItemId: originalSaleItemId,
                quantityReturnedMilli: quantityReturnedMilli,
                itemCondition: itemCondition,
                refundLineCop4: refundLineCop4,
                reversedUnitCostCop4: reversedUnitCostCop4,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String saleReturnId,
                required String originalSaleItemId,
                required int quantityReturnedMilli,
                required String itemCondition,
                required int refundLineCop4,
                Value<int?> reversedUnitCostCop4 = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SaleReturnItemsCompanion.insert(
                id: id,
                saleReturnId: saleReturnId,
                originalSaleItemId: originalSaleItemId,
                quantityReturnedMilli: quantityReturnedMilli,
                itemCondition: itemCondition,
                refundLineCop4: refundLineCop4,
                reversedUnitCostCop4: reversedUnitCostCop4,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SaleReturnItemsTable, SaleReturnItem>(table),
                  $$SaleReturnItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({saleReturnId = false, originalSaleItemId = false}) {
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
                        if (saleReturnId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.saleReturnId,
                            referencedTable: $$SaleReturnItemsTableReferences
                                ._saleReturnIdTable(db),
                            referencedColumn: $$SaleReturnItemsTableReferences
                                ._saleReturnIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (originalSaleItemId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.originalSaleItemId,
                            referencedTable: $$SaleReturnItemsTableReferences
                                ._originalSaleItemIdTable(db),
                            referencedColumn: $$SaleReturnItemsTableReferences
                                ._originalSaleItemIdTable(db)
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

typedef $$SaleReturnItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SaleReturnItemsTable,
      SaleReturnItem,
      $$SaleReturnItemsTableFilterComposer,
      $$SaleReturnItemsTableOrderingComposer,
      $$SaleReturnItemsTableAnnotationComposer,
      $$SaleReturnItemsTableCreateCompanionBuilder,
      $$SaleReturnItemsTableUpdateCompanionBuilder,
      (SaleReturnItem, $$SaleReturnItemsTableReferences),
      SaleReturnItem,
      PrefetchHooks Function({bool saleReturnId, bool originalSaleItemId})
    >;
typedef $$DailyClosuresTableCreateCompanionBuilder =
    DailyClosuresCompanion Function({
      required String id,
      required String businessDate,
      Value<int> versionNumber,
      Value<bool> isCurrent,
      Value<String?> previousClosureId,
      Value<String?> reopenReason,
      required String closureStatus,
      required String declarationScope,
      Value<int> declaredSalesCop4,
      Value<int> itemizedSalesCop4,
      Value<int> unitemizedSalesCop4,
      Value<int?> countedCashCop4,
      Value<int?> expectedCashCop4,
      Value<int?> cashDifferenceCop4,
      Value<int?> confirmedNequiSalesCop4,
      Value<String?> notes,
      Value<String?> closedAt,
      required String createdAt,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$DailyClosuresTableUpdateCompanionBuilder =
    DailyClosuresCompanion Function({
      Value<String> id,
      Value<String> businessDate,
      Value<int> versionNumber,
      Value<bool> isCurrent,
      Value<String?> previousClosureId,
      Value<String?> reopenReason,
      Value<String> closureStatus,
      Value<String> declarationScope,
      Value<int> declaredSalesCop4,
      Value<int> itemizedSalesCop4,
      Value<int> unitemizedSalesCop4,
      Value<int?> countedCashCop4,
      Value<int?> expectedCashCop4,
      Value<int?> cashDifferenceCop4,
      Value<int?> confirmedNequiSalesCop4,
      Value<String?> notes,
      Value<String?> closedAt,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<int> rowid,
    });

final class $$DailyClosuresTableReferences
    extends BaseReferences<_$AppDatabase, $DailyClosuresTable, DailyClosure> {
  $$DailyClosuresTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DailyClosuresTable _previousClosureIdTable(_$AppDatabase db) => db
      .dailyClosures
      .createAlias('daily_closures__previous_closure_id__daily_closures__id');

  $$DailyClosuresTableProcessedTableManager? get previousClosureId {
    final $_column = $_itemColumn<String>('previous_closure_id');
    if ($_column == null) return null;
    final manager = $$DailyClosuresTableTableManager(
      $_db,
      $_db.dailyClosures,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_previousClosureIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DailyClosuresTableFilterComposer
    extends Composer<_$AppDatabase, $DailyClosuresTable> {
  $$DailyClosuresTableFilterComposer({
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

  ColumnFilters<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get versionNumber => $composableBuilder(
    column: $table.versionNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCurrent => $composableBuilder(
    column: $table.isCurrent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reopenReason => $composableBuilder(
    column: $table.reopenReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get closureStatus => $composableBuilder(
    column: $table.closureStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get declarationScope => $composableBuilder(
    column: $table.declarationScope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get declaredSalesCop4 => $composableBuilder(
    column: $table.declaredSalesCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get itemizedSalesCop4 => $composableBuilder(
    column: $table.itemizedSalesCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitemizedSalesCop4 => $composableBuilder(
    column: $table.unitemizedSalesCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get countedCashCop4 => $composableBuilder(
    column: $table.countedCashCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expectedCashCop4 => $composableBuilder(
    column: $table.expectedCashCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cashDifferenceCop4 => $composableBuilder(
    column: $table.cashDifferenceCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get confirmedNequiSalesCop4 => $composableBuilder(
    column: $table.confirmedNequiSalesCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get closedAt => $composableBuilder(
    column: $table.closedAt,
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

  $$DailyClosuresTableFilterComposer get previousClosureId {
    final $$DailyClosuresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.previousClosureId,
      referencedTable: $db.dailyClosures,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DailyClosuresTableFilterComposer(
            $db: $db,
            $table: $db.dailyClosures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyClosuresTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyClosuresTable> {
  $$DailyClosuresTableOrderingComposer({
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

  ColumnOrderings<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get versionNumber => $composableBuilder(
    column: $table.versionNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCurrent => $composableBuilder(
    column: $table.isCurrent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reopenReason => $composableBuilder(
    column: $table.reopenReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get closureStatus => $composableBuilder(
    column: $table.closureStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get declarationScope => $composableBuilder(
    column: $table.declarationScope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get declaredSalesCop4 => $composableBuilder(
    column: $table.declaredSalesCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get itemizedSalesCop4 => $composableBuilder(
    column: $table.itemizedSalesCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitemizedSalesCop4 => $composableBuilder(
    column: $table.unitemizedSalesCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get countedCashCop4 => $composableBuilder(
    column: $table.countedCashCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expectedCashCop4 => $composableBuilder(
    column: $table.expectedCashCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cashDifferenceCop4 => $composableBuilder(
    column: $table.cashDifferenceCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get confirmedNequiSalesCop4 => $composableBuilder(
    column: $table.confirmedNequiSalesCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get closedAt => $composableBuilder(
    column: $table.closedAt,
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

  $$DailyClosuresTableOrderingComposer get previousClosureId {
    final $$DailyClosuresTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.previousClosureId,
      referencedTable: $db.dailyClosures,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DailyClosuresTableOrderingComposer(
            $db: $db,
            $table: $db.dailyClosures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyClosuresTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyClosuresTable> {
  $$DailyClosuresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get versionNumber => $composableBuilder(
    column: $table.versionNumber,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCurrent =>
      $composableBuilder(column: $table.isCurrent, builder: (column) => column);

  GeneratedColumn<String> get reopenReason => $composableBuilder(
    column: $table.reopenReason,
    builder: (column) => column,
  );

  GeneratedColumn<String> get closureStatus => $composableBuilder(
    column: $table.closureStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get declarationScope => $composableBuilder(
    column: $table.declarationScope,
    builder: (column) => column,
  );

  GeneratedColumn<int> get declaredSalesCop4 => $composableBuilder(
    column: $table.declaredSalesCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get itemizedSalesCop4 => $composableBuilder(
    column: $table.itemizedSalesCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unitemizedSalesCop4 => $composableBuilder(
    column: $table.unitemizedSalesCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get countedCashCop4 => $composableBuilder(
    column: $table.countedCashCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get expectedCashCop4 => $composableBuilder(
    column: $table.expectedCashCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cashDifferenceCop4 => $composableBuilder(
    column: $table.cashDifferenceCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get confirmedNequiSalesCop4 => $composableBuilder(
    column: $table.confirmedNequiSalesCop4,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get closedAt =>
      $composableBuilder(column: $table.closedAt, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$DailyClosuresTableAnnotationComposer get previousClosureId {
    final $$DailyClosuresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.previousClosureId,
      referencedTable: $db.dailyClosures,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DailyClosuresTableAnnotationComposer(
            $db: $db,
            $table: $db.dailyClosures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyClosuresTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyClosuresTable,
          DailyClosure,
          $$DailyClosuresTableFilterComposer,
          $$DailyClosuresTableOrderingComposer,
          $$DailyClosuresTableAnnotationComposer,
          $$DailyClosuresTableCreateCompanionBuilder,
          $$DailyClosuresTableUpdateCompanionBuilder,
          (DailyClosure, $$DailyClosuresTableReferences),
          DailyClosure,
          PrefetchHooks Function({bool previousClosureId})
        > {
  $$DailyClosuresTableTableManager(_$AppDatabase db, $DailyClosuresTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyClosuresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyClosuresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyClosuresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> businessDate = const Value.absent(),
                Value<int> versionNumber = const Value.absent(),
                Value<bool> isCurrent = const Value.absent(),
                Value<String?> previousClosureId = const Value.absent(),
                Value<String?> reopenReason = const Value.absent(),
                Value<String> closureStatus = const Value.absent(),
                Value<String> declarationScope = const Value.absent(),
                Value<int> declaredSalesCop4 = const Value.absent(),
                Value<int> itemizedSalesCop4 = const Value.absent(),
                Value<int> unitemizedSalesCop4 = const Value.absent(),
                Value<int?> countedCashCop4 = const Value.absent(),
                Value<int?> expectedCashCop4 = const Value.absent(),
                Value<int?> cashDifferenceCop4 = const Value.absent(),
                Value<int?> confirmedNequiSalesCop4 = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> closedAt = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyClosuresCompanion(
                id: id,
                businessDate: businessDate,
                versionNumber: versionNumber,
                isCurrent: isCurrent,
                previousClosureId: previousClosureId,
                reopenReason: reopenReason,
                closureStatus: closureStatus,
                declarationScope: declarationScope,
                declaredSalesCop4: declaredSalesCop4,
                itemizedSalesCop4: itemizedSalesCop4,
                unitemizedSalesCop4: unitemizedSalesCop4,
                countedCashCop4: countedCashCop4,
                expectedCashCop4: expectedCashCop4,
                cashDifferenceCop4: cashDifferenceCop4,
                confirmedNequiSalesCop4: confirmedNequiSalesCop4,
                notes: notes,
                closedAt: closedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String businessDate,
                Value<int> versionNumber = const Value.absent(),
                Value<bool> isCurrent = const Value.absent(),
                Value<String?> previousClosureId = const Value.absent(),
                Value<String?> reopenReason = const Value.absent(),
                required String closureStatus,
                required String declarationScope,
                Value<int> declaredSalesCop4 = const Value.absent(),
                Value<int> itemizedSalesCop4 = const Value.absent(),
                Value<int> unitemizedSalesCop4 = const Value.absent(),
                Value<int?> countedCashCop4 = const Value.absent(),
                Value<int?> expectedCashCop4 = const Value.absent(),
                Value<int?> cashDifferenceCop4 = const Value.absent(),
                Value<int?> confirmedNequiSalesCop4 = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> closedAt = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => DailyClosuresCompanion.insert(
                id: id,
                businessDate: businessDate,
                versionNumber: versionNumber,
                isCurrent: isCurrent,
                previousClosureId: previousClosureId,
                reopenReason: reopenReason,
                closureStatus: closureStatus,
                declarationScope: declarationScope,
                declaredSalesCop4: declaredSalesCop4,
                itemizedSalesCop4: itemizedSalesCop4,
                unitemizedSalesCop4: unitemizedSalesCop4,
                countedCashCop4: countedCashCop4,
                expectedCashCop4: expectedCashCop4,
                cashDifferenceCop4: cashDifferenceCop4,
                confirmedNequiSalesCop4: confirmedNequiSalesCop4,
                notes: notes,
                closedAt: closedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DailyClosuresTable, DailyClosure>(table),
                  $$DailyClosuresTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({previousClosureId = false}) {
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
                    if (previousClosureId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.previousClosureId,
                        referencedTable: $$DailyClosuresTableReferences
                            ._previousClosureIdTable(db),
                        referencedColumn: $$DailyClosuresTableReferences
                            ._previousClosureIdTable(db)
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

typedef $$DailyClosuresTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyClosuresTable,
      DailyClosure,
      $$DailyClosuresTableFilterComposer,
      $$DailyClosuresTableOrderingComposer,
      $$DailyClosuresTableAnnotationComposer,
      $$DailyClosuresTableCreateCompanionBuilder,
      $$DailyClosuresTableUpdateCompanionBuilder,
      (DailyClosure, $$DailyClosuresTableReferences),
      DailyClosure,
      PrefetchHooks Function({bool previousClosureId})
    >;
typedef $$ExpenseCategoriesTableCreateCompanionBuilder =
    ExpenseCategoriesCompanion Function({
      required String id,
      required String name,
      Value<bool> isSharedByDefault,
      Value<int?> defaultBusinessShareBps,
      Value<bool> isActive,
      required String createdAt,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$ExpenseCategoriesTableUpdateCompanionBuilder =
    ExpenseCategoriesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<bool> isSharedByDefault,
      Value<int?> defaultBusinessShareBps,
      Value<bool> isActive,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<int> rowid,
    });

final class $$ExpenseCategoriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ExpenseCategoriesTable,
          ExpenseCategory
        > {
  $$ExpenseCategoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ExpensesTable, List<Expense>> _expensesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.expenses,
    aliasName: 'expense_categories__id__expenses__category_id',
  );

  $$ExpensesTableProcessedTableManager get expensesRefs {
    final manager = $$ExpensesTableTableManager(
      $_db,
      $_db.expenses,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_expensesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExpenseCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $ExpenseCategoriesTable> {
  $$ExpenseCategoriesTableFilterComposer({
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

  ColumnFilters<bool> get isSharedByDefault => $composableBuilder(
    column: $table.isSharedByDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultBusinessShareBps => $composableBuilder(
    column: $table.defaultBusinessShareBps,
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

  Expression<bool> expensesRefs(
    Expression<bool> Function($$ExpensesTableFilterComposer f) f,
  ) {
    final $$ExpensesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenses,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpensesTableFilterComposer(
            $db: $db,
            $table: $db.expenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExpenseCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpenseCategoriesTable> {
  $$ExpenseCategoriesTableOrderingComposer({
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

  ColumnOrderings<bool> get isSharedByDefault => $composableBuilder(
    column: $table.isSharedByDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultBusinessShareBps => $composableBuilder(
    column: $table.defaultBusinessShareBps,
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

class $$ExpenseCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpenseCategoriesTable> {
  $$ExpenseCategoriesTableAnnotationComposer({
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

  GeneratedColumn<bool> get isSharedByDefault => $composableBuilder(
    column: $table.isSharedByDefault,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultBusinessShareBps => $composableBuilder(
    column: $table.defaultBusinessShareBps,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> expensesRefs<T extends Object>(
    Expression<T> Function($$ExpensesTableAnnotationComposer a) f,
  ) {
    final $$ExpensesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenses,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpensesTableAnnotationComposer(
            $db: $db,
            $table: $db.expenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExpenseCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExpenseCategoriesTable,
          ExpenseCategory,
          $$ExpenseCategoriesTableFilterComposer,
          $$ExpenseCategoriesTableOrderingComposer,
          $$ExpenseCategoriesTableAnnotationComposer,
          $$ExpenseCategoriesTableCreateCompanionBuilder,
          $$ExpenseCategoriesTableUpdateCompanionBuilder,
          (ExpenseCategory, $$ExpenseCategoriesTableReferences),
          ExpenseCategory,
          PrefetchHooks Function({bool expensesRefs})
        > {
  $$ExpenseCategoriesTableTableManager(
    _$AppDatabase db,
    $ExpenseCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpenseCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpenseCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpenseCategoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isSharedByDefault = const Value.absent(),
                Value<int?> defaultBusinessShareBps = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExpenseCategoriesCompanion(
                id: id,
                name: name,
                isSharedByDefault: isSharedByDefault,
                defaultBusinessShareBps: defaultBusinessShareBps,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<bool> isSharedByDefault = const Value.absent(),
                Value<int?> defaultBusinessShareBps = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ExpenseCategoriesCompanion.insert(
                id: id,
                name: name,
                isSharedByDefault: isSharedByDefault,
                defaultBusinessShareBps: defaultBusinessShareBps,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExpenseCategoriesTable, ExpenseCategory>(table),
                  $$ExpenseCategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({expensesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (expensesRefs) db.expenses],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (expensesRefs)
                    await $_getPrefetchedDataByColumns<
                      ExpenseCategory,
                      $ExpenseCategoriesTable,
                      Expense,
                      $ExpensesTable
                    >(
                      currentTable: table,
                      referencedTable: $$ExpenseCategoriesTableReferences
                          ._expensesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ExpenseCategoriesTableReferences(
                            db,
                            table,
                            p0,
                          ).expensesRefs,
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

typedef $$ExpenseCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExpenseCategoriesTable,
      ExpenseCategory,
      $$ExpenseCategoriesTableFilterComposer,
      $$ExpenseCategoriesTableOrderingComposer,
      $$ExpenseCategoriesTableAnnotationComposer,
      $$ExpenseCategoriesTableCreateCompanionBuilder,
      $$ExpenseCategoriesTableUpdateCompanionBuilder,
      (ExpenseCategory, $$ExpenseCategoriesTableReferences),
      ExpenseCategory,
      PrefetchHooks Function({bool expensesRefs})
    >;
typedef $$ExpensesTableCreateCompanionBuilder = ExpensesCompanion Function({
  required String id,
  required String operationKey,
  required String categoryId,
  required String expenseDate,
  Value<String?> periodLabel,
  required String description,
  required int totalBillCop4,
  Value<int?> businessShareBps,
  Value<int?> businessAmountCop4,
  required String allocationStatus,
  Value<String?> allocationBasis,
  required String paidFrom,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$ExpensesTableUpdateCompanionBuilder = ExpensesCompanion Function({
  Value<String> id,
  Value<String> operationKey,
  Value<String> categoryId,
  Value<String> expenseDate,
  Value<String?> periodLabel,
  Value<String> description,
  Value<int> totalBillCop4,
  Value<int?> businessShareBps,
  Value<int?> businessAmountCop4,
  Value<String> allocationStatus,
  Value<String?> allocationBasis,
  Value<String> paidFrom,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$ExpensesTableReferences
    extends BaseReferences<_$AppDatabase, $ExpensesTable, Expense> {
  $$ExpensesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ExpenseCategoriesTable _categoryIdTable(_$AppDatabase db) => db
      .expenseCategories
      .createAlias('expenses__category_id__expense_categories__id');

  $$ExpenseCategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<String>('category_id')!;

    final manager = $$ExpenseCategoriesTableTableManager(
      $_db,
      $_db.expenseCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExpensesTableFilterComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableFilterComposer({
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

  ColumnFilters<String> get expenseDate => $composableBuilder(
    column: $table.expenseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get periodLabel => $composableBuilder(
    column: $table.periodLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalBillCop4 => $composableBuilder(
    column: $table.totalBillCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get businessShareBps => $composableBuilder(
    column: $table.businessShareBps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get businessAmountCop4 => $composableBuilder(
    column: $table.businessAmountCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allocationStatus => $composableBuilder(
    column: $table.allocationStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allocationBasis => $composableBuilder(
    column: $table.allocationBasis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paidFrom => $composableBuilder(
    column: $table.paidFrom,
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

  $$ExpenseCategoriesTableFilterComposer get categoryId {
    final $$ExpenseCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.expenseCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpenseCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.expenseCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExpensesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableOrderingComposer({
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

  ColumnOrderings<String> get expenseDate => $composableBuilder(
    column: $table.expenseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get periodLabel => $composableBuilder(
    column: $table.periodLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalBillCop4 => $composableBuilder(
    column: $table.totalBillCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get businessShareBps => $composableBuilder(
    column: $table.businessShareBps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get businessAmountCop4 => $composableBuilder(
    column: $table.businessAmountCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allocationStatus => $composableBuilder(
    column: $table.allocationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allocationBasis => $composableBuilder(
    column: $table.allocationBasis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paidFrom => $composableBuilder(
    column: $table.paidFrom,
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

  $$ExpenseCategoriesTableOrderingComposer get categoryId {
    final $$ExpenseCategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.expenseCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpenseCategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.expenseCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExpensesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableAnnotationComposer({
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

  GeneratedColumn<String> get expenseDate => $composableBuilder(
    column: $table.expenseDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get periodLabel => $composableBuilder(
    column: $table.periodLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalBillCop4 => $composableBuilder(
    column: $table.totalBillCop4,
    builder: (column) => column,
  );

  GeneratedColumn<int> get businessShareBps => $composableBuilder(
    column: $table.businessShareBps,
    builder: (column) => column,
  );

  GeneratedColumn<int> get businessAmountCop4 => $composableBuilder(
    column: $table.businessAmountCop4,
    builder: (column) => column,
  );

  GeneratedColumn<String> get allocationStatus => $composableBuilder(
    column: $table.allocationStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get allocationBasis => $composableBuilder(
    column: $table.allocationBasis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paidFrom =>
      $composableBuilder(column: $table.paidFrom, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ExpenseCategoriesTableAnnotationComposer get categoryId {
    final $$ExpenseCategoriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.categoryId,
          referencedTable: $db.expenseCategories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExpenseCategoriesTableAnnotationComposer(
                $db: $db,
                $table: $db.expenseCategories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ExpensesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExpensesTable,
          Expense,
          $$ExpensesTableFilterComposer,
          $$ExpensesTableOrderingComposer,
          $$ExpensesTableAnnotationComposer,
          $$ExpensesTableCreateCompanionBuilder,
          $$ExpensesTableUpdateCompanionBuilder,
          (Expense, $$ExpensesTableReferences),
          Expense,
          PrefetchHooks Function({bool categoryId})
        > {
  $$ExpensesTableTableManager(_$AppDatabase db, $ExpensesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpensesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpensesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpensesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> operationKey = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<String> expenseDate = const Value.absent(),
                Value<String?> periodLabel = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> totalBillCop4 = const Value.absent(),
                Value<int?> businessShareBps = const Value.absent(),
                Value<int?> businessAmountCop4 = const Value.absent(),
                Value<String> allocationStatus = const Value.absent(),
                Value<String?> allocationBasis = const Value.absent(),
                Value<String> paidFrom = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExpensesCompanion(
                id: id,
                operationKey: operationKey,
                categoryId: categoryId,
                expenseDate: expenseDate,
                periodLabel: periodLabel,
                description: description,
                totalBillCop4: totalBillCop4,
                businessShareBps: businessShareBps,
                businessAmountCop4: businessAmountCop4,
                allocationStatus: allocationStatus,
                allocationBasis: allocationBasis,
                paidFrom: paidFrom,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String operationKey,
                required String categoryId,
                required String expenseDate,
                Value<String?> periodLabel = const Value.absent(),
                required String description,
                required int totalBillCop4,
                Value<int?> businessShareBps = const Value.absent(),
                Value<int?> businessAmountCop4 = const Value.absent(),
                required String allocationStatus,
                Value<String?> allocationBasis = const Value.absent(),
                required String paidFrom,
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ExpensesCompanion.insert(
                id: id,
                operationKey: operationKey,
                categoryId: categoryId,
                expenseDate: expenseDate,
                periodLabel: periodLabel,
                description: description,
                totalBillCop4: totalBillCop4,
                businessShareBps: businessShareBps,
                businessAmountCop4: businessAmountCop4,
                allocationStatus: allocationStatus,
                allocationBasis: allocationBasis,
                paidFrom: paidFrom,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExpensesTable, Expense>(table),
                  $$ExpensesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({categoryId = false}) {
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
                    if (categoryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.categoryId,
                        referencedTable: $$ExpensesTableReferences
                            ._categoryIdTable(db),
                        referencedColumn: $$ExpensesTableReferences
                            ._categoryIdTable(db)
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

typedef $$ExpensesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExpensesTable,
      Expense,
      $$ExpensesTableFilterComposer,
      $$ExpensesTableOrderingComposer,
      $$ExpensesTableAnnotationComposer,
      $$ExpensesTableCreateCompanionBuilder,
      $$ExpensesTableUpdateCompanionBuilder,
      (Expense, $$ExpensesTableReferences),
      Expense,
      PrefetchHooks Function({bool categoryId})
    >;
typedef $$OrdersTableCreateCompanionBuilder = OrdersCompanion Function({
  required String id,
  required String operationKey,
  required String orderKind,
  Value<String?> customerName,
  Value<String?> contactRef,
  required String description,
  Value<String?> dueDate,
  Value<int?> agreedPriceCop4,
  Value<String> status,
  Value<String?> linkedSaleId,
  Value<String?> notes,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$OrdersTableUpdateCompanionBuilder = OrdersCompanion Function({
  Value<String> id,
  Value<String> operationKey,
  Value<String> orderKind,
  Value<String?> customerName,
  Value<String?> contactRef,
  Value<String> description,
  Value<String?> dueDate,
  Value<int?> agreedPriceCop4,
  Value<String> status,
  Value<String?> linkedSaleId,
  Value<String?> notes,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$OrdersTableReferences
    extends BaseReferences<_$AppDatabase, $OrdersTable, Order> {
  $$OrdersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SalesTable _linkedSaleIdTable(_$AppDatabase db) =>
      db.sales.createAlias('orders__linked_sale_id__sales__id');

  $$SalesTableProcessedTableManager? get linkedSaleId {
    final $_column = $_itemColumn<String>('linked_sale_id');
    if ($_column == null) return null;
    final manager = $$SalesTableTableManager(
      $_db,
      $_db.sales,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_linkedSaleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$OrdersTableFilterComposer
    extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableFilterComposer({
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

  ColumnFilters<String> get orderKind => $composableBuilder(
    column: $table.orderKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactRef => $composableBuilder(
    column: $table.contactRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get agreedPriceCop4 => $composableBuilder(
    column: $table.agreedPriceCop4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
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

  $$SalesTableFilterComposer get linkedSaleId {
    final $$SalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedSaleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableFilterComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrdersTableOrderingComposer
    extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableOrderingComposer({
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

  ColumnOrderings<String> get orderKind => $composableBuilder(
    column: $table.orderKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactRef => $composableBuilder(
    column: $table.contactRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get agreedPriceCop4 => $composableBuilder(
    column: $table.agreedPriceCop4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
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

  $$SalesTableOrderingComposer get linkedSaleId {
    final $$SalesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedSaleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableOrderingComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableAnnotationComposer({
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

  GeneratedColumn<String> get orderKind =>
      $composableBuilder(column: $table.orderKind, builder: (column) => column);

  GeneratedColumn<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactRef => $composableBuilder(
    column: $table.contactRef,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<int> get agreedPriceCop4 => $composableBuilder(
    column: $table.agreedPriceCop4,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$SalesTableAnnotationComposer get linkedSaleId {
    final $$SalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedSaleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableAnnotationComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrdersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OrdersTable,
          Order,
          $$OrdersTableFilterComposer,
          $$OrdersTableOrderingComposer,
          $$OrdersTableAnnotationComposer,
          $$OrdersTableCreateCompanionBuilder,
          $$OrdersTableUpdateCompanionBuilder,
          (Order, $$OrdersTableReferences),
          Order,
          PrefetchHooks Function({bool linkedSaleId})
        > {
  $$OrdersTableTableManager(_$AppDatabase db, $OrdersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> operationKey = const Value.absent(),
                Value<String> orderKind = const Value.absent(),
                Value<String?> customerName = const Value.absent(),
                Value<String?> contactRef = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> dueDate = const Value.absent(),
                Value<int?> agreedPriceCop4 = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> linkedSaleId = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrdersCompanion(
                id: id,
                operationKey: operationKey,
                orderKind: orderKind,
                customerName: customerName,
                contactRef: contactRef,
                description: description,
                dueDate: dueDate,
                agreedPriceCop4: agreedPriceCop4,
                status: status,
                linkedSaleId: linkedSaleId,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String operationKey,
                required String orderKind,
                Value<String?> customerName = const Value.absent(),
                Value<String?> contactRef = const Value.absent(),
                required String description,
                Value<String?> dueDate = const Value.absent(),
                Value<int?> agreedPriceCop4 = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> linkedSaleId = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => OrdersCompanion.insert(
                id: id,
                operationKey: operationKey,
                orderKind: orderKind,
                customerName: customerName,
                contactRef: contactRef,
                description: description,
                dueDate: dueDate,
                agreedPriceCop4: agreedPriceCop4,
                status: status,
                linkedSaleId: linkedSaleId,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OrdersTable, Order>(table),
                  $$OrdersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({linkedSaleId = false}) {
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
                    if (linkedSaleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.linkedSaleId,
                        referencedTable: $$OrdersTableReferences
                            ._linkedSaleIdTable(db),
                        referencedColumn: $$OrdersTableReferences
                            ._linkedSaleIdTable(db)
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

typedef $$OrdersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OrdersTable,
      Order,
      $$OrdersTableFilterComposer,
      $$OrdersTableOrderingComposer,
      $$OrdersTableAnnotationComposer,
      $$OrdersTableCreateCompanionBuilder,
      $$OrdersTableUpdateCompanionBuilder,
      (Order, $$OrdersTableReferences),
      Order,
      PrefetchHooks Function({bool linkedSaleId})
    >;
typedef $$BackupRecordsTableCreateCompanionBuilder =
    BackupRecordsCompanion Function({
      required String id,
      required String environment,
      required String filePath,
      Value<String?> secondaryFilePath,
      required int fileSizeBytes,
      required String sha256Checksum,
      required int schemaVersionAtBackup,
      required String backupKind,
      Value<String?> notes,
      required String createdAt,
      Value<int> rowid,
    });
typedef $$BackupRecordsTableUpdateCompanionBuilder =
    BackupRecordsCompanion Function({
      Value<String> id,
      Value<String> environment,
      Value<String> filePath,
      Value<String?> secondaryFilePath,
      Value<int> fileSizeBytes,
      Value<String> sha256Checksum,
      Value<int> schemaVersionAtBackup,
      Value<String> backupKind,
      Value<String?> notes,
      Value<String> createdAt,
      Value<int> rowid,
    });

class $$BackupRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $BackupRecordsTable> {
  $$BackupRecordsTableFilterComposer({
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

  ColumnFilters<String> get environment => $composableBuilder(
    column: $table.environment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get secondaryFilePath => $composableBuilder(
    column: $table.secondaryFilePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sha256Checksum => $composableBuilder(
    column: $table.sha256Checksum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersionAtBackup => $composableBuilder(
    column: $table.schemaVersionAtBackup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backupKind => $composableBuilder(
    column: $table.backupKind,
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
}

class $$BackupRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $BackupRecordsTable> {
  $$BackupRecordsTableOrderingComposer({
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

  ColumnOrderings<String> get environment => $composableBuilder(
    column: $table.environment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get secondaryFilePath => $composableBuilder(
    column: $table.secondaryFilePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sha256Checksum => $composableBuilder(
    column: $table.sha256Checksum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersionAtBackup => $composableBuilder(
    column: $table.schemaVersionAtBackup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backupKind => $composableBuilder(
    column: $table.backupKind,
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
}

class $$BackupRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BackupRecordsTable> {
  $$BackupRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get environment => $composableBuilder(
    column: $table.environment,
    builder: (column) => column,
  );

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<String> get secondaryFilePath => $composableBuilder(
    column: $table.secondaryFilePath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sha256Checksum => $composableBuilder(
    column: $table.sha256Checksum,
    builder: (column) => column,
  );

  GeneratedColumn<int> get schemaVersionAtBackup => $composableBuilder(
    column: $table.schemaVersionAtBackup,
    builder: (column) => column,
  );

  GeneratedColumn<String> get backupKind => $composableBuilder(
    column: $table.backupKind,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BackupRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BackupRecordsTable,
          BackupRecord,
          $$BackupRecordsTableFilterComposer,
          $$BackupRecordsTableOrderingComposer,
          $$BackupRecordsTableAnnotationComposer,
          $$BackupRecordsTableCreateCompanionBuilder,
          $$BackupRecordsTableUpdateCompanionBuilder,
          (
            BackupRecord,
            BaseReferences<_$AppDatabase, $BackupRecordsTable, BackupRecord>,
          ),
          BackupRecord,
          PrefetchHooks Function()
        > {
  $$BackupRecordsTableTableManager(_$AppDatabase db, $BackupRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BackupRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BackupRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BackupRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> environment = const Value.absent(),
                Value<String> filePath = const Value.absent(),
                Value<String?> secondaryFilePath = const Value.absent(),
                Value<int> fileSizeBytes = const Value.absent(),
                Value<String> sha256Checksum = const Value.absent(),
                Value<int> schemaVersionAtBackup = const Value.absent(),
                Value<String> backupKind = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BackupRecordsCompanion(
                id: id,
                environment: environment,
                filePath: filePath,
                secondaryFilePath: secondaryFilePath,
                fileSizeBytes: fileSizeBytes,
                sha256Checksum: sha256Checksum,
                schemaVersionAtBackup: schemaVersionAtBackup,
                backupKind: backupKind,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String environment,
                required String filePath,
                Value<String?> secondaryFilePath = const Value.absent(),
                required int fileSizeBytes,
                required String sha256Checksum,
                required int schemaVersionAtBackup,
                required String backupKind,
                Value<String?> notes = const Value.absent(),
                required String createdAt,
                Value<int> rowid = const Value.absent(),
              }) => BackupRecordsCompanion.insert(
                id: id,
                environment: environment,
                filePath: filePath,
                secondaryFilePath: secondaryFilePath,
                fileSizeBytes: fileSizeBytes,
                sha256Checksum: sha256Checksum,
                schemaVersionAtBackup: schemaVersionAtBackup,
                backupKind: backupKind,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BackupRecordsTable, BackupRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $BackupRecordsTable,
                    BackupRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BackupRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BackupRecordsTable,
      BackupRecord,
      $$BackupRecordsTableFilterComposer,
      $$BackupRecordsTableOrderingComposer,
      $$BackupRecordsTableAnnotationComposer,
      $$BackupRecordsTableCreateCompanionBuilder,
      $$BackupRecordsTableUpdateCompanionBuilder,
      (
        BackupRecord,
        BaseReferences<_$AppDatabase, $BackupRecordsTable, BackupRecord>,
      ),
      BackupRecord,
      PrefetchHooks Function()
    >;
typedef $$AppSecurityConfigsTableCreateCompanionBuilder =
    AppSecurityConfigsCompanion Function({
      required String id,
      Value<bool> pinEnabled,
      Value<String?> pinSalt,
      Value<String?> pinHash,
      Value<String> activeRole,
      Value<bool> sellerCanViewCosts,
      Value<bool> sellerCanViewReports,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$AppSecurityConfigsTableUpdateCompanionBuilder =
    AppSecurityConfigsCompanion Function({
      Value<String> id,
      Value<bool> pinEnabled,
      Value<String?> pinSalt,
      Value<String?> pinHash,
      Value<String> activeRole,
      Value<bool> sellerCanViewCosts,
      Value<bool> sellerCanViewReports,
      Value<String> updatedAt,
      Value<int> rowid,
    });

class $$AppSecurityConfigsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSecurityConfigsTable> {
  $$AppSecurityConfigsTableFilterComposer({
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

  ColumnFilters<bool> get pinEnabled => $composableBuilder(
    column: $table.pinEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinSalt => $composableBuilder(
    column: $table.pinSalt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activeRole => $composableBuilder(
    column: $table.activeRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sellerCanViewCosts => $composableBuilder(
    column: $table.sellerCanViewCosts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sellerCanViewReports => $composableBuilder(
    column: $table.sellerCanViewReports,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSecurityConfigsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSecurityConfigsTable> {
  $$AppSecurityConfigsTableOrderingComposer({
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

  ColumnOrderings<bool> get pinEnabled => $composableBuilder(
    column: $table.pinEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinSalt => $composableBuilder(
    column: $table.pinSalt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activeRole => $composableBuilder(
    column: $table.activeRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sellerCanViewCosts => $composableBuilder(
    column: $table.sellerCanViewCosts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sellerCanViewReports => $composableBuilder(
    column: $table.sellerCanViewReports,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSecurityConfigsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSecurityConfigsTable> {
  $$AppSecurityConfigsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get pinEnabled => $composableBuilder(
    column: $table.pinEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pinSalt =>
      $composableBuilder(column: $table.pinSalt, builder: (column) => column);

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);

  GeneratedColumn<String> get activeRole => $composableBuilder(
    column: $table.activeRole,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get sellerCanViewCosts => $composableBuilder(
    column: $table.sellerCanViewCosts,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get sellerCanViewReports => $composableBuilder(
    column: $table.sellerCanViewReports,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppSecurityConfigsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSecurityConfigsTable,
          AppSecurityConfig,
          $$AppSecurityConfigsTableFilterComposer,
          $$AppSecurityConfigsTableOrderingComposer,
          $$AppSecurityConfigsTableAnnotationComposer,
          $$AppSecurityConfigsTableCreateCompanionBuilder,
          $$AppSecurityConfigsTableUpdateCompanionBuilder,
          (
            AppSecurityConfig,
            BaseReferences<
              _$AppDatabase,
              $AppSecurityConfigsTable,
              AppSecurityConfig
            >,
          ),
          AppSecurityConfig,
          PrefetchHooks Function()
        > {
  $$AppSecurityConfigsTableTableManager(
    _$AppDatabase db,
    $AppSecurityConfigsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSecurityConfigsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSecurityConfigsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSecurityConfigsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<bool> pinEnabled = const Value.absent(),
                Value<String?> pinSalt = const Value.absent(),
                Value<String?> pinHash = const Value.absent(),
                Value<String> activeRole = const Value.absent(),
                Value<bool> sellerCanViewCosts = const Value.absent(),
                Value<bool> sellerCanViewReports = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSecurityConfigsCompanion(
                id: id,
                pinEnabled: pinEnabled,
                pinSalt: pinSalt,
                pinHash: pinHash,
                activeRole: activeRole,
                sellerCanViewCosts: sellerCanViewCosts,
                sellerCanViewReports: sellerCanViewReports,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<bool> pinEnabled = const Value.absent(),
                Value<String?> pinSalt = const Value.absent(),
                Value<String?> pinHash = const Value.absent(),
                Value<String> activeRole = const Value.absent(),
                Value<bool> sellerCanViewCosts = const Value.absent(),
                Value<bool> sellerCanViewReports = const Value.absent(),
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AppSecurityConfigsCompanion.insert(
                id: id,
                pinEnabled: pinEnabled,
                pinSalt: pinSalt,
                pinHash: pinHash,
                activeRole: activeRole,
                sellerCanViewCosts: sellerCanViewCosts,
                sellerCanViewReports: sellerCanViewReports,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSecurityConfigsTable, AppSecurityConfig>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $AppSecurityConfigsTable,
                    AppSecurityConfig
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSecurityConfigsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSecurityConfigsTable,
      AppSecurityConfig,
      $$AppSecurityConfigsTableFilterComposer,
      $$AppSecurityConfigsTableOrderingComposer,
      $$AppSecurityConfigsTableAnnotationComposer,
      $$AppSecurityConfigsTableCreateCompanionBuilder,
      $$AppSecurityConfigsTableUpdateCompanionBuilder,
      (
        AppSecurityConfig,
        BaseReferences<
          _$AppDatabase,
          $AppSecurityConfigsTable,
          AppSecurityConfig
        >,
      ),
      AppSecurityConfig,
      PrefetchHooks Function()
    >;
typedef $$AuditLogsTableCreateCompanionBuilder = AuditLogsCompanion Function({
  required String id,
  required String eventType,
  required String actorRole,
  required String summary,
  required String createdAt,
  Value<int> rowid,
});
typedef $$AuditLogsTableUpdateCompanionBuilder = AuditLogsCompanion Function({
  Value<String> id,
  Value<String> eventType,
  Value<String> actorRole,
  Value<String> summary,
  Value<String> createdAt,
  Value<int> rowid,
});

class $$AuditLogsTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableFilterComposer({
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

  ColumnFilters<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorRole => $composableBuilder(
    column: $table.actorRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AuditLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableOrderingComposer({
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

  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorRole => $composableBuilder(
    column: $table.actorRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AuditLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<String> get actorRole =>
      $composableBuilder(column: $table.actorRole, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AuditLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditLogsTable,
          AuditLog,
          $$AuditLogsTableFilterComposer,
          $$AuditLogsTableOrderingComposer,
          $$AuditLogsTableAnnotationComposer,
          $$AuditLogsTableCreateCompanionBuilder,
          $$AuditLogsTableUpdateCompanionBuilder,
          (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
          AuditLog,
          PrefetchHooks Function()
        > {
  $$AuditLogsTableTableManager(_$AppDatabase db, $AuditLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> eventType = const Value.absent(),
                Value<String> actorRole = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsCompanion(
                id: id,
                eventType: eventType,
                actorRole: actorRole,
                summary: summary,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String eventType,
                required String actorRole,
                required String summary,
                required String createdAt,
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsCompanion.insert(
                id: id,
                eventType: eventType,
                actorRole: actorRole,
                summary: summary,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AuditLogsTable, AuditLog>(table),
                  BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AuditLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditLogsTable,
      AuditLog,
      $$AuditLogsTableFilterComposer,
      $$AuditLogsTableOrderingComposer,
      $$AuditLogsTableAnnotationComposer,
      $$AuditLogsTableCreateCompanionBuilder,
      $$AuditLogsTableUpdateCompanionBuilder,
      (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
      AuditLog,
      PrefetchHooks Function()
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
  $$SuppliersTableTableManager get suppliers =>
      $$SuppliersTableTableManager(_db, _db.suppliers);
  $$PurchasesTableTableManager get purchases =>
      $$PurchasesTableTableManager(_db, _db.purchases);
  $$PurchaseItemsTableTableManager get purchaseItems =>
      $$PurchaseItemsTableTableManager(_db, _db.purchaseItems);
  $$ShoppingListItemsTableTableManager get shoppingListItems =>
      $$ShoppingListItemsTableTableManager(_db, _db.shoppingListItems);
  $$MoneyMovementsTableTableManager get moneyMovements =>
      $$MoneyMovementsTableTableManager(_db, _db.moneyMovements);
  $$ServiceDefinitionsTableTableManager get serviceDefinitions =>
      $$ServiceDefinitionsTableTableManager(_db, _db.serviceDefinitions);
  $$SalesTableTableManager get sales =>
      $$SalesTableTableManager(_db, _db.sales);
  $$SaleItemsTableTableManager get saleItems =>
      $$SaleItemsTableTableManager(_db, _db.saleItems);
  $$SaleReturnsTableTableManager get saleReturns =>
      $$SaleReturnsTableTableManager(_db, _db.saleReturns);
  $$SaleReturnItemsTableTableManager get saleReturnItems =>
      $$SaleReturnItemsTableTableManager(_db, _db.saleReturnItems);
  $$DailyClosuresTableTableManager get dailyClosures =>
      $$DailyClosuresTableTableManager(_db, _db.dailyClosures);
  $$ExpenseCategoriesTableTableManager get expenseCategories =>
      $$ExpenseCategoriesTableTableManager(_db, _db.expenseCategories);
  $$ExpensesTableTableManager get expenses =>
      $$ExpensesTableTableManager(_db, _db.expenses);
  $$OrdersTableTableManager get orders =>
      $$OrdersTableTableManager(_db, _db.orders);
  $$BackupRecordsTableTableManager get backupRecords =>
      $$BackupRecordsTableTableManager(_db, _db.backupRecords);
  $$AppSecurityConfigsTableTableManager get appSecurityConfigs =>
      $$AppSecurityConfigsTableTableManager(_db, _db.appSecurityConfigs);
  $$AuditLogsTableTableManager get auditLogs =>
      $$AuditLogsTableTableManager(_db, _db.auditLogs);
}
