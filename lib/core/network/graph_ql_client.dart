import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

final graphQLClientProvider = Provider<GraphQLClient>((ref){
  final link = HttpLink('');
  return GraphQLClient(
    link: link,
     cache: GraphQLCache(store: InMemoryStore())
     );
});