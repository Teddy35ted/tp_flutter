import 'package:flutter/material.dart';
import '../widgets/service_screen_base.dart';
import '../widgets/network_selector.dart';

/// Écran d'achat de crédit via code USSD
class CreditScreen extends StatelessWidget {
  const CreditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ServiceScreen(
      title: 'Achat Crédit',
      icon: Icons.phone_android_rounded,
      color: Color(0xFFFF8C00),
      ussdCodes: {Network.moov: '*155*3*1#', Network.yas: '*145*3*1#'},
    );
  }
}
