class RadioModel {
  final String name;
  final String country;
  final String genre;
  final String url;
  final String favicon;

  RadioModel({
    required this.name,
    required this.country,
    required this.genre,
    required this.url,
    required this.favicon,
  });

  factory RadioModel.fromJson(Map<String, dynamic> json) {
    return RadioModel(
      name: json['name'] ?? '',
      country: json['country'] ?? '',
      genre: json['tags'] ?? '',
      url: json['url_resolved'] ?? '',
      favicon: json['favicon'] ?? '',
    );
  }
}
