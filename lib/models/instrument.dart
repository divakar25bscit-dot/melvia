class Instrument {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String country;
  final String region;
  final String category; // String Instruments, Wind Instruments, Percussion Instruments
  final List<String> tags; // e.g. ["Folk", "Classical"]
  final String history;
  final String culturalSignificance;
  final String materials;
  final String playingMethod;
  final String traditionalUses;
  final String classification;
  final String audioVideoUrl; // optional, may be empty
  final bool isFeatured;
  final bool isPopular;

  const Instrument({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.country,
    required this.region,
    required this.category,
    this.tags = const [],
    required this.history,
    required this.culturalSignificance,
    required this.materials,
    required this.playingMethod,
    required this.traditionalUses,
    required this.classification,
    this.audioVideoUrl = '',
    this.isFeatured = false,
    this.isPopular = false,
  });

  String get originLabel => '$country, $region';
}
