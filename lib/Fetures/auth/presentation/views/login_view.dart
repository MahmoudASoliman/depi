import 'package:depi/core/utils/Routes/router_names.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:depi/Fetures/auth/presentation/cubit/auth_cubit.dart';
import 'package:depi/Fetures/auth/presentation/cubit/auth_state.dart';
import 'package:depi/Fetures/auth/data/repo/user_repo.dart';
import 'package:depi/Fetures/auth/presentation/widgets/auth_ui.dart';

class LoginView extends StatefulWidget {
  final UserRepo repo;
  const LoginView({super.key, required this.repo});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(widget.repo),
      child: Scaffold(
        body: Container(
          decoration: AuthTheme.gradientBg(),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AuthTheme.brandHeader('Sign in to continue'),
                      const SizedBox(height: 16),
                      AuthTheme.authCard(
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              TextFormField(
                                controller: _emailCtrl,
                                decoration: AuthTheme.inputDec(
                                  'Email',
                                  icon: Icons.email,
                                ),
                                keyboardType: TextInputType.emailAddress,
                                validator: (v) =>
                                    (v == null || !v.contains('@'))
                                    ? 'Enter a valid email'
                                    : null,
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
                                validator: (v) => (v == null || v.length < 6)
                                    ? 'Min 6 chars'
                                    : null,
                              ),
                              const SizedBox(height: 16),
                              BlocConsumer<AuthCubit, AuthState>(
                                listener: (context, state) {
                                  if (state is AuthFailure) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(state.message)),
                                    );
                                  }
                                  if (state is AuthSuccess) {
                                    context.goNamed(RoutesNames.postsView);
                                  }
                                },
                                builder: (context, state) {
                                  final loading = state is AuthLoading;
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      FilledButton(
                                        onPressed: loading
                                            ? null
                                            : () {
                                                if (_formKey.currentState
                                                        ?.validate() ??
                                                    false) {
                                                  context
                                                      .read<AuthCubit>()
                                                      .loginEmail(
                                                        _emailCtrl.text.trim(),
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
                                                ? 'Signing in...'
                                                : 'Sign in',
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      OutlinedButton.icon(
                                        onPressed: loading
                                            ? null
                                            : () => context
                                                  .read<AuthCubit>()
                                                  .loginWithGoogle(),
                                        icon: const Icon(
                                          Icons.g_mobiledata,
                                          size: 24,
                                        ),
                                        label: const Text(
                                          'Sign in with Google',
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text("No account?"),
                                  TextButton(
                                    onPressed: () => Navigator.of(
                                      context,
                                    ).pushNamed('/register'),
                                    child: const Text('Create one'),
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
