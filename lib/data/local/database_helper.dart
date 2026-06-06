import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/products_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('products.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE downloaded_products (
        id INTEGER PRIMARY KEY,
        title TEXT,
        description TEXT,
        price REAL,
        image TEXT
      )
    ''');
  }

  Future<int> insertProduct(Product product) async {
    final db = await instance.database;
    // conflictAlgorithm prevents errors if you download the same item twice
    return await db.insert(
      'downloaded_products',
      product.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Product>> fetchDownloadedProducts() async {
    final db = await instance.database;
    final result = await db.query('downloaded_products');

    return result.map((json) => Product.fromMap(json)).toList();
  }
}