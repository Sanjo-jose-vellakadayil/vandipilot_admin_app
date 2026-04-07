import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/glass_app_bar.dart';

import '../widgets/metric_card.dart';
import '../widgets/trip_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: false,
      appBar: GlassAppBar(
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.secondaryFixed, width: 2),
                color: AppColors.surfaceContainerHigh,
              ),
              child: const Icon(
                Icons.person,
                color: AppColors.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'Fleet Control',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        trailing: IconButton(icon: const Icon(Icons.search), onPressed: () {}),
      ),
      body: ListView(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + kToolbarHeight + 40,
          left: 24,
          right: 24,
          bottom: 120, // space for bottom nav
        ),
        children: [
          _buildSearchAndFilter(theme),
          const SizedBox(height: 32),
          _buildMetricCards(context),
          const SizedBox(height: 48),
          _buildUpcomingTrips(theme),
        ],
      ),
      // floatingActionButton: Padding(
      //   padding: const EdgeInsets.only(bottom: 90),
      //   child: FloatingActionButton(
      //     onPressed: () {},
      //     child: const Icon(Icons.add),
      //   ),
      // ),
    );
  }

  Widget _buildSearchAndFilter(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.02),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: TextField(
            decoration: InputDecoration(
              icon: const Icon(Icons.search, color: AppColors.outline),
              hintText: 'Search trips by customer name...',
              hintStyle: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.outline,
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 20),
            ),
          ),
        ),
        const SizedBox(height: 24),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(
            children: [
              _buildDateCard(theme, 'Today', '24', isActive: true),
              _buildDateCard(theme, 'Mon', '25'),
              _buildDateCard(theme, 'Tue', '26'),
              _buildDateCard(theme, 'Wed', '27'),
              _buildDateCard(theme, 'Thu', '28'),
              const SizedBox(width: 8),
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.calendar_today, size: 20),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDateCard(
    ThemeData theme,
    String label,
    String date, {
    bool isActive = false,
  }) {
    return Container(
      width: 72,
      height: 80,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.primaryContainer
            : AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.1),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label.toUpperCase(),
            style: theme.textTheme.labelMedium?.copyWith(
              color: isActive
                  ? AppColors.onPrimary.withOpacity(0.7)
                  : AppColors.onSurface.withOpacity(0.6),
              fontSize: 10,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            date,
            style: theme.textTheme.titleMedium?.copyWith(
              color: isActive ? AppColors.onPrimary : AppColors.onSurface,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCards(BuildContext context) {
    // If the screen is wide enough, put them in a row, else column
    final isDesktop = MediaQuery.of(context).size.width > 800;

    final cards = [
      const MetricCard(
        title: "TODAY'S TRIPS",
        value: "42",
        icon: Icons.local_shipping,
        accentColor: AppColors.secondaryFixed,
        subtitle: "+12% from yesterday",
        subtitleIcon: Icons.trending_up,
      ),
      const MetricCard(
        title: "PENDING",
        value: "08",
        icon: Icons.pending_actions,
        accentColor: AppColors.error,
        subtitle: "4 requiring action",
      ),
      const MetricCard(
        title: "AVAILABLE DRIVERS",
        value: "15",
        icon: Icons.how_to_reg,
        accentColor: AppColors.secondary,
        subtitle: "Fleet at 82% capacity",
      ),
    ];

    if (isDesktop) {
      return Row(
        children: cards
            .map(
              (c) => Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: c != cards.last ? 24.0 : 0),
                  child: c,
                ),
              ),
            )
            .toList(),
      );
    } else {
      return Column(
        children: cards
            .map(
              (c) => Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: c,
              ),
            )
            .toList(),
      );
    }
  }

  Widget _buildUpcomingTrips(ThemeData theme) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Upcoming Trips',
              style: theme.textTheme.headlineSmall?.copyWith(fontSize: 20),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'View all',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: AppColors.secondary,
                  letterSpacing: 0,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const TripCard(
          driverName: 'Eleanor Fant',
          time: 'Pickup at 14:30 PM',
          pickupLocation: 'Airport Terminal 3',
          dropoffLocation: 'Grand Hyatt Regency, Downtown',
          distance: '12.4 km',
          status: 'Confirmed',
          statusColor: AppColors.onSecondaryContainer,
          statusBgColor: AppColors.secondaryContainer,
        ),
        const TripCard(
          driverName: 'Marcus Holloway',
          time: 'Pickup at 16:15 PM',
          pickupLocation: 'Tech District Hub',
          dropoffLocation: 'North Station Exchange',
          distance: '5.8 km',
          status: 'Urgent',
          statusColor: AppColors.onErrorContainer,
          statusBgColor: AppColors.errorContainer,
        ),
        const TripCard(
          driverName: 'Sarah Jenkins',
          time: 'Pickup at 17:00 PM',
          pickupLocation: 'Westside Plaza',
          dropoffLocation: 'South Industrial Park',
          distance: '21.0 km',
          status: 'Pending',
          statusColor: AppColors.onSurfaceVariant,
          statusBgColor: AppColors.surfaceContainerHighest,
        ),
      ],
    );
  }
}
