class Anime {
  final int id;
  final String title;
  final String coverImage;
  final String description;

  Anime({
    required this.id,
    required this.title,
    required this.coverImage,
    required this.description,
  });

  factory Anime.fromGraphQl(Map<String, dynamic> json) {
    return Anime(
      id: json['id'],
      title: json['title']['english'] ?? json['title']['romaji'] ?? 'No Title',
      coverImage: json['coverImage']['large'] ?? 'https://via.placeholder.com/150',
      description: json['description'] ?? 'No description.',
    );
  }
}