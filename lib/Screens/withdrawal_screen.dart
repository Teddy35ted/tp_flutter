import 'package:flutter/material.dart';
import '../widgets/service_screen_base.dart';
import '../widgets/network_selector.dart';

/// Écran de retrait d'argent via code USSD
class WithdrawalScreen extends StatelessWidget {
  const WithdrawalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ServiceScreen(
      title: 'Retrait',
      icon: Icons.money_rounded,
      color: Color(0xFF00CC66),
      ussdCodes: {Network.moov: '*155*5*1#', Network.yas: '*145*2#'},
    );
  }
}
