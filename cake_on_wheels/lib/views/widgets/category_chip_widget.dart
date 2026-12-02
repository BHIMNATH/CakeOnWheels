import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class CategoryChipWidget extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryChipWidget({
    super.key,
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Circular Icon Card
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? AppTheme.primaryEmerald
                    : const Color(0xFF1B402C),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppTheme.primaryEmerald.withAlpha(120),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        )
                      ]
                    : [],
                border: Border.all(
                  color: isSelected
                      ? AppTheme.primaryEmerald
                      : Colors.white.withAlpha(20),
                  width: 2,
                ),
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.black : Colors.white70,
                size: 26,
              ),
            ),
            const SizedBox(height: 8),
            // Title Label
            Text(
              label,
              style: TextStyle(
                color: isSelected ? AppTheme.primaryEmerald : Colors.white70,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
