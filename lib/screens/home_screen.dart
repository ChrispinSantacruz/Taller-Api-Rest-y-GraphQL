import 'package:app_graphql/controllers/launch_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  final LaunchController launchController = Get.find<LaunchController>();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('SpaceX Launches'), elevation: 2),
      body: RefreshIndicator(
        onRefresh: () => launchController.fetchLaunches(),
        child: Obx(() {
          if (launchController.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          } else if (launchController.error.value.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Error: ${launchController.error.value}',
                    style: TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => launchController.fetchLaunches(),
                    child: Text('Reintentar'),
                  ),
                ],
              ),
            );
          } else if (launchController.launches.isEmpty) {
            return Center(child: Text('No hay lanzamientos disponibles'));
          } else {
            return ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: launchController.launches.length,
              itemBuilder: (context, index) {
                final l = launchController.launches[index];
                return Card(
                  child: ListTile(
                    title: Text(l.missionName ?? 'Unknown mission'),
                    subtitle: Text(l.rocketName ?? 'Unknown rocket'),
                    trailing: Text(l.launchDateLocal != null ? l.launchDateLocal!.split('T').first : ''),
                  ),
                );
              },
            );
          }
        }),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => launchController.fetchRandomLaunch(),
        label: Text('Random Launch'),
        icon: Icon(Icons.shuffle),
      ),
    );
  }
}
