import 'package:get/get.dart';
import 'package:save_more/presentation/controllers/goal_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    // Registra o GoalController como singleton
    Get.put<GoalController>(GoalController());
    
    // ou use Get.lazyPut se quiser instanciar apenas quando usado
    // Get.lazyPut<GoalController>(() => GoalController());
  }
}