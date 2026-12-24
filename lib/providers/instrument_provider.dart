import 'package:flutter/foundation.dart';
import '../data/instrument_data.dart';
import '../models/instrument.dart';
import '../services/search_service.dart';

class InstrumentProvider extends ChangeNotifier {
  InstrumentProvider({SearchService? searchService})
      : _searchService = searchService ?? const SearchService();

  final SearchService _searchService;

  String _query = '';
  String _category = 'All';
  String _country = 'All';
  String _region = 'All';
  String _sortBy = 'Name (A-Z)';

  String get query => _query;
  String get category => _category;
  String get country => _country;
  String get region => _region;
  String get sortBy => _sortBy;

  List<Instrument> get all => InstrumentData.instruments;
  List<Instrument> get featured => InstrumentData.featured;
  List<Instrument> get popular => InstrumentData.popular;

  List<String> get countries => ['All', ...InstrumentData.countries];
  List<String> get regions => ['All', ...InstrumentData.regions];

  List<String> get categories => const [
        'All',
        'String Instruments',
        'Wind Instruments',
        'Percussion Instruments',
        'Folk Instruments',
        'Classical Instruments',
      ];

  List<String> get sortOptions => const [
        'Name (A-Z)',
        'Name (Z-A)',
        'Country',
        'Region',
      ];

  List<Instrument> get filtered => _searchService.filter(
        instruments: all,
        query: _query,
        category: _category,
        country: _country,
        region: _region,
        sortBy: _sortBy,
      );

  bool get hasActiveFilters =>
      _query.trim().isNotEmpty ||
      _category != 'All' ||
      _country != 'All' ||
      _region != 'All';

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void setCategory(String value) {
    _category = value;
    notifyListeners();
  }

  void setCountry(String value) {
    _country = value;
    notifyListeners();
  }

  void setRegion(String value) {
    _region = value;
    notifyListeners();
  }

  void setSortBy(String value) {
    _sortBy = value;
    notifyListeners();
  }

  void applyFilters({
    String? query,
    String? category,
    String? country,
    String? region,
  }) {
    if (query != null) _query = query;
    if (category != null) _category = category;
    if (country != null) _country = country;
    if (region != null) _region = region;
    notifyListeners();
  }

  void clearFilters() {
    _query = '';
    _category = 'All';
    _country = 'All';
    _region = 'All';
    _sortBy = 'Name (A-Z)';
    notifyListeners();
  }

  Instrument? byId(String id) => InstrumentData.getById(id);

  List<Instrument> relatedTo(Instrument instrument) =>
      InstrumentData.relatedTo(instrument);
}
