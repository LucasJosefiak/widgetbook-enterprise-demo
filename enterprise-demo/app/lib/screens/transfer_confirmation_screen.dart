import 'package:shadcn_flutter/shadcn_flutter.dart';

class TransferConfirmationScreen extends StatelessWidget {
  final double amount;
  final String recipientName;
  final String recipientInitials;
  final Color? recipientColor;
  final String sourceAccount;
  final String date;
  final String reference;
  final String note;
  final String fee;
  final VoidCallback? onDone;
  final VoidCallback? onShareReceipt;

  const TransferConfirmationScreen({
    super.key,
    this.amount = 250.00,
    this.recipientName = 'Sarah Mitchell',
    this.recipientInitials = 'SM',
    this.recipientColor,
    this.sourceAccount = 'Checking ****4829',
    this.date = 'Mar 12, 2026',
    this.reference = 'TXN-2026031247',
    this.note = 'Dinner split',
    this.fee = 'Free',
    this.onDone,
    this.onShareReceipt,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      footers: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: Button(
                  style: ButtonStyle.primary(density: ButtonDensity.comfortable),
                  onPressed: () { onDone?.call(); },
                  child: const Center(child: Text('Done')),
                ),
              ),
              const Gap(8),
              SizedBox(
                width: double.infinity,
                child: Button(
                  style: ButtonStyle.outline(density: ButtonDensity.comfortable),
                  onPressed: () { onShareReceipt?.call(); },
                  child: const Center(child: Text('Share Receipt')),
                ),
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
              const Gap(48),
              _buildSuccessIcon(context, theme),
              const Gap(24),
              _buildTitle(context, theme),
              const Gap(24),
              _buildAmount(context, theme),
              const Gap(8),
              PrimaryBadge(child: const Text('Completed')),
              const Gap(32),
              _buildDetails(context, theme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessIcon(BuildContext context, ThemeData theme) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: theme.colorScheme.secondary,
        shape: BoxShape.circle,
      ),
      child: Icon(
        LucideIcons.check,
        size: 40,
        color: theme.colorScheme.chart2,
      ),
    );
  }

  Widget _buildTitle(BuildContext context, ThemeData theme) {
    return Column(
      children: [
        const Text(
          'Transfer Successful',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
        ),
        const Gap(4),
        Text(
          'Your money is on its way',
          style: TextStyle(
            fontSize: 14,
            color: theme.colorScheme.mutedForeground,
          ),
        ),
      ],
    );
  }

  Widget _buildAmount(BuildContext context, ThemeData theme) {
    return Text(
      '\$${amount.toStringAsFixed(2)}',
      style: const TextStyle(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        letterSpacing: -1,
      ),
    );
  }

  Widget _buildDetails(BuildContext context, ThemeData theme) {
    final color = recipientColor ?? theme.colorScheme.chart3;

    return Card(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _detailRow(
            context,
            theme,
            'To',
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Avatar(
                  initials: recipientInitials,
                  backgroundColor: color,
                  size: 24,
                ),
                const Gap(8),
                Text(
                  recipientName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          _detailRow(context, theme, 'From', Text(
            sourceAccount,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          )),
          const Divider(),
          _detailRow(context, theme, 'Date', Text(
            date,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          )),
          const Divider(),
          _detailRow(context, theme, 'Reference', Text(
            reference,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              fontFamily: 'GeistMono',
            ),
          )),
          const Divider(),
          _detailRow(context, theme, 'Note', Text(
            note,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          )),
          const Divider(),
          _detailRow(context, theme, 'Fee', Text(
            fee,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: theme.colorScheme.chart2,
            ),
          )),
        ],
      ),
    );
  }

  Widget _detailRow(
    BuildContext context,
    ThemeData theme,
    String label,
    Widget value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: theme.colorScheme.mutedForeground,
            ),
          ),
          value,
        ],
      ),
    );
  }
}
