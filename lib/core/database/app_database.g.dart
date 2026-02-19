// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LaptopsTable extends Laptops with TableInfo<$LaptopsTable, Laptop> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LaptopsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _merkMeta = const VerificationMeta('merk');
  @override
  late final GeneratedColumn<String> merk = GeneratedColumn<String>(
    'merk',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _spesifikasiMeta = const VerificationMeta(
    'spesifikasi',
  );
  @override
  late final GeneratedColumn<String> spesifikasi = GeneratedColumn<String>(
    'spesifikasi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kondisiMeta = const VerificationMeta(
    'kondisi',
  );
  @override
  late final GeneratedColumn<String> kondisi = GeneratedColumn<String>(
    'kondisi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Baik'),
  );
  static const VerificationMeta _lokasiMeta = const VerificationMeta('lokasi');
  @override
  late final GeneratedColumn<String> lokasi = GeneratedColumn<String>(
    'lokasi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tanggalBeliMeta = const VerificationMeta(
    'tanggalBeli',
  );
  @override
  late final GeneratedColumn<DateTime> tanggalBeli = GeneratedColumn<DateTime>(
    'tanggal_beli',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nama,
    merk,
    spesifikasi,
    kondisi,
    lokasi,
    tanggalBeli,
    catatan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'laptops';
  @override
  VerificationContext validateIntegrity(
    Insertable<Laptop> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('merk')) {
      context.handle(
        _merkMeta,
        merk.isAcceptableOrUnknown(data['merk']!, _merkMeta),
      );
    } else if (isInserting) {
      context.missing(_merkMeta);
    }
    if (data.containsKey('spesifikasi')) {
      context.handle(
        _spesifikasiMeta,
        spesifikasi.isAcceptableOrUnknown(
          data['spesifikasi']!,
          _spesifikasiMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_spesifikasiMeta);
    }
    if (data.containsKey('kondisi')) {
      context.handle(
        _kondisiMeta,
        kondisi.isAcceptableOrUnknown(data['kondisi']!, _kondisiMeta),
      );
    }
    if (data.containsKey('lokasi')) {
      context.handle(
        _lokasiMeta,
        lokasi.isAcceptableOrUnknown(data['lokasi']!, _lokasiMeta),
      );
    } else if (isInserting) {
      context.missing(_lokasiMeta);
    }
    if (data.containsKey('tanggal_beli')) {
      context.handle(
        _tanggalBeliMeta,
        tanggalBeli.isAcceptableOrUnknown(
          data['tanggal_beli']!,
          _tanggalBeliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tanggalBeliMeta);
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Laptop map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Laptop(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      nama:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}nama'],
          )!,
      merk:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}merk'],
          )!,
      spesifikasi:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}spesifikasi'],
          )!,
      kondisi:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}kondisi'],
          )!,
      lokasi:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}lokasi'],
          )!,
      tanggalBeli:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}tanggal_beli'],
          )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
    );
  }

  @override
  $LaptopsTable createAlias(String alias) {
    return $LaptopsTable(attachedDatabase, alias);
  }
}

