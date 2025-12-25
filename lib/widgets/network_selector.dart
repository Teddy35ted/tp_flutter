import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum Network { moov, yas }

class NetworkSelector extends StatelessWidget {
  final Network selectedNetwork;
  final Function(Network) onNetworkChanged;

  const NetworkSelector({
    super.key,
    required this.selectedNetwork,
    required this.onNetworkChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryCyan.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _NetworkButton(
              label: 'Moov Togo',
              icon: Icons.wifi_calling_3_rounded,
              isSelected: selectedNetwork == Network.moov,
              onTap: () => onNetworkChanged(Network.moov),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _NetworkButton(
              label: 'Yas',
              icon: Icons.phone_android_rounded,
              isSelected: selectedNetwork == Network.yas,
              onTap: () => onNetworkChanged(Network.yas),
            ),
          ),
        ],
      ),
    );
  }
}

class _NetworkButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _NetworkButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        decoration: BoxDecoration(
          gradient: isSelected ? AppTheme.primaryGradient : null,
          color: isSelected ? null : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppTheme.primaryCyan.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 22,
              color: isSelected ? Colors.white : Colors.grey[500],
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                  color: isSelected ? Colors.white : Colors.grey[600],
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
