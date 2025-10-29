import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:osolutions_riverpod/core/api/failure.dart';
import 'package:osolutions_riverpod/core/helpers/extension.dart';
import 'package:osolutions_riverpod/core/helpers/validate_inputs.dart';
import 'package:osolutions_riverpod/core/widget/my_button.dart';
import 'package:osolutions_riverpod/core/widget/my_text_form.dart';
import 'package:osolutions_riverpod/login/presentation/notifier/login_notifier.dart';

import '../../core/routes/routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _formKey.currentState?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              100.height,
              MyTextFormField(
                controller: _emailController,
                hint: 'Email',
                validator: (value) {
                  return ValidateInputs.validateText(
                    value,
                    'Please enter your email',
                  );
                },
              ),
              20.height,
              MyTextFormField(
                controller: _passwordController,
                hint: 'Password',
                validator: (value) {
                  return ValidateInputs.validateText(
                    value,
                    'Please enter your password',
                  );
                },
              ),
              20.height,
              Consumer(
                builder: (context, ref, child) {
                  ref.listen(loginProvider, (_, state) {
                    state.when(
                      data: (data) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text('Login Success')));
                        context.pushNamedAndRemoveUntil(
                          Routes.allTask,
                              (context) => false,
                        );
                      },
                      error: ( error, stackTrace) {
                        final message = switch (error) {
                          ApiException e => e.failure.message,
                          _ => error.toString(),
                        };
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(message)));
                      },
                      loading: () {},
                    );
                  });
                  final state = ref.watch(loginProvider);
                  final notifier = ref.watch(loginProvider.notifier);
                  return state.isLoading
                      ? CircularProgressIndicator()
                      : MyButton(
                          title: 'Login',
                          onTap: () {
                            if (!_formKey.currentState!.validate()) return;
                            notifier.login(
                              email: _emailController.text,
                              password: _passwordController.text,
                            );
                          },
                        );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
  void listenToLoginState(ref) {
    ref.listen(loginProvider, (_, state) {
      state.when(
        data: (data) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Login Success')));
          context.pushNamedAndRemoveUntil(
            Routes.allTask,
                (context) => false,
          );
        },
        error: ( error, stackTrace) {
          final message = switch (error) {
            ApiException e => e.failure.message,
            _ => error.toString(),
          };
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(message)));
        },
        loading: () {},
      );
    });
  }

}
