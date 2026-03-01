// lib/services/database_service.dart
import 'dart:io';
import 'dart:convert';
import 'package:hpe/models/report_model.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart'; // [New] 데스크톱 DB 경로용
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('hpe_reports.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    // [New Modified] 데스크톱과 모바일의 DB 경로 분기
    String dbPath;
    if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
      // 데스크톱: 앱 문서 폴더에 DB 저장 (sqflite_common_ffi 호환)
      final appDocDir = await getApplicationDocumentsDirectory();
      dbPath = join(appDocDir.path, 'hpe');
      await Directory(dbPath).create(recursive: true);
    } else {
      // 모바일: 기존 getDatabasesPath() 사용
      dbPath = await getDatabasesPath();
    }
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 3, onCreate: _createDB, onUpgrade: _onUpgrade);
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';

    // V2/V3 스키마 (pdfPath 없음)
    await db.execute('''
    CREATE TABLE reports ( 
      id $idType, 
      title $textType,
      date $textType,
      analysisType $textType,
      analysisData $textType
    )
    ''');
  }

  // ▼▼▼ [수정] _onUpgrade 함수 전체를 교체합니다. ▼▼▼
  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // [수정] oldVersion < 3으로 변경하여 v1, v2 모두 대상
    if (oldVersion < 3) {
      try {
        // 1. 새 스키마로 임시 테이블 생성
        await db.execute('''
        CREATE TABLE reports_new ( 
          id INTEGER PRIMARY KEY AUTOINCREMENT, 
          title TEXT NOT NULL,
          date TEXT NOT NULL,
          analysisType TEXT NOT NULL,
          analysisData TEXT NOT NULL
        )
        ''');

        // 2. 기존 데이터 조회를 시도 (V1 또는 깨진 V2)
        final List<Map<String, dynamic>> oldData = await db.query('reports');
        final batch = db.batch();

        for (final row in oldData) {
          // V1 스키마(pdfPath)에서 마이그레이션 시도
          if (row.containsKey('pdfPath')) {
            final String legacyPdfPath = row['pdfPath'] as String? ?? '';
            final String analysisData = jsonEncode({'pdfPath': legacyPdfPath});

            batch.insert('reports_new', {
              'id': row['id'],
              'title': row['title'],
              'date': row['date'],
              'analysisType': '_pdf_legacy', // V1 데이터는 레거시로 표시
              'analysisData': analysisData,
            });
          }
          // V2 스키마(analysisData)가 이미 있는 경우 (정상 V2 -> V3)
          else if (row.containsKey('analysisData')) {
            batch.insert('reports_new', {
              'id': row['id'],
              'title': row['title'],
              'date': row['date'],
              'analysisType': row['analysisType'],
              'analysisData': row['analysisData'],
            });
          }
        }
        await batch.commit(noResult: true);

        // 3. 기존 테이블 삭제
        await db.execute("DROP TABLE reports");

        // 4. 새 테이블의 이름을 'reports'로 변경
        await db.execute("ALTER TABLE reports_new RENAME TO reports");

        print("DB 업그레이드 (v$oldVersion->v$newVersion) 성공: 테이블 재구성 완료");

      } catch (e) {
        print("DB 업그레이드 실패 (v$oldVersion->v$newVersion): $e. 테이블을 드랍하고 새로 생성합니다.");
        // 마이그레이션 실패 시(깨진 스키마 등) 테이블을 드랍하고 새로 생성 (기존 데이터 유실)
        await db.execute("DROP TABLE IF EXISTS reports");
        await db.execute("DROP TABLE IF EXISTS reports_new"); // 임시 테이블도 삭제
        await _createDB(db, newVersion); // V3 스키마 생성
      }
    }
  }
  // ▲▲▲ [수정] _onUpgrade 함수 전체를 교체합니다. ▲▲▲

  Future<Report> create(Report report) async {
    final db = await instance.database;
    final id = await db.insert('reports', report.toMap());
    return report.copyWith(id: id);
  }

  Future<List<Report>> getAllReports() async {
    final db = await instance.database;
    final result = await db.query('reports', orderBy: 'id DESC');
    return result.map((json) => Report.fromMap(json)).toList();
  }

  Future<void> deleteReports(List<int> ids) async {
    final db = await instance.database;
    await db.transaction((txn) async {
      for (final id in ids) {
        // TODO: 네이티브 리포트(JSON)와 연결된 이미지 파일 삭제 로직 추가 필요
        await txn.delete('reports', where: 'id = ?', whereArgs: [id]);
      }
    });
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}