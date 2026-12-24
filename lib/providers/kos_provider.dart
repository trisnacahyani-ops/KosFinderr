import 'package:flutter/foundation.dart';
import '../models/kos.dart';
import '../repositories/kos_repository.dart';

class KosProvider extends ChangeNotifier {
  final KosRepository _repository;

  KosProvider(this._repository);

  List<Kos> _kosList = [];
  Kos? _selectedKos;
  bool _isLoading = false;
  bool _isDetailLoading = false;
  String? _errorMessage;
  String _searchQuery = '';

  List<Kos> get kosList {
    if (_searchQuery.trim().isEmpty) return _kosList;
    final query = _searchQuery.toLowerCase();
    return _kosList
        .where(
          (k) =>
              k.area.toLowerCase().contains(query) ||
              k.name.toLowerCase().contains(query),
        )
        .toList();
  }

  Kos? get selectedKos => _selectedKos;
  bool get isLoading => _isLoading;
  bool get isDetailLoading => _isDetailLoading;
  String? get errorMessage => _errorMessage;
  bool get isEmpty => !_isLoading && _errorMessage == null && kosList.isEmpty;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> fetchKosList() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _kosList = await _repository.getKosList();
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchKosById(String id) async {
    _isDetailLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _selectedKos = await _repository.getKosById(id);
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isDetailLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() => fetchKosList();
}
