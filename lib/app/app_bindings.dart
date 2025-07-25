import 'package:get/get.dart';
import 'package:save_more/presentation/controllers/auth_controller.dart';
import 'package:save_more/presentation/controllers/goal_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AuthController>(AuthController(), permanent: true);
    // Registra o GoalController como singleton
    Get.put<GoalController>(GoalController());
    
    // ou use Get.lazyPut se quiser instanciar apenas quando usado
    // Get.lazyPut<GoalController>(() => GoalController());
  }
}