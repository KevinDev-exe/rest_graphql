import 'package:graphql_flutter/graphql_flutter.dart';
import '../config/graphql_config.dart';
import '../models/anime_model.dart';

class GqlService {
  final GraphQLClient _client = GraphQLConfig.client();

  Future<List<Anime>> getAnimes() async {
    const String query = r'''
      query {
        Page(page: 1, perPage: 10) {
          media(type: ANIME, sort: POPULARITY_DESC) {
            id
            title { english romaji }
            coverImage { large }
            description
          }
        }
      }
    ''';

    final QueryOptions options = QueryOptions(document: gql(query));
    final QueryResult result = await _client.query(options);

    if (result.hasException) {
      throw Exception(result.exception.toString());
    }

    List data = result.data?['Page']['media'];
    return data.map((json) => Anime.fromGraphQl(json)).toList();
  }
}