import 'package:shadcn_flutter/shadcn_flutter.dart';

class Contact {
  final String name;
  final String initials;
  final String handle;
  final Color? color;

  const Contact({
    required this.name,
    required this.initials,
    required this.handle,
    this.color,
  });
}

class SendMoneyScreen extends StatelessWidget {
  final Contact recipient;
  final double amount;
  final String note;
  final String sourceAccount;
  final double sourceBalance;
  final List<Contact> recentContacts;
  final VoidCallback? onBack;
  final VoidCallback? onSend;

  const SendMoneyScreen({
    super.key,
    this.recipient = const Contact(
      name: 'Sarah Mitchell',
      initials: 'SM',
      handle: '@sarah.mitchell',
    ),
    this.amount = 250,
    this.note = 'Dinner split',
    this.sourceAccount = 'Checking Account',
    this.sourceBalance = 18240.50,
    this.recentContacts = const [
      Contact(name: 'Sarah M.', initials: 'SM', handle: '@sarah'),
      Contact(name: 'John D.', initials: 'JD', handle: '@john'),
      Contact(name: 'Emma W.', initials: 'EW', handle: '@emma'),
      Contact(name: 'Mike K.', initials: 'MK', handle: '@mike'),
      Contact(name: 'Lisa R.', initials: 'LR', handle: '@lisa'),
    ],
    this.onBack,
    this.onSend,
  });

  String _formatCurrency(double value) {
    final parts = value.toStringAsFixed(2).split('.');
    final intPart = parts[0];
    final decPart = parts[1];
    final buffer = StringBuffer();
    for (int i = 0; i < intPart.length; i++) {
      if (i > 0 && (intPart.length - i) % 3 == 0) buffer.write(',');
      buffer.write(intPart[i]);
    }
    return '\$$buffer.$decPart';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      headers: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Button(
                style: ButtonStyle.ghost(density: ButtonDensity.compact),
                onPressed: () { onBack?.call(); },
                child: const Icon(LucideIcons.arrowLeft),
              ),
              const Text(
                'Send Money',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 40),
            ],
          ),
        ),
      ],
      footers: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          child: SizedBox(
            width: double.infinity,
            child: Button(
              style: ButtonStyle.primary(density: ButtonDensity.comfortable),
              onPressed: () { onSend?.call(); },
              child: Center(
                child: Text('Send ${_formatCurrency(amount)}'),
              ),
            ),
          ),
        ),
      ],
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRecipient(context, theme),
            const Gap(16),
            _buildRecentContacts(context, theme),
            const Gap(24),
            _buildAmountDisplay(context, theme),
            const Gap(24),
            _buildNoteField(context, theme),
            const Gap(16),
            _buildSourceAccount(context, theme),
          ],
        ),
      ),
    );
  }

  Widget _buildRecipient(BuildContext context, ThemeData theme) {
    final recipientAvatarColor = recipient.color ?? theme.colorScheme.chart3;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'TO',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: theme.colorScheme.mutedForeground,
              letterSpacing: 0.5,
            ),
          ),
          const Gap(8),
          Card(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Avatar(
                  initials: recipient.initials,
                  backgroundColor: recipientAvatarColor,
                ),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        recipient.name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        recipient.handle,
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.colorScheme.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  child: Text(
                    'Change',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentContacts(BuildContext context, ThemeData theme) {
    final chartColors = [
      theme.colorScheme.chart1,
      theme.colorScheme.chart2,
      theme.colorScheme.chart3,
      theme.colorScheme.chart4,
      theme.colorScheme.chart5,
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'RECENT',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: theme.colorScheme.mutedForeground,
              letterSpacing: 0.5,
            ),
          ),
          const Gap(12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: recentContacts.asMap().entries.map((entry) {
                final index = entry.key;
                final contact = entry.value;
                final avatarColor = contact.color ?? chartColors[index % chartColors.length];
                return Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Column(
                    children: [
                      Avatar(
                        initials: contact.initials,
                        backgroundColor: avatarColor,
                        size: 48,
                      ),
                      const Gap(6),
                      Text(
                        contact.name,
                        style: TextStyle(
                          fontSize: 11,
                          color: theme.colorScheme.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmountDisplay(BuildContext context, ThemeData theme) {
    return Column(
      children: [
        Center(
          child: Text(
            '\$${amount.toStringAsFixed(0)}',
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.w700,
              letterSpacing: -1,
            ),
          ),
        ),
        const Gap(8),
        Center(
          child: Text(
            'Available: ${_formatCurrency(sourceBalance)}',
            style: TextStyle(
              fontSize: 14,
              color: theme.colorScheme.mutedForeground,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNoteField(BuildContext context, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'NOTE',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: theme.colorScheme.mutedForeground,
              letterSpacing: 0.5,
            ),
          ),
          const Gap(8),
          TextField(
            placeholder: const Text("What's this for?"),
            initialValue: note,
          ),
        ],
      ),
    );
  }

  Widget _buildSourceAccount(BuildContext context, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'FROM',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: theme.colorScheme.mutedForeground,
              letterSpacing: 0.5,
            ),
          ),
          const Gap(8),
          Card(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Text(
                      'V',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.primaryForeground,
                      ),
                    ),
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        sourceAccount,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        _formatCurrency(sourceBalance),
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.colorScheme.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  LucideIcons.chevronDown,
                  size: 16,
                  color: theme.colorScheme.mutedForeground,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
