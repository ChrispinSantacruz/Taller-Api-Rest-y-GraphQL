import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQLConfig {
  // Lista de endpoints de fallback para SpaceX API
  static final List<String> _spacexEndpoints = [
    'https://spacex-production.up.railway.app/',
    'https://api.spacex.land/graphql/',
    'https://spacexdata.herokuapp.com/graphql',
  ];
  
  static int _currentEndpointIndex = 0;
  
  static HttpLink get httpLink => HttpLink(
    _spacexEndpoints[_currentEndpointIndex],
  );

  static ValueNotifier<GraphQLClient> clientToQuery() {
    return ValueNotifier(
      GraphQLClient(
        link: httpLink, 
        cache: GraphQLCache(store: HiveStore()),
      ),
    );
  }
  
  // Método para cambiar al siguiente endpoint en caso de error
  static void switchToNextEndpoint() {
    _currentEndpointIndex = (_currentEndpointIndex + 1) % _spacexEndpoints.length;
    print('Cambiando a endpoint: ${_spacexEndpoints[_currentEndpointIndex]}');
  }
  
  // Método para obtener el endpoint actual
  static String getCurrentEndpoint() {
    return _spacexEndpoints[_currentEndpointIndex];
  }
}
