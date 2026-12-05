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
}
