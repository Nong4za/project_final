class Tale {
  final int? id;
  final String title;
  final String story;
  final String aut;
  final String mainch;
  final String genre;

  Tale({
    this.id,
    required this.title,
    required this.story,
    required this.aut,
    required this.mainch,
    required this.genre,
  });

  Tale copyWith({int? id, String? title, String? story, String? aut, String? mainch, String? genre}) {
    return Tale(
      id: id ?? this.id,
      title: title ?? this.title,
      story: story ?? this.story,
      aut: aut ?? this.aut,
      mainch: mainch ?? this.mainch,
      genre: genre ?? this.genre,
    );
  }

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'title': title,
        'story': story,
        'aut': aut,
        'mainch': mainch,
        'genre': genre,
      };

  factory Tale.fromMap(Map<String, dynamic> map) => Tale(
        id: map['id'] as int?,
        title: map['title'] as String,
        story: map['story'] as String,
        aut: map['aut'] as String,
        mainch: map['mainch'] as String,
        genre: map['genre'] as String,
      );
}
