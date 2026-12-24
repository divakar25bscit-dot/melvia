import '../models/instrument.dart';

class SearchService {
  const SearchService();

  List<Instrument> filter({
    required List<Instrument> instruments,
    String query = '',
    String category = 'All',
    String country = 'All',
    String region = 'All',
    String sortBy = 'Name (A-Z)',
  }) {
    final q = query.trim().toLowerCase();
    final results = instruments.where((i) {
      final haystack = [
        i.name,
        i.description,
        i.country,
        i.region,
        i.category,
        i.classification,
        ...i.tags,
      ].join(' ').toLowerCase();
      final matchesQuery = q.isEmpty || haystack.contains(q);
      final matchesCategory = _matchesCategory(i, category);
      final matchesCountry = country == 'All' || i.country == country;
      final matchesRegion = region == 'All' || i.region == region;
      return matchesQuery && matchesCategory && matchesCountry && matchesRegion;
    }).toList();

    results.sort((a, b) {
      switch (sortBy) {
        case 'Name (Z-A)':
          return b.name.compareTo(a.name);
        case 'Country':
          final c = a.country.compareTo(b.country);
          return c != 0 ? c : a.name.compareTo(b.name);
        case 'Region':
          final r = a.region.compareTo(b.region);
          return r != 0 ? r : a.name.compareTo(b.name);
        case 'Name (A-Z)':
        default:
          return a.name.compareTo(b.name);
      }
    });

    return results;
  }

  bool _matchesCategory(Instrument i, String category) {
    if (category == 'All') return true;
    if (category == 'Folk Instruments') return i.tags.contains('Folk');
    if (category == 'Classical Instruments') return i.tags.contains('Classical');
    return i.category == category;
  }
}
