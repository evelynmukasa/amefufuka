
class Song {
  final int id;
  final String title;
  final String? lyrics;
  final int number;
  final String? category;
  final String? audioPath;
  final String? txtPath;
  final String? reference;
  final DateTime? createdAt;
  
  Song({
    required this.id,
    required this.title,
    this.lyrics,
    required this.number,
    this.category,
    this.audioPath,
    this.txtPath,
    this.reference,
    this.createdAt,
  });

  factory Song.fromJson(Map<String, dynamic> json, String? idOverride) {
    return Song(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      lyrics: json['lyrics'],
      number: json['number'] ?? 0,
      category: json['category'],
      audioPath: json['audioPath'],
      txtPath: json['txtPath'],
      reference: json['reference'],
      createdAt: json['createdAt']?.toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'lyrics': lyrics,
      'number': number,
      'category': category,
      'audioPath': audioPath,
      'txtPath': txtPath,
      'reference': reference,
      'createdAt': createdAt,
    };
  }
}