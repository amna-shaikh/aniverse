import 'package:aniverse/core/network/graph_ql_client.dart';
import 'package:aniverse/features/discover/data/discover_queries.dart';
import 'package:aniverse/features/discover/domain/anime.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';


class AnimeRepository {
  final GraphQLClient _client ;
  AnimeRepository(this._client);

Future<List<Anime>> getTrending({int page = 1 , int perpage = 20}) async{
final result = await _client.query(QueryOptions
(document: gql(trendingQuery),
variables: {'page': page , 'perPage' : perpage},
fetchPolicy: FetchPolicy.cacheFirst
));

if(result.hasException) throw result.exception!;
final list = result.data!['page']['media'] as List;
return list.map((e) => Anime.fromJson(e as Map<String, dynamic>)).toList();

  
}
}

final animeRepositoryProvider = Provider<AnimeRepository>((ref){
  return AnimeRepository(ref.watch((graphQLClientProvider)));
});