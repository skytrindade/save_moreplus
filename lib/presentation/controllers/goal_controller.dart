import 'package:get/get.dart';
import 'package:save_more/data/models/goal_model.dart';
import 'package:save_more/data/models/transaction_model.dart';

class GoalController extends GetxController {
  // Observable variables
  final RxList<GoalModel> _goals = <GoalModel>[].obs;
  final Rx<GoalModel?> _currentGoal = Rx<GoalModel?>(null);
  final RxBool _isLoading = false.obs;
  final RxString _errorMessage = ''.obs;
  
  // Getters for reactive access
  List<GoalModel> get goals => _goals;
  GoalModel? get currentGoal => _currentGoal.value;
  bool get isLoading => _isLoading.value;
  String get errorMessage => _errorMessage.value;
  
  // Observable getters for UI binding
  RxList<GoalModel> get goalsObs => _goals;
  Rx<GoalModel?> get currentGoalObs => _currentGoal;
  RxBool get isLoadingObs => _isLoading;
  RxString get errorMessageObs => _errorMessage;

  // Computed properties based on current goal
  double get currentSavedAmount => _currentGoal.value?.currentAmount ?? 0.0;
  double get targetAmount => _currentGoal.value?.targetAmount ?? 0.0;
  double get remainingAmount => _currentGoal.value?.remainingAmount ?? 0.0;
  double get goalProgress => _currentGoal.value?.progressPercentage ?? 0.0;
  
  // Observable computed properties
  RxDouble get currentSavedAmountObs => currentSavedAmount.obs;
  RxDouble get targetAmountObs => targetAmount.obs;
  RxDouble get remainingAmountObs => remainingAmount.obs;
  RxDouble get goalProgressObs => goalProgress.obs;

  // Savings statistics
  RxDouble dailySavings = 0.0.obs;
  RxDouble weeklySavings = 0.0.obs;
  RxDouble monthlySavings = 0.0.obs;

  // Filtered goals
  List<GoalModel> get activeGoals => 
      _goals.where((goal) => goal.status == GoalStatus.active).toList();
  
  List<GoalModel> get completedGoals => 
      _goals.where((goal) => goal.status == GoalStatus.completed).toList();
  
  List<GoalModel> get pausedGoals => 
      _goals.where((goal) => goal.status == GoalStatus.paused).toList();

  @override
  void onInit() {
    super.onInit();
    loadGoals();
    calculateSavingsStats();
  }


Future<GoalModel?> getGoalByIdAsync(String goalId) async {
  try {
    _isLoading.value = true;
    _errorMessage.value = '';
    
    // First try to find in local list
    GoalModel? localGoal = _goals.firstWhereOrNull((goal) => goal.id == goalId);
    if (localGoal != null) {
      return localGoal;
    }
    
    // If not found locally, fetch from API
    // TODO: Replace with actual service call
    // GoalModel? goal = await goalService.getGoalById(goalId);
    // return goal;
    
    return null;
    
  } catch (e) {
    _errorMessage.value = 'Failed to fetch goal: $e';
    Get.snackbar('Error', 'Failed to fetch goal', snackPosition: SnackPosition.BOTTOM);
    return null;
  } finally {
    _isLoading.value = false;
  }
}

// Reactive version that returns an observable
Rx<GoalModel?> getGoalByIdReactive(String goalId) {
  final goalObs = Rx<GoalModel?>(null);
  
  // Update whenever the goals list changes
  ever(_goals, (List<GoalModel> goals) {
    goalObs.value = goals.firstWhereOrNull((goal) => goal.id == goalId);
  });
  
  // Set initial value
  goalObs.value = _goals.firstWhereOrNull((goal) => goal.id == goalId);
  
  return goalObs;
}

  // Load all goals
  Future<void> loadGoals() async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';
      
      // TODO: Replace with actual service call
      // List<GoalModel> loadedGoals = await goalService.getAllGoals();
      // _goals.value = loadedGoals;
      
