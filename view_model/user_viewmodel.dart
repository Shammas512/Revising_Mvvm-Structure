import 'package:code_x/mvvm/model/user_class.dart';
import 'package:code_x/mvvm/services/user_servies.dart';
import 'package:get/get.dart';

class UserViewmodel extends GetxController {
  void onInit() {
    getpostdata();
    super.onInit();
  }

  UserServies service = UserServies();
  RxBool isloading = false.obs;
  var errormessage = ''.obs;
  var post = Rxn<UserClass>();

  void getpostdata() async {
    try {
      isloading.value = true;
      errormessage.value = " ";

      final result = await service.apidata();
      post.value = result;
    } catch (e) {
      errormessage.value = 'Data cannot be fetched  ${e.toString()}';
    } finally {
      isloading.value = false;
    }
  }
}
