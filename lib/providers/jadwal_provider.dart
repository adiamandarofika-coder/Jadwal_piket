import 'package:flutter/foundation.dart';
import '../database/database_helper.dart';
import '../models/jadwal_model.dart';

class JadwalProvider with ChangeNotifier {
  List<Jadwal> _jadwalList = [];
  final DatabaseHelper _dbHelper = DatabaseHelper();

  List<Jadwal> get jadwalList => _jadwalList;

  Future<void> loadJadwal() async {
    _jadwalList = await _dbHelper.getJadwalList();
    notifyListeners();
  }

  Future<void> addJadwal(Jadwal jadwal) async {
    await _dbHelper.insertJadwal(jadwal);
    await loadJadwal();
  }

  Future<void> updateJadwal(Jadwal jadwal) async {
    await _dbHelper.updateJadwal(jadwal);
    await loadJadwal();
  }

  Future<void> deleteJadwal(int id) async {
    await _dbHelper.deleteJadwal(id);
    await loadJadwal();
  }
}
