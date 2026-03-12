import 'package:shadcn_flutter/shadcn_flutter.dart';

import 'screens/screens.dart';

class AppShell extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onDarkModeChanged;
  final VoidCallback onSignOut;

  const AppShell({
    super.key,
    required this.isDarkMode,
    required this.onDarkModeChanged,
    required this.onSignOut,
  });

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentTabIndex = 0;

  void _onNavTap(int index) {
    setState(() => _currentTabIndex = index);
  }

  void _onSendPressed() {
    setState(() => _currentTabIndex = 2);
  }

  void _onSeeAllTransactions() {
    setState(() => _currentTabIndex = 1);
  }

  void _onSendMoney() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => TransferConfirmationScreen(
          onDone: () {
            Navigator.of(context).pop();
            setState(() => _currentTabIndex = 0);
          },
          onShareReceipt: () {},
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _buildTab(_currentTabIndex);
  }

  Widget _buildTab(int index) {
    switch (index) {
      case 0:
        return DashboardScreen(
          selectedNavIndex: 0,
          onNavTap: _onNavTap,
          onSendPressed: _onSendPressed,
          onSeeAllTransactions: _onSeeAllTransactions,
        );
      case 1:
        return AccountDetailScreen(
          selectedNavIndex: 1,
          onNavTap: _onNavTap,
          onSendPressed: _onSendPressed,
          onBack: () => _onNavTap(0),
        );
      case 2:
        return SendMoneyScreen(
          onSend: _onSendMoney,
          onBack: () => _onNavTap(0),
        );
      case 3:
        return BudgetScreen(
          selectedNavIndex: 3,
          onNavTap: _onNavTap,
        );
      case 4:
        return SettingsScreen(
          selectedNavIndex: 4,
          onNavTap: _onNavTap,
          onSignOut: widget.onSignOut,
          isDarkMode: widget.isDarkMode,
          onDarkModeChanged: widget.onDarkModeChanged,
          onBack: () => _onNavTap(0),
        );
      default:
        return DashboardScreen(
          selectedNavIndex: 0,
          onNavTap: _onNavTap,
          onSendPressed: _onSendPressed,
          onSeeAllTransactions: _onSeeAllTransactions,
        );
    }
  }
}
