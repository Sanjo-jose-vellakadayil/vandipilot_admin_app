import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_colors.dart';
import '../widgets/booking_item_card.dart';

class BookingsManagementScreen extends StatelessWidget {
  const BookingsManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 20,
          left: 24,
          right: 24,
          bottom: 120, // space for bottom nav
        ),
        children: [
          // Hero Metric
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "TODAY'S LOAD",
                style: theme.textTheme.labelMedium?.copyWith(
                  fontSize: 10,
                  color: AppColors.onPrimaryContainer,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '24',
                    style: theme.textTheme.displayLarge?.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Active Bookings',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppColors.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Search & Filter
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search by customer name',
                    prefixIcon: const Icon(
                      Icons.search,
                      color: AppColors.onSurfaceVariant,
                    ),
                    fillColor: AppColors.surfaceContainerLowest,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.calendar_month,
                    color: AppColors.primary,
                  ),
                  onPressed: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Segmented Control
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'Pending',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    alignment: Alignment.center,
                    child: Text(
                      'Assigned',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    alignment: Alignment.center,
                    child: Text(
                      'Completed',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Booking Items
          BookingItemCard(
            customerName: 'John Doe',
            badgeText: 'Urgent',
            badgeBgColor: AppColors.secondaryContainer,
            badgeTextColor: AppColors.onSecondaryContainer,
            accentStripColor: AppColors.secondary,
            routeText: 'Bandra -> Airport',
            timeText: '4:00 PM',
            onAssignDriver: () {},
            onTap: () {
              context.push('/bookings/VP-92841-AH');
            },
          ),
          BookingItemCard(
            customerName: 'Sarah Jenkins',
            badgeText: 'Scheduled',
            badgeBgColor: AppColors.surfaceContainerHigh,
            badgeTextColor: AppColors.onSurfaceVariant,
            accentStripColor: AppColors.secondary,
            routeText: 'Colaba -> Worli',
            timeText: '6:30 PM',
            onAssignDriver: () {},
            onTap: () {
              context.push('/bookings/VP-92842-SJ');
            },
          ),
          BookingItemCard(
            customerName: 'Robert Chen',
            badgeText: '',
            badgeBgColor: Colors.transparent,
            badgeTextColor: Colors.transparent,
            accentStripColor: AppColors.outlineVariant,
            routeText: 'Juhu -> Versova',
            timeText: '09:15 AM',
            isLowerPriority: true,
            onAssignDriver: () {},
            onTap: () {
              context.push('/bookings/VP-92843-RC');
            },
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 90),
        child: FloatingActionButton(
          onPressed: () {
            context.push('/bookings/add');
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
