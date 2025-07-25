import 'package:get/get.dart';
import 'package:save_more/data/repositories/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  final Rx<User?> _user = Rx<User?>(null);
  User? get user => _user.value;

  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    _user.value = _authRepository.getCurrentUser();
    super.onInit();
  }

  Future<void> signIn({required String email, required String password}) async {
    isLoading.value = true;
    try {
      final user = await _authRepository.signInWithEmail(
        email: email,
        password: password,
      );
      _user.value = user;
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signUp({required String email, required String password}) async {
    isLoading.value = true;
    try {
      final user = await _authRepository.signUpWithEmail(
        email: email,
        password: password,
      );
      _user.value = user;
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    await _authRepository.signOut();
    _user.value = null;
  }
}