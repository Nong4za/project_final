import 'package:flutter/foundation.dart';
import '../helpers/database_helper.dart';
import '../models/tale.dart';

class TaleProvider extends ChangeNotifier {
  final _db = DatabaseHelper.instance;
  List<Tale> _tales = [];

  List<Tale> get tales => _tales;

  Future<void> loadTales() async {
    _tales = await _db.getAllTales();
    notifyListeners();
  }

  Future<void> addTale(String title, String story, String aut, String mainch, String genre) async {
    final newTale = Tale(title: title, story: story, aut: aut, mainch: mainch, genre: genre);
    final id = await _db.insertTale(newTale);
    _tales.insert(0, newTale.copyWith(id: id));
    notifyListeners();
  }

  Future<void> deleteTale(int id) async {
    await _db.deleteTale(id);
    _tales.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  Future<void> updateTale(Tale tale) async {
  await _db.updateTale(tale);
  final index = _tales.indexWhere((t) => t.id == tale.id);
  if (index != -1) {
    _tales[index] = tale;
    notifyListeners();
  }
}

}
