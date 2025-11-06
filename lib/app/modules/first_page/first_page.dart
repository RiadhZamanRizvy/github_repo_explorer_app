import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/controllers/theme_controller.dart';
import '../../controllers/user_controller.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class FirstPage extends StatelessWidget {

  FirstPage({super.key});

  final UserController userController = Get.put(UserController());
  final ThemeController themeController = Get.put(ThemeController());
  final TextEditingController usernameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GitHub Repo App'),
        actions: [
          IconButton(
            icon: Obx(() => Icon(
              themeController.isDarkMode.value ? Icons.light_mode : Icons.dark_mode,
            )),
            onPressed: themeController.toggleTheme,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const FaIcon(FontAwesomeIcons.github,
              size: 80,
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            const Text(
              'GitHub Explorer',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Enter a GitHub username to explore their repositories',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),
            TextField(
              controller: usernameController,
              decoration: InputDecoration(
                labelText: 'GitHub Username',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.person),
                hintText:'e.g., riadh',
              ),
              onSubmitted: (_) => _proceedToHome(),
            ),
            const SizedBox(height: 20),
            Obx(() => userController.isLoading.value
                ? const CircularProgressIndicator()
                : ElevatedButton(
              onPressed: _proceedToHome,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              child: const Text('Explore Repositories'),
            )),
            const SizedBox(height: 10),
            Obx(() => userController.errorMessage.isNotEmpty
                ? Text(
              userController.errorMessage.value,
              style: const TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            )
                : const SizedBox()),
          ],
        ),
      ),
    );
  }

  void _proceedToHome() {
    final username = usernameController.text.trim();
    if (username.isNotEmpty) {
      userController.fetchUser(username).then((_) {
        if (userController.user.value != null) {
          Get.toNamed('/home');
        }
      });
    } else {
      Get.snackbar('Error', 'Please enter a username',colorText: Colors.red);
    }
  }
}