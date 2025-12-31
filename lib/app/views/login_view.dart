import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_hub/app/controllers/auth_controllers.dart';


class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  _LoginViewState createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final AuthController authController = Get.find();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  var isLogin = true.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product Hub')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (!isLogin.value) ...[
              TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: 'Name'),
              ),
              SizedBox(height: 16),
            ],
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: 'Email'),
            ),
            SizedBox(height: 16),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            SizedBox(height: 16),
            if (!isLogin.value) ...[
              DropdownButtonFormField<String>(
                initialValue: 'user',
                items: ['user', 'admin'].map((role) => DropdownMenuItem(
                  value: role,
                  child: Text(role),
                )).toList(),
                onChanged: (value) {},
                decoration: InputDecoration(labelText: 'Role'),
              ),
              SizedBox(height: 16),
            ],
            ElevatedButton(
              onPressed: authController.isLoading.value
                  ? null
                  : () {
                      if (isLogin.value) {
                        authController.login(emailController.text, passwordController.text);
                      } else {
                        authController.register(nameController.text, emailController.text, passwordController.text, 'user');
                      }
                    },
              child: authController.isLoading.value
                  ? CircularProgressIndicator()
                  : Text(isLogin.value ? 'Login' : 'Register'),
            ),
            TextButton(
              onPressed: () => isLogin.value = !isLogin.value,
              child: Text(isLogin.value ? 'Create Account' : 'Already have account?'),
            ),
          ],
        )),
      ),
    );
  }
}