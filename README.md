# Taller API REST y GraphQL

**Estudiante:** Christian Santacruz  
**Proyecto:** Flutter App con GraphQL y REST API

## Descripción

Esta aplicación Flutter demuestra la implementación y comparación entre dos enfoques de consumo de APIs:
- **GraphQL**: Para consultar lanzamientos de SpaceX
- **REST API**: Para consultar datos de Pokémon

## Características Principales

### 🚀 Pantalla de Selección
- Interfaz inicial que permite elegir entre GraphQL o REST
- Navegación implementada con GetX

### 📡 Implementación GraphQL
- **Endpoint Principal**: `https://api.spacex.land/graphql/`
- **Endpoints de Respaldo**: 
  - `https://api.spacex.land/graphql/`
  - `https://spacex-production.up.railway.app/`
- **Funcionalidades**:
  - Lista de lanzamientos de SpaceX
  - Detalles de cada lanzamiento
  - Manejo robusto de errores con reintentos automáticos
  - Caché local con Hive

### 🎮 Implementación REST API
- **Endpoint**: PokeAPI (`https://pokeapi.co/api/v2/`)
- **Funcionalidades**:
  - Lista de Pokémon con imágenes
  - Detalles de cada Pokémon
  - Manejo de errores y estados de carga
  - Botón de recarga

## Estructura del Proyecto

```
lib/
├── main.dart                 # Punto de entrada y rutas
├── config/
│   └── graphql_config.dart  # Configuración de GraphQL
├── controllers/
│   ├── launch_controller.dart
│   └── pokemon_controller.dart
├── models/
│   ├── launch.dart
│   └── pokemon.dart
├── screens/
│   ├── home_screen.dart     # GraphQL - SpaceX Launches
│   ├── pokemon_detail_screen.dart
│   └── pokemon_list_screen.dart
├── rest/
│   ├── models/
│   ├── screens/
│   ├── services/
│   └── widgets/
└── services/
    ├── launch_service.dart
    └── pokemon_service.dart
```

## Dependencias Principales

- `flutter`: Framework principal
- `graphql_flutter`: Cliente GraphQL
- `get`: Gestión de estado y navegación
- `http`: Cliente HTTP para REST
- `hive_flutter`: Base de datos local

## GraphQL - Ejemplo de Query

```graphql
query LaunchesQuery($limit: Int!) {
  launches(limit: $limit) {
    id
    mission_name
    launch_date_local
    launch_success
    rocket {
      rocket_name
    }
    links {
      mission_patch_small
    }
  }
}
```

## REST API - Ejemplo de Respuesta

```json
{
  "count": 1302,
  "results": [
    {
      "name": "bulbasaur",
      "url": "https://pokeapi.co/api/v2/pokemon/1/"
    }
  ]
}
```

## Mejoras Implementadas

1. **Manejo Robusto de Errores**: Implementación de reintentos automáticos y endpoints de respaldo
2. **UI/UX Mejorada**: Estados de carga, mensajes de error informativos y botones de reintento
3. **Arquitectura Escalable**: Separación clara entre GraphQL y REST con controladores independientes
4. **Optimización**: Caché local para GraphQL y límites de datos para mejor rendimiento

## Cómo Ejecutar

1. Instalar dependencias:
   ```bash
   flutter pub get
   ```

2. Ejecutar la aplicación:
   ```bash
   flutter run -d chrome
   ```

## Problemas Resueltos

- ✅ Errores de importación en `main.dart`
- ✅ Rutas incorrectas para `PokemonListScreen`
- ✅ Errores de conectividad con API de SpaceX
- ✅ Implementación de fallbacks para GraphQL
- ✅ Manejo mejorado de errores de red
