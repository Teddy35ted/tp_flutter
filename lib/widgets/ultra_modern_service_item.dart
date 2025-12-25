import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Widget ultra-moderne pour afficher un service - Design minimaliste
class UltraModernServiceItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final int index;

  const UltraModernServiceItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.index = 0,
  });

  @override
  State<UltraModernServiceItem> createState() => _UltraModernServiceItemState();
}

class _UltraModernServiceItemState extends State<UltraModernServiceItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.96,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _glowAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _getGradientColor1() {
    final colors = [
      AppTheme.primaryCyan,
      AppTheme.primaryGreen,
      AppTheme.cyanDark,
      AppTheme.greenDark,
      AppTheme.primaryCyan,
      AppTheme.primaryGreen,
    ];
    return colors[widget.index % colors.length];
  }

  Color _getGradientColor2() {
    final colors = [
      AppTheme.primaryGreen,
      AppTheme.cyanLight,
      AppTheme.primaryCyan,
      AppTheme.greenLight,
      AppTheme.primaryGreen,
      AppTheme.cyanLight,
    ];
    return colors[widget.index % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: _getGradientColor1().withOpacity(
                      0.1 + (_glowAnimation.value * 0.15),
                    ),
                    blurRadius: 15 + (_glowAnimation.value * 10),
                    offset: const Offset(0, 4),
                    spreadRadius: _glowAnimation.value * 2,
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Icône avec gradient animé
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [_getGradientColor1(), _getGradientColor2()],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: _getGradientColor1().withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(widget.icon, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 16),
                  // Texte
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.title,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A2B3C),
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.subtitle,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Flèche
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          _getGradientColor1().withOpacity(0.1),
                          _getGradientColor2().withOpacity(0.1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 16,
                      color: _getGradientColor1(),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
