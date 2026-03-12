import 'package:shadcn_flutter/shadcn_flutter.dart';

class OtpScreen extends StatelessWidget {
  final String email;
  final int codeLength;
  final String timerText;
  final VoidCallback? onVerify;
  final VoidCallback? onBack;
  final VoidCallback? onResend;

  const OtpScreen({
    super.key,
    this.email = 'alex@example.com',
    this.codeLength = 5,
    this.timerText = '2:34',
    this.onVerify,
    this.onBack,
    this.onResend,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      headers: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              Button(
                style: ButtonStyle.ghost(density: ButtonDensity.compact),
                onPressed: () { onBack?.call(); },
                child: const Icon(LucideIcons.arrowLeft),
              ),
            ],
          ),
        ),
      ],
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const Gap(32),
              _buildIcon(context, theme),
              const Gap(16),
              _buildTitle(context, theme),
              const Gap(40),
              _buildOtpInput(context, theme),
              const Gap(24),
              _buildTimer(context, theme),
              const Gap(32),
              _buildVerifyButton(context, theme),
              const Gap(24),
              _buildResend(context, theme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(BuildContext context, ThemeData theme) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: theme.colorScheme.secondary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Icon(LucideIcons.shieldCheck, size: 32),
    );
  }

  Widget _buildTitle(BuildContext context, ThemeData theme) {
    return Column(
      children: [
        const Text(
          'Verify your identity',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
        ),
        const Gap(8),
        Text(
          "We've sent a $codeLength-digit code to",
          style: TextStyle(
            fontSize: 14,
            color: theme.colorScheme.mutedForeground,
          ),
        ),
        const Gap(2),
        Text(
          email,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Widget _buildOtpInput(BuildContext context, ThemeData theme) {
    return InputOTP(
      children: List.generate(
        codeLength,
        (index) => InputOTPChild.character(allowDigit: true),
      ),
    );
  }

  Widget _buildTimer(BuildContext context, ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          LucideIcons.clock,
          size: 14,
          color: theme.colorScheme.mutedForeground,
        ),
        const Gap(4),
        Text(
          timerText,
          style: TextStyle(
            fontSize: 14,
            fontFamily: 'GeistMono',
            color: theme.colorScheme.mutedForeground,
          ),
        ),
      ],
    );
  }

  Widget _buildVerifyButton(BuildContext context, ThemeData theme) {
    return SizedBox(
      width: double.infinity,
      child: Button(
        style: ButtonStyle.primary(density: ButtonDensity.comfortable),
        onPressed: () { onVerify?.call(); },
        child: const Center(child: Text('Verify')),
      ),
    );
  }

  Widget _buildResend(BuildContext context, ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Didn't receive the code? ",
          style: TextStyle(
            fontSize: 14,
            color: theme.colorScheme.mutedForeground,
          ),
        ),
        GestureDetector(
          onTap: () { onResend?.call(); },
          child: Text(
            'Resend',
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
