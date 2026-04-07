import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_colors.dart';
import '../widgets/driver_card.dart';

class DriversManagementScreen extends StatelessWidget {
  const DriversManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Mock data based on HTML design
    final drivers = [
      {
        'name': 'Suresh Kumar',
        'status': 'Available',
        'statusBgColor': AppColors.secondaryContainer,
        'statusColor': AppColors.onSecondaryContainer,
        'phone': '+91 98765 43210',
        'metric1': '4.9',
        'metric1Icon': Icons.star,
        'metric2': 'KA-01-MD-9921',
        'accentStripColor': AppColors.secondary,
        'isOffline': false,
      },
      {
        'name': 'Rahul Verma',
        'status': 'On-Trip',
        'statusBgColor': AppColors.tertiaryContainer,
        'statusColor': AppColors.onTertiaryContainer,
        'phone': '+91 98223 11456',
        'metric1': '14m left',
        'metric1Icon': Icons.schedule,
        'metric2': 'MH-12-PQ-4456',
        'accentStripColor': AppColors.tertiary,
        'isOffline': false,
      },
      {
        'name': 'Anjali Singh',
        'status': 'Offline',
        'statusBgColor': AppColors.surfaceVariant,
        'statusColor': AppColors.onSurfaceVariant,
        'phone': '+91 97712 33455',
        'metric1': 'Last seen 2h ago',
        'metric1Icon': Icons.history, // Instead of last seen icon just an icon
        'metric2': '', // Doesn't have one
        'accentStripColor': AppColors.outlineVariant,
        'isOffline': true,
      },
      {
        'name': 'Prakash Raj',
        'status': 'Available',
        'statusBgColor': AppColors.secondaryContainer,
        'statusColor': AppColors.onSecondaryContainer,
        'phone': '+91 99001 22334',
        'metric1': '4.7',
        'metric1Icon': Icons.star,
        'metric2': 'TN-02-KJ-1100',
        'accentStripColor': AppColors.secondary,
        'isOffline': false,
      },
    ];

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 20,
          left: 24,
          right: 24,
          bottom: 120, // space for bottom nav
        ),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Drivers Management',
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '8 Drivers currently active across regions',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color:
                          AppColors.onPrimaryContainer, // Not exact but close
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Availability Toggle
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'FLEET STATUS',
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontSize: 10,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Online/Offline Availability',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Switch(
                  value: true,
                  onChanged: (val) {},
                  activeThumbColor: AppColors.onPrimary,
                  activeTrackColor: AppColors.secondary,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ...drivers.map(
            (d) => DriverCard(
              name: d['name'] as String,
              status: d['status'] as String,
              statusBgColor: d['statusBgColor'] as Color,
              statusColor: d['statusColor'] as Color,
              phone: d['phone'] as String,
              metric1: d['metric1'] as String,
              metric1Icon: d['metric1Icon'] as IconData,
              metric2: d['metric2'] as String,
              accentStripColor: d['accentStripColor'] as Color,
              isOffline: d['isOffline'] as bool,
              onTap: () {
                // Hardcoding an ID for demo purposes
                context.go('/drivers/d123');
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 90.0),
        child: FloatingActionButton.extended(
          onPressed: () {
            context.go('/drivers/add');
          },
          icon: const Icon(Icons.person_add),
          label: const Text(
            'Add New Driver',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
