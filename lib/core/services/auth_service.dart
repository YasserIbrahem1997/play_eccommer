import 'package:e_commerce_with_odoo/core/global_widgets/snack_bar_widget.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../model/user/result.dart';

class AuthService extends GetxService {
  final user = Result().obs;
  late GetStorage _box;

  AuthService() {
    _box = GetStorage();
  }

  Future<AuthService> init() async {
    user.listen((Result data) {
      Get.log('AuthService*********$data');
      _box.write('current_user', data.toJson());
    });
    await getCurrentUser();
    return this;
  }

  Future getCurrentUser() async {
    if (_box.hasData('current_user')) {
      user.value = Result.fromJson(_box.read('current_user'));
    } else {
      user.value.setAuth = false;
    }
  }

  Future removeCurrentUser() async {
    try {
      user.value = Result();
      await _box.remove('current_user');
      await _box.remove('type_address_location');
      await _box.remove('address_location');
    } catch (e) {
      Get.showSnackbar(SnackBarWidget.errorSnackBar(
          message: 'Error signing out. Try again.'));
    }
  }

  Future deleteAccount() async {
    user.value = Result();
    // await _usersRepo.signOut();
    await _box.remove('current_user');
  }
}
