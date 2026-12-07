import 'package:aniverse/features/discover/domain/anime.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class AnimeCard extends StatelessWidget{
  final  Anime anime;
  const AnimeCard({super.key, required this.anime});

  @override
  build(BuildContext context){
   return Column(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      Expanded(child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: CachedNetworkImage(imageUrl: anime.coverUrl,
        fit: BoxFit.fill,
        width: double.infinity,
        placeholder: (context, url) {
         return Container(color: Colors.black,
          );
        },
        ),

      )),
      const SizedBox(height: 10,),
      Text(anime.title)
      
    ],
   );
  }
}


