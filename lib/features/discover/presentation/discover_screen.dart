import 'package:aniverse/features/discover/presentation/component/anime_card.dart';
import 'package:aniverse/features/discover/presentation/discover_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DiscoverScreen extends ConsumerWidget{
  const DiscoverScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trending = ref.watch(trendingProvider);
    return Scaffold(
        body: CustomScrollView(
slivers: [
  SliverAppBar.large(pinned: true , title: Text("Trending"),),
  trending.when
  (
    loading: () => SliverFillRemaining(
    child: const CircularProgressIndicator(),
  ),

   error : (e, _) => SliverFillRemaining(
    child : Center(
      child : Column(
         mainAxisSize: MainAxisSize.min,
        children : [
           Text('Something went wrong\n$e', textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () => ref.invalidate(trendingProvider),
                      child: const Text('Retry'),
                    )
        ]
      )
    )
   ),
 data : (animes) => SliverPadding(padding: EdgeInsets.all(10),
 sliver: SliverGrid.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.65,),
   itemCount: animes.length,
   
   itemBuilder: (_,i) => AnimeCard(anime : animes[i])
   ),
 
 )

  )
],
        ),
    );
   
  }
}