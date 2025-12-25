import 'package:flutter/material.dart';
import '../widgets/service_screen_base.dart';
import '../widgets/network_selector.dart';

/// Écran de consultation du solde via code USSD
class BalanceScreen extends StatelessWidget {
  const BalanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ServiceScreen(
      title: 'Consulter Solde',
      icon: Icons.account_balance_wallet_rounded,
      color: Color(0xFF0EA5E9),
      ussdCodes: {Network.moov: '*101#', Network.yas: '*909*0#'},
    );
  }
}
