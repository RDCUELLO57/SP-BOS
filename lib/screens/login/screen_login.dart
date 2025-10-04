import 'package:awesome_extensions/awesome_extensions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spbos/common/constants.dart';
import 'package:spbos/common/widgets/common_space.dart';
import 'package:spbos/l10n/l10n.dart';
import 'package:spbos/screens/businesses/screen_businesses.dart';
import 'package:spbos/screens/businesses/viewmodel_businesses.dart';
import 'package:spbos/screens/handler/viewmodel_handler.dart';
import 'package:spbos/screens/login/viewmodel_login.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(locale.accountLoginTitle),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: InputSection(locale: locale),
        ),
      ),
    );
  }
}

class InputSection extends StatelessWidget {
  const InputSection({required this.locale, super.key});

  final AppLocalizations locale;

  @override
  Widget build(BuildContext context) {
    return Consumer<LoginViewModel>(
      builder: (context, viewModel, child) {
        return ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Constants.maxWidth),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.lock_person_outlined, size: 120),
                  const VSpace(space: 48),
                  TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      hintText: 'Enter your email',
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.email),
                      errorText: switch (viewModel.emailErrorText) {
                        EmailError.emailEmpty => locale.errorEmailEmpty,
                        EmailError.emailNotValid => locale.errorEmailNotValid,
                        null => null,
                      },
                    ),
                    onChanged: viewModel.setEmail,
                    initialValue: viewModel.email,
                    autofillHints: const [AutofillHints.email],
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    obscureText: !viewModel.isPasswordVisible,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      hintText: 'Enter your password',
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          viewModel.isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: viewModel.togglePasswordVisibility,
                      ),
                    ),
                    onChanged: viewModel.setPassword,
                    initialValue: viewModel.password,
                    autofillHints: const [AutofillHints.password],
                  ),
                  const VSpace(space: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: viewModel.isLoginButtonEnabled
                          ? () => _loginUser(context, viewModel)
                          : null,
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        textStyle: const TextStyle(fontSize: 18),
                      ),
                      child: Text(locale.accountLoginButton),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _loginUser(
    BuildContext context,
    LoginViewModel viewModel,
  ) async {
    final provider = context.read<HandlerViewModel>();
    await provider.saveUser(viewModel.email, viewModel.password);
    if (context.mounted) {
      await context.pushReplacement(
          ChangeNotifierProvider<BusinessesViewModel>(
            create: (context) => BusinessesViewModel(),
            builder: (context, child) => const BusinessesScreen(),
          )
      );
    }
  }

  Future<void> _saveData(BuildContext context, String? name,
      String? lastName) async {
    final provider = context.read<HandlerViewModel>();
    await provider.saveData(name, lastName);
  }
}
