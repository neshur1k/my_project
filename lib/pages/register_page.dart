import 'package:flutter/material.dart';
import '../widgets/text_field.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: RegisterPage(),
  ));
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      FocusScope.of(context).unfocus();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Пользователь ${_nameController.text} зарегистрирован'),
        ),
      );
      _goToLogin();
    }
  }

  void _goToLogin() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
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
                      children: [
                        const SizedBox(height: 40),
                        const Text(
                          'Регистрация',
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 32),
                        CustomTextFormField(
                          inputType: InputFieldType.fullName,
                          labelText: "ФИО",
                          hintText: "Иванов Иван Иванович",
                          prefixIcon: const Icon(Icons.person_outline),
                          controller: _nameController,
                        ),
                        const SizedBox(height: 12),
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
                          hintText: "Буквы, цифры и символы + _ -",
                          prefixIcon: const Icon(Icons.security),
                          controller: _passwordController,
                        ),
                        const SizedBox(height: 12),
                        CustomTextFormField(
                          inputType: InputFieldType.confirmPassword,
                          labelText: "Повторите пароль",
                          hintText: "Повторите пароль",
                          prefixIcon: const Icon(Icons.security),
                          controller: _confirmPasswordController,
                          passwordController: _passwordController,
                          textInputAction: TextInputAction.done,
                          onSubmitted: _submit,
                        ),
                        const SizedBox(height: 32),
                        SizedBox(
                          height: 44,
                          child: ElevatedButton(
                            onPressed: () => _submit(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              foregroundColor: Colors.white,
                            ),
                            child: const Text(
                              "Зарегистрироваться",
                              style: TextStyle(fontWeight: FontWeight.bold),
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
                  const Text("Уже есть аккаунт? "),
                  GestureDetector(
                    onTap: _goToLogin,
                    child: const Text(
                      "Войдите",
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