class Laptop extends DataClass implements Insertable<Laptop> {
  final int id;
  final String nama;
  final String merk;
  final String spesifikasi;
  final String kondisi;
  final String lokasi;
  final DateTime tanggalBeli;
  final String? catatan;
  const Laptop({
    required this.id,
    required this.nama,
    required this.merk,
    required this.spesifikasi,
    required this.kondisi,
    required this.lokasi,
    required this.tanggalBeli,
    this.catatan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nama'] = Variable<String>(nama);
    map['merk'] = Variable<String>(merk);
    map['spesifikasi'] = Variable<String>(spesifikasi);
    map['kondisi'] = Variable<String>(kondisi);
    map['lokasi'] = Variable<String>(lokasi);
    map['tanggal_beli'] = Variable<DateTime>(tanggalBeli);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    return map;
  }

  LaptopsCompanion toCompanion(bool nullToAbsent) {
    return LaptopsCompanion(
      id: Value(id),
      nama: Value(nama),
      merk: Value(merk),
      spesifikasi: Value(spesifikasi),
      kondisi: Value(kondisi),
      lokasi: Value(lokasi),
      tanggalBeli: Value(tanggalBeli),
      catatan:
          catatan == null && nullToAbsent
              ? const Value.absent()
              : Value(catatan),
    );
  }

  factory Laptop.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Laptop(
      id: serializer.fromJson<int>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      merk: serializer.fromJson<String>(json['merk']),
      spesifikasi: serializer.fromJson<String>(json['spesifikasi']),
      kondisi: serializer.fromJson<String>(json['kondisi']),
      lokasi: serializer.fromJson<String>(json['lokasi']),
      tanggalBeli: serializer.fromJson<DateTime>(json['tanggalBeli']),
      catatan: serializer.fromJson<String?>(json['catatan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nama': serializer.toJson<String>(nama),
      'merk': serializer.toJson<String>(merk),
      'spesifikasi': serializer.toJson<String>(spesifikasi),
      'kondisi': serializer.toJson<String>(kondisi),
      'lokasi': serializer.toJson<String>(lokasi),
      'tanggalBeli': serializer.toJson<DateTime>(tanggalBeli),
      'catatan': serializer.toJson<String?>(catatan),
    };
  }

  Laptop copyWith({
    int? id,
    String? nama,
    String? merk,
    String? spesifikasi,
    String? kondisi,
    String? lokasi,
    DateTime? tanggalBeli,
    Value<String?> catatan = const Value.absent(),
  }) => Laptop(
    id: id ?? this.id,
    nama: nama ?? this.nama,
    merk: merk ?? this.merk,
    spesifikasi: spesifikasi ?? this.spesifikasi,
    kondisi: kondisi ?? this.kondisi,
    lokasi: lokasi ?? this.lokasi,
    tanggalBeli: tanggalBeli ?? this.tanggalBeli,
    catatan: catatan.present ? catatan.value : this.catatan,
  );
  Laptop copyWithCompanion(LaptopsCompanion data) {
    return Laptop(
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      merk: data.merk.present ? data.merk.value : this.merk,
      spesifikasi:
          data.spesifikasi.present ? data.spesifikasi.value : this.spesifikasi,
      kondisi: data.kondisi.present ? data.kondisi.value : this.kondisi,
      lokasi: data.lokasi.present ? data.lokasi.value : this.lokasi,
      tanggalBeli:
          data.tanggalBeli.present ? data.tanggalBeli.value : this.tanggalBeli,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Laptop(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('merk: $merk, ')
          ..write('spesifikasi: $spesifikasi, ')
          ..write('kondisi: $kondisi, ')
          ..write('lokasi: $lokasi, ')
          ..write('tanggalBeli: $tanggalBeli, ')
          ..write('catatan: $catatan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nama,
    merk,
    spesifikasi,
    kondisi,
    lokasi,
    tanggalBeli,
    catatan,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Laptop &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.merk == this.merk &&
          other.spesifikasi == this.spesifikasi &&
          other.kondisi == this.kondisi &&
          other.lokasi == this.lokasi &&
          other.tanggalBeli == this.tanggalBeli &&
          other.catatan == this.catatan);
}

class LaptopsCompanion extends UpdateCompanion<Laptop> {
  final Value<int> id;
  final Value<String> nama;
  final Value<String> merk;
  final Value<String> spesifikasi;
  final Value<String> kondisi;
  final Value<String> lokasi;
  final Value<DateTime> tanggalBeli;
  final Value<String?> catatan;
  const LaptopsCompanion({
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.merk = const Value.absent(),
    this.spesifikasi = const Value.absent(),
    this.kondisi = const Value.absent(),
    this.lokasi = const Value.absent(),
    this.tanggalBeli = const Value.absent(),
    this.catatan = const Value.absent(),
  });
  LaptopsCompanion.insert({
    this.id = const Value.absent(),
    required String nama,
    required String merk,
    required String spesifikasi,
    this.kondisi = const Value.absent(),
    required String lokasi,
    required DateTime tanggalBeli,
    this.catatan = const Value.absent(),
  }) : nama = Value(nama),
       merk = Value(merk),
       spesifikasi = Value(spesifikasi),
       lokasi = Value(lokasi),
       tanggalBeli = Value(tanggalBeli);
  static Insertable<Laptop> custom({
    Expression<int>? id,
    Expression<String>? nama,
    Expression<String>? merk,
    Expression<String>? spesifikasi,
    Expression<String>? kondisi,
    Expression<String>? lokasi,
    Expression<DateTime>? tanggalBeli,
    Expression<String>? catatan,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (merk != null) 'merk': merk,
      if (spesifikasi != null) 'spesifikasi': spesifikasi,
      if (kondisi != null) 'kondisi': kondisi,
      if (lokasi != null) 'lokasi': lokasi,
      if (tanggalBeli != null) 'tanggal_beli': tanggalBeli,
      if (catatan != null) 'catatan': catatan,
    });
  }

  LaptopsCompanion copyWith({
    Value<int>? id,
    Value<String>? nama,
    Value<String>? merk,
    Value<String>? spesifikasi,
    Value<String>? kondisi,
    Value<String>? lokasi,
    Value<DateTime>? tanggalBeli,
    Value<String?>? catatan,
  }) {
    return LaptopsCompanion(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      merk: merk ?? this.merk,
      spesifikasi: spesifikasi ?? this.spesifikasi,
      kondisi: kondisi ?? this.kondisi,
      lokasi: lokasi ?? this.lokasi,
      tanggalBeli: tanggalBeli ?? this.tanggalBeli,
      catatan: catatan ?? this.catatan,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (merk.present) {
      map['merk'] = Variable<String>(merk.value);
    }
    if (spesifikasi.present) {
      map['spesifikasi'] = Variable<String>(spesifikasi.value);
    }
    if (kondisi.present) {
      map['kondisi'] = Variable<String>(kondisi.value);
    }
    if (lokasi.present) {
      map['lokasi'] = Variable<String>(lokasi.value);
    }
    if (tanggalBeli.present) {
      map['tanggal_beli'] = Variable<DateTime>(tanggalBeli.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LaptopsCompanion(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('merk: $merk, ')
          ..write('spesifikasi: $spesifikasi, ')
          ..write('kondisi: $kondisi, ')
          ..write('lokasi: $lokasi, ')
          ..write('tanggalBeli: $tanggalBeli, ')
          ..write('catatan: $catatan')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LaptopsTable laptops = $LaptopsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [laptops];
}

typedef $$LaptopsTableCreateCompanionBuilder =
    LaptopsCompanion Function({
      Value<int> id,
      required String nama,
      required String merk,
      required String spesifikasi,
      Value<String> kondisi,
      required String lokasi,
      required DateTime tanggalBeli,
      Value<String?> catatan,
    });
typedef $$LaptopsTableUpdateCompanionBuilder =
    LaptopsCompanion Function({
      Value<int> id,
      Value<String> nama,
      Value<String> merk,
      Value<String> spesifikasi,
      Value<String> kondisi,
      Value<String> lokasi,
      Value<DateTime> tanggalBeli,
      Value<String?> catatan,
    });

class $$LaptopsTableFilterComposer
    extends Composer<_$AppDatabase, $LaptopsTable> {
  $$LaptopsTableFilterComposer({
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

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get merk => $composableBuilder(
    column: $table.merk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get spesifikasi => $composableBuilder(
    column: $table.spesifikasi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kondisi => $composableBuilder(
    column: $table.kondisi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lokasi => $composableBuilder(
    column: $table.lokasi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tanggalBeli => $composableBuilder(
    column: $table.tanggalBeli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LaptopsTableOrderingComposer
    extends Composer<_$AppDatabase, $LaptopsTable> {
  $$LaptopsTableOrderingComposer({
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

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get merk => $composableBuilder(
    column: $table.merk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get spesifikasi => $composableBuilder(
    column: $table.spesifikasi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kondisi => $composableBuilder(
    column: $table.kondisi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lokasi => $composableBuilder(
    column: $table.lokasi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tanggalBeli => $composableBuilder(
    column: $table.tanggalBeli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LaptopsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LaptopsTable> {
  $$LaptopsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get merk =>
      $composableBuilder(column: $table.merk, builder: (column) => column);

  GeneratedColumn<String> get spesifikasi => $composableBuilder(
    column: $table.spesifikasi,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kondisi =>
      $composableBuilder(column: $table.kondisi, builder: (column) => column);

  GeneratedColumn<String> get lokasi =>
      $composableBuilder(column: $table.lokasi, builder: (column) => column);

  GeneratedColumn<DateTime> get tanggalBeli => $composableBuilder(
    column: $table.tanggalBeli,
    builder: (column) => column,
  );

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);
}

class $$LaptopsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LaptopsTable,
          Laptop,
          $$LaptopsTableFilterComposer,
          $$LaptopsTableOrderingComposer,
          $$LaptopsTableAnnotationComposer,
          $$LaptopsTableCreateCompanionBuilder,
          $$LaptopsTableUpdateCompanionBuilder,
          (Laptop, BaseReferences<_$AppDatabase, $LaptopsTable, Laptop>),
          Laptop,
          PrefetchHooks Function()
        > {
  $$LaptopsTableTableManager(_$AppDatabase db, $LaptopsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$LaptopsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$LaptopsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$LaptopsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String> merk = const Value.absent(),
                Value<String> spesifikasi = const Value.absent(),
                Value<String> kondisi = const Value.absent(),
                Value<String> lokasi = const Value.absent(),
                Value<DateTime> tanggalBeli = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
              }) => LaptopsCompanion(
                id: id,
                nama: nama,
                merk: merk,
                spesifikasi: spesifikasi,
                kondisi: kondisi,
                lokasi: lokasi,
                tanggalBeli: tanggalBeli,
                catatan: catatan,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nama,
                required String merk,
                required String spesifikasi,
                Value<String> kondisi = const Value.absent(),
                required String lokasi,
                required DateTime tanggalBeli,
                Value<String?> catatan = const Value.absent(),
              }) => LaptopsCompanion.insert(
                id: id,
                nama: nama,
                merk: merk,
                spesifikasi: spesifikasi,
                kondisi: kondisi,
                lokasi: lokasi,
                tanggalBeli: tanggalBeli,
                catatan: catatan,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LaptopsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LaptopsTable,
      Laptop,
      $$LaptopsTableFilterComposer,
      $$LaptopsTableOrderingComposer,
      $$LaptopsTableAnnotationComposer,
      $$LaptopsTableCreateCompanionBuilder,
      $$LaptopsTableUpdateCompanionBuilder,
      (Laptop, BaseReferences<_$AppDatabase, $LaptopsTable, Laptop>),
      Laptop,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LaptopsTableTableManager get laptops =>
      $$LaptopsTableTableManager(_db, _db.laptops);
}
