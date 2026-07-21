class CountryModel {
  final String? flageUrlPng;
  final String? commonName;
  final int? population;
  final double? kilometer;
  final String? official;

  CountryModel({
    required this.flageUrlPng,
    required this.commonName,
    required this.population,
    required this.kilometer,
    required this.official,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) => CountryModel(
    flageUrlPng: json["flag"]?["url_png"],
    commonName: json["names"]?["common"],
    population: json["population"],
    kilometer: (json["area"]?["kilometers"] as num?)?.toDouble(),
    official: json["names"]?["official"],
  );
}
