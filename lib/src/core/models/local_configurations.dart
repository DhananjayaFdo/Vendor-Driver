class LocalConfiguration {
  final String baseUrl;

  LocalConfiguration({
    required this.baseUrl,
  });

  factory LocalConfiguration.fromJson(Map<String, dynamic> json) => LocalConfiguration(
    baseUrl: json["base_url"],
  );
}
