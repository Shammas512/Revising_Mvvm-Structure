import 'package:code_x/mvvm/view_model/user_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final UserViewmodel controller = Get.put(UserViewmodel());
    return Scaffold(
      appBar: AppBar(title: Text("Data dechlo")),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Center(
          child: Obx(() {
            if (controller.isloading == true) {
              return CircularProgressIndicator(color: Colors.red);
            }
            if (controller.errormessage.isNotEmpty) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    controller.errormessage.value,
                    style: const TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: controller.getpostdata,
                    child: const Text("Retry"),
                  ),
                ],
              );
            }

            if (controller.post.value != null) {
              final post = controller.post.value!;
              return Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "ID: ${post.userId}",
                        style: const TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        post.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(post.body, style: const TextStyle(fontSize: 14)),
                      const SizedBox(height: 16),
                      Align(
                        alignment: Alignment.centerRight,
                        child: IconButton(
                          icon: const Icon(Icons.refresh),
                          onPressed: controller.getpostdata,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
             return  const Text("No data availaible");
          }),
        ),
      ),
    );
  }
}
