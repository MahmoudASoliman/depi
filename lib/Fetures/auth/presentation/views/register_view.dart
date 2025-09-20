import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:depi/Fetures/auth/presentation/cubit/auth_cubit.dart';
import 'package:depi/Fetures/auth/presentation/cubit/auth_state.dart';
import 'package:depi/Fetures/auth/data/repo/user_repo.dart';
import 'package:depi/Fetures/auth/data/datasources/local_user_db.dart';
import 'package:depi/Fetures/auth/presentation/widgets/auth_ui.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _userCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(UserRepoImpl(LocalUserDb.instance)),
      child: Scaffold(
        body: Container(
          decoration: AuthTheme.gradientBg(context),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AuthTheme.brandHeader(title: "Create your account"),
                      const SizedBox(height: 16),
                      AuthTheme.authCard(
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              TextFormField(
                                controller: _userCtrl,
                                decoration: AuthTheme.inputDec(
                                  'Username',
                                  icon: Icons.person_add,
                                ),
                                validator: (v) =>
                                    (v == null || v.trim().isEmpty)
                                    ? 'Required'
                                    : null,
                                textInputAction: TextInputAction.next,
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: _passCtrl,
                                decoration:
                                    AuthTheme.inputDec(
                                      'Password',
                                      icon: Icons.lock,
                                    ).copyWith(
                                      suffixIcon: IconButton(
                                        onPressed: () => setState(
                                          () => _obscure = !_obscure,
                                        ),
                                        icon: Icon(
                                          _obscure
                                              ? Icons.visibility
                                              : Icons.visibility_off,
                                        ),
                                      ),
                                    ),
                                obscureText: _obscure,
                                validator: (v) => (v == null || v.length < 4)
                                    ? 'Min 4 chars'
                                    : null,
                              ),
                              const SizedBox(height: 16),
                              BlocConsumer<AuthCubit, AuthState>(
                                listener: (context, state) {
                                  if (state is RegisterSuccess) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Registered successfully',
                                        ),
                                      ),
                                    );
                                    Navigator.of(context).pop();
                                  } else if (state is AuthFailure) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(state.message)),
                                    );
                                  }
                                },
                                builder: (context, state) {
                                  final loading = state is AuthLoading;
                                  return FilledButton(
                                    onPressed: loading
                                        ? null
                                        : () {
                                            if (_formKey.currentState
                                                    ?.validate() ??
                                                false) {
                                              context
                                                  .read<AuthCubit>()
                                                  .register(
                                                    _userCtrl.text.trim(),
                                                    _passCtrl.text,
                                                  );
                                            }
                                          },
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 12,
                                      ),
                                      child: Text(
                                        loading
                                            ? 'Creating...'
                                            : 'Create account',
                                      ),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text("Have an account?"),
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.of(context).maybePop(),
                                    child: const Text('Sign in'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
