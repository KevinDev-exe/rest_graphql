class Movie {
  final int id;
  final String name;
  final String url;
  final String image;
  final String summary;

  Movie({
    required this.id,
    required this.name,
    required this.url,
    required this.image,
    required this.summary,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    final show = json['show'];
    return Movie(
      id: show['id'],
      name: show['name'] ?? 'No Name',
      url: show['url'] ?? '',
      image: show['image']?['medium'] ?? 'https://via.placeholder.com/150',
      summary: show['summary'] ?? 'No description available.',
    );
  }
}