import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lume/features/device_setup/data/services/ble_device_service.dart';
import 'package:lume/features/device_setup/presentation/models/discovered_device.dart';
import 'package:lume/features/home/cubit/device_session_state.dart';

class DeviceSessionCubit extends Cubit<DeviceSessionState> {
  DeviceSessionCubit(
    this._bleService, {
    this.collectionDurationSeconds = 5,
  }) : super(
          DeviceSessionState(
            totalCollectionSeconds: collectionDurationSeconds,
          ),
        );

  final BleDeviceService _bleService;
  final int collectionDurationSeconds;

  Timer? _timer;

  void startSessionWithDevice(DiscoveredDevice device) {
    _startCollection(device);
  }

  void runNewSample() {
    final device = state.connectedDevice;
    if (device == null) return;
    _startCollection(device);
  }

  Future<void> disconnect() async {
    _timer?.cancel();
    _timer = null;
    await _bleService.disconnect();
    if (!isClosed) {
      emit(
        DeviceSessionState(
          totalCollectionSeconds: collectionDurationSeconds,
        ),
      );
    }
  }

  void _startCollection(DiscoveredDevice device) {
    _timer?.cancel();

    emit(
      state.copyWith(
        phase: SessionPhase.collecting,
        connectedDevice: device,
        remainingSeconds: collectionDurationSeconds,
        totalCollectionSeconds: collectionDurationSeconds,
        rsv: SampleMarkerStatus.notTested,
        influenza: SampleMarkerStatus.notTested,
        covid19: SampleMarkerStatus.notTested,
        strep: SampleMarkerStatus.notTested,
        crp: SampleMarkerStatus.notTested,
        cytokines: SampleMarkerStatus.notTested,
      ),
    );

    if (collectionDurationSeconds <= 0) {
      _completeCollection();
      return;
    }

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (isClosed) {
        timer.cancel();
        return;
      }

      final nextRemaining = state.remainingSeconds - 1;
      if (nextRemaining <= 0) {
        timer.cancel();
        _timer = null;
        _completeCollection();
      } else {
        emit(state.copyWith(remainingSeconds: nextRemaining));
      }
    });
  }

  void _completeCollection() {
    final nextSessionCount = state.sessionCount + 1;
    final evenRun = nextSessionCount.isEven;

    emit(
      state.copyWith(
        phase: SessionPhase.ready,
        remainingSeconds: 0,
        sessionCount: nextSessionCount,
        lastSessionAt: DateTime.now(),
        heartRateBpm: evenRun ? 124 : 128,
        heartRateSeries: evenRun
            ? const [116, 119, 121, 125, 123, 129, 124, 122, 126, 128, 125, 124, 124]
            : const [118, 122, 120, 127, 126, 132, 125, 127, 123, 131, 128, 129, 128],
        heartRateTimes: _recentTimeLabels(),
        temperatureC: evenRun ? 36.7 : 36.8,
        breathingRpm: evenRun ? 32 : 34,
        salivaryPh: evenRun ? 7.0 : 6.9,
        rsv: SampleMarkerStatus.notDetected,
        influenza: SampleMarkerStatus.notDetected,
        covid19: SampleMarkerStatus.notDetected,
        strep: SampleMarkerStatus.notDetected,
        crp: SampleMarkerStatus.notDetected,
        cytokines: SampleMarkerStatus.notDetected,
      ),
    );
  }

  List<String> _recentTimeLabels() {
    final now = DateTime.now();
    return List.generate(4, (index) {
      final t = now.subtract(Duration(minutes: (3 - index) * 4));
      final hour = t.hour == 0 ? 12 : (t.hour > 12 ? t.hour - 12 : t.hour);
      final minute = t.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
