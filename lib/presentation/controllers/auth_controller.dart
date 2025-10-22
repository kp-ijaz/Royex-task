import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:royextask/data/models/user_model.dart';
import 'package:royextask/data/services/api_service.dart';
import 'package:royextask/presentation/screens/login_screen.dart';
import 'package:royextask/presentation/screens/search_products_screen.dart';

class AuthController extends GetxController {
  final TextEditingController loginEmailController = TextEditingController();
  final TextEditingController loginPasswordController = TextEditingController();
  final RxBool rememberMe = false.obs;
  final RxBool isLoginPasswordVisible = false.obs;
  final RxBool isLoginLoading = false.obs;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController registerEmailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController registerPasswordController =
      TextEditingController();
  final RxString selectedUserType = 'Customer'.obs;
  final RxBool agreeToTerms = true.obs;
  final RxBool isRegisterPasswordVisible = false.obs;
  final RxBool isRegisterLoading = false.obs;

  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> registerFormKey = GlobalKey<FormState>();

  final String _mockFirebaseToken =
      "fHq18Mz7a2F9:APA91bEkd8K8xZ_mock_token_for_testing_purposes_123456789";

  void toggleLoginPasswordVisibility() {
    isLoginPasswordVisible.value = !isLoginPasswordVisible.value;
  }

  void toggleRegisterPasswordVisibility() {
    isRegisterPasswordVisible.value = !isRegisterPasswordVisible.value;
  }

  void setUserType(String type) {
    selectedUserType.value = type;
  }

  Future<void> login() async {
    if (!loginFormKey.currentState!.validate()) return;

    isLoginLoading.value = true;

    final user = UserModel(
      email: loginEmailController.text.trim(),
      password: loginPasswordController.text,
      rememberMe: rememberMe.value,
      firebaseToken: _mockFirebaseToken,
    );

    final result = await ApiService.login(user);

    isLoginLoading.value = false;

    if (result['success']) {
      Get.snackbar(
        'Success',
        'Login successful!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      Get.off(
        () => const ProductSearchScreen(),
        transition: Transition.fadeIn,
        duration: const Duration(milliseconds: 300),
      );
    } else {
      Get.snackbar(
        'Error',
        result['error'] ?? 'Login failed. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void clearRegisterForm() {
    nameController.clear();
    registerEmailController.clear();
    phoneController.clear();
    registerPasswordController.clear();
    selectedUserType.value = 'Customer';
    agreeToTerms.value = false;
    isRegisterPasswordVisible.value = false;
  }

  void clearLoginForm() {
    loginEmailController.clear();
    loginPasswordController.clear();
    isLoginPasswordVisible.value = false;
    rememberMe.value = false;
  }

  void resetAllForms() {
    clearRegisterForm();
    clearLoginForm();
  }

  Future<void> register() async {
    if (!registerFormKey.currentState!.validate()) return;

    if (!agreeToTerms.value) {
      Get.snackbar(
        'Error',
        'Please agree to Terms of use and Privacy Policy',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isRegisterLoading.value = true;

    final nameParts = nameController.text.trim().split(' ');
    final user = UserModel(
      firstName: nameParts.first,
      lastName: nameParts.length > 1 ? nameParts.sublist(1).join(' ') : "",
      email: registerEmailController.text.trim(),
      phoneNumber: phoneController.text.trim().replaceAll(' ', ''),
      phoneCode: "+971",
      password: registerPasswordController.text,
      memberFirebaseToken: _mockFirebaseToken,
    );

    final result = await ApiService.register(user);

    isRegisterLoading.value = false;

    if (result['success']) {
      Get.snackbar(
        'Success',
        'Account created successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      Get.offAll(() => LoginScreen());
    } else {
      Get.snackbar(
        'Error',
        result['error'] ?? 'Registration failed. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    registerEmailController.dispose();
    phoneController.dispose();
    registerPasswordController.dispose();
    loginEmailController.dispose();
    loginPasswordController.dispose();
    super.onClose();
  }
}
