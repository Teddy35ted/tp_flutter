import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';

/// Service pour gérer les codes USSD et appels téléphoniques
class UssdService {
  // Code de base du service Mobile Money (à personnaliser selon l'opérateur)
  static const String _baseServiceCode = '144';

  // Canal pour communiquer avec le code natif Android
  static const MethodChannel _channel = MethodChannel(
    'com.example.flutter_ussd_app/ussd',
  );

  /// Construit un code USSD pour transfert d'argent
  /// Format: *{code}*1*{recipient}*{amount}#
  /// Exemple: *144*1*690123456*5000#
  static String buildTransferCode({
    required String recipient,
    required String amount,
    String? serviceCode,
  }) {
    final code = serviceCode ?? _baseServiceCode;
    return '*$code*1*$recipient*$amount#';
  }

  /// Construit un code USSD pour consulter le solde
  /// Format: *{code}#
  /// Exemple: *144#
  static String buildBalanceCode({String? serviceCode}) {
    final code = serviceCode ?? _baseServiceCode;
    return '*$code#';
  }

  /// Construit un code USSD pour achat de crédit
  /// Format pour soi-même: *{code}*2*{amount}#
  /// Format pour autrui: *{code}*2*{recipient}*{amount}#
  static String buildAirtimeCode({
    required String amount,
    String? recipient,
    String? serviceCode,
  }) {
    final code = serviceCode ?? _baseServiceCode;
    if (recipient == null || recipient.isEmpty) {
      return '*$code*2*$amount#';
    }
    return '*$code*2*$recipient*$amount#';
  }

  /// Vérifie et demande la permission CALL_PHONE
  static Future<bool> checkAndRequestPermissions() async {
    final status = await Permission.phone.status;

    if (status.isGranted) {
      return true;
    }

    if (status.isDenied) {
      final result = await Permission.phone.request();
      return result.isGranted;
    }

    if (status.isPermanentlyDenied) {
      // Ouvre les paramètres de l'app
      await openAppSettings();
      return false;
    }

    return false;
  }

  /// Compose et exécute automatiquement un code USSD
  static Future<bool> dialUssd(String code) async {
    // Vérifier les permissions
    final hasPermission = await checkAndRequestPermissions();
    if (!hasPermission) {
      throw UssdException('Permission CALL_PHONE non accordée');
    }

    try {
      // Appeler le MethodChannel 'directCall' avec le code
      final bool result = await _channel.invokeMethod('directCall', {
        'code': code,
      });
      return result;
    } on PlatformException catch (e) {
      throw UssdException(
        'Erreur lors de la composition du code USSD: ${e.message}',
      );
    } catch (e) {
      throw UssdException('Erreur inattendue: $e');
    }
  }

  /// Passe un appel téléphonique
  static Future<bool> makePhoneCall(String phoneNumber) async {
    // Vérifier les permissions
    final hasPermission = await checkAndRequestPermissions();
    if (!hasPermission) {
      throw UssdException('Permission CALL_PHONE non accordée');
    }

    // Nettoie le numéro (garde uniquement chiffres et +)
    final cleanNumber = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');

    try {
      final bool result = await _channel.invokeMethod('directCall', {
        'code': cleanNumber,
      });
      return result;
    } on PlatformException catch (e) {
      throw UssdException('Erreur lors de l\'appel: ${e.message}');
    } catch (e) {
      throw UssdException('Erreur inattendue: $e');
    }
  }

  /// Valide un code USSD
  /// Le code doit commencer par * et finir par #
  static bool isValidUssdCode(String code) {
    return code.startsWith('*') && code.endsWith('#');
  }

  /// Valide un numéro de téléphone
  /// Au moins 8 chiffres après nettoyage
  static bool isValidPhoneNumber(String number) {
    final cleanNumber = number.replaceAll(RegExp(r'\D'), '');
    return cleanNumber.length >= 8;
  }

  /// Valide un montant
  /// Doit être un entier positif
  static bool isValidAmount(String amount) {
    if (amount.isEmpty) return false;
    final parsed = int.tryParse(amount);
    return parsed != null && parsed > 0;
  }
}

/// Exception personnalisée pour erreurs USSD
class UssdException implements Exception {
  final String message;

  UssdException(this.message);

  @override
  String toString() => message;
}
