import 'package:aniverse/features/discover/data/anime_repository.dart';
import 'package:aniverse/features/discover/domain/anime.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final trendingProvider = FutureProvider<List<Anime>>((ref){
  return ref.watch(animeRepositoryProvider).getTrending();
});