import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'localization/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'LUMI'**
  String get appName;

  /// No description provided for @launchTagline.
  ///
  /// In en, this message translates to:
  /// **'Your baby\'s well-being companion'**
  String get launchTagline;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your companion to your baby\'s well-being'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Easily monitor their health and watch them grow happily.'**
  String get welcomeSubtitle;

  /// No description provided for @welcomeCaption.
  ///
  /// In en, this message translates to:
  /// **'A little more peace of mind.'**
  String get welcomeCaption;

  /// No description provided for @welcomeGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get welcomeGetStarted;

  /// No description provided for @tourAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Getting started'**
  String get tourAppBarTitle;

  /// No description provided for @tourTitle.
  ///
  /// In en, this message translates to:
  /// **'Discover our features'**
  String get tourTitle;

  /// No description provided for @tourHint.
  ///
  /// In en, this message translates to:
  /// **'Drag the wheel or tap a feature.'**
  String get tourHint;

  /// No description provided for @featureDetectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Detection'**
  String get featureDetectionTitle;

  /// No description provided for @featureDetectionDescription.
  ///
  /// In en, this message translates to:
  /// **'See the signals Lumi captures while your baby uses the pacifier.'**
  String get featureDetectionDescription;

  /// No description provided for @featureAnalysisTitle.
  ///
  /// In en, this message translates to:
  /// **'Analysis'**
  String get featureAnalysisTitle;

  /// No description provided for @featureAnalysisDescription.
  ///
  /// In en, this message translates to:
  /// **'Review recorded activity in one place.'**
  String get featureAnalysisDescription;

  /// No description provided for @featureStatisticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get featureStatisticsTitle;

  /// No description provided for @featureStatisticsDescription.
  ///
  /// In en, this message translates to:
  /// **'Follow changes in your baby\'s activity over time.'**
  String get featureStatisticsDescription;

  /// No description provided for @featureAdviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Advice'**
  String get featureAdviceTitle;

  /// No description provided for @featureAdviceDescription.
  ///
  /// In en, this message translates to:
  /// **'Find context for what you see in Lumi.'**
  String get featureAdviceDescription;

  /// No description provided for @tourContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get tourContinue;

  /// No description provided for @tourSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip tour'**
  String get tourSkip;

  /// No description provided for @tourFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish tour'**
  String get tourFinish;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
