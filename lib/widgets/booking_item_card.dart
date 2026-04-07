import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class BookingItemCard extends StatelessWidget {
  final String customerName;
  final String badgeText;
  final Color badgeBgColor;
  final Color badgeTextColor;
  final Color accentStripColor;
  final String routeText;
  final String timeText;
  final bool isLowerPriority;
  final VoidCallback onAssignDriver;
  final VoidCallback? onTap;

  const BookingItemCard({
    super.key,
    required this.customerName,
    required this.badgeText,
    required this.badgeBgColor,
    required this.badgeTextColor,
    required this.accentStripColor,
    required this.routeText,
    required this.timeText,
    required this.onAssignDriver,
    this.onTap,
    this.isLowerPriority = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Bookings Item 1 (Urgent/Scheduled)
    Widget card = Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isLowerPriority
            ? AppColors.surfaceContainerLowest.withValues(alpha: 0.7)
            : AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: isLowerPriority ? 0.02 : 0.04),
            blurRadius: 24,
            offset: const Offset(0, 8),
          )
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 4,
              color: accentStripColor,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'CUSTOMER',
                              style: theme.textTheme.labelMedium?.copyWith(
                                fontSize: 10,
                                letterSpacing: 1.5,
                                color: AppColors.onPrimaryContainer,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              customerName,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                        if (badgeText.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: badgeBgColor,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              badgeText.toUpperCase(),
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: badgeTextColor,
                                fontSize: 10,
                              ),
                            ),
                          )
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.route, size: 18, color: AppColors.onPrimaryContainer),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Route',
                                      style: theme.textTheme.labelMedium?.copyWith(
                                        fontSize: 10,
                                        color: AppColors.onPrimaryContainer,
                                      ),
                                    ),
                                    Text(
                                      routeText,
                                      style: theme.textTheme.bodyMedium?.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.schedule, size: 18, color: AppColors.onPrimaryContainer),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Time',
                                      style: theme.textTheme.labelMedium?.copyWith(
                                        fontSize: 10,
                                        color: AppColors.onPrimaryContainer,
                                      ),
                                    ),
                                    Text(
                                      timeText,
                                      style: theme.textTheme.bodyMedium?.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isLowerPriority ? AppColors.surfaceContainerHigh : AppColors.primary,
                          foregroundColor: isLowerPriority ? AppColors.onSurface : AppColors.onPrimary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: onAssignDriver,
                        icon: Icon(Icons.person_add, color: isLowerPriority ? AppColors.secondary : AppColors.secondary),
                        label: const Text('Assign Driver', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: card,
      );
    }
    return card;
  }
}

