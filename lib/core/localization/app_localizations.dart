import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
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
    Locale('fr'),
  ];

  /// No description provided for @helloWorld.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour le monde!'**
  String get helloWorld;

  /// No description provided for @test.
  ///
  /// In fr, this message translates to:
  /// **'test'**
  String get test;

  /// No description provided for @welcome.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue'**
  String get welcome;

  /// No description provided for @login.
  ///
  /// In fr, this message translates to:
  /// **'Connexion'**
  String get login;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get save;

  /// No description provided for @appname.
  ///
  /// In fr, this message translates to:
  /// **'fixa'**
  String get appname;

  /// No description provided for @welcomeTo.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue sur'**
  String get welcomeTo;

  /// No description provided for @serviceStepAway.
  ///
  /// In fr, this message translates to:
  /// **'Votre service est à une étape'**
  String get serviceStepAway;

  /// No description provided for @signIn.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get signIn;

  /// No description provided for @createAccount.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get createAccount;

  /// No description provided for @noAccount.
  ///
  /// In fr, this message translates to:
  /// **'Vous n\'avez pas de compte ? '**
  String get noAccount;

  /// No description provided for @joinToFindHelp.
  ///
  /// In fr, this message translates to:
  /// **'Rejoignez-nous pour trouver de l\'aide ou offrir vos services.'**
  String get joinToFindHelp;

  /// No description provided for @client.
  ///
  /// In fr, this message translates to:
  /// **'Client'**
  String get client;

  /// No description provided for @worker.
  ///
  /// In fr, this message translates to:
  /// **'Prestataire'**
  String get worker;

  /// No description provided for @fullName.
  ///
  /// In fr, this message translates to:
  /// **'Nom complet'**
  String get fullName;

  /// No description provided for @emailAddress.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail'**
  String get emailAddress;

  /// No description provided for @phoneNumber.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de téléphone'**
  String get phoneNumber;

  /// No description provided for @signUp.
  ///
  /// In fr, this message translates to:
  /// **'S\'inscrire'**
  String get signUp;

  /// No description provided for @orContinueWith.
  ///
  /// In fr, this message translates to:
  /// **'OU CONTINUER AVEC'**
  String get orContinueWith;

  /// No description provided for @signUpGoogle.
  ///
  /// In fr, this message translates to:
  /// **'S\'inscrire avec Google'**
  String get signUpGoogle;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez déjà un compte ?'**
  String get alreadyHaveAccount;

  /// No description provided for @wilaya.
  ///
  /// In fr, this message translates to:
  /// **'Wilaya'**
  String get wilaya;

  /// No description provided for @firstName.
  ///
  /// In fr, this message translates to:
  /// **'Prénom'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get lastName;

  /// No description provided for @emailRequired.
  ///
  /// In fr, this message translates to:
  /// **'Email is required'**
  String get emailRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Enter a valid email'**
  String get emailInvalid;

  /// No description provided for @phoneRequired.
  ///
  /// In fr, this message translates to:
  /// **'Phone number is required'**
  String get phoneRequired;

  /// No description provided for @phoneInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Invalid Algerian phone number'**
  String get phoneInvalid;

  /// No description provided for @fieldRequired.
  ///
  /// In fr, this message translates to:
  /// **'This field is required'**
  String get fieldRequired;

  /// No description provided for @wilayaRequired.
  ///
  /// In fr, this message translates to:
  /// **'Wilaya is required'**
  String get wilayaRequired;

  /// No description provided for @wilayaNumber.
  ///
  /// In fr, this message translates to:
  /// **'Wilaya must be a number'**
  String get wilayaNumber;

  /// No description provided for @wilayaRange.
  ///
  /// In fr, this message translates to:
  /// **'Wilaya must be between 1 and 58'**
  String get wilayaRange;

  /// No description provided for @serviceType.
  ///
  /// In fr, this message translates to:
  /// **'Type de service'**
  String get serviceType;

  /// No description provided for @experienceYears.
  ///
  /// In fr, this message translates to:
  /// **'Années d\'expérience'**
  String get experienceYears;

  /// No description provided for @errorTitle.
  ///
  /// In fr, this message translates to:
  /// **'Oups ! Quelque chose s\'est mal passé'**
  String get errorTitle;

  /// No description provided for @errorMessage.
  ///
  /// In fr, this message translates to:
  /// **'Nous avons du mal à charger cette page. Veuillez vérifier votre connexion internet ou réessayer plus tard.'**
  String get errorMessage;

  /// No description provided for @tryAgain.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get tryAgain;

  /// No description provided for @goBackHome.
  ///
  /// In fr, this message translates to:
  /// **'Retour à l\'accueil'**
  String get goBackHome;

  /// No description provided for @experienceYearsRequired.
  ///
  /// In fr, this message translates to:
  /// **'Années d\'expérience requises'**
  String get experienceYearsRequired;

  /// No description provided for @experienceYearsNumber.
  ///
  /// In fr, this message translates to:
  /// **'Années d\'expérience doivent être un nombre'**
  String get experienceYearsNumber;

  /// No description provided for @experienceYearsRange.
  ///
  /// In fr, this message translates to:
  /// **'Années d\'expérience doivent être entre 1 et 40'**
  String get experienceYearsRange;

  /// No description provided for @search.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get search;

  /// No description provided for @categories.
  ///
  /// In fr, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @seeAll.
  ///
  /// In fr, this message translates to:
  /// **'Voir tout'**
  String get seeAll;

  /// No description provided for @topRatedRecommendation.
  ///
  /// In fr, this message translates to:
  /// **'Meilleures Recommandations'**
  String get topRatedRecommendation;

  /// No description provided for @home.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get home;

  /// No description provided for @bookings.
  ///
  /// In fr, this message translates to:
  /// **'Réservations'**
  String get bookings;

  /// No description provided for @profile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get profile;

  /// No description provided for @cleaningServices.
  ///
  /// In fr, this message translates to:
  /// **'Services de nettoyage'**
  String get cleaningServices;

  /// No description provided for @filterOnline.
  ///
  /// In fr, this message translates to:
  /// **'En ligne'**
  String get filterOnline;

  /// No description provided for @filterDistance.
  ///
  /// In fr, this message translates to:
  /// **'Distance'**
  String get filterDistance;

  /// No description provided for @filterRating.
  ///
  /// In fr, this message translates to:
  /// **'Évaluation'**
  String get filterRating;

  /// No description provided for @filterPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix'**
  String get filterPrice;

  /// No description provided for @viewProfile.
  ///
  /// In fr, this message translates to:
  /// **'Voir le profil'**
  String get viewProfile;

  /// No description provided for @hourlyRate.
  ///
  /// In fr, this message translates to:
  /// **'TAUX HORAIRE'**
  String get hourlyRate;

  /// No description provided for @yearsExperience.
  ///
  /// In fr, this message translates to:
  /// **'ans exp'**
  String get yearsExperience;

  /// No description provided for @noWorkersFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun prestataire trouvé'**
  String get noWorkersFound;

  /// No description provided for @filters.
  ///
  /// In fr, this message translates to:
  /// **'Filtres'**
  String get filters;

  /// No description provided for @showOnlineOnly.
  ///
  /// In fr, this message translates to:
  /// **'Afficher uniquement les prestataires en ligne'**
  String get showOnlineOnly;

  /// No description provided for @reset.
  ///
  /// In fr, this message translates to:
  /// **'Réinitialiser'**
  String get reset;

  /// No description provided for @apply.
  ///
  /// In fr, this message translates to:
  /// **'Appliquer'**
  String get apply;

  /// No description provided for @explore.
  ///
  /// In fr, this message translates to:
  /// **'Explorer'**
  String get explore;

  /// No description provided for @personalInfo.
  ///
  /// In fr, this message translates to:
  /// **'Informations personnelles'**
  String get personalInfo;

  /// No description provided for @paymentMethods.
  ///
  /// In fr, this message translates to:
  /// **'Méthodes de paiement'**
  String get paymentMethods;

  /// No description provided for @orderHistory.
  ///
  /// In fr, this message translates to:
  /// **'Historique des commandes'**
  String get orderHistory;

  /// No description provided for @settings.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get settings;

  /// No description provided for @helpAndSupport.
  ///
  /// In fr, this message translates to:
  /// **'Aide et support'**
  String get helpAndSupport;

  /// No description provided for @logOut.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get logOut;

  /// No description provided for @customerMode.
  ///
  /// In fr, this message translates to:
  /// **'Mode Client'**
  String get customerMode;

  /// No description provided for @version.
  ///
  /// In fr, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @editProfile.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le profil'**
  String get editProfile;

  /// No description provided for @saveChanges.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer les modifications'**
  String get saveChanges;

  /// No description provided for @language.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get language;

  /// No description provided for @messages.
  ///
  /// In fr, this message translates to:
  /// **'Messages'**
  String get messages;

  /// No description provided for @about.
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get about;

  /// No description provided for @portfolio.
  ///
  /// In fr, this message translates to:
  /// **'Portfolio'**
  String get portfolio;

  /// No description provided for @reviews.
  ///
  /// In fr, this message translates to:
  /// **'Avis'**
  String get reviews;

  /// No description provided for @bookNow.
  ///
  /// In fr, this message translates to:
  /// **'Réserver'**
  String get bookNow;

  /// No description provided for @experience.
  ///
  /// In fr, this message translates to:
  /// **'Expérience'**
  String get experience;

  /// No description provided for @rating.
  ///
  /// In fr, this message translates to:
  /// **'Évaluation'**
  String get rating;

  /// No description provided for @jobs.
  ///
  /// In fr, this message translates to:
  /// **'Services'**
  String get jobs;

  /// No description provided for @biography.
  ///
  /// In fr, this message translates to:
  /// **'Biographie'**
  String get biography;

  /// No description provided for @viewAll.
  ///
  /// In fr, this message translates to:
  /// **'Voir tout'**
  String get viewAll;

  /// No description provided for @workerProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profil du prestataire'**
  String get workerProfile;

  /// No description provided for @serviceArea.
  ///
  /// In fr, this message translates to:
  /// **'Zone d\'intervention'**
  String get serviceArea;

  /// No description provided for @requestVisit.
  ///
  /// In fr, this message translates to:
  /// **'Demander une visite'**
  String get requestVisit;

  /// No description provided for @verifiedPro.
  ///
  /// In fr, this message translates to:
  /// **'Prestataire vérifié'**
  String get verifiedPro;

  /// No description provided for @bookingsCount.
  ///
  /// In fr, this message translates to:
  /// **'Réservations'**
  String get bookingsCount;

  /// No description provided for @recentReview.
  ///
  /// In fr, this message translates to:
  /// **'Avis récent'**
  String get recentReview;

  /// No description provided for @requestBooking.
  ///
  /// In fr, this message translates to:
  /// **'Demande de Réservation'**
  String get requestBooking;

  /// No description provided for @selectDate.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une Date'**
  String get selectDate;

  /// No description provided for @availableTime.
  ///
  /// In fr, this message translates to:
  /// **'Heure de Disponibilité'**
  String get availableTime;

  /// No description provided for @location.
  ///
  /// In fr, this message translates to:
  /// **'Lieu'**
  String get location;

  /// No description provided for @change.
  ///
  /// In fr, this message translates to:
  /// **'Changer'**
  String get change;

  /// No description provided for @additionalNotes.
  ///
  /// In fr, this message translates to:
  /// **'Notes Supplémentaires'**
  String get additionalNotes;

  /// No description provided for @describeTask.
  ///
  /// In fr, this message translates to:
  /// **'Décrivez la tâche ou ajoutez des instructions spéciales...'**
  String get describeTask;

  /// No description provided for @totalEstimate.
  ///
  /// In fr, this message translates to:
  /// **'ESTIMATION TOTALE'**
  String get totalEstimate;

  /// No description provided for @confirmBooking.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer la Réservation'**
  String get confirmBooking;

  /// No description provided for @durationLabel.
  ///
  /// In fr, this message translates to:
  /// **'Durée'**
  String get durationLabel;

  /// No description provided for @searchLocation.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher votre emplacement'**
  String get searchLocation;

  /// No description provided for @useCurrentLocation.
  ///
  /// In fr, this message translates to:
  /// **'Utiliser ma position actuelle'**
  String get useCurrentLocation;

  /// No description provided for @gettingLocation.
  ///
  /// In fr, this message translates to:
  /// **'Obtention de la position...'**
  String get gettingLocation;

  /// No description provided for @locationFound.
  ///
  /// In fr, this message translates to:
  /// **'Position trouvée'**
  String get locationFound;

  /// No description provided for @locationError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de localisation'**
  String get locationError;

  /// No description provided for @locationPermissionDenied.
  ///
  /// In fr, this message translates to:
  /// **'Permissions de localisation refusées'**
  String get locationPermissionDenied;

  /// No description provided for @locationServiceDisabled.
  ///
  /// In fr, this message translates to:
  /// **'Services de localisation désactivés'**
  String get locationServiceDisabled;

  /// No description provided for @locationPermissionDeniedForever.
  ///
  /// In fr, this message translates to:
  /// **'Permissions de localisation refusées de manière permanente'**
  String get locationPermissionDeniedForever;

  /// No description provided for @getDirection.
  ///
  /// In fr, this message translates to:
  /// **'Obtenir les directions'**
  String get getDirection;

  /// No description provided for @getLocation.
  ///
  /// In fr, this message translates to:
  /// **'Obtenir la position'**
  String get getLocation;

  /// No description provided for @locationServicesAreDisabled.
  ///
  /// In fr, this message translates to:
  /// **'Services de localisation désactivés'**
  String get locationServicesAreDisabled;

  /// No description provided for @locationPermissionsAreDenied.
  ///
  /// In fr, this message translates to:
  /// **'Permissions de localisation refusées'**
  String get locationPermissionsAreDenied;

  /// No description provided for @locationPermissionsArePermanentlyDenied.
  ///
  /// In fr, this message translates to:
  /// **'Permissions de localisation refusées de manière permanente'**
  String get locationPermissionsArePermanentlyDenied;

  /// No description provided for @pending.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get pending;

  /// No description provided for @confirmed.
  ///
  /// In fr, this message translates to:
  /// **'Confirmé'**
  String get confirmed;

  /// No description provided for @completed.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get completed;

  /// No description provided for @cancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulé'**
  String get cancelled;

  /// No description provided for @pleaseSelectADate.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez sélectionner une date'**
  String get pleaseSelectADate;

  /// No description provided for @pleaseSelectATime.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez sélectionner une heure'**
  String get pleaseSelectATime;

  /// No description provided for @locationIsRequired.
  ///
  /// In fr, this message translates to:
  /// **'Le lieu est requis'**
  String get locationIsRequired;

  /// No description provided for @youMustBeLoggedInToBook.
  ///
  /// In fr, this message translates to:
  /// **'Vous devez être connecté pour réserver'**
  String get youMustBeLoggedInToBook;

  /// No description provided for @yourBookingRequestHasBeenSent.
  ///
  /// In fr, this message translates to:
  /// **'Votre demande de réservation a été envoyée'**
  String get yourBookingRequestHasBeenSent;

  /// No description provided for @success.
  ///
  /// In fr, this message translates to:
  /// **'Succès'**
  String get success;

  /// OK button label
  ///
  /// In fr, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @error.
  ///
  /// In fr, this message translates to:
  /// **'Erreur'**
  String get error;

  /// No description provided for @noChats.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de discussions'**
  String get noChats;

  /// No description provided for @typeMessage.
  ///
  /// In fr, this message translates to:
  /// **'Tapez un message...'**
  String get typeMessage;

  /// No description provided for @chat.
  ///
  /// In fr, this message translates to:
  /// **'Chats'**
  String get chat;

  /// No description provided for @theme.
  ///
  /// In fr, this message translates to:
  /// **'Thème'**
  String get theme;

  /// No description provided for @rejected.
  ///
  /// In fr, this message translates to:
  /// **'Rejeté'**
  String get rejected;

  /// No description provided for @noBookings.
  ///
  /// In fr, this message translates to:
  /// **'Aucune réservation'**
  String get noBookings;

  /// No description provided for @helloUser.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour, {name}'**
  String helloUser(String name);

  /// No description provided for @letsCheckStats.
  ///
  /// In fr, this message translates to:
  /// **'Vérifions vos statistiques.'**
  String get letsCheckStats;

  /// No description provided for @active.
  ///
  /// In fr, this message translates to:
  /// **'ACTIF'**
  String get active;

  /// No description provided for @todaysSchedule.
  ///
  /// In fr, this message translates to:
  /// **'Programme du jour'**
  String get todaysSchedule;

  /// No description provided for @viewCalendar.
  ///
  /// In fr, this message translates to:
  /// **'Voir le calendrier'**
  String get viewCalendar;

  /// No description provided for @profileVisibility.
  ///
  /// In fr, this message translates to:
  /// **'Visibilité du profil'**
  String get profileVisibility;

  /// No description provided for @profileVisibilityMsg.
  ///
  /// In fr, this message translates to:
  /// **'Super ! Vous apparaissez dans les {topSearchResults}.'**
  String profileVisibilityMsg(String topSearchResults);

  /// No description provided for @topSearchResults.
  ///
  /// In fr, this message translates to:
  /// **'meilleurs résultats de recherche'**
  String get topSearchResults;

  /// No description provided for @goOnline.
  ///
  /// In fr, this message translates to:
  /// **'Passer en ligne'**
  String get goOnline;

  /// No description provided for @goOffline.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get goOffline;

  /// No description provided for @today.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get today;

  /// No description provided for @schedule.
  ///
  /// In fr, this message translates to:
  /// **'Calendrier'**
  String get schedule;

  /// No description provided for @earnings.
  ///
  /// In fr, this message translates to:
  /// **'Revenus'**
  String get earnings;

  /// No description provided for @noScheduleToday.
  ///
  /// In fr, this message translates to:
  /// **'Pas de réservations aujourd\'hui'**
  String get noScheduleToday;

  /// No description provided for @km.
  ///
  /// In fr, this message translates to:
  /// **'km'**
  String get km;

  /// No description provided for @addImages.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter des images'**
  String get addImages;

  /// No description provided for @maxImages.
  ///
  /// In fr, this message translates to:
  /// **'Maximum 5 images'**
  String get maxImages;

  /// No description provided for @failedToPickImages.
  ///
  /// In fr, this message translates to:
  /// **'Échec du choix des images'**
  String get failedToPickImages;

  /// No description provided for @bio.
  ///
  /// In fr, this message translates to:
  /// **'Biographie'**
  String get bio;

  /// No description provided for @bioRequired.
  ///
  /// In fr, this message translates to:
  /// **'Biographie requise'**
  String get bioRequired;

  /// No description provided for @bioLength.
  ///
  /// In fr, this message translates to:
  /// **'Biographie doit être entre 1 et 500'**
  String get bioLength;

  /// No description provided for @readMore.
  ///
  /// In fr, this message translates to:
  /// **'Lire plus'**
  String get readMore;

  /// No description provided for @readLess.
  ///
  /// In fr, this message translates to:
  /// **'Lire moins'**
  String get readLess;

  /// No description provided for @years.
  ///
  /// In fr, this message translates to:
  /// **'Années'**
  String get years;

  /// No description provided for @requestDetailTitle.
  ///
  /// In fr, this message translates to:
  /// **'Détails de la demande {id}'**
  String requestDetailTitle(String id);

  /// No description provided for @bookingId.
  ///
  /// In fr, this message translates to:
  /// **'ID de la réservation'**
  String get bookingId;

  /// No description provided for @address.
  ///
  /// In fr, this message translates to:
  /// **'Adresse'**
  String get address;

  /// No description provided for @driveTime.
  ///
  /// In fr, this message translates to:
  /// **'Temps de trajet'**
  String get driveTime;

  /// No description provided for @distance.
  ///
  /// In fr, this message translates to:
  /// **'Distance'**
  String get distance;

  /// No description provided for @notes.
  ///
  /// In fr, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @tasks.
  ///
  /// In fr, this message translates to:
  /// **'Tâches'**
  String get tasks;

  /// No description provided for @photos.
  ///
  /// In fr, this message translates to:
  /// **'Photos'**
  String get photos;

  /// No description provided for @accept.
  ///
  /// In fr, this message translates to:
  /// **'Accepter'**
  String get accept;

  /// No description provided for @decline.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get decline;

  /// No description provided for @bookingDetails.
  ///
  /// In fr, this message translates to:
  /// **'Détails de la réservation'**
  String get bookingDetails;

  /// No description provided for @chatWithClient.
  ///
  /// In fr, this message translates to:
  /// **'Chat avec le client'**
  String get chatWithClient;

  /// No description provided for @chatWithWorker.
  ///
  /// In fr, this message translates to:
  /// **'Chat avec le prestataire'**
  String get chatWithWorker;

  /// No description provided for @requestDetail.
  ///
  /// In fr, this message translates to:
  /// **'Détails de la demande'**
  String get requestDetail;

  /// No description provided for @bookingStatusPending.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get bookingStatusPending;

  /// No description provided for @bookingStatusConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Confirmé'**
  String get bookingStatusConfirmed;

  /// No description provided for @bookingStatusCompleted.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get bookingStatusCompleted;

  /// No description provided for @bookingStatusCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulé'**
  String get bookingStatusCancelled;

  /// No description provided for @bookingDetailsLoading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement des détails de la réservation...'**
  String get bookingDetailsLoading;

  /// No description provided for @bookingDetailsError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors du chargement des détails de la réservation'**
  String get bookingDetailsError;

  /// No description provided for @bookingDetailsActionLoading.
  ///
  /// In fr, this message translates to:
  /// **'Mise à jour du statut de la réservation...'**
  String get bookingDetailsActionLoading;

  /// No description provided for @bookingDetailsUserNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateur non trouvé'**
  String get bookingDetailsUserNotFound;

  /// No description provided for @bookingDetailsUpdateSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Statut de la réservation mis à jour avec succès'**
  String get bookingDetailsUpdateSuccess;

  /// No description provided for @bookingDetailsUpdateError.
  ///
  /// In fr, this message translates to:
  /// **'Échec de la mise à jour du statut de la réservation'**
  String get bookingDetailsUpdateError;

  /// No description provided for @acceptRequest.
  ///
  /// In fr, this message translates to:
  /// **'Accepter la demande'**
  String get acceptRequest;

  /// No description provided for @declineRequest.
  ///
  /// In fr, this message translates to:
  /// **'Refuser la demande'**
  String get declineRequest;

  /// No description provided for @acceptRequestLoading.
  ///
  /// In fr, this message translates to:
  /// **'Acceptation de la demande...'**
  String get acceptRequestLoading;

  /// No description provided for @declineRequestLoading.
  ///
  /// In fr, this message translates to:
  /// **'Refus de la demande...'**
  String get declineRequestLoading;

  /// No description provided for @acceptRequestSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Demande acceptée avec succès'**
  String get acceptRequestSuccess;

  /// No description provided for @declineRequestSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Demande refusée avec succès'**
  String get declineRequestSuccess;

  /// No description provided for @acceptRequestError.
  ///
  /// In fr, this message translates to:
  /// **'Échec de l\'acceptation de la demande'**
  String get acceptRequestError;

  /// No description provided for @declineRequestError.
  ///
  /// In fr, this message translates to:
  /// **'Échec du refus de la demande'**
  String get declineRequestError;

  /// No description provided for @photosCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} photos'**
  String photosCount(int count);

  /// No description provided for @newRequest.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle demande'**
  String get newRequest;

  /// No description provided for @newRequestDescription.
  ///
  /// In fr, this message translates to:
  /// **'{workerName} a demandé une réservation pour {serviceType} le {date} à {time}.'**
  String newRequestDescription(
    String workerName,
    String serviceType,
    String date,
    String time,
  );

  /// No description provided for @maps.
  ///
  /// In fr, this message translates to:
  /// **'cartes'**
  String get maps;

  /// No description provided for @couldNotOpenGoogleMaps.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ouvrir Google Maps. Veuillez vérifier que l\'application Maps est bien installée et réessayer.'**
  String get couldNotOpenGoogleMaps;

  /// No description provided for @viewDetails.
  ///
  /// In fr, this message translates to:
  /// **'Voir les détails'**
  String get viewDetails;

  /// No description provided for @rateWorker.
  ///
  /// In fr, this message translates to:
  /// **'Évaluer le prestataire'**
  String get rateWorker;

  /// No description provided for @rateWorkerDescription.
  ///
  /// In fr, this message translates to:
  /// **'Partagez votre expérience avec {workerName}.'**
  String rateWorkerDescription(Object workerName);

  /// No description provided for @rateWorkerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Évaluation du prestataire'**
  String get rateWorkerTitle;

  /// No description provided for @rateWorkerSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Comment était le service ?'**
  String get rateWorkerSubtitle;

  /// No description provided for @rateWorkerCommentHint.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un commentaire (optionnel)...'**
  String get rateWorkerCommentHint;

  /// No description provided for @rateWorkerSubmit.
  ///
  /// In fr, this message translates to:
  /// **'Soumettre l\'évaluation'**
  String get rateWorkerSubmit;

  /// No description provided for @rateWorkerSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Évaluation soumise avec succès !'**
  String get rateWorkerSuccess;

  /// No description provided for @rateWorkerError.
  ///
  /// In fr, this message translates to:
  /// **'Échec de l\'envoi de l\'évaluation'**
  String get rateWorkerError;

  /// No description provided for @rateWorkerLoading.
  ///
  /// In fr, this message translates to:
  /// **'Envoi de l\'évaluation...'**
  String get rateWorkerLoading;

  /// No description provided for @confirmRating.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer l\'évaluation'**
  String get confirmRating;

  /// No description provided for @confirmRatingMessage.
  ///
  /// In fr, this message translates to:
  /// **'Êtes-vous sûr de vouloir évaluer ce prestataire ?'**
  String get confirmRatingMessage;

  /// No description provided for @confirmRatingCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get confirmRatingCancel;

  /// No description provided for @confirmRatingConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get confirmRatingConfirm;

  /// No description provided for @confirmAction.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer l\'action'**
  String get confirmAction;

  /// No description provided for @ratingHint.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un commentaire (optionnel)...'**
  String get ratingHint;

  /// No description provided for @ratingSubmitted.
  ///
  /// In fr, this message translates to:
  /// **'Évaluation soumise avec succès !'**
  String get ratingSubmitted;

  /// No description provided for @pleaseSelectRating.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez sélectionner une évaluation'**
  String get pleaseSelectRating;

  /// No description provided for @addComment.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un commentaire'**
  String get addComment;

  /// No description provided for @noReviewsYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun avis pour le moment'**
  String get noReviewsYet;

  /// No description provided for @failedToLoadReviews.
  ///
  /// In fr, this message translates to:
  /// **'Échec du chargement des avis'**
  String get failedToLoadReviews;

  /// No description provided for @submit.
  ///
  /// In fr, this message translates to:
  /// **'Soumettre'**
  String get submit;

  /// No description provided for @pleaseEnterTitle.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez entrer un titre'**
  String get pleaseEnterTitle;

  /// Description field required validation message
  ///
  /// In fr, this message translates to:
  /// **'Veuillez entrer une description'**
  String get pleaseEnterDescription;

  /// No description provided for @title.
  ///
  /// In fr, this message translates to:
  /// **'Titre'**
  String get title;

  /// No description provided for @description.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @post.
  ///
  /// In fr, this message translates to:
  /// **'Partagez'**
  String get post;

  /// No description provided for @pleaseAddAtLeastOneImage.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez ajouter au moins une image'**
  String get pleaseAddAtLeastOneImage;

  /// No description provided for @postHistory.
  ///
  /// In fr, this message translates to:
  /// **'Historique des publications'**
  String get postHistory;

  /// No description provided for @posts.
  ///
  /// In fr, this message translates to:
  /// **'Publications'**
  String get posts;

  /// No description provided for @justNow.
  ///
  /// In fr, this message translates to:
  /// **'À l\'instant'**
  String get justNow;

  /// No description provided for @ago.
  ///
  /// In fr, this message translates to:
  /// **'Il y a'**
  String get ago;

  /// No description provided for @yearsAgo.
  ///
  /// In fr, this message translates to:
  /// **'Il y a {years} an(s)'**
  String yearsAgo(int years);

  /// No description provided for @monthsAgo.
  ///
  /// In fr, this message translates to:
  /// **'Il y a {months} mois'**
  String monthsAgo(int months);

  /// No description provided for @daysAgo.
  ///
  /// In fr, this message translates to:
  /// **'Il y a {days} j'**
  String daysAgo(int days);

  /// No description provided for @hoursAgo.
  ///
  /// In fr, this message translates to:
  /// **'Il y a {hours} h'**
  String hoursAgo(int hours);

  /// No description provided for @minutesAgo.
  ///
  /// In fr, this message translates to:
  /// **'Il y a {minutes} min'**
  String minutesAgo(int minutes);

  /// No description provided for @showPosts.
  ///
  /// In fr, this message translates to:
  /// **'Afficher les posts'**
  String get showPosts;

  /// No description provided for @edit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get delete;

  /// No description provided for @noPosts.
  ///
  /// In fr, this message translates to:
  /// **'Aucune publication'**
  String get noPosts;

  /// No description provided for @allWilayas.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les wilayas'**
  String get allWilayas;

  /// No description provided for @wilaya_1.
  ///
  /// In fr, this message translates to:
  /// **'Adrar'**
  String get wilaya_1;

  /// No description provided for @wilaya_2.
  ///
  /// In fr, this message translates to:
  /// **'Chlef'**
  String get wilaya_2;

  /// No description provided for @wilaya_3.
  ///
  /// In fr, this message translates to:
  /// **'Laghouat'**
  String get wilaya_3;

  /// No description provided for @wilaya_4.
  ///
  /// In fr, this message translates to:
  /// **'Oum El Bouaghi'**
  String get wilaya_4;

  /// No description provided for @wilaya_5.
  ///
  /// In fr, this message translates to:
  /// **'Batna'**
  String get wilaya_5;

  /// No description provided for @wilaya_6.
  ///
  /// In fr, this message translates to:
  /// **'Béjaïa'**
  String get wilaya_6;

  /// No description provided for @wilaya_7.
  ///
  /// In fr, this message translates to:
  /// **'Biskra'**
  String get wilaya_7;

  /// No description provided for @wilaya_8.
  ///
  /// In fr, this message translates to:
  /// **'Béchar'**
  String get wilaya_8;

  /// No description provided for @wilaya_9.
  ///
  /// In fr, this message translates to:
  /// **'Blida'**
  String get wilaya_9;

  /// No description provided for @wilaya_10.
  ///
  /// In fr, this message translates to:
  /// **'Bouira'**
  String get wilaya_10;

  /// No description provided for @wilaya_11.
  ///
  /// In fr, this message translates to:
  /// **'Tamanrasset'**
  String get wilaya_11;

  /// No description provided for @wilaya_12.
  ///
  /// In fr, this message translates to:
  /// **'Tébessa'**
  String get wilaya_12;

  /// No description provided for @wilaya_13.
  ///
  /// In fr, this message translates to:
  /// **'Tlemcen'**
  String get wilaya_13;

  /// No description provided for @wilaya_14.
  ///
  /// In fr, this message translates to:
  /// **'Tiaret'**
  String get wilaya_14;

  /// No description provided for @wilaya_15.
  ///
  /// In fr, this message translates to:
  /// **'Tizi Ouzou'**
  String get wilaya_15;

  /// No description provided for @wilaya_16.
  ///
  /// In fr, this message translates to:
  /// **'Alger'**
  String get wilaya_16;

  /// No description provided for @wilaya_17.
  ///
  /// In fr, this message translates to:
  /// **'Djelfa'**
  String get wilaya_17;

  /// No description provided for @wilaya_18.
  ///
  /// In fr, this message translates to:
  /// **'Jijel'**
  String get wilaya_18;

  /// No description provided for @wilaya_19.
  ///
  /// In fr, this message translates to:
  /// **'Sétif'**
  String get wilaya_19;

  /// No description provided for @wilaya_20.
  ///
  /// In fr, this message translates to:
  /// **'Saïda'**
  String get wilaya_20;

  /// No description provided for @wilaya_21.
  ///
  /// In fr, this message translates to:
  /// **'Skikda'**
  String get wilaya_21;

  /// No description provided for @wilaya_22.
  ///
  /// In fr, this message translates to:
  /// **'Sidi Bel Abbès'**
  String get wilaya_22;

  /// No description provided for @wilaya_23.
  ///
  /// In fr, this message translates to:
  /// **'Annaba'**
  String get wilaya_23;

  /// No description provided for @wilaya_24.
  ///
  /// In fr, this message translates to:
  /// **'Guelma'**
  String get wilaya_24;

  /// No description provided for @wilaya_25.
  ///
  /// In fr, this message translates to:
  /// **'Constantine'**
  String get wilaya_25;

  /// No description provided for @wilaya_26.
  ///
  /// In fr, this message translates to:
  /// **'Médéa'**
  String get wilaya_26;

  /// No description provided for @wilaya_27.
  ///
  /// In fr, this message translates to:
  /// **'Mostaganem'**
  String get wilaya_27;

  /// No description provided for @wilaya_28.
  ///
  /// In fr, this message translates to:
  /// **'M\'Sila'**
  String get wilaya_28;

  /// No description provided for @wilaya_29.
  ///
  /// In fr, this message translates to:
  /// **'Mascara'**
  String get wilaya_29;

  /// No description provided for @wilaya_30.
  ///
  /// In fr, this message translates to:
  /// **'Ouargla'**
  String get wilaya_30;

  /// No description provided for @wilaya_31.
  ///
  /// In fr, this message translates to:
  /// **'Oran'**
  String get wilaya_31;

  /// No description provided for @wilaya_32.
  ///
  /// In fr, this message translates to:
  /// **'El Bayadh'**
  String get wilaya_32;

  /// No description provided for @wilaya_33.
  ///
  /// In fr, this message translates to:
  /// **'Illizi'**
  String get wilaya_33;

  /// No description provided for @wilaya_34.
  ///
  /// In fr, this message translates to:
  /// **'Bordj Bou Arréridj'**
  String get wilaya_34;

  /// No description provided for @wilaya_35.
  ///
  /// In fr, this message translates to:
  /// **'Boumerdès'**
  String get wilaya_35;

  /// No description provided for @wilaya_36.
  ///
  /// In fr, this message translates to:
  /// **'El Tarf'**
  String get wilaya_36;

  /// No description provided for @wilaya_37.
  ///
  /// In fr, this message translates to:
  /// **'Tindouf'**
  String get wilaya_37;

  /// No description provided for @wilaya_38.
  ///
  /// In fr, this message translates to:
  /// **'Tissemsilt'**
  String get wilaya_38;

  /// No description provided for @wilaya_39.
  ///
  /// In fr, this message translates to:
  /// **'El Oued'**
  String get wilaya_39;

  /// No description provided for @wilaya_40.
  ///
  /// In fr, this message translates to:
  /// **'Khenchela'**
  String get wilaya_40;

  /// No description provided for @wilaya_41.
  ///
  /// In fr, this message translates to:
  /// **'Souk Ahras'**
  String get wilaya_41;

  /// No description provided for @wilaya_42.
  ///
  /// In fr, this message translates to:
  /// **'Tipaza'**
  String get wilaya_42;

  /// No description provided for @wilaya_43.
  ///
  /// In fr, this message translates to:
  /// **'Mila'**
  String get wilaya_43;

  /// No description provided for @wilaya_44.
  ///
  /// In fr, this message translates to:
  /// **'Aïn Defla'**
  String get wilaya_44;

  /// No description provided for @wilaya_45.
  ///
  /// In fr, this message translates to:
  /// **'Naâma'**
  String get wilaya_45;

  /// No description provided for @wilaya_46.
  ///
  /// In fr, this message translates to:
  /// **'Aïn Témouchent'**
  String get wilaya_46;

  /// No description provided for @wilaya_47.
  ///
  /// In fr, this message translates to:
  /// **'Ghardaïa'**
  String get wilaya_47;

  /// No description provided for @wilaya_48.
  ///
  /// In fr, this message translates to:
  /// **'Relizane'**
  String get wilaya_48;

  /// No description provided for @wilaya_49.
  ///
  /// In fr, this message translates to:
  /// **'El M\'Ghair'**
  String get wilaya_49;

  /// No description provided for @wilaya_50.
  ///
  /// In fr, this message translates to:
  /// **'El Meniaa'**
  String get wilaya_50;

  /// No description provided for @wilaya_51.
  ///
  /// In fr, this message translates to:
  /// **'Ouled Djellal'**
  String get wilaya_51;

  /// No description provided for @wilaya_52.
  ///
  /// In fr, this message translates to:
  /// **'Bordj Baji Mokhtar'**
  String get wilaya_52;

  /// No description provided for @wilaya_53.
  ///
  /// In fr, this message translates to:
  /// **'Béni Abbès'**
  String get wilaya_53;

  /// No description provided for @wilaya_54.
  ///
  /// In fr, this message translates to:
  /// **'Timimoun'**
  String get wilaya_54;

  /// No description provided for @wilaya_55.
  ///
  /// In fr, this message translates to:
  /// **'Touggourt'**
  String get wilaya_55;

  /// No description provided for @wilaya_56.
  ///
  /// In fr, this message translates to:
  /// **'Djanet'**
  String get wilaya_56;

  /// No description provided for @wilaya_57.
  ///
  /// In fr, this message translates to:
  /// **'In Salah'**
  String get wilaya_57;

  /// No description provided for @wilaya_58.
  ///
  /// In fr, this message translates to:
  /// **'In Guezzam'**
  String get wilaya_58;

  /// No description provided for @requiredField.
  ///
  /// In fr, this message translates to:
  /// **'Ce champ est requis'**
  String get requiredField;

  /// No description provided for @edited.
  ///
  /// In fr, this message translates to:
  /// **'Modifié'**
  String get edited;

  /// No description provided for @isActive.
  ///
  /// In fr, this message translates to:
  /// **'Actif'**
  String get isActive;

  /// No description provided for @youAreVisibleToCustomers.
  ///
  /// In fr, this message translates to:
  /// **'Vous êtes visible pour les clients'**
  String get youAreVisibleToCustomers;

  /// No description provided for @youAreCurrentlyHidden.
  ///
  /// In fr, this message translates to:
  /// **'Vous êtes actuellement caché'**
  String get youAreCurrentlyHidden;

  /// No description provided for @ratingSubmittedSuccessfully.
  ///
  /// In fr, this message translates to:
  /// **'Votre évaluation a été envoyée avec succès'**
  String get ratingSubmittedSuccessfully;

  /// No description provided for @locationRequiredTitle.
  ///
  /// In fr, this message translates to:
  /// **'Emplacement requis'**
  String get locationRequiredTitle;

  /// No description provided for @deleteAccount.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le compte'**
  String get deleteAccount;

  /// AppBar title for the delete account screen
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le compte'**
  String get deleteAccountTitle;

  /// Step 0 headline warning the user
  ///
  /// In fr, this message translates to:
  /// **'Cette action est irréversible'**
  String get deleteAccountIrreversibleTitle;

  /// Step 0 subtitle asking user to read warnings
  ///
  /// In fr, this message translates to:
  /// **'Veuillez lire attentivement avant de continuer.'**
  String get deleteAccountReadCarefully;

  /// Warning card 1 title
  ///
  /// In fr, this message translates to:
  /// **'Toutes vos données seront supprimées définitivement'**
  String get deleteAccountWarning1Title;

  /// Warning card 1 subtitle
  ///
  /// In fr, this message translates to:
  /// **'Publications, messages, historique et paramètres — perdus pour toujours.'**
  String get deleteAccountWarning1Subtitle;

  /// Warning card 2 title
  ///
  /// In fr, this message translates to:
  /// **'Votre compte ne pourra pas être récupéré'**
  String get deleteAccountWarning2Title;

  /// Warning card 2 subtitle
  ///
  /// In fr, this message translates to:
  /// **'Une fois supprimé, il est impossible de restaurer votre compte ou vos données.'**
  String get deleteAccountWarning2Subtitle;

  /// Warning card 3 title
  ///
  /// In fr, this message translates to:
  /// **'Les données partagées peuvent rester visibles'**
  String get deleteAccountWarning3Title;

  /// Warning card 3 subtitle
  ///
  /// In fr, this message translates to:
  /// **'Le contenu que vous avez partagé avec d\'autres peut encore apparaître pour eux.'**
  String get deleteAccountWarning3Subtitle;

  /// Checkbox acknowledgement label
  ///
  /// In fr, this message translates to:
  /// **'Je comprends que la suppression de mon compte est permanente et ne peut pas être annulée.'**
  String get deleteAccountAcknowledgement;

  /// Continue button label
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get continueLabel;

  /// Step 1 headline for type-to-confirm step
  ///
  /// In fr, this message translates to:
  /// **'Confirmation finale'**
  String get deleteAccountFinalConfirmationTitle;

  /// Prefix before the confirm phrase — keep the trailing space
  ///
  /// In fr, this message translates to:
  /// **'Tapez '**
  String get deleteAccountTypeInstruction;

  /// Suffix after the confirm phrase — keep the leading space
  ///
  /// In fr, this message translates to:
  /// **' ci-dessous pour confirmer.'**
  String get deleteAccountTypeInstructionSuffix;

  /// Validation error shown when the typed phrase doesn't match
  ///
  /// In fr, this message translates to:
  /// **'Tapez exactement : {phrase}'**
  String deleteAccountTypeExactly(String phrase);

  /// Label above the confirmation text field
  ///
  /// In fr, this message translates to:
  /// **'Tapez la phrase ci-dessus'**
  String get deleteAccountTypePhraseLabel;

  /// Hint text inside the confirmation text field
  ///
  /// In fr, this message translates to:
  /// **'Tapez ici...'**
  String get deleteAccountTypeHint;

  /// Final destructive delete button label
  ///
  /// In fr, this message translates to:
  /// **'Supprimer définitivement le compte'**
  String get deleteAccountConfirmButton;

  /// Cancel button label on the confirm step
  ///
  /// In fr, this message translates to:
  /// **'Non, conserver mon compte'**
  String get deleteAccountKeepButton;

  /// Error dialog title
  ///
  /// In fr, this message translates to:
  /// **'Erreur'**
  String get deleteAccountErrorTitle;

  /// Error message for unauthenticated user
  ///
  /// In fr, this message translates to:
  /// **'Vous n\'êtes pas autorisé à supprimer votre compte.'**
  String get deleteAccountErrorUnauthenticated;

  /// Error message for permission denied
  ///
  /// In fr, this message translates to:
  /// **'Vous n\'avez pas la permission de supprimer ce compte.'**
  String get deleteAccountErrorPermissionDenied;

  /// Error message for not found
  ///
  /// In fr, this message translates to:
  /// **'Compte introuvable.'**
  String get deleteAccountErrorNotFound;

  /// Generic error message
  ///
  /// In fr, this message translates to:
  /// **'Une erreur s\'est produite lors de la suppression du compte.'**
  String get deleteAccountErrorGeneric;

  /// Error message for reauth required
  ///
  /// In fr, this message translates to:
  /// **'Une ré-authentification est requise avant de supprimer le compte.'**
  String get deleteAccountReauthRequired;

  /// All bookings filter chip
  ///
  /// In fr, this message translates to:
  /// **'Toutes les réservations'**
  String get allBookings;

  /// Select wilaya title
  ///
  /// In fr, this message translates to:
  /// **'Sélectionner une wilaya'**
  String get selectWilaya;

  /// Search wilaya hint
  ///
  /// In fr, this message translates to:
  /// **'Rechercher une wilaya...'**
  String get searchWilaya;

  /// No wilaya found message
  ///
  /// In fr, this message translates to:
  /// **'Aucune wilaya trouvée'**
  String get noWilayaFound;

  /// Rate client button label
  ///
  /// In fr, this message translates to:
  /// **'Évaluer le client'**
  String get rateClient;

  /// Search bar placeholder
  ///
  /// In fr, this message translates to:
  /// **'Rechercher des services...'**
  String get searchForServices;

  /// No results message
  ///
  /// In fr, this message translates to:
  /// **'Aucun résultat'**
  String get noResults;

  /// No description provided for @searchForHelp.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher de l\'aide…'**
  String get searchForHelp;

  /// No description provided for @contactSupport.
  ///
  /// In fr, this message translates to:
  /// **'Contacter le support'**
  String get contactSupport;

  /// No description provided for @submitRequest.
  ///
  /// In fr, this message translates to:
  /// **'Soumettre une demande'**
  String get submitRequest;

  /// No description provided for @submitRequestSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Décrivez votre problème et joignez une capture'**
  String get submitRequestSubtitle;

  /// No description provided for @issueCategory.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie de problème'**
  String get issueCategory;

  /// No description provided for @describeYourIssue.
  ///
  /// In fr, this message translates to:
  /// **'Décrivez votre problème'**
  String get describeYourIssue;

  /// No description provided for @sendRequest.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer la demande'**
  String get sendRequest;

  /// No description provided for @requestSubmitted.
  ///
  /// In fr, this message translates to:
  /// **'Demande soumise — nous vous contacterons bientôt.'**
  String get requestSubmitted;

  /// No description provided for @emailUs.
  ///
  /// In fr, this message translates to:
  /// **'Nous envoyer un e-mail'**
  String get emailUs;

  /// No description provided for @emailCopied.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail copiée'**
  String get emailCopied;

  /// No description provided for @faqHeader.
  ///
  /// In fr, this message translates to:
  /// **'Foire aux questions'**
  String get faqHeader;

  /// No description provided for @noResultsFoundHelp.
  ///
  /// In fr, this message translates to:
  /// **'Aucun résultat trouvé. Essayez d\'autres mots-clés.'**
  String get noResultsFoundHelp;

  /// No description provided for @trustAndSafety.
  ///
  /// In fr, this message translates to:
  /// **'Confiance et sécurité'**
  String get trustAndSafety;

  /// No description provided for @reportIssue.
  ///
  /// In fr, this message translates to:
  /// **'Signaler un problème'**
  String get reportIssue;

  /// No description provided for @reportIssueSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Parlez-nous d\'une réservation ou d\'une transaction qui s\'est mal passée'**
  String get reportIssueSubtitle;

  /// No description provided for @weWillReview.
  ///
  /// In fr, this message translates to:
  /// **'Nous examinerons les deux versions et répondrons dans les 24 heures.'**
  String get weWillReview;

  /// No description provided for @bookingIdIfApplicable.
  ///
  /// In fr, this message translates to:
  /// **'ID de réservation (le cas échéant)'**
  String get bookingIdIfApplicable;

  /// No description provided for @whatHappened.
  ///
  /// In fr, this message translates to:
  /// **'Que s\'est-il passé ?'**
  String get whatHappened;

  /// No description provided for @submitReport.
  ///
  /// In fr, this message translates to:
  /// **'Soumettre le rapport'**
  String get submitReport;

  /// No description provided for @issueReported.
  ///
  /// In fr, this message translates to:
  /// **'Problème signalé. Nous vous contacterons dans les 24 heures.'**
  String get issueReported;

  /// No description provided for @safetyCenter.
  ///
  /// In fr, this message translates to:
  /// **'Centre de sécurité'**
  String get safetyCenter;

  /// No description provided for @safetyCenterSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Contacts d\'urgence et consignes de sécurité'**
  String get safetyCenterSubtitle;

  /// No description provided for @legalAndAppInfo.
  ///
  /// In fr, this message translates to:
  /// **'Informations légales et sur l\'application'**
  String get legalAndAppInfo;

  /// No description provided for @termsOfService.
  ///
  /// In fr, this message translates to:
  /// **'Conditions d\'utilisation'**
  String get termsOfService;

  /// No description provided for @reviewUsageTerms.
  ///
  /// In fr, this message translates to:
  /// **'Consultez nos conditions d\'utilisation'**
  String get reviewUsageTerms;

  /// No description provided for @appVersionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Version de l\'application {version}'**
  String appVersionTitle(String version);

  /// No description provided for @buildNumberTitle.
  ///
  /// In fr, this message translates to:
  /// **'Build {buildNumber}'**
  String buildNumberTitle(String buildNumber);

  /// No description provided for @catBookingProblem.
  ///
  /// In fr, this message translates to:
  /// **'Problème de réservation'**
  String get catBookingProblem;

  /// No description provided for @catPaymentIssue.
  ///
  /// In fr, this message translates to:
  /// **'Problème de paiement'**
  String get catPaymentIssue;

  /// No description provided for @catAccountAccess.
  ///
  /// In fr, this message translates to:
  /// **'Accès au compte'**
  String get catAccountAccess;

  /// No description provided for @catProviderComplaint.
  ///
  /// In fr, this message translates to:
  /// **'Plainte concernant un prestataire'**
  String get catProviderComplaint;

  /// No description provided for @catClientComplaint.
  ///
  /// In fr, this message translates to:
  /// **'Plainte concernant un client'**
  String get catClientComplaint;

  /// No description provided for @catBugReport.
  ///
  /// In fr, this message translates to:
  /// **'Rapport de bug'**
  String get catBugReport;

  /// No description provided for @catOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get catOther;

  /// No description provided for @faqCatAccount.
  ///
  /// In fr, this message translates to:
  /// **'Compte et profil'**
  String get faqCatAccount;

  /// No description provided for @faqAccountQ1.
  ///
  /// In fr, this message translates to:
  /// **'Comment réinitialiser mon mot de passe ?'**
  String get faqAccountQ1;

  /// No description provided for @faqAccountA1.
  ///
  /// In fr, this message translates to:
  /// **'Rendez-vous sur l\'écran de connexion et appuyez sur \"Mot de passe oublié\". Saisissez votre adresse e-mail enregistrée et vous recevrez un lien de réinitialisation en quelques minutes. Vérifiez vos spams si vous ne le trouvez pas.'**
  String get faqAccountA1;

  /// No description provided for @faqAccountQ2.
  ///
  /// In fr, this message translates to:
  /// **'Comment mettre à jour mes informations personnelles ?'**
  String get faqAccountQ2;

  /// No description provided for @faqAccountA2.
  ///
  /// In fr, this message translates to:
  /// **'Accédez à Mon profil → Modifier le profil. Vous pouvez y modifier votre nom, numéro de téléphone, photo et wilaya. Les modifications sont enregistrées dès que vous appuyez sur Enregistrer les modifications.'**
  String get faqAccountA2;

  /// No description provided for @faqAccountQ3.
  ///
  /// In fr, this message translates to:
  /// **'Puis-je m\'inscrire à la fois en tant que client et prestataire ?'**
  String get faqAccountQ3;

  /// No description provided for @faqAccountA3.
  ///
  /// In fr, this message translates to:
  /// **'Non, vous devez choisir un seul rôle lors de la création de votre compte : client ou prestataire de services. Si vous souhaitez changer de rôle, contactez notre support par e-mail.'**
  String get faqAccountA3;

  /// No description provided for @faqAccountQ4.
  ///
  /// In fr, this message translates to:
  /// **'Comment supprimer mon compte ?'**
  String get faqAccountQ4;

  /// No description provided for @faqAccountA4.
  ///
  /// In fr, this message translates to:
  /// **'Accédez à Mon profil → Paramètres → Supprimer le compte. Lisez attentivement les avertissements, puis confirmez la suppression en saisissant la phrase requise. La suppression est définitive et irréversible.'**
  String get faqAccountA4;

  /// No description provided for @faqCatClients.
  ///
  /// In fr, this message translates to:
  /// **'Pour les clients'**
  String get faqCatClients;

  /// No description provided for @faqClientsQ1.
  ///
  /// In fr, this message translates to:
  /// **'Comment réserver un prestataire ?'**
  String get faqClientsQ1;

  /// No description provided for @faqClientsA1.
  ///
  /// In fr, this message translates to:
  /// **'Recherchez le service dont vous avez besoin depuis la page d\'accueil ou la barre de recherche, sélectionnez le prestataire souhaité, puis appuyez sur Réserver. Choisissez la date, l\'heure et votre emplacement, ajoutez des notes si nécessaire, puis confirmez la réservation. Vous recevrez une notification dès acceptation.'**
  String get faqClientsA1;

  /// No description provided for @faqClientsQ2.
  ///
  /// In fr, this message translates to:
  /// **'Comment suivre l\'état de ma réservation ?'**
  String get faqClientsQ2;

  /// No description provided for @faqClientsA2.
  ///
  /// In fr, this message translates to:
  /// **'Accédez à l\'onglet Réservations dans la barre inférieure. Vous y trouverez toutes vos réservations avec leur statut actuel : en attente, confirmé, terminé ou annulé. Appuyez sur une réservation pour afficher tous ses détails.'**
  String get faqClientsA2;

  /// No description provided for @faqClientsQ3.
  ///
  /// In fr, this message translates to:
  /// **'Comment contacter mon prestataire ?'**
  String get faqClientsQ3;

  /// No description provided for @faqClientsA3.
  ///
  /// In fr, this message translates to:
  /// **'Une fois la réservation confirmée, vous pouvez ouvrir la conversation directement depuis la page de détails de la réservation ou depuis l\'onglet Messages dans la barre inférieure.'**
  String get faqClientsA3;

  /// No description provided for @faqClientsQ4.
  ///
  /// In fr, this message translates to:
  /// **'Comment laisser un avis sur un prestataire ?'**
  String get faqClientsQ4;

  /// No description provided for @faqClientsA4.
  ///
  /// In fr, this message translates to:
  /// **'Une fois le service terminé, un bouton d\'évaluation apparaîtra dans les détails de la réservation. Vous pouvez attribuer une note de 1 à 5 étoiles et ajouter un commentaire optionnel. Les avis aident les autres clients à faire leur choix.'**
  String get faqClientsA4;

  /// No description provided for @faqClientsQ5.
  ///
  /// In fr, this message translates to:
  /// **'Que faire en cas de problème avec ma réservation ?'**
  String get faqClientsQ5;

  /// No description provided for @faqClientsA5.
  ///
  /// In fr, this message translates to:
  /// **'Accédez aux détails de la réservation et appuyez sur Soumettre une demande, ou contactez-nous directement à fixaalgeria@gmail.com en mentionnant le numéro de réservation et la nature du problème. Nous vous répondrons dans les plus brefs délais.'**
  String get faqClientsA5;

  /// No description provided for @faqCatProviders.
  ///
  /// In fr, this message translates to:
  /// **'Pour les prestataires'**
  String get faqCatProviders;

  /// No description provided for @faqProvidersQ1.
  ///
  /// In fr, this message translates to:
  /// **'Comment recevoir des demandes de réservation ?'**
  String get faqProvidersQ1;

  /// No description provided for @faqProvidersA1.
  ///
  /// In fr, this message translates to:
  /// **'Assurez-vous d\'être \"en ligne\" depuis votre tableau de bord. Lorsqu\'une nouvelle demande de réservation arrive, vous recevrez une notification immédiate. Accédez aux détails de la demande pour l\'accepter ou la refuser.'**
  String get faqProvidersA1;

  /// No description provided for @faqProvidersQ2.
  ///
  /// In fr, this message translates to:
  /// **'Comment gérer mon planning ?'**
  String get faqProvidersQ2;

  /// No description provided for @faqProvidersA2.
  ///
  /// In fr, this message translates to:
  /// **'Depuis le tableau de bord du prestataire, appuyez sur Calendrier pour voir les réservations prévues pour la journée. Vous pouvez aussi appuyer sur Voir le calendrier pour afficher votre programme hebdomadaire et gérer vos disponibilités.'**
  String get faqProvidersA2;

  /// No description provided for @faqProvidersQ3.
  ///
  /// In fr, this message translates to:
  /// **'Comment ajouter ou modifier mon portfolio ?'**
  String get faqProvidersQ3;

  /// No description provided for @faqProvidersA3.
  ///
  /// In fr, this message translates to:
  /// **'Accédez à votre profil → Partagez. Vous pouvez y ajouter des photos et une description de vos travaux précédents pour mettre en valeur vos compétences et attirer plus de clients. Vous pouvez publier jusqu\'à 5 photos par publication.'**
  String get faqProvidersA3;

  /// No description provided for @faqProvidersQ4.
  ///
  /// In fr, this message translates to:
  /// **'Comment contrôler la visibilité de mon profil ?'**
  String get faqProvidersQ4;

  /// No description provided for @faqProvidersA4.
  ///
  /// In fr, this message translates to:
  /// **'Depuis le tableau de bord, vous pouvez basculer entre \"En ligne\" et \"Hors ligne\". Quand vous êtes en ligne, votre profil apparaît dans les résultats de recherche des clients. Si vous n\'êtes pas disponible, passez hors ligne pour masquer temporairement votre profil.'**
  String get faqProvidersA4;

  /// No description provided for @faqProvidersQ5.
  ///
  /// In fr, this message translates to:
  /// **'Comment gérer un problème avec un client ?'**
  String get faqProvidersQ5;

  /// No description provided for @faqProvidersA5.
  ///
  /// In fr, this message translates to:
  /// **'En cas de problème avec un client, utilisez d\'abord la messagerie intégrée pour tenter de le résoudre à l\'amiable. Si le problème persiste, soumettez une demande depuis la page de réservation ou contactez-nous à fixaalgeria@gmail.com. Notre équipe prendra en charge le dossier sous 24 heures.'**
  String get faqProvidersA5;

  /// Booking problem
  ///
  /// In fr, this message translates to:
  /// **'Problème de réservation'**
  String get bookingProblem;

  /// Payment issue
  ///
  /// In fr, this message translates to:
  /// **'Problème de paiement'**
  String get paymentIssue;

  /// Account access issue
  ///
  /// In fr, this message translates to:
  /// **'Problème d\'accès au compte'**
  String get accountAccess;

  /// Provider complaint
  ///
  /// In fr, this message translates to:
  /// **'Plainte contre le prestataire'**
  String get providerComplaint;

  /// Client complaint
  ///
  /// In fr, this message translates to:
  /// **'Plainte contre le client'**
  String get clientComplaint;

  /// Bug report
  ///
  /// In fr, this message translates to:
  /// **'Rapport de bug'**
  String get bugReport;

  /// Other
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get other;

  /// Category dropdown validation message
  ///
  /// In fr, this message translates to:
  /// **'Veuillez sélectionner une catégorie'**
  String get pleaseSelectCategory;

  /// Description field too short validation message
  ///
  /// In fr, this message translates to:
  /// **'La description est trop courte (au moins 10 caractères)'**
  String get descriptionTooShort;

  /// Submit error message
  ///
  /// In fr, this message translates to:
  /// **'Échec de l\'envoi de la demande. Veuillez réessayer.'**
  String get submitFailed;

  /// No description provided for @chooseTime.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez une heure'**
  String get chooseTime;

  /// No description provided for @selectTime.
  ///
  /// In fr, this message translates to:
  /// **'CHOISISSEZ UNE HEURE'**
  String get selectTime;

  /// No description provided for @editTime.
  ///
  /// In fr, this message translates to:
  /// **'Modifier l\'heure'**
  String get editTime;

  /// No description provided for @scheduleBooking.
  ///
  /// In fr, this message translates to:
  /// **'Planifier la réservation'**
  String get scheduleBooking;

  /// No description provided for @notifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @markAllRead.
  ///
  /// In fr, this message translates to:
  /// **'Marquer tout comme lu'**
  String get markAllRead;

  /// No description provided for @yesterday.
  ///
  /// In fr, this message translates to:
  /// **'Hier'**
  String get yesterday;

  /// No description provided for @earlier.
  ///
  /// In fr, this message translates to:
  /// **'Plus tôt'**
  String get earlier;

  /// No description provided for @noNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Aucune notification'**
  String get noNotifications;

  /// No description provided for @newBookingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle demande'**
  String get newBookingTitle;

  /// No description provided for @newRatingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle évaluation'**
  String get newRatingTitle;

  /// No description provided for @bookingStatusUpdateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Statut de la réservation modifié'**
  String get bookingStatusUpdateTitle;

  /// No description provided for @ratingUpdatedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Évaluation modifiée'**
  String get ratingUpdatedTitle;

  /// No description provided for @newBookingBody.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle demande de réservation'**
  String get newBookingBody;

  /// No description provided for @newRatingBody.
  ///
  /// In fr, this message translates to:
  /// **'Un utilisateur a attribué une nouvelle note à votre service.'**
  String get newRatingBody;

  /// No description provided for @bookingStatusUpdateBody.
  ///
  /// In fr, this message translates to:
  /// **'Mise à jour du statut de la réservation'**
  String get bookingStatusUpdateBody;

  /// No description provided for @ratingUpdatedBody.
  ///
  /// In fr, this message translates to:
  /// **'La note attribuée a été mise à jour par l\'utilisateur.'**
  String get ratingUpdatedBody;

  /// No description provided for @bookingDateTimeUpdateBody.
  ///
  /// In fr, this message translates to:
  /// **'Mise à jour de la date et de l\'heure de la réservation'**
  String get bookingDateTimeUpdateBody;

  /// No description provided for @bookingDateTimeUpdateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mise de la réservation'**
  String get bookingDateTimeUpdateTitle;

  /// No description provided for @somethingWentWrong.
  ///
  /// In fr, this message translates to:
  /// **'Quelque chose s\'est mal passé. Veuillez réessayer.'**
  String get somethingWentWrong;

  /// No description provided for @myRequests.
  ///
  /// In fr, this message translates to:
  /// **'Mes demandes'**
  String get myRequests;

  /// No description provided for @imageTooLarge.
  ///
  /// In fr, this message translates to:
  /// **'L\'image est trop volumineuse. Veuillez sélectionner une image de moins de 10 Mo.'**
  String get imageTooLarge;

  /// Title of the geo notice shown to a new client in a non-activated wilaya
  ///
  /// In fr, this message translates to:
  /// **'L\'application n\'est pas encore active dans votre wilaya'**
  String get geoClientNoticeTitle;

  /// Body of the geo notice shown to a new client in a non-activated wilaya
  ///
  /// In fr, this message translates to:
  /// **'Vous pouvez tout de même obtenir des services depuis les wilayas voisines. Continuez votre navigation pour utiliser l\'application normalement.'**
  String get geoClientNoticeBody;

  /// Title of the geo notice shown to a new worker in a non-activated wilaya
  ///
  /// In fr, this message translates to:
  /// **'L\'application sera bientôt active dans votre wilaya'**
  String get geoWorkerNoticeTitle;

  /// Body of the geo notice shown to a new worker in a non-activated wilaya
  ///
  /// In fr, this message translates to:
  /// **'Veuillez patienter, nous vous informerons dès son activation. En attendant, vous pouvez continuer votre navigation et recevoir des services depuis les wilayas voisines.'**
  String get geoWorkerNoticeBody;

  /// Button to dismiss the geo notice and keep using the app
  ///
  /// In fr, this message translates to:
  /// **'Continuer la navigation'**
  String get geoContinueBrowsing;

  /// No description provided for @retry.
  ///
  /// In fr, this message translates to:
  /// **'réessayer'**
  String get retry;

  /// No description provided for @thisWeekSchedule.
  ///
  /// In fr, this message translates to:
  /// **'Calendrier de la semaine'**
  String get thisWeekSchedule;

  /// No description provided for @noScheduleThisWeek.
  ///
  /// In fr, this message translates to:
  /// **'Aucun horaire cette semaine'**
  String get noScheduleThisWeek;

  /// No description provided for @couldntFindService.
  ///
  /// In fr, this message translates to:
  /// **'Je n\'ai pas trouvé le service que je cherche ?'**
  String get couldntFindService;

  /// No description provided for @serviceName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du service'**
  String get serviceName;

  /// No description provided for @serviceDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description du service'**
  String get serviceDescription;

  /// No description provided for @serviceRequestSubmitted.
  ///
  /// In fr, this message translates to:
  /// **'Demande de service soumise avec succès!'**
  String get serviceRequestSubmitted;

  /// No description provided for @serviceNameEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez entrer le nom du service'**
  String get serviceNameEmpty;

  /// No description provided for @serviceDescriptionEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez entrer la description du service'**
  String get serviceDescriptionEmpty;

  /// No description provided for @youCanRegesterWithAnotherServiceforNow.
  ///
  /// In fr, this message translates to:
  /// **'Inscrivez-vous via un autre service pour le moment. Nous vous préviendrons dès que celui-ci sera prêt'**
  String get youCanRegesterWithAnotherServiceforNow;

  /// No description provided for @light.
  ///
  /// In fr, this message translates to:
  /// **'Lumière'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In fr, this message translates to:
  /// **'Sombre'**
  String get dark;

  /// No description provided for @requiresOnSiteVisit.
  ///
  /// In fr, this message translates to:
  /// **'Déplacement sur place requis'**
  String get requiresOnSiteVisit;

  /// No description provided for @onSiteVisit.
  ///
  /// In fr, this message translates to:
  /// **'Visite sur place'**
  String get onSiteVisit;

  /// No description provided for @noVisitRequired.
  ///
  /// In fr, this message translates to:
  /// **'Sans déplacement'**
  String get noVisitRequired;

  /// No description provided for @shareCard.
  ///
  /// In fr, this message translates to:
  /// **'Partager mon card'**
  String get shareCard;

  /// No description provided for @shareCardTitle.
  ///
  /// In fr, this message translates to:
  /// **'Partagez votre profil'**
  String get shareCardTitle;

  /// No description provided for @shareCardLight.
  ///
  /// In fr, this message translates to:
  /// **'Clair'**
  String get shareCardLight;

  /// No description provided for @shareCardDark.
  ///
  /// In fr, this message translates to:
  /// **'Sombre'**
  String get shareCardDark;

  /// No description provided for @shareCardDownload.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger'**
  String get shareCardDownload;

  /// No description provided for @shareCardShare.
  ///
  /// In fr, this message translates to:
  /// **'Partager'**
  String get shareCardShare;

  /// No description provided for @shareCardSaved.
  ///
  /// In fr, this message translates to:
  /// **'Enregistré dans la galerie'**
  String get shareCardSaved;

  /// No description provided for @shareCardPermissionDenied.
  ///
  /// In fr, this message translates to:
  /// **'Accès à la galerie refusé'**
  String get shareCardPermissionDenied;

  /// No description provided for @shareCardFailed.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur est survenue, réessayez'**
  String get shareCardFailed;

  /// No description provided for @shareCardVerified.
  ///
  /// In fr, this message translates to:
  /// **'VÉRIFIÉ'**
  String get shareCardVerified;

  /// No description provided for @shareCardDefaultName.
  ///
  /// In fr, this message translates to:
  /// **'Spécialiste Fixa'**
  String get shareCardDefaultName;

  /// No description provided for @shareCardDefaultService.
  ///
  /// In fr, this message translates to:
  /// **'FIXA PRO'**
  String get shareCardDefaultService;

  /// No description provided for @shareCardWilaya.
  ///
  /// In fr, this message translates to:
  /// **'Wilaya {number}'**
  String shareCardWilaya(Object number);

  /// No description provided for @shareCardNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau'**
  String get shareCardNew;

  /// No description provided for @shareCardRating.
  ///
  /// In fr, this message translates to:
  /// **'Note'**
  String get shareCardRating;

  /// No description provided for @shareCardExperience.
  ///
  /// In fr, this message translates to:
  /// **'Expérience'**
  String get shareCardExperience;

  /// No description provided for @shareCardYears.
  ///
  /// In fr, this message translates to:
  /// **'{count}+ ans'**
  String shareCardYears(Object count);

  /// No description provided for @shareCardJobsDone.
  ///
  /// In fr, this message translates to:
  /// **'Missions'**
  String get shareCardJobsDone;

  /// No description provided for @shareCardCta.
  ///
  /// In fr, this message translates to:
  /// **'Réservez-moi directement sur FIXA'**
  String get shareCardCta;

  /// No description provided for @shareCardShareText.
  ///
  /// In fr, this message translates to:
  /// **'{name} – {service}. Réservez-moi directement sur FIXA !'**
  String shareCardShareText(Object name, Object service);

  /// No description provided for @onboardingPathProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get onboardingPathProfile;

  /// No description provided for @onboardingPathEditInfo.
  ///
  /// In fr, this message translates to:
  /// **'Modifier infos'**
  String get onboardingPathEditInfo;

  /// No description provided for @onboardingPathLocal.
  ///
  /// In fr, this message translates to:
  /// **'Local'**
  String get onboardingPathLocal;

  /// No description provided for @onboardingShareBubbleTip.
  ///
  /// In fr, this message translates to:
  /// **'Appuyez ci-dessous pour prévisualiser votre carte professionnelle prête à partager et l\'envoyer directement sur vos réseaux sociaux.'**
  String get onboardingShareBubbleTip;

  /// No description provided for @hasBusinessLocal.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai un local ou un atelier'**
  String get hasBusinessLocal;

  /// No description provided for @onboardingLocalTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez un local ou un atelier ?'**
  String get onboardingLocalTitle;

  /// No description provided for @onboardingLocalDescription.
  ///
  /// In fr, this message translates to:
  /// **'Permettez aux clients de vous trouver facilement sur la carte en ajoutant l\'adresse de votre local.'**
  String get onboardingLocalDescription;

  /// No description provided for @onboardingNext.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get onboardingNext;

  /// No description provided for @onboardingShareTitle.
  ///
  /// In fr, this message translates to:
  /// **'Partagez votre profil partout'**
  String get onboardingShareTitle;

  /// No description provided for @onboardingShareDescription.
  ///
  /// In fr, this message translates to:
  /// **'Exportez votre carte Fixa et publiez-la sur Facebook, Instagram ou WhatsApp pour attirer plus de clients.'**
  String get onboardingShareDescription;

  /// No description provided for @onboardingOpenShareCard.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir la carte de partage'**
  String get onboardingOpenShareCard;

  /// No description provided for @onboardingMaybeLater.
  ///
  /// In fr, this message translates to:
  /// **'Plus tard'**
  String get onboardingMaybeLater;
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
      <String>['ar', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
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
