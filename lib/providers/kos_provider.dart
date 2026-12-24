import 'package:flutter/foundation.dart';
import '../models/kos.dart';
import '../repositories/kos_repository.dart';

class KosProvider extends ChangeNotifier {
  final KosRepository _repository;

  KosProvider(this._repository);

  List<Kos> _kosList = [];
  List<Kos> _myKosList = [];
  Kos? _selectedKos;
  bool _isLoading = false;
  bool _isDetailLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  int? _maxPrice;

  List<Kos> get kosList {
    Iterable<Kos> result = _kosList;
    if (_searchQuery.trim().isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      result = result.where(
        (k) =>
            k.area.toLowerCase().contains(query) ||
            k.name.toLowerCase().contains(query),
      );
    }
    if (_maxPrice != null) {
      result = result.where((k) => k.price <= _maxPrice!);
    }
    return result.toList();
  }

  List<Kos> get myKosList => _myKosList;
  Kos? get selectedKos => _selectedKos;
  bool get isLoading => _isLoading;
  bool get isDetailLoading => _isDetailLoading;
  String? get errorMessage => _errorMessage;
  int? get maxPrice => _maxPrice;
  bool get isEmpty => !_isLoading && _errorMessage == null && kosList.isEmpty;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setMaxPrice(int? maxPrice) {
    _maxPrice = maxPrice;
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

  Future<void> fetchMyKos(String ownerId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _myKosList = await _repository.getMyKos(ownerId);
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> createKos(Map<String, dynamic> data, String ownerId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _repository.createKos({...data, 'owner_id': ownerId});
      await fetchMyKos(ownerId);
      await fetchKosList();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateKos(
    String id,
    Map<String, dynamic> data,
    String ownerId,
  ) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _repository.updateKos(id, data);
      await fetchMyKos(ownerId);
      await fetchKosList();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> deleteKos(String id, String ownerId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _repository.deleteKos(id);
      await fetchMyKos(ownerId);
      await fetchKosList();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
