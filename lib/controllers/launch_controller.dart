import 'package:app_graphql/models/launch.dart';
import 'package:app_graphql/services/launch_service.dart';
import 'package:get/get.dart';

class LaunchController extends GetxController {
  final LaunchService _launchService = LaunchService();

  final RxList<Launch> launches = <Launch>[].obs;
  final Rxn<Launch> launch = Rxn<Launch>();
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchLaunches();
  }

  Future<void> fetchLaunches({int limit = 5}) async {
    isLoading.value = true;
    error.value = '';

    try {
      final result = await _launchService.getLaunches(limit: limit);
      launches.value = result;
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      error.value = e.toString();
    }
  }

  Future<void> fetchRandomLaunch() async {
    isLoading.value = true;
    error.value = '';
    try {
      final result = await _launchService.getRandomLaunch();
      launch.value = result;
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      error.value = e.toString();
    }
  }
}
