import 'package:app_graphql/config/graphql_config.dart';
import 'package:app_graphql/models/launch.dart';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class LaunchService {
  static final ValueNotifier<GraphQLClient> _client =
      GraphQLConfig.clientToQuery();

  // Query para obtener lanzamientos pasados
  static String launchesQuery = r'''
    query GetLaunches($limit: Int!) {
      launchesPast(limit: $limit) {
        mission_name
        launch_date_local
        rocket {
          rocket_name
        }
      }
    }
  ''';

  Future<List<Launch>> getLaunches({int limit = 5}) async {
    int maxRetries = 3;
    int retryCount = 0;
    
    while (retryCount < maxRetries) {
      try {
        final QueryOptions options = QueryOptions(
          document: gql(launchesQuery),
          variables: {'limit': limit},
          fetchPolicy: FetchPolicy.networkOnly,
          errorPolicy: ErrorPolicy.all,
        );

        final QueryResult result = await _client.value.query(options);

        if (result.hasException) {
          print('GraphQL Exception (intent ${retryCount + 1}): ${result.exception}');
          
          if (result.exception!.linkException != null) {
            // Error de red - intentar con el siguiente endpoint
            if (retryCount < maxRetries - 1) {
              GraphQLConfig.switchToNextEndpoint();
              _client.value = GraphQLConfig.clientToQuery().value;
              retryCount++;
              continue;
            }
            throw Exception('Network error: Could not connect to any SpaceX API endpoint. Please check your internet connection.');
          }
          
          if (result.exception!.graphqlErrors.isNotEmpty) {
            throw Exception('GraphQL error: ${result.exception!.graphqlErrors.first.message}');
          }
          throw Exception('Unknown GraphQL error occurred');
        }

        final List<dynamic> launchesData = result.data?['launchesPast'] ?? [];
        print('Successfully fetched ${launchesData.length} launches from ${GraphQLConfig.getCurrentEndpoint()}');
        return launchesData.map((l) => Launch.fromJson(l as Map<String, dynamic>)).toList();
        
      } catch (e) {
        print('Launch Service Error (intent ${retryCount + 1}): $e');
        if (e.toString().contains('Network error')) {
          rethrow;
        }
        if (retryCount < maxRetries - 1) {
          retryCount++;
          continue;
        }
        throw Exception('Error fetching launches after $maxRetries attempts: $e');
      }
    }
    
    throw Exception('Failed to fetch launches after $maxRetries attempts');
  }

  Future<Launch?> getRandomLaunch() async {
    final launches = await getLaunches(limit: 10);
    if (launches.isEmpty) return null;
    launches.shuffle();
    return launches.first;
  }
}
