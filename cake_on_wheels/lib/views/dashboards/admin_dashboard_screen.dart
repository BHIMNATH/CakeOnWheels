import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/app_state_provider.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateProvider>(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final verificationList = appState.verificationRequests;
    final driverList = appState.driverOnboardingRequests;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin System Portal', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top System Metrics Row
            Row(
              children: [
                Expanded(child: _buildMetricTile(context, label: 'Platform Revenue', value: '\$14,820', icon: Icons.trending_up, color: Colors.green)),
                const SizedBox(width: 10),
                Expanded(child: _buildMetricTile(context, label: 'Active Bakers', value: '38', icon: Icons.storefront, color: AppTheme.secondaryGold)),
                const SizedBox(width: 10),
                Expanded(child: _buildMetricTile(context, label: 'System Cakes', value: '${appState.cakes.length}', icon: Icons.cake, color: AppTheme.primaryBerry)),
              ],
            ),

            const SizedBox(height: 28),
            // Section 1: Platform Controls & Configuration
            Text('Platform System Controls', style: theme.textTheme.titleLarge?.copyWith(fontSize: 18)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? AppTheme.bgCardDark : AppTheme.bgCardLight,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: isDark ? AppTheme.bgCardBorderDark : AppTheme.bgCardBorderLight),
              ),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Free Delivery Promotion', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    subtitle: const Text('Waive delivery fee for all buyers platform-wide'),
                    value: appState.freeDeliveryPromo,
                    activeThumbColor: AppTheme.primaryBerry,
                    onChanged: (_) => appState.toggleFreeDeliveryPromo(),
                  ),
                  const Divider(),
                  SwitchListTile(
                    title: const Text('Demand Surge Pricing', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    subtitle: const Text('Apply 15% peak hour surge for rush hours'),
                    value: appState.surgePricingEnabled,
                    activeColor: AppTheme.secondaryGold,
                    onChanged: (_) => appState.toggleSurgePricing(),
                  ),
                  const Divider(),
                  SwitchListTile(
                    title: const Text('System Maintenance Mode', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    subtitle: const Text('Restrict new orders during server upgrades'),
                    value: appState.maintenanceMode,
                    activeColor: Colors.redAccent,
                    onChanged: (_) => appState.toggleMaintenanceMode(),
                  ),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Baker Platform Commission', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        Text('Current Rate: ${appState.platformCommissionRate.toStringAsFixed(1)}%', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          child: SegmentedButton<double>(
                            segments: const [
                              ButtonSegment(value: 10.0, label: Text('10%')),
                              ButtonSegment(value: 12.5, label: Text('12.5%')),
                              ButtonSegment(value: 15.0, label: Text('15%')),
                            ],
                            selected: {appState.platformCommissionRate},
                            onSelectionChanged: (val) => appState.setCommissionRate(val.first),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),
            // Section 2: Baker Verifications
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Baker Verifications', style: theme.textTheme.titleLarge?.copyWith(fontSize: 18)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBerry.withAlpha(40),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${verificationList.where((v) => v['status'] == 'Pending Review').length} Pending',
                    style: const TextStyle(color: AppTheme.primaryBerry, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: isDark ? AppTheme.bgCardDark : AppTheme.bgCardLight,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: isDark ? AppTheme.bgCardBorderDark : AppTheme.bgCardBorderLight),
              ),
              child: Column(
                children: verificationList.map((item) {
                  final isPending = item['status'] == 'Pending Review';
                  final isApproved = item['status'] == 'Approved';
                  return Column(
                    children: [
                      ListTile(
                        leading: Icon(
                          Icons.verified_user_outlined,
                          color: isApproved ? Colors.green : (isPending ? AppTheme.secondaryGold : Colors.red),
                        ),
                        title: Text(item['name'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('${item['details']} • ${item['status']}'),
                        trailing: isPending
                            ? Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  TextButton(
                                    onPressed: () => appState.updateVerificationStatus(item['id']!, 'Approved'),
                                    child: const Text('Approve', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                                  ),
                                  TextButton(
                                    onPressed: () => appState.updateVerificationStatus(item['id']!, 'Rejected'),
                                    child: const Text('Reject', style: TextStyle(color: Colors.redAccent)),
                                  ),
                                ],
                              )
                            : Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: isApproved ? Colors.green.withAlpha(40) : Colors.red.withAlpha(40),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  item['status'] ?? '',
                                  style: TextStyle(
                                    color: isApproved ? Colors.green : Colors.red,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                      ),
                      if (item != verificationList.last) const Divider(height: 1),
                    ],
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 28),
            // Section 3: Driver Onboarding
            Text('Delivery Partner Onboarding', style: theme.textTheme.titleLarge?.copyWith(fontSize: 18)),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: isDark ? AppTheme.bgCardDark : AppTheme.bgCardLight,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: isDark ? AppTheme.bgCardBorderDark : AppTheme.bgCardBorderLight),
              ),
              child: Column(
                children: driverList.map((driver) {
                  final isPending = driver['status'] == 'Pending Review';
                  final isApproved = driver['status'] == 'Approved';
                  return Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.two_wheeler, color: AppTheme.secondaryGold),
                        title: Text(driver['name'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('${driver['details']} • ${driver['status']}'),
                        trailing: isPending
                            ? Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  TextButton(
                                    onPressed: () => appState.updateDriverStatus(driver['id']!, 'Approved'),
                                    child: const Text('Approve', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                                  ),
                                  TextButton(
                                    onPressed: () => appState.updateDriverStatus(driver['id']!, 'Rejected'),
                                    child: const Text('Reject', style: TextStyle(color: Colors.redAccent)),
                                  ),
                                ],
                              )
                            : Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: isApproved ? Colors.green.withAlpha(40) : Colors.red.withAlpha(40),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  driver['status'] ?? '',
                                  style: TextStyle(
                                    color: isApproved ? Colors.green : Colors.red,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                      ),
                      if (driver != driverList.last) const Divider(height: 1),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricTile(
    BuildContext context, {
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.bgCardDark : AppTheme.bgCardLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? AppTheme.bgCardBorderDark : AppTheme.bgCardBorderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 6),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey), maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
