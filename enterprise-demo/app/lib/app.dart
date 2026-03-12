import 'package:shadcn_flutter/shadcn_flutter.dart';

import 'app_shell.dart';
import 'screens/screens.dart';
import 'styles/app_theme.dart';

enum _AuthState { signIn, otp, authenticated }

class VaultApp extends StatefulWidget {
  const VaultApp({super.key});

  @override
  State<VaultApp> createState() => _VaultAppState();
}

class _VaultAppState extends State<VaultApp> {
  bool _isDarkMode = true;
  _AuthState _authState = _AuthState.signIn;

  @override
  Widget build(BuildContext context) {
    return ShadcnApp(
      title: 'Vault',
      theme: _isDarkMode ? AppTheme.dark() : AppTheme.light(),
      builder: (context, child) {
        return SafeArea(child: child ?? const SizedBox.shrink());
      },
      home: _buildCurrentScreen(),
    );
  }

  Widget _buildCurrentScreen() {
    switch (_authState) {
      case _AuthState.signIn:
        return SignInScreen(
          onSignIn: () {
            setState(() => _authState = _AuthState.otp);
          },
        );
      case _AuthState.otp:
        return OtpScreen(
          onVerify: () {
            setState(() => _authState = _AuthState.authenticated);
          },
          onBack: () {
            setState(() => _authState = _AuthState.signIn);
          },
        );
      case _AuthState.authenticated:
        return AppShell(
          isDarkMode: _isDarkMode,
          onDarkModeChanged: (value) {
            setState(() => _isDarkMode = value);
          },
          onSignOut: () {
            setState(() => _authState = _AuthState.signIn);
          },
        );
    }
  }
}
