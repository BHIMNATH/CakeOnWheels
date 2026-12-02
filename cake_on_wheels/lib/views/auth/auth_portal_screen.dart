import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state_provider.dart';
import '../../core/theme/app_theme.dart';

class AuthPortalScreen extends StatelessWidget {
  const AuthPortalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateProvider>(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Account & Portals', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Header Profile Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryBerry, AppTheme.secondaryGold],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 30, color: AppTheme.primaryBerry),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appState.userName,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Current Mode: ${appState.userRole.toUpperCase()}',
                          style: const TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
            Text('Switch Platform Portal', style: theme.textTheme.titleLarge?.copyWith(fontSize: 18)),
            const SizedBox(height: 12),

            _buildPortalCard(
              context,
              title: 'Buyer Portal',
              subtitle: 'Browse cakes, track live orders, view saved addresses',
              icon: Icons.shopping_bag_outlined,
              role: 'buyer',
              isActive: appState.userRole == 'buyer',
              onSelect: () => appState.setUserRole('buyer'),
            ),

            _buildPortalCard(
              context,
              title: 'Baker / Seller Portal',
              subtitle: 'Manage bakery inventory, view incoming orders, earnings',
              icon: Icons.store_outlined,
              role: 'seller',
              isActive: appState.userRole == 'seller',
              onSelect: () => appState.setUserRole('seller'),
            ),

            _buildPortalCard(
              context,
              title: 'Admin Portal',
              subtitle: 'System metrics, baker verification, platform settings',
              icon: Icons.admin_panel_settings_outlined,
              role: 'admin',
              isActive: appState.userRole == 'admin',
              onSelect: () => appState.setUserRole('admin'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPortalCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required String role,
    required bool isActive,
    required VoidCallback onSelect,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.bgCardDark : AppTheme.bgCardLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isActive ? AppTheme.primaryBerry : (isDark ? AppTheme.bgCardBorderDark : AppTheme.bgCardBorderLight),
          width: isActive ? 2 : 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          leading: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isActive ? AppTheme.primaryBerry : AppTheme.primaryBerry.withAlpha(30),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: isActive ? Colors.white : AppTheme.primaryBerry),
          ),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
          trailing: isActive
              ? const Icon(Icons.check_circle, color: AppTheme.primaryBerry)
              : const Icon(Icons.chevron_right, size: 18),
          onTap: onSelect,
        ),
      ),
    );
  }
}
