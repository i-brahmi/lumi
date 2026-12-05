import 'package:lume/features/device_setup/presentation/models/discovered_device.dart';

enum SessionPhase { disconnected, collecting, ready }

enum SampleMarkerStatus { notTested, detected, notDetected, inconclusive }

class DeviceSessionState {
  const DeviceSessionState({
    this.phase = SessionPhase.disconnected,
    this.connectedDevice,
    this.remainingSeconds = 0,
    this.totalCollectionSeconds = 5,
    this.sessionCount = 0,
    this.lastSessionAt,
    this.heartRateBpm = 128,
    this.heartRateSeries = _defaultHeartRateSeries,
    this.heartRateTimes = _defaultHeartRateTimes,
    this.temperatureC = 36.8,
    this.breathingRpm = 34,
    this.salivaryPh = 6.9,
    this.rsv = SampleMarkerStatus.notTested,
    this.influenza = SampleMarkerStatus.notTested,
    this.covid19 = SampleMarkerStatus.notTested,
    this.strep = SampleMarkerStatus.notTested,
    this.crp = SampleMarkerStatus.notTested,
    this.cytokines = SampleMarkerStatus.notTested,
  });

  static const List<double> _defaultHeartRateSeries = [
    118,
    122,
    120,
    127,
    126,
    132,
    125,
    127,
    123,
    131,
    128,
    129,
    127,
  ];

  static const List<String> _defaultHeartRateTimes = [
    '9:14',
    '9:18',
    '9:22',
    '9:26',
  ];

  final SessionPhase phase;
  final DiscoveredDevice? connectedDevice;
  final int remainingSeconds;
  final int totalCollectionSeconds;
  final int sessionCount;
  final DateTime? lastSessionAt;

  final int heartRateBpm;
  final List<double> heartRateSeries;
  final List<String> heartRateTimes;
  final double temperatureC;
  final int breathingRpm;
  final double salivaryPh;

  final SampleMarkerStatus rsv;
  final SampleMarkerStatus influenza;
  final SampleMarkerStatus covid19;
  final SampleMarkerStatus strep;
  final SampleMarkerStatus crp;
  final SampleMarkerStatus cytokines;

  bool get isConnected => phase != SessionPhase.disconnected;
  bool get isCollecting => phase == SessionPhase.collecting;
  bool get hasResults => phase == SessionPhase.ready;

  double get collectionProgress {
    if (totalCollectionSeconds <= 0) return 0;
    final elapsed = totalCollectionSeconds - remainingSeconds;
    return (elapsed / totalCollectionSeconds).clamp(0.0, 1.0);
  }

  bool get hasAnyDetected =>
      rsv == SampleMarkerStatus.detected ||
      influenza == SampleMarkerStatus.detected ||
      covid19 == SampleMarkerStatus.detected ||
      strep == SampleMarkerStatus.detected ||
      crp == SampleMarkerStatus.detected ||
      cytokines == SampleMarkerStatus.detected;

  bool get hasAnyInconclusive =>
      rsv == SampleMarkerStatus.inconclusive ||
      influenza == SampleMarkerStatus.inconclusive ||
      covid19 == SampleMarkerStatus.inconclusive ||
      strep == SampleMarkerStatus.inconclusive ||
      crp == SampleMarkerStatus.inconclusive ||
      cytokines == SampleMarkerStatus.inconclusive;

  DeviceSessionState copyWith({
    SessionPhase? phase,
    DiscoveredDevice? connectedDevice,
    bool clearDevice = false,
    int? remainingSeconds,
    int? totalCollectionSeconds,
    int? sessionCount,
    DateTime? lastSessionAt,
    int? heartRateBpm,
    List<double>? heartRateSeries,
    List<String>? heartRateTimes,
    double? temperatureC,
    int? breathingRpm,
    double? salivaryPh,
    SampleMarkerStatus? rsv,
    SampleMarkerStatus? influenza,
    SampleMarkerStatus? covid19,
    SampleMarkerStatus? strep,
    SampleMarkerStatus? crp,
    SampleMarkerStatus? cytokines,
  }) {
    return DeviceSessionState(
      phase: phase ?? this.phase,
      connectedDevice:
          clearDevice ? null : (connectedDevice ?? this.connectedDevice),
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      totalCollectionSeconds:
          totalCollectionSeconds ?? this.totalCollectionSeconds,
      sessionCount: sessionCount ?? this.sessionCount,
      lastSessionAt: lastSessionAt ?? this.lastSessionAt,
      heartRateBpm: heartRateBpm ?? this.heartRateBpm,
      heartRateSeries: heartRateSeries ?? this.heartRateSeries,
      heartRateTimes: heartRateTimes ?? this.heartRateTimes,
      temperatureC: temperatureC ?? this.temperatureC,
      breathingRpm: breathingRpm ?? this.breathingRpm,
      salivaryPh: salivaryPh ?? this.salivaryPh,
      rsv: rsv ?? this.rsv,
      influenza: influenza ?? this.influenza,
      covid19: covid19 ?? this.covid19,
      strep: strep ?? this.strep,
      crp: crp ?? this.crp,
      cytokines: cytokines ?? this.cytokines,
    );
  }
}
