
class Anime {
  final int id;
  final String title;
  final String coverUrl;
  final String? colorHex; // dynamic theming 
  final int? score;

  const Anime({
    required this.id,
    required this.title,
    required this.coverUrl,
    this.colorHex,
    this.score,
  });
    factory Anime.fromJson(Map<String, dynamic> json){
     
      final title = json['title'] as Map<String, dynamic>;
      final cover = json['cover'] as Map<String, dynamic>;
      return Anime( 
        id : json['id'] as int,
        title : title['english'] as String,
        coverUrl : json['extraLarge'] as String,
        colorHex : json['color'] as String,
        score : json['averageScore'] as int,

      );
 

 } 
}
