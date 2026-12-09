import 'package:flutter/material.dart';
import '../widgets/text_field.dart';
import '../routes.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: LoginPage(),
  ));
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      FocusScope.of(context).unfocus();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Вход выполнен: ${_emailController.text}'),
        ),
      );
      Navigator.pushReplacementNamed(context, Routes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 48),
                        const SizedBox(height: 12),
                        const Text(
                          'Добро пожаловать!\nВойдите в свой аккаунт\nИли создайте новый',
                          style: TextStyle(fontSize: 20),
                        ),
                        const SizedBox(height: 40),
                        CustomTextFormField(
                          inputType: InputFieldType.email,
                          labelText: "Email",
                          hintText: "example@mail.ru",
                          prefixIcon: const Icon(Icons.mail_outline),
                          controller: _emailController,
                        ),
                        const SizedBox(height: 12),
                        CustomTextFormField(
                          inputType: InputFieldType.password,
                          labelText: "Пароль",
                          hintText: "Пароль не менее 6 символов",
                          prefixIcon: const Icon(Icons.security),
                          controller: _passwordController,
                          textInputAction: TextInputAction.done,
                          onSubmitted: _submit,
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Ссылка для восстановления пароля отправлена на почту'),
                                ),
                              );
                            },
                            child: const Text(
                              "Забыли пароль?",
                              style: TextStyle(color: Colors.black, fontSize: 13),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        Center(
                          child: SizedBox(
                            width: 180,
                            height: 44,
                            child: ElevatedButton(
                              onPressed: () => _submit(),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                foregroundColor: Colors.white,
                              ),
                              child: const Text(
                                "Войти",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Нет аккаунта? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, Routes.register);
                    },
                    child: const Text(
                      "Зарегистрируйтесь",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
