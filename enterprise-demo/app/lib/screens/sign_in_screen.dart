import 'package:shadcn_flutter/shadcn_flutter.dart';

class SignInScreen extends StatelessWidget {
  final String appName;
  final VoidCallback? onSignIn;
  final VoidCallback? onSignUp;
  final VoidCallback? onForgotPassword;

  const SignInScreen({
    super.key,
    this.appName = 'Vault',
    this.onSignIn,
    this.onSignUp,
    this.onForgotPassword,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Gap(48),
              _buildLogo(context, theme),
              const Gap(40),
              _buildSocialButtons(context, theme),
              const Gap(24),
              _buildDivider(context, theme),
              const Gap(24),
              _buildForm(context, theme),
              const Gap(32),
              _buildFooter(context, theme),
              const Gap(24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo(BuildContext context, ThemeData theme) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              appName[0],
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.primaryForeground,
              ),
            ),
          ),
        ),
        const Gap(16),
        const Text(
          'Welcome back',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
        ),
        const Gap(4),
        Text(
          'Sign in to your $appName account',
          style: TextStyle(
            fontSize: 14,
            color: theme.colorScheme.mutedForeground,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialButtons(BuildContext context, ThemeData theme) {
    return Row(
      children: [
        Expanded(
          child: Button(
            style: ButtonStyle.outline(density: ButtonDensity.comfortable),
            onPressed: () {},
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(LucideIcons.chrome, size: 18),
                Gap(8),
                Text('Google'),
              ],
            ),
          ),
        ),
        const Gap(12),
        Expanded(
          child: Button(
            style: ButtonStyle.outline(density: ButtonDensity.comfortable),
            onPressed: () {},
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(LucideIcons.apple, size: 18),
                Gap(8),
                Text('Apple'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDivider(BuildContext context, ThemeData theme) {
    return Row(
      children: [
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'or continue with email',
            style: TextStyle(
              fontSize: 12,
              color: theme.colorScheme.mutedForeground,
            ),
          ),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }

  Widget _buildForm(BuildContext context, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Email',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const Gap(6),
        const TextField(
          placeholder: Text('name@example.com'),
        ),
        const Gap(20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Password',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            GestureDetector(
              onTap: () { onForgotPassword?.call(); },
              child: Text(
                'Forgot password?',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
        const Gap(6),
        const TextField(
          placeholder: Text('Enter your password'),
          obscureText: true,
          features: [InputPasswordToggleFeature()],
        ),
        const Gap(20),
        Row(
          children: [
            Checkbox(
              state: CheckboxState.unchecked,
              onChanged: (_) {},
            ),
            const Gap(8),
            const Text(
              'Remember me for 30 days',
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
        const Gap(24),
        Button(
          style: ButtonStyle.primary(density: ButtonDensity.comfortable),
          onPressed: () { onSignIn?.call(); },
          child: const Expanded(
            child: Center(child: Text('Sign In')),
          ),
        ),
      ],
    );
  }

  Widget _buildFooter(BuildContext context, ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account? ",
          style: TextStyle(
            fontSize: 14,
            color: theme.colorScheme.mutedForeground,
          ),
        ),
        GestureDetector(
          onTap: () { onSignUp?.call(); },
          child: Text(
            'Sign Up',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: theme.colorScheme.primary,
            ),
          ),
        ),
      ],
    );
  }
}
