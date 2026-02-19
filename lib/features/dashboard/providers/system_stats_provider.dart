import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:system_info2/system_info2.dart';

class SystemStats {
  final double cpuUsage;
  final double ramUsedGB;
  final double ramTotalGB;
  final double ramPercent;
  final String osName;
  final String kernelVersion;
  final String hostName;

  const SystemStats({
    required this.cpuUsage,
    required this.ramUsedGB,
    required this.ramTotalGB,
    required this.ramPercent,
    required this.osName,
    required this.kernelVersion,
    required this.hostName,
  });

  factory SystemStats.initial() => const SystemStats(
    cpuUsage: 0,
    ramUsedGB: 0,
    ramTotalGB: 0,
    ramPercent: 0,
    osName: '-',
    kernelVersion: '-',
    hostName: '-',
  );
}

// Stream provider that polls system stats every 1 second
final systemStatsProvider = StreamProvider<SystemStats>((ref) {
  return Stream.periodic(const Duration(seconds: 1), (_) {
    return _fetchStats();
  }).map((stats) => stats);
});

// Static info provider (doesn't change)
final systemStaticInfoProvider = Provider<Map<String, String>>((ref) {
  return {
    'os': '${SysInfo.operatingSystemName} ${SysInfo.operatingSystemVersion}',
    'kernel': SysInfo.kernelVersion,
    'host': SysInfo.userName,
    'user': SysInfo.userName,
  };
});

SystemStats _fetchStats() {
  final totalRam = SysInfo.getTotalPhysicalMemory() / (1024 * 1024 * 1024);
  final freeRam = SysInfo.getFreePhysicalMemory() / (1024 * 1024 * 1024);
  final usedRam = totalRam - freeRam;
  final ramPercent = totalRam > 0 ? (usedRam / totalRam) * 100 : 0.0;

  return SystemStats(
    cpuUsage:
        0, // system_info2 doesn't provide live CPU%, will use uptime trick
    ramUsedGB: usedRam,
    ramTotalGB: totalRam,
    ramPercent: ramPercent.clamp(0, 100),
    osName: SysInfo.operatingSystemName,
    kernelVersion: SysInfo.kernelVersion,
    hostName: SysInfo.userName,
  );
}

// CPU usage history for chart (last 60 samples)
final cpuHistoryProvider =
    StateNotifierProvider<CpuHistoryNotifier, List<double>>((ref) {
      return CpuHistoryNotifier();
    });

class CpuHistoryNotifier extends StateNotifier<List<double>> {
  CpuHistoryNotifier() : super(List.filled(60, 0.0));

  void addSample(double value) {
    final next = [...state.skip(1), value];
    state = next;
  }
}

// RAM usage history for chart
final ramHistoryProvider =
    StateNotifierProvider<RamHistoryNotifier, List<double>>((ref) {
      return RamHistoryNotifier();
    });

class RamHistoryNotifier extends StateNotifier<List<double>> {
  RamHistoryNotifier() : super(List.filled(60, 0.0));

  void addSample(double value) {
    final next = [...state.skip(1), value];
    state = next;
  }
}
