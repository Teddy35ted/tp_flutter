import 'package:flutter/material.dart';
import '../widgets/service_screen_base.dart';
import '../widgets/network_selector.dart';

/// Écran de paiement de factures via code USSD
class BillPaymentScreen extends StatelessWidget {
  const BillPaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ServiceScreen(
      title: 'Paiement Factures',
      icon: Icons.receipt_long_rounded,
      color: Color(0xFF9333EA),
      ussdCodes: {Network.moov: '*155*4#', Network.yas: '*145*5#'},
    );
  }
}
