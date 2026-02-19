import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/theme/app_theme.dart';
import 'providers/system_stats_provider.dart';
import 'package:disk_space_2/disk_space_2.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  double _diskUsedGB = 0;
  double _diskTotalGB = 0;

  @override
  void initState() {
    super.initState();
    _loadDiskInfo();
  }

  Future<void> _loadDiskInfo() async {
    try {
      final total = await DiskSpace.getTotalDiskSpace;
      final free = await DiskSpace.getFreeDiskSpace;
      if (mounted) {
        setState(() {
          _diskTotalGB = (total ?? 0) / 1024;
          _diskUsedGB = _diskTotalGB - ((free ?? 0) / 1024);
        });
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final statsAsync = ref.watch(systemStatsProvider);
    final ramHistory = ref.watch(ramHistoryProvider);

    // Update history on new stats
    statsAsync.whenData((stats) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(ramHistoryProvider.notifier).addSample(stats.ramPercent);
      });
    });

    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dashboard',
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Monitoring performa sistem secara real-time',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.accentGreen.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppTheme.accentGreen.withOpacity(0.4),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.circle, size: 8, color: AppTheme.accentGreen),
                      SizedBox(width: 6),
                      Text(
                        'Live',
                        style: TextStyle(
                          color: AppTheme.accentGreen,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),

            // Stat cards
            statsAsync.when(
              loading: () => const _LoadingCards(),
              error: (e, _) => _ErrorCard(message: e.toString()),
              data:
                  (stats) => _StatCardsRow(
                    stats: stats,
                    diskUsedGB: _diskUsedGB,
                    diskTotalGB: _diskTotalGB,
                  ),
            ),

            const SizedBox(height: 24),

            // Charts section
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // RAM Chart
                Expanded(
                  flex: 3,
                  child: _ChartCard(
                    title: 'RAM Usage',
                    subtitle: 'History 60 detik terakhir',
                    color: AppTheme.accent,
                    history: ramHistory,
                    unit: '%',
                  ),
                ),
                const SizedBox(width: 16),

                // System info panel
                Expanded(
                  flex: 2,
                  child: statsAsync.when(
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                    data: (stats) => _SystemInfoCard(stats: stats),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCardsRow extends StatelessWidget {
  const _StatCardsRow({
    required this.stats,
    required this.diskUsedGB,
    required this.diskTotalGB,
  });
  final dynamic stats;
  final double diskUsedGB;
  final double diskTotalGB;

  @override
  Widget build(BuildContext context) {
    final diskPercent =
        diskTotalGB > 0 ? (diskUsedGB / diskTotalGB * 100) : 0.0;

    return Row(
      children: [
        Expanded(
          child: _StatCard(
            title: 'RAM',
            icon: Icons.memory,
            iconColor: AppTheme.accent,
            value: '${stats.ramUsedGB.toStringAsFixed(1)} GB',
            subtitle: 'dari ${stats.ramTotalGB.toStringAsFixed(1)} GB',
            percent: stats.ramPercent,
            barColor:
                stats.ramPercent > 80 ? AppTheme.accentRed : AppTheme.accent,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _StatCard(
            title: 'Storage',
            icon: Icons.storage_outlined,
            iconColor: AppTheme.accentOrange,
            value: '${diskUsedGB.toStringAsFixed(1)} GB',
            subtitle: 'dari ${diskTotalGB.toStringAsFixed(1)} GB',
            percent: diskPercent.toDouble(),
            barColor:
                diskPercent > 80 ? AppTheme.accentRed : AppTheme.accentOrange,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _InfoCard(
            title: 'Sistem Operasi',
            icon: Icons.computer_outlined,
            iconColor: AppTheme.accentGreen,
            primary: stats.osName,
            secondary: stats.kernelVersion,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.subtitle,
    required this.percent,
    required this.barColor,
  });

  final String title;
  final IconData icon;
  final Color iconColor;
  final String value;
  final String subtitle;
  final double percent;
  final Color barColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: iconColor),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 13,
                ),
              ),
              const Spacer(),
              Text(
                '${percent.toStringAsFixed(0)}%',
                style: TextStyle(
                  color: barColor,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 28,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: (percent / 100).clamp(0.0, 1.0),
              backgroundColor: AppTheme.borderColor,
              valueColor: AlwaysStoppedAnimation<Color>(barColor),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.primary,
    required this.secondary,
  });

  final String title;
  final IconData icon;
  final Color iconColor;
  final String primary;
  final String secondary;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: iconColor),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            primary,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            secondary,
            style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ChartCard extends StatelessWidget {
  const _ChartCard({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.history,
    required this.unit,
  });

  final String title;
  final String subtitle;
  final Color color;
  final List<double> history;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final spots =
        history
            .asMap()
            .entries
            .map((e) => FlSpot(e.key.toDouble(), e.value))
            .toList();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                subtitle,
                style: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 180,
            child: LineChart(
              LineChartData(
                minY: 0,
                maxY: 100,
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 25,
                  getDrawingHorizontalLine:
                      (_) =>
                          FlLine(color: AppTheme.borderColor, strokeWidth: 1),
                ),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 36,
                      getTitlesWidget:
                          (val, _) => Text(
                            '${val.toInt()}$unit',
                            style: const TextStyle(
                              color: AppTheme.textMuted,
                              fontSize: 10,
                            ),
                          ),
                    ),
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    color: color,
                    barWidth: 2,
                    dotData: FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      color: color.withOpacity(0.1),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SystemInfoCard extends StatelessWidget {
  const _SystemInfoCard({required this.stats});
  final dynamic stats;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Info Sistem',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          _InfoRow(
            label: 'Hostname',
            value: stats.hostName,
            icon: Icons.computer,
          ),
          _InfoRow(
            label: 'OS',
            value: stats.osName,
            icon: Icons.laptop_windows_outlined,
          ),
          _InfoRow(
            label: 'Kernel',
            value:
                stats.kernelVersion.length > 20
                    ? '${stats.kernelVersion.substring(0, 20)}...'
                    : stats.kernelVersion,
            icon: Icons.terminal_outlined,
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    required this.icon,
  });
  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(icon, size: 15, color: AppTheme.textMuted),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: AppTheme.textMuted, fontSize: 11),
              ),
              Text(
                value,
                style: const TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LoadingCards extends StatelessWidget {
  const _LoadingCards();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(40),
        child: CircularProgressIndicator(color: AppTheme.accent),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.accentRed.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.accentRed.withOpacity(0.4)),
      ),
      child: Text(
        'Error: $message',
        style: const TextStyle(color: AppTheme.accentRed),
      ),
    );
  }
}
