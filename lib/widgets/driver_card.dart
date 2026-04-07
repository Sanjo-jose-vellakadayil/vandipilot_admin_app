import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class DriverCard extends StatelessWidget {
  final String name;
  final String status;
  final Color statusBgColor;
  final Color statusColor;
  final String phone;
  final String metric1;
  final IconData metric1Icon;
  final String metric2;
  final Color accentStripColor;
  final bool isOffline;
  final VoidCallback? onTap;

  const DriverCard({
    super.key,
    required this.name,
    required this.status,
    required this.statusBgColor,
    required this.statusColor,
    required this.phone,
    required this.metric1,
    required this.metric1Icon,
    required this.metric2,
    required this.accentStripColor,
    this.isOffline = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Opacity(
      opacity: isOffline ? 0.8 : 1.0,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.04), // Fix another opacity while we're at it
                blurRadius: 8,
                offset: const Offset(0, 4),
              )
            ]
          ),
        clipBehavior: Clip.antiAlias,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!isOffline)
                Container(
                  width: 4,
                  color: accentStripColor,
                ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(56),
                        ),
                        child: const Icon(Icons.account_circle, size: 36, color: AppColors.outline),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    name,
                                    style: theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.onPrimaryFixed,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: statusBgColor,
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  child: Text(
                                    status.toUpperCase(),
                                    style: theme.textTheme.labelMedium?.copyWith(
                                      color: statusColor,
                                      fontSize: 10,
                                    ),
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.call, size: 16, color: AppColors.onSurfaceVariant),
                                const SizedBox(width: 4),
                                Text(
                                  phone,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: AppColors.onSurfaceVariant,
                                    fontWeight: FontWeight.w500,
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(metric1Icon, size: 14, color: AppColors.outline),
                                const SizedBox(width: 4),
                                Text(
                                  metric1,
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: AppColors.outline,
                                    fontSize: 10,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Text(
                                  metric2,
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: AppColors.outline,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
       ),
      ),
    );
  }
}
