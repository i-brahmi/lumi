import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/core/theme/app_theme.dart';
import 'package:lume/features/device_setup/data/services/ble_device_service.dart';
import 'package:lume/features/home/cubit/device_session_cubit.dart';
import 'package:lume/features/home/cubit/device_session_state.dart';
import 'package:lume/features/home/data/services/session_pdf_service.dart';
import 'package:lume/features/home/presentation/screens/advice_screen.dart';
import 'package:lume/features/home/presentation/screens/analysis_screen.dart';
import 'package:lume/features/home/presentation/screens/detection_screen.dart';
import 'package:lume/features/home/presentation/screens/statistics_screen.dart';
import 'package:lume/providers.dart';
import 'package:lume/services/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _wrapWithApp(DeviceSessionCubit cubit, Widget child) {
  return BlocProvider<DeviceSessionCubit>.value(
    value: cubit,
    child: MaterialApp(
      theme: AppTheme.lightTheme,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: child,
    ),
  );
}

void main() {
  test('BleDeviceService exposes and connects to dummy device', () async {
    final service = BleDeviceService();
    final access = await service.ensureAccess();
    expect(access, BleAccess.granted);

    final found = await service.scan().first;
    expect(found.id, BleDeviceService.dummyDevice.id);
    expect(found.name, BleDeviceService.dummyDevice.name);

    await service.connect(found.id);
    await service.disconnect();
  });

  test('DeviceSessionCubit delivers results after collection delay', () async {
    final service = BleDeviceService();
    final cubit = DeviceSessionCubit(service, collectionDurationSeconds: 1);

    expect(cubit.state.phase, SessionPhase.disconnected);
    expect(cubit.state.rsv, SampleMarkerStatus.notTested);

    cubit.startSessionWithDevice(BleDeviceService.dummyDevice);
    expect(cubit.state.phase, SessionPhase.collecting);

    await Future<void>.delayed(const Duration(milliseconds: 1200));
    expect(cubit.state.phase, SessionPhase.ready);
    expect(cubit.state.rsv, SampleMarkerStatus.notDetected);
    expect(cubit.state.strep, SampleMarkerStatus.notDetected);
    expect(cubit.state.crp, SampleMarkerStatus.notDetected);

    await cubit.close();
  });

  testWidgets('DetectionScreen renders Body signals UI', (tester) async {
    final cubit = DeviceSessionCubit(BleDeviceService());
    await tester.pumpWidget(
      _wrapWithApp(
        cubit,
        DetectionScreen(onNavigationTap: (_) {}, onConnectDevice: () {}),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Body signals'), findsOneWidget);
    expect(find.text('Heart rate'), findsOneWidget);
    expect(find.text('128'), findsOneWidget);
    expect(find.text('Temperature'), findsOneWidget);
    expect(find.text('36.8 °C'), findsOneWidget);
    expect(find.text('Breathing rhythm'), findsOneWidget);
    expect(find.text('34 breaths/min'), findsOneWidget);

    await cubit.close();
  });

  testWidgets('AnalysisScreen renders Feeding UI', (tester) async {
    final cubit = DeviceSessionCubit(BleDeviceService());
    await tester.pumpWidget(
      _wrapWithApp(
        cubit,
        AnalysisScreen(onNavigationTap: (_) {}, onConnectDevice: () {}),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Feeding'), findsOneWidget);
    expect(find.text('Sucking pattern'), findsOneWidget);
    expect(find.text('Salivary pH'), findsOneWidget);
    expect(find.text('6.9'), findsOneWidget);

    await cubit.close();
  });

  testWidgets('StatisticsScreen and AdviceScreen update when results arrive', (
    tester,
  ) async {
    final cubit = DeviceSessionCubit(
      BleDeviceService(),
      collectionDurationSeconds: 1,
    );

    await tester.pumpWidget(
      _wrapWithApp(
        cubit,
        StatisticsScreen(onNavigationTap: (_) {}, onConnectDevice: () {}),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sample results'), findsOneWidget);
    expect(find.text('Respiratory viruses'), findsOneWidget);
    expect(find.text('Not tested'), findsNWidgets(6));

    cubit.startSessionWithDevice(BleDeviceService.dummyDevice);
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pumpAndSettle();

    expect(find.text('Not detected'), findsNWidgets(6));
    expect(find.text('Download PDF report'), findsOneWidget);

    await tester.pumpWidget(
      _wrapWithApp(
        cubit,
        AdviceScreen(onNavigationTap: (_) {}, onConnectDevice: () {}),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sample results ready'), findsOneWidget);
    expect(find.text('When a result is available'), findsOneWidget);
    expect(find.text('View sample results'), findsOneWidget);

    await cubit.close();
  });

  testWidgets('Splash routes to Welcome on first launch and Home afterward', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final storage = LocalStorageService(prefs);

    expect(storage.isOnboardingCompleted(), isFalse);

    await tester.pumpWidget(Providers(storage: storage));
    await tester.pump(const Duration(milliseconds: 1900));
    await tester.pumpAndSettle();

    expect(find.text('Get started'), findsOneWidget);

    await storage.setOnboardingCompleted(true);
    expect(storage.isOnboardingCompleted(), isTrue);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(Providers(storage: storage));
    await tester.pump(const Duration(milliseconds: 1900));
    await tester.pumpAndSettle();

    expect(find.text('Connect device'), findsOneWidget);
    expect(find.text('Get started'), findsNothing);
  });

  test('SessionPdfService builds valid PDF bytes for a session', () async {
    const service = SessionPdfService();
    final session = DeviceSessionState(
      phase: SessionPhase.ready,
      connectedDevice: BleDeviceService.dummyDevice,
      sessionCount: 1,
      lastSessionAt: DateTime(2026, 12, 5, 4, 15),
      rsv: SampleMarkerStatus.notDetected,
      influenza: SampleMarkerStatus.notDetected,
      covid19: SampleMarkerStatus.notDetected,
      strep: SampleMarkerStatus.notDetected,
      crp: SampleMarkerStatus.notDetected,
      cytokines: SampleMarkerStatus.notDetected,
    );

    final bytes = await service.buildSessionPdf(session);
    expect(bytes.length, greaterThan(500));
    expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
  });
}
