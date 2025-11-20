import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naseem/main/main_Layout/cubit/main_states.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class MainCubit extends Cubit<MainStates> {
  MainCubit() : super(InitState());

  static MainCubit get(context) => BlocProvider.of(context);

  var addTextControler = TextEditingController();

  initSql() async {
    var databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'naseem.db');

    Database database = await openDatabase(path, version: 1,
        onCreate: (Database db, int version) async {
      await db.execute('''CREATE TABLE Goals 
      (id INTEGER PRIMARY KEY,
      name TEXT)''');
    });
  }

  List<Map> list = [];
  getData() async {
    var databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'naseem.db');

    Database database = await openDatabase(path);

    await database.rawQuery('SELECT * FROM Goals').then((onValue) {
      list = onValue;
      emit(GetDataSuccessState());
    }).catchError((onError) {
      print(onError.toString());
    });
    database.close();
  }

  isertData(String name) async {
    var databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'naseem.db');

    Database database = await openDatabase(path);

    await database.rawInsert(
        'INSERT INTO Goals(name) VALUES(?)', ['$name']).then((onValue) {
      emit(InsertDataSuccessState());
    }).catchError((onError) {
      emit(InsertDataErrorState());
      print(onError.toString());
    });
    database.close();
  }

  removeData(id) async {
    var databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'naseem.db');

    Database database = await openDatabase(path);

    await database
        .rawDelete('DELETE FROM Goals WHERE id = ?', ['$id']).then((onValue) {
      emit(RemoveDataSuccessState());
    }).catchError((onError) {
      emit(RemoveDataErrorState());
      print(onError.toString());
    });
  }

  updateData(id, String name) async {
    var databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'naseem.db');

    Database database = await openDatabase(path);

    await database.rawUpdate('UPDATE Goals SET name = ? WHERE id = ?',
        ['$name', '$id']).then((onValue) {
      emit(UpdateDataSuccessState());
    }).catchError((onError) {
      emit(UpdateDataErrorState());
      print(onError.toString());
    });
  }
}