      // Mock data for demonstration
      await Future.delayed(const Duration(milliseconds: 500));
      _goals.clear();
      
    } catch (e) {
      _errorMessage.value = 'Failed to load goals: $e';
      Get.snackbar('Error', 'Failed to load goals', snackPosition: SnackPosition.BOTTOM);
    } finally {
      _isLoading.value = false;
    }
  }

  // Set current goal
  void setCurrentGoal(GoalModel goal) {
    _currentGoal.value = goal;
    calculateSavingsStats();
  }

  // Create new goal
  Future<void> createGoal(GoalModel goal) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';
      
      // TODO: Replace with actual service call
      // GoalModel createdGoal = await goalService.createGoal(goal);
      // _goals.add(createdGoal);
      
      _goals.add(goal);
      Get.snackbar('Success', 'Goal created successfully', snackPosition: SnackPosition.BOTTOM);
      
    } catch (e) {
      _errorMessage.value = 'Failed to create goal: $e';
      Get.snackbar('Error', 'Failed to create goal', snackPosition: SnackPosition.BOTTOM);
    } finally {
      _isLoading.value = false;
    }
  }



  Future<void> addTransaction(String goalId, double amount, TransactionType type) async {
  try {
    _isLoading.value = true;
    _errorMessage.value = '';
    
    final goal = _goals.firstWhereOrNull((g) => g.id == goalId);
    if (goal == null) {
      Get.snackbar('Error', 'Goal not found', snackPosition: SnackPosition.BOTTOM);
      return;
    }

    double newCurrentAmount;
    if (type == TransactionType.deposit) {
      newCurrentAmount = goal.currentAmount + amount;
    } else if (type == TransactionType.withdrawal) {
      newCurrentAmount = (goal.currentAmount - amount).clamp(0.0, goal.targetAmount);
    } else {
      return;
    }

    final updatedGoal = goal.copyWith(
      currentAmount: newCurrentAmount,
      updatedAt: DateTime.now(),
    );

    // Check if goal status should change
    GoalStatus newStatus = goal.status;
    if (newCurrentAmount >= goal.targetAmount && goal.status != GoalStatus.completed) {
      newStatus = GoalStatus.completed;
      Get.snackbar('Congratulations!', 'Goal completed!', 
                  snackPosition: SnackPosition.BOTTOM);
    } else if (newCurrentAmount < goal.targetAmount && goal.status == GoalStatus.completed) {
      newStatus = GoalStatus.active;
    }

    final finalGoal = updatedGoal.copyWith(status: newStatus);
    await updateGoal(finalGoal);
    
    calculateSavingsStats();
    
    // TODO: Save transaction record to database
    // await transactionService.addTransaction(goalId, amount, type);
    
  } catch (e) {
    _errorMessage.value = 'Failed to add transaction: $e';
    Get.snackbar('Error', 'Failed to add transaction', snackPosition: SnackPosition.BOTTOM);
  } finally {
    _isLoading.value = false;
  }
}
  // Update existing goal
  Future<void> updateGoal(GoalModel updatedGoal) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';
      
      // TODO: Replace with actual service call
      // GoalModel goal = await goalService.updateGoal(updatedGoal);
      
      final index = _goals.indexWhere((goal) => goal.id == updatedGoal.id);
      if (index != -1) {
        _goals[index] = updatedGoal;
        
        // Update current goal if it's the same
        if (_currentGoal.value?.id == updatedGoal.id) {
          _currentGoal.value = updatedGoal;
        }
      }
      
      Get.snackbar('Success', 'Goal updated successfully', snackPosition: SnackPosition.BOTTOM);
      
    } catch (e) {
      _errorMessage.value = 'Failed to update goal: $e';
      Get.snackbar('Error', 'Failed to update goal', snackPosition: SnackPosition.BOTTOM);
    } finally {
      _isLoading.value = false;
    }
  }

  // Delete goal
  Future<void> deleteGoal(String goalId) async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';
      
      // TODO: Replace with actual service call
      // await goalService.deleteGoal(goalId);
      
      _goals.removeWhere((goal) => goal.id == goalId);
      
      // Clear current goal if it was deleted
      if (_currentGoal.value?.id == goalId) {
        _currentGoal.value = null;
      }
      
      Get.snackbar('Success', 'Goal deleted successfully', snackPosition: SnackPosition.BOTTOM);
      
    } catch (e) {
      _errorMessage.value = 'Failed to delete goal: $e';
      Get.snackbar('Error', 'Failed to delete goal', snackPosition: SnackPosition.BOTTOM);
    } finally {
      _isLoading.value = false;
    }
  }

  // Add savings to current goal
  Future<void> addSavings([double? amount]) async {
    if (_currentGoal.value == null) {
      Get.snackbar('Error', 'No goal selected', snackPosition: SnackPosition.BOTTOM);
      return;
    }

    try {
      final savingsAmount = amount ?? await _showAddSavingsDialog();
      if (savingsAmount == null || savingsAmount <= 0) return;

      final updatedGoal = _currentGoal.value!.copyWith(
        currentAmount: _currentGoal.value!.currentAmount + savingsAmount,
        updatedAt: DateTime.now(),
      );

      // Check if goal is completed
      if (updatedGoal.currentAmount >= updatedGoal.targetAmount) {
        final completedGoal = updatedGoal.copyWith(status: GoalStatus.completed);
        await updateGoal(completedGoal);
        Get.snackbar('Congratulations!', 'Goal completed!', 
                    snackPosition: SnackPosition.BOTTOM);
      } else {
        await updateGoal(updatedGoal);
      }

      calculateSavingsStats();
      
    } catch (e) {
      _errorMessage.value = 'Failed to add savings: $e';
      Get.snackbar('Error', 'Failed to add savings', snackPosition: SnackPosition.BOTTOM);
    }
  }

  // Edit current goal
  void editGoal() {
    if (_currentGoal.value != null) {
      // TODO: Navigate to edit goal page
      Get.toNamed('/edit-goal', arguments: _currentGoal.value);
    }
  }

  // Pause/Resume goal
  Future<void> toggleGoalStatus(String goalId) async {
    final goal = _goals.firstWhereOrNull((g) => g.id == goalId);
    if (goal == null) return;

    GoalStatus newStatus;
    if (goal.status == GoalStatus.active) {
      newStatus = GoalStatus.paused;
    } else if (goal.status == GoalStatus.paused) {
      newStatus = GoalStatus.active;
    } else {
      return; // Can't toggle completed or cancelled goals
    }

    final updatedGoal = goal.copyWith(
      status: newStatus,
      updatedAt: DateTime.now(),
    );

    await updateGoal(updatedGoal);
  }

  // Calculate savings statistics
  void calculateSavingsStats() {
    if (_currentGoal.value == null) {
      dailySavings.value = 0.0;
      weeklySavings.value = 0.0;
      monthlySavings.value = 0.0;
      return;
    }

    // TODO: Implement actual calculation based on savings history
    // This is mock calculation
    final currentAmount = _currentGoal.value!.currentAmount;
    final daysActive = DateTime.now().difference(_currentGoal.value!.createdAt).inDays;
    
    if (daysActive > 0) {
      dailySavings.value = currentAmount / daysActive;
      weeklySavings.value = dailySavings.value * 7;
      monthlySavings.value = dailySavings.value * 30;
    } else {
      dailySavings.value = 0.0;
      weeklySavings.value = 0.0;
      monthlySavings.value = 0.0;
    }
  }

  // Search goals
  List<GoalModel> searchGoals(String query) {
    if (query.isEmpty) return _goals;
    
    return _goals.where((goal) =>
        goal.title.toLowerCase().contains(query.toLowerCase()) ||
        (goal.description?.toLowerCase().contains(query.toLowerCase()) ?? false)
    ).toList();
  }

  // Sort goals
  void sortGoals(String sortBy) {
    switch (sortBy) {
      case 'title':
        _goals.sort((a, b) => a.title.compareTo(b.title));
        break;
      case 'priority':
        _goals.sort((a, b) => b.priority.compareTo(a.priority));
        break;
      case 'progress':
        _goals.sort((a, b) => b.progressPercentage.compareTo(a.progressPercentage));
        break;
      case 'created':
        _goals.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case 'target_date':
        _goals.sort((a, b) {
          if (a.targetDate == null && b.targetDate == null) return 0;
          if (a.targetDate == null) return 1;
          if (b.targetDate == null) return -1;
          return a.targetDate!.compareTo(b.targetDate!);
        });
        break;
    }
  }

  // Refresh data
  Future<void> refresh() async {
    await loadGoals();
    calculateSavingsStats();
  }

  // Helper method to show add savings dialog
  Future<double?> _showAddSavingsDialog() async {
    // TODO: Implement dialog to get savings amount from user
    // This is a placeholder that would typically show a dialog
    return 10.0; // Mock value
  }

  @override
  void onClose() {
    // Clean up resources if needed
    super.onClose();
  }
}