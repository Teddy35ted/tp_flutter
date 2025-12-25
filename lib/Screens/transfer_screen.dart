import 'package:flutter/material.dart';
import '../widgets/service_screen_base.dart';
import '../widgets/network_selector.dart';

/// Écran de transfert d'argent via code USSD
class TransferScreen extends StatelessWidget {
  const TransferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ServiceScreen(
      title: 'Transfert',
      icon: Icons.send_rounded,
      color: Colors.blue,
      ussdCodes: {Network.moov: '*155*1*1#', Network.yas: '*145*1*1#'},
    );
  }
}
