// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'LUMI';

  @override
  String get launchTagline => 'Your baby\'s well-being companion';

  @override
  String get welcomeTitle => 'Your companion to your baby\'s well-being';

  @override
  String get welcomeSubtitle =>
      'Easily monitor their health and watch them grow happily.';

  @override
  String get welcomeCaption => 'A little more peace of mind.';

  @override
  String get welcomeGetStarted => 'Get started';

  @override
  String get tourAppBarTitle => 'Getting started';

  @override
  String get tourTitle => 'Discover our features';

  @override
  String get tourHint => 'Drag the wheel or tap a feature.';

  @override
  String get featureDetectionTitle => 'Detection';

  @override
  String get featureDetectionDescription =>
      'See the signals Lumi captures while your baby uses the pacifier.';

  @override
  String get featureAnalysisTitle => 'Analysis';

  @override
  String get featureAnalysisDescription =>
      'Review recorded activity in one place.';

  @override
  String get featureStatisticsTitle => 'Statistics';

  @override
  String get featureStatisticsDescription =>
      'Follow changes in your baby\'s activity over time.';

  @override
  String get featureAdviceTitle => 'Advice';

  @override
  String get featureAdviceDescription =>
      'Find context for what you see in Lumi.';

  @override
  String get tourContinue => 'Continue';

  @override
  String get tourSkip => 'Skip tour';

  @override
  String get tourFinish => 'Finish tour';

  @override
  String get deviceSetupTitle => 'Device setup';

  @override
  String get cancel => 'Cancel';

  @override
  String get readyTitle => 'You\'re ready to use the app';

  @override
  String get readySubtitle => 'Connect your Lumi device to get started.';

  @override
  String get readyIllustrationCaption => 'Meet your Lumi pacifier.';

  @override
  String get readyConnectDevice => 'Connect to device';

  @override
  String get readySetUpLater => 'Set up later';

  @override
  String get selectDeviceTitle => 'Select your device';

  @override
  String get selectDeviceSubtitle =>
      'Make sure your Lumi device is on and nearby.';

  @override
  String get deviceDefaultName => 'Lumi device';

  @override
  String get deviceAvailableToConnect => 'Available to connect';

  @override
  String get selectDeviceHint =>
      'Don\'t see your device? Check that Bluetooth is on.';

  @override
  String get selectDeviceSearchAgain => 'Search again';

  @override
  String get connectingTitle => 'Connecting';

  @override
  String get connectingSubtitle => 'Keep your Lumi device close to your phone.';

  @override
  String get connectingPairingTitle => 'Pairing with Lumi';

  @override
  String get connectingPairingHint => 'This may take a moment.';

  @override
  String get connectingCancelSetup => 'Cancel setup';

  @override
  String get successTitle => 'You\'re all set up!';

  @override
  String get successSubtitle => 'Your Lumi device is connected.';

  @override
  String get successOpenLumi => 'Open Lumi';

  @override
  String get failedTitle => 'Connection failed';

  @override
  String get failedSubtitle =>
      'Check that Bluetooth is on and your Lumi device is powered on and nearby, then try again.';

  @override
  String get failedTryAgain => 'Try again';

  @override
  String get failedChooseDifferent => 'Choose a different device';

  @override
  String get cancelSheetTitle => 'Cancel device setup?';

  @override
  String get cancelSheetMessage =>
      'Your device won\'t be paired. You can set it up later from Home.';

  @override
  String get cancelSheetKeep => 'Keep setting up';

  @override
  String get cancelSheetEnd => 'End setup';

  @override
  String get scanSearching => 'Searching for nearby devices…';

  @override
  String get scanNoDevices =>
      'No devices found. Move closer and tap Search again.';

  @override
  String get scanPermissionTitle => 'Bluetooth access needed';

  @override
  String get scanPermissionMessage =>
      'Allow Bluetooth access so Lumi can find your device.';

  @override
  String get scanPermissionGrant => 'Allow access';

  @override
  String get scanOpenSettings => 'Open settings';

  @override
  String get scanBluetoothOffTitle => 'Bluetooth is off';

  @override
  String get scanBluetoothOffMessage =>
      'Turn on Bluetooth to find your device. We\'ll search again automatically.';

  @override
  String get scanLocationOffTitle => 'Location is off';

  @override
  String get scanLocationOffMessage =>
      'Your phone needs location turned on to find nearby Bluetooth devices. We\'ll search again automatically.';

  @override
  String get scanUnsupportedMessage =>
      'This phone doesn\'t support Bluetooth Low Energy, which Lumi needs to connect.';

  @override
  String get scanErrorTitle => 'Couldn\'t search for devices';

  @override
  String get scanErrorMessage =>
      'Something went wrong while searching. Tap Search again to retry.';

  @override
  String get deviceSetup => 'Device setup';

  @override
  String get home => 'Home';

  @override
  String get homeSubtitle => 'Set up your Lumi device to start monitoring';

  @override
  String get homeSessionSubtitle => 'A view of the latest pacifier session';

  @override
  String get setUpLaterTitle => 'Set up later';

  @override
  String get setUpLaterDescription =>
      'No device was paired. You can resume setup from Home whenever you\'re ready.';

  @override
  String get goToHome => 'Go to Home';

  @override
  String get restartSetup => 'Restart setup';

  @override
  String get connectDevice => 'Connect device';

  @override
  String get connectDeviceDescription => 'Connect a device to get started.';

  @override
  String get navHome => 'Home';

  @override
  String get navDetection => 'Detection';

  @override
  String get navAnalysis => 'Analysis';

  @override
  String get navStatistics => 'Statistics';

  @override
  String get navAdvice => 'Advice';

  @override
  String get detectionSubtitle =>
      'Review the signals your Lumi device detects.';

  @override
  String get noDetections => 'No detections yet';

  @override
  String get noDetectionsDescription =>
      'Detected activity will appear here once your device is connected.';

  @override
  String get analysisSubtitle => 'Take a closer look at your baby\'s activity.';

  @override
  String get noAnalysis => 'No analysis yet';

  @override
  String get noAnalysisDescription =>
      'There\'s nothing to analyse until your Lumi device records activity.';

  @override
  String get statisticsSubtitle =>
      'See changes in your baby\'s activity over time.';

  @override
  String get noStatistics => 'No statistics yet';

  @override
  String get noStatisticsDescription =>
      'Your trends will appear here after your connected device has recorded activity.';

  @override
  String get adviceSubtitle => 'Get guidance based on your baby\'s activity.';

  @override
  String get noInsights => 'No device insights yet';

  @override
  String get noInsightsDescription =>
      'Connect your Lumi device to get guidance based on recorded activity.';

  @override
  String get latestSession => 'Latest session';

  @override
  String get defaultSessionTime => 'Today · 3:16 AM';

  @override
  String get defaultSessionDuration => '12 minutes recorded';

  @override
  String get exploreSession => 'Explore session';

  @override
  String get measurements => 'Measurements';

  @override
  String get bodySignals => 'Body signals';

  @override
  String get bodySignalsDescription =>
      'Temperature, heart rate and breathing patterns';

  @override
  String get feeding => 'Feeding';

  @override
  String get feedingDescription => 'Track feeding sessions';

  @override
  String get sampleResults => 'Sample results';

  @override
  String get sampleResultsDescription => 'View laboratory sample results';
}
