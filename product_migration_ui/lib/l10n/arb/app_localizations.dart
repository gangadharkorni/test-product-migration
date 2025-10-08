import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'arb/app_localizations.dart';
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
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @defaultErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get defaultErrorTitle;

  /// No description provided for @papaJohns.
  ///
  /// In en, this message translates to:
  /// **'Papa Johns'**
  String get papaJohns;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @deals.
  ///
  /// In en, this message translates to:
  /// **'Deals'**
  String get deals;

  /// No description provided for @rewards.
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get rewards;

  /// No description provided for @cart.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cart;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPassword;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get logIn;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @createAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an Account'**
  String get createAnAccount;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @delivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get delivery;

  /// No description provided for @carryout.
  ///
  /// In en, this message translates to:
  /// **'Carryout'**
  String get carryout;

  /// No description provided for @createAccountSmsConsentForUS.
  ///
  /// In en, this message translates to:
  /// **'US residents\n\nI agree to receive auto-dialed text messages at the mobile phone number I entered above from and on behalf of Papa Johns, including marketing offers. Consent is not required and is not a condition for purchase. By checking this box, I am providing my digital signature. Message and data rates may apply. 6 message per month. To opt out, text STOP to {smsShortCodeNumber} (confirmation will be sent); for help, text HELP to {smsShortCodeNumber}. Available only in the U.S.'**
  String createAccountSmsConsentForUS(String smsShortCodeNumber);

  /// No description provided for @deliveryHours.
  ///
  /// In en, this message translates to:
  /// **'Delivery Hours'**
  String get deliveryHours;

  /// No description provided for @carryoutHours.
  ///
  /// In en, this message translates to:
  /// **'Carryout Hours'**
  String get carryoutHours;

  /// No description provided for @primaryAddress.
  ///
  /// In en, this message translates to:
  /// **'Primary Address'**
  String get primaryAddress;

  /// No description provided for @unavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get unavailable;

  /// No description provided for @directions.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get directions;

  /// No description provided for @getDirections.
  ///
  /// In en, this message translates to:
  /// **'Get Directions'**
  String get getDirections;

  /// No description provided for @carryoutFromThisStore.
  ///
  /// In en, this message translates to:
  /// **'Carryout from this Store'**
  String get carryoutFromThisStore;

  /// No description provided for @viewMenu.
  ///
  /// In en, this message translates to:
  /// **'View Menu'**
  String get viewMenu;

  /// No description provided for @searchType.
  ///
  /// In en, this message translates to:
  /// **'Search Residence/Business/Hotel'**
  String get searchType;

  /// No description provided for @zipCode.
  ///
  /// In en, this message translates to:
  /// **'Zip Code'**
  String get zipCode;

  /// No description provided for @postalCode.
  ///
  /// In en, this message translates to:
  /// **'Postal Code'**
  String get postalCode;

  /// No description provided for @zipCodePostalCode.
  ///
  /// In en, this message translates to:
  /// **'Zip Code/Postal Code'**
  String get zipCodePostalCode;

  /// No description provided for @zip.
  ///
  /// In en, this message translates to:
  /// **'Zip'**
  String get zip;

  /// No description provided for @deliverTo.
  ///
  /// In en, this message translates to:
  /// **'Deliver to'**
  String get deliverTo;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @addressComplement.
  ///
  /// In en, this message translates to:
  /// **'APT/Suite/Floor'**
  String get addressComplement;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get state;

  /// No description provided for @province.
  ///
  /// In en, this message translates to:
  /// **'Province'**
  String get province;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @chooseCountry.
  ///
  /// In en, this message translates to:
  /// **'Choose Country'**
  String get chooseCountry;

  /// No description provided for @deliverToThisLocation.
  ///
  /// In en, this message translates to:
  /// **'Deliver to this location'**
  String get deliverToThisLocation;

  /// No description provided for @tellUsAboutYourself.
  ///
  /// In en, this message translates to:
  /// **'Tell us about yourself'**
  String get tellUsAboutYourself;

  /// No description provided for @createPassword.
  ///
  /// In en, this message translates to:
  /// **'Create Password'**
  String get createPassword;

  /// No description provided for @continueWord.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueWord;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid Email'**
  String get invalidEmail;

  /// No description provided for @receiveEmailAndAlerts.
  ///
  /// In en, this message translates to:
  /// **'Receive email offers and alerts'**
  String get receiveEmailAndAlerts;

  /// No description provided for @receiveTextAndAlerts.
  ///
  /// In en, this message translates to:
  /// **'Receive text offers and alerts'**
  String get receiveTextAndAlerts;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @invalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Invalid Phone Number'**
  String get invalidPhone;

  /// No description provided for @order.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get order;

  /// No description provided for @orderItems.
  ///
  /// In en, this message translates to:
  /// **'Order Items'**
  String get orderItems;

  /// No description provided for @orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orders;

  /// No description provided for @orderHistory.
  ///
  /// In en, this message translates to:
  /// **'Order History'**
  String get orderHistory;

  /// No description provided for @subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @orderTotal.
  ///
  /// In en, this message translates to:
  /// **'Order Total'**
  String get orderTotal;

  /// No description provided for @tax.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get tax;

  /// No description provided for @tip.
  ///
  /// In en, this message translates to:
  /// **'Tip'**
  String get tip;

  /// No description provided for @qty.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get qty;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @guestInformation.
  ///
  /// In en, this message translates to:
  /// **'Guest Information'**
  String get guestInformation;

  /// No description provided for @choose.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get choose;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentMethod;

  /// No description provided for @selectPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Select a Payment Method'**
  String get selectPaymentMethod;

  /// No description provided for @placeOrder.
  ///
  /// In en, this message translates to:
  /// **'Place Order'**
  String get placeOrder;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @almostDone.
  ///
  /// In en, this message translates to:
  /// **'You\'re Almost Done!'**
  String get almostDone;

  /// No description provided for @guestInstructions.
  ///
  /// In en, this message translates to:
  /// **'To continue checkout as guest, we first need to confirm your contact information.'**
  String get guestInstructions;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @crust.
  ///
  /// In en, this message translates to:
  /// **'Crust'**
  String get crust;

  /// No description provided for @cut.
  ///
  /// In en, this message translates to:
  /// **'Cut'**
  String get cut;

  /// No description provided for @crustType.
  ///
  /// In en, this message translates to:
  /// **'Crust Type'**
  String get crustType;

  /// No description provided for @flavor.
  ///
  /// In en, this message translates to:
  /// **'Flavor'**
  String get flavor;

  /// No description provided for @addToOrder.
  ///
  /// In en, this message translates to:
  /// **'Add to order'**
  String get addToOrder;

  /// No description provided for @addToDeal.
  ///
  /// In en, this message translates to:
  /// **'Add to deal'**
  String get addToDeal;

  /// No description provided for @addPayment.
  ///
  /// In en, this message translates to:
  /// **'Add Payment'**
  String get addPayment;

  /// No description provided for @addCardInformation.
  ///
  /// In en, this message translates to:
  /// **'Add Card Information'**
  String get addCardInformation;

  /// No description provided for @cardInformation.
  ///
  /// In en, this message translates to:
  /// **'Card Information'**
  String get cardInformation;

  /// No description provided for @expiryHint.
  ///
  /// In en, this message translates to:
  /// **'MM/YY'**
  String get expiryHint;

  /// No description provided for @addCard.
  ///
  /// In en, this message translates to:
  /// **'Add Card'**
  String get addCard;

  /// No description provided for @updateCard.
  ///
  /// In en, this message translates to:
  /// **'Update Card'**
  String get updateCard;

  /// No description provided for @cardNumber.
  ///
  /// In en, this message translates to:
  /// **'Card Number'**
  String get cardNumber;

  /// No description provided for @nameOnCard.
  ///
  /// In en, this message translates to:
  /// **'Name on Card'**
  String get nameOnCard;

  /// No description provided for @expiresMonthYear.
  ///
  /// In en, this message translates to:
  /// **'Expires MM/YY'**
  String get expiresMonthYear;

  /// No description provided for @cvv.
  ///
  /// In en, this message translates to:
  /// **'CVV'**
  String get cvv;

  /// No description provided for @orderComplete.
  ///
  /// In en, this message translates to:
  /// **'Order Complete'**
  String get orderComplete;

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @orderDetails.
  ///
  /// In en, this message translates to:
  /// **'Order Details'**
  String get orderDetails;

  /// Items
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {No items} =1 {{count} item} other {{count} items}}'**
  String numberOfItems(int count);

  /// No description provided for @theresNothingHere.
  ///
  /// In en, this message translates to:
  /// **'There\'s nothing here yet.\nWhy not start with a pizza?'**
  String get theresNothingHere;

  /// No description provided for @goToMenu.
  ///
  /// In en, this message translates to:
  /// **'Go to the menu'**
  String get goToMenu;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get requiredField;

  /// No description provided for @invalidField.
  ///
  /// In en, this message translates to:
  /// **'Invalid {field}'**
  String invalidField(String field);

  /// No description provided for @expirationDate.
  ///
  /// In en, this message translates to:
  /// **'Expiration Date'**
  String get expirationDate;

  /// No description provided for @defaultAppError.
  ///
  /// In en, this message translates to:
  /// **'Looks like there\'s an issue. Please check your connection & try again.'**
  String get defaultAppError;

  /// No description provided for @addToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to Favorites'**
  String get addToFavorites;

  /// No description provided for @topping.
  ///
  /// In en, this message translates to:
  /// **'Topping'**
  String get topping;

  /// No description provided for @toppings.
  ///
  /// In en, this message translates to:
  /// **'Toppings'**
  String get toppings;

  /// No description provided for @instructions.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get instructions;

  /// No description provided for @sauce.
  ///
  /// In en, this message translates to:
  /// **'Sauce'**
  String get sauce;

  /// No description provided for @crustFlavor.
  ///
  /// In en, this message translates to:
  /// **'Crust Flavor'**
  String get crustFlavor;

  /// No description provided for @couldReceivePointsDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'You could\'ve received reward points'**
  String get couldReceivePointsDisclaimer;

  /// No description provided for @createAccountToEarn.
  ///
  /// In en, this message translates to:
  /// **'Create an account and earn Papa Reward points toward Papa Dough to earn free food on your next order!'**
  String get createAccountToEarn;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @debug.
  ///
  /// In en, this message translates to:
  /// **'Debug'**
  String get debug;

  /// No description provided for @platform.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get platform;

  /// No description provided for @packageName.
  ///
  /// In en, this message translates to:
  /// **'Package Name'**
  String get packageName;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @buildNumber.
  ///
  /// In en, this message translates to:
  /// **'Build Number'**
  String get buildNumber;

  /// No description provided for @customerId.
  ///
  /// In en, this message translates to:
  /// **'Customer ID'**
  String get customerId;

  /// No description provided for @guest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guest;

  /// No description provided for @deviceIdentifier.
  ///
  /// In en, this message translates to:
  /// **'Device Identifier'**
  String get deviceIdentifier;

  /// No description provided for @fcmPushToken.
  ///
  /// In en, this message translates to:
  /// **'FCM Push Token'**
  String get fcmPushToken;

  /// No description provided for @apnsToken.
  ///
  /// In en, this message translates to:
  /// **'APNS Token'**
  String get apnsToken;

  /// No description provided for @timestamp.
  ///
  /// In en, this message translates to:
  /// **'Timestamp'**
  String get timestamp;

  /// No description provided for @httpInspector.
  ///
  /// In en, this message translates to:
  /// **'HTTP Inspector'**
  String get httpInspector;

  /// No description provided for @analyticsInspector.
  ///
  /// In en, this message translates to:
  /// **'Analytics Inspector'**
  String get analyticsInspector;

  /// No description provided for @clearAppData.
  ///
  /// In en, this message translates to:
  /// **'Clear App Data'**
  String get clearAppData;

  /// No description provided for @featureFlags.
  ///
  /// In en, this message translates to:
  /// **'Feature Flags'**
  String get featureFlags;

  /// No description provided for @remoteConfigurations.
  ///
  /// In en, this message translates to:
  /// **'Remote Configurations'**
  String get remoteConfigurations;

  /// No description provided for @turnOnLocationForBenefits.
  ///
  /// In en, this message translates to:
  /// **'Turn on your Location -\nGet More Benefits.'**
  String get turnOnLocationForBenefits;

  /// No description provided for @checkInFaster.
  ///
  /// In en, this message translates to:
  /// **'Check in faster with Drive-up Pickup'**
  String get checkInFaster;

  /// No description provided for @findClosestStore.
  ///
  /// In en, this message translates to:
  /// **'Find the closest store to you'**
  String get findClosestStore;

  /// No description provided for @turnOnLocationToImproveExperience.
  ///
  /// In en, this message translates to:
  /// **'Turn your location on for the best Papa Johns app experience'**
  String get turnOnLocationToImproveExperience;

  /// No description provided for @noThanks.
  ///
  /// In en, this message translates to:
  /// **'No thanks'**
  String get noThanks;

  /// No description provided for @yesPlease.
  ///
  /// In en, this message translates to:
  /// **'Yes please!'**
  String get yesPlease;

  /// No description provided for @turnOnNotificationsAndDontMissAThing.
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications and don\'t miss a thing.'**
  String get turnOnNotificationsAndDontMissAThing;

  /// No description provided for @enablePushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable push notifications for Papa Track & exclusive deals'**
  String get enablePushNotifications;

  /// No description provided for @signMeUp.
  ///
  /// In en, this message translates to:
  /// **'Sign me up!'**
  String get signMeUp;

  /// No description provided for @yourOrderIsInTheOven.
  ///
  /// In en, this message translates to:
  /// **'Your order is in the oven!'**
  String get yourOrderIsInTheOven;

  /// No description provided for @goodNews.
  ///
  /// In en, this message translates to:
  /// **'Good News!'**
  String get goodNews;

  /// No description provided for @yourOrderIsInTheWay.
  ///
  /// In en, this message translates to:
  /// **'Your order from Papa Johns is on its way!'**
  String get yourOrderIsInTheWay;

  /// No description provided for @yourOrderWillBeDeliveredSoon.
  ///
  /// In en, this message translates to:
  /// **'Your order will be delivered soon!'**
  String get yourOrderWillBeDeliveredSoon;

  /// No description provided for @seeALiveMap.
  ///
  /// In en, this message translates to:
  /// **'See a live map of your driver here.'**
  String get seeALiveMap;

  /// No description provided for @freeContentNotification.
  ///
  /// In en, this message translates to:
  /// **'A FREE bread side is waiting for you! Check out your rewards section!'**
  String get freeContentNotification;

  /// No description provided for @now.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get now;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @on.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get on;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @legal.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get legal;

  /// No description provided for @pointsLabel.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get pointsLabel;

  /// Points
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {No points} =1 {{count} point} other {{count} points}}'**
  String points(int count);

  /// No description provided for @joinNow.
  ///
  /// In en, this message translates to:
  /// **'Join Now'**
  String get joinNow;

  /// No description provided for @trademarkPapaDough.
  ///
  /// In en, this message translates to:
  /// **'Papa Dough®'**
  String get trademarkPapaDough;

  /// No description provided for @papaDough.
  ///
  /// In en, this message translates to:
  /// **'Papa Dough'**
  String get papaDough;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @selectPapaDoughAmount.
  ///
  /// In en, this message translates to:
  /// **'Select Papa Dough Amount'**
  String get selectPapaDoughAmount;

  /// No description provided for @customAmount.
  ///
  /// In en, this message translates to:
  /// **'Custom Amount'**
  String get customAmount;

  /// No description provided for @enterCustomAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter Custom Amount'**
  String get enterCustomAmount;

  /// No description provided for @better.
  ///
  /// In en, this message translates to:
  /// **'Better'**
  String get better;

  /// No description provided for @withEveryBite.
  ///
  /// In en, this message translates to:
  /// **'With Every Bite!'**
  String get withEveryBite;

  /// No description provided for @deliveryEmptyStoreMessage.
  ///
  /// In en, this message translates to:
  /// **'The address you selected is outside our delivery service area. To continue, please choose a carryout location.'**
  String get deliveryEmptyStoreMessage;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @rewardsTerms.
  ///
  /// In en, this message translates to:
  /// **'Rewards Terms'**
  String get rewardsTerms;

  /// No description provided for @selectCountry.
  ///
  /// In en, this message translates to:
  /// **'Select Country'**
  String get selectCountry;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @nearby.
  ///
  /// In en, this message translates to:
  /// **'Nearby'**
  String get nearby;

  /// No description provided for @turnOnLocation.
  ///
  /// In en, this message translates to:
  /// **'Turn on Location'**
  String get turnOnLocation;

  /// No description provided for @loginForFastCheckout.
  ///
  /// In en, this message translates to:
  /// **'Log in to save your address for faster checkout'**
  String get loginForFastCheckout;

  /// No description provided for @addressType.
  ///
  /// In en, this message translates to:
  /// **'Address Type'**
  String get addressType;

  /// No description provided for @results.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get results;

  /// No description provided for @residenceBusinessHotel.
  ///
  /// In en, this message translates to:
  /// **'Residence/Business/Hotel'**
  String get residenceBusinessHotel;

  /// No description provided for @university.
  ///
  /// In en, this message translates to:
  /// **'University'**
  String get university;

  /// No description provided for @military.
  ///
  /// In en, this message translates to:
  /// **'Military'**
  String get military;

  /// No description provided for @campus.
  ///
  /// In en, this message translates to:
  /// **'Campus'**
  String get campus;

  /// No description provided for @building.
  ///
  /// In en, this message translates to:
  /// **'Building'**
  String get building;

  /// No description provided for @room.
  ///
  /// In en, this message translates to:
  /// **'Room'**
  String get room;

  /// No description provided for @dontSeeYourCampus.
  ///
  /// In en, this message translates to:
  /// **'Don\'t see your campus?'**
  String get dontSeeYourCampus;

  /// No description provided for @suggestItHere.
  ///
  /// In en, this message translates to:
  /// **'Suggest it here!'**
  String get suggestItHere;

  /// No description provided for @selectStateOrProvince.
  ///
  /// In en, this message translates to:
  /// **'Select State or Province'**
  String get selectStateOrProvince;

  /// No description provided for @chooseCampus.
  ///
  /// In en, this message translates to:
  /// **'Choose a Campus'**
  String get chooseCampus;

  /// No description provided for @chooseBase.
  ///
  /// In en, this message translates to:
  /// **'Choose a Base'**
  String get chooseBase;

  /// No description provided for @dormBuilding.
  ///
  /// In en, this message translates to:
  /// **'Dorm/Building'**
  String get dormBuilding;

  /// No description provided for @suggestCampus.
  ///
  /// In en, this message translates to:
  /// **'Suggest Campus'**
  String get suggestCampus;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @additionalInformation.
  ///
  /// In en, this message translates to:
  /// **'Additional information'**
  String get additionalInformation;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @thankYouSubmittingLocation.
  ///
  /// In en, this message translates to:
  /// **'Thank you for submitting your location!'**
  String get thankYouSubmittingLocation;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @replace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get replace;

  /// No description provided for @removeAll.
  ///
  /// In en, this message translates to:
  /// **'Remove All'**
  String get removeAll;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @payments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get payments;

  /// No description provided for @addressesAndStores.
  ///
  /// In en, this message translates to:
  /// **'Addresses & Stores'**
  String get addressesAndStores;

  /// No description provided for @updateCarryoutInfo.
  ///
  /// In en, this message translates to:
  /// **'Update Carryout Info'**
  String get updateCarryoutInfo;

  /// No description provided for @updateDeliveryInfo.
  ///
  /// In en, this message translates to:
  /// **'Update Delivery Info'**
  String get updateDeliveryInfo;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @passwordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated successfully'**
  String get passwordUpdated;

  /// No description provided for @logOutOfAccount.
  ///
  /// In en, this message translates to:
  /// **'Log out of account'**
  String get logOutOfAccount;

  /// No description provided for @expires.
  ///
  /// In en, this message translates to:
  /// **'Expires'**
  String get expires;

  /// No description provided for @failedLoadPayments.
  ///
  /// In en, this message translates to:
  /// **'Failed to load the payments'**
  String get failedLoadPayments;

  /// No description provided for @placeAFutureOrder.
  ///
  /// In en, this message translates to:
  /// **'Place a future order'**
  String get placeAFutureOrder;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @opensSoon.
  ///
  /// In en, this message translates to:
  /// **'Opens Soon'**
  String get opensSoon;

  /// No description provided for @closed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get closed;

  /// No description provided for @closesSoon.
  ///
  /// In en, this message translates to:
  /// **'Closes Soon'**
  String get closesSoon;

  /// No description provided for @giftCards.
  ///
  /// In en, this message translates to:
  /// **'Gift Cards'**
  String get giftCards;

  /// No description provided for @updatedNotificationsPreferences.
  ///
  /// In en, this message translates to:
  /// **'Updated Notifications Preferences!'**
  String get updatedNotificationsPreferences;

  /// No description provided for @receiveEmailOffers.
  ///
  /// In en, this message translates to:
  /// **'Receive emails offers and alerts'**
  String get receiveEmailOffers;

  /// No description provided for @receiveTextOffers.
  ///
  /// In en, this message translates to:
  /// **'Receive text offers and alerts'**
  String get receiveTextOffers;

  /// No description provided for @smsConsentText.
  ///
  /// In en, this message translates to:
  /// **'I agree to receive auto-dialed text messages at the mobile phone number I entered above from and on behalf of Papa Johns, including marketing offers. Consent is not required and is not a condition for purchase. By checking this box, I am providing my digital signature.\n\nMessage and data rates may apply. 6 message per month. To opt out, text STOP to {smsShortCodeNumber} (confirmation will be sent); for help, text HELP to {smsShortCodeNumber}. Available only in the U.S.'**
  String smsConsentText(String smsShortCodeNumber);

  /// No description provided for @optInConfirmationMessage.
  ///
  /// In en, this message translates to:
  /// **'Upon save or resending, you will receive an opt-in confirmation to your phone. Please accept the confirmation to start receiving text offers and alerts. You will have 48 hours to confirm your opt-in. After 48 hours, you will need to request a new text confirmation to be opted in. Didn\'t receive one?'**
  String get optInConfirmationMessage;

  /// No description provided for @pushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get pushNotifications;

  /// No description provided for @offers.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get offers;

  /// No description provided for @rewardHistory.
  ///
  /// In en, this message translates to:
  /// **'Reward History'**
  String get rewardHistory;

  /// No description provided for @requestPoints.
  ///
  /// In en, this message translates to:
  /// **'Request Points'**
  String get requestPoints;

  /// No description provided for @orderNow.
  ///
  /// In en, this message translates to:
  /// **'Order Now'**
  String get orderNow;

  /// No description provided for @orderNowToEarnMorePoints.
  ///
  /// In en, this message translates to:
  /// **'Order now to earn more points'**
  String get orderNowToEarnMorePoints;

  /// No description provided for @rewardsFAQ.
  ///
  /// In en, this message translates to:
  /// **'Rewards FAQ'**
  String get rewardsFAQ;

  /// No description provided for @noOffersMessage.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any offers right now! Check back later!'**
  String get noOffersMessage;

  /// No description provided for @noRewardActivityMessage.
  ///
  /// In en, this message translates to:
  /// **'No reward activity at this moment. Once you get points, you\'ll see the history in here.'**
  String get noRewardActivityMessage;

  /// No description provided for @earnOnPastOrder.
  ///
  /// In en, this message translates to:
  /// **'Earn on past order'**
  String get earnOnPastOrder;

  /// No description provided for @enterReceiptCodeMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter the 12-digit code from your receipt to claim your Rewards points.'**
  String get enterReceiptCodeMessage;

  /// No description provided for @viewAllDeals.
  ///
  /// In en, this message translates to:
  /// **'View all Deals'**
  String get viewAllDeals;

  /// No description provided for @failedLoadRewardsPapaDough.
  ///
  /// In en, this message translates to:
  /// **'Failed load rewards Papa Dough'**
  String get failedLoadRewardsPapaDough;

  /// No description provided for @failedLoadRewardsOffers.
  ///
  /// In en, this message translates to:
  /// **'Failed load rewards Offers'**
  String get failedLoadRewardsOffers;

  /// No description provided for @failedLoadRewardsHistory.
  ///
  /// In en, this message translates to:
  /// **'Failed load rewards History'**
  String get failedLoadRewardsHistory;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @areYouSureWantDelete.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account?'**
  String get areYouSureWantDelete;

  /// No description provided for @deleteDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'By taking this action you WILL:\n- LOSE ALL accumulated Papa Dough\n- LOSE ALL Papa Rewards points \n- LOSE ALL offers & free rewards\n- LOSE ALL access to your order history\n \nTaking this action WILL NOT:\n- Delete your app \n- Delete all information about you from our systems (if applicable under regional privacy laws)\n \nPlease note that your account deletion request may take up to 45 days to complete'**
  String get deleteDisclaimer;

  /// No description provided for @yesDeleteIt.
  ///
  /// In en, this message translates to:
  /// **'Yes, delete it'**
  String get yesDeleteIt;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @cal.
  ///
  /// In en, this message translates to:
  /// **'cal'**
  String get cal;

  /// No description provided for @accountDeletion.
  ///
  /// In en, this message translates to:
  /// **'Account Deletion'**
  String get accountDeletion;

  /// No description provided for @redeemCode.
  ///
  /// In en, this message translates to:
  /// **'Redeem Code'**
  String get redeemCode;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'more'**
  String get more;

  /// No description provided for @nutritionInformation.
  ///
  /// In en, this message translates to:
  /// **'Nutritional Information'**
  String get nutritionInformation;

  /// No description provided for @allergenInformation.
  ///
  /// In en, this message translates to:
  /// **'Allergen Information'**
  String get allergenInformation;

  /// No description provided for @allergenGuide.
  ///
  /// In en, this message translates to:
  /// **'Allergen Guide'**
  String get allergenGuide;

  /// No description provided for @basedOnNonCustomizedProducts.
  ///
  /// In en, this message translates to:
  /// **'Based on non-customized products'**
  String get basedOnNonCustomizedProducts;

  /// No description provided for @additionalNutritionDetailsAllergenGuide.
  ///
  /// In en, this message translates to:
  /// **'Additional Nutrition Details & Allergen Guide'**
  String get additionalNutritionDetailsAllergenGuide;

  /// No description provided for @nutritionDetailsAllergenGuide.
  ///
  /// In en, this message translates to:
  /// **'Nutrition Details &\nAllergen Guide'**
  String get nutritionDetailsAllergenGuide;

  /// No description provided for @caloriesADay.
  ///
  /// In en, this message translates to:
  /// **'2,000 calories a day is used for general nutrition advice, but calorie needs vary.'**
  String get caloriesADay;

  /// No description provided for @orderSize.
  ///
  /// In en, this message translates to:
  /// **'Order Size'**
  String get orderSize;

  /// No description provided for @servingSize.
  ///
  /// In en, this message translates to:
  /// **'Serving Size'**
  String get servingSize;

  /// No description provided for @caloriesFromFat.
  ///
  /// In en, this message translates to:
  /// **'Calories from Fat'**
  String get caloriesFromFat;

  /// No description provided for @cholesterol.
  ///
  /// In en, this message translates to:
  /// **'Cholesterol'**
  String get cholesterol;

  /// No description provided for @dietaryFiber.
  ///
  /// In en, this message translates to:
  /// **'Dietary Fiber'**
  String get dietaryFiber;

  /// No description provided for @itemSize.
  ///
  /// In en, this message translates to:
  /// **'Item Size'**
  String get itemSize;

  /// No description provided for @protein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get protein;

  /// No description provided for @saturatedFat.
  ///
  /// In en, this message translates to:
  /// **'Saturated Fat'**
  String get saturatedFat;

  /// No description provided for @sodium.
  ///
  /// In en, this message translates to:
  /// **'Sodium'**
  String get sodium;

  /// No description provided for @sugars.
  ///
  /// In en, this message translates to:
  /// **'Sugars'**
  String get sugars;

  /// No description provided for @totalCalories.
  ///
  /// In en, this message translates to:
  /// **'Total Calories'**
  String get totalCalories;

  /// No description provided for @totalCarbohydrate.
  ///
  /// In en, this message translates to:
  /// **'Total Carbohydrate'**
  String get totalCarbohydrate;

  /// No description provided for @totalFat.
  ///
  /// In en, this message translates to:
  /// **'Total Fat'**
  String get totalFat;

  /// No description provided for @transFat.
  ///
  /// In en, this message translates to:
  /// **'Trans Fat'**
  String get transFat;

  /// No description provided for @saveCardForNextTime.
  ///
  /// In en, this message translates to:
  /// **'Save this card for next time.'**
  String get saveCardForNextTime;

  /// No description provided for @headsUp.
  ///
  /// In en, this message translates to:
  /// **'Heads Up'**
  String get headsUp;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @menuError.
  ///
  /// In en, this message translates to:
  /// **'Error getting the menu for the store'**
  String get menuError;

  /// No description provided for @dippingSauce.
  ///
  /// In en, this message translates to:
  /// **'Dipping Sauce'**
  String get dippingSauce;

  /// No description provided for @contactInformation.
  ///
  /// In en, this message translates to:
  /// **'Contact Information'**
  String get contactInformation;

  /// No description provided for @birthday.
  ///
  /// In en, this message translates to:
  /// **'Birthday'**
  String get birthday;

  /// No description provided for @updateEmail.
  ///
  /// In en, this message translates to:
  /// **'Update Email'**
  String get updateEmail;

  /// No description provided for @updateEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Update email address'**
  String get updateEmailAddress;

  /// No description provided for @errorGettingOrders.
  ///
  /// In en, this message translates to:
  /// **'Error while trying to get last orders'**
  String get errorGettingOrders;

  /// No description provided for @january.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get january;

  /// No description provided for @february.
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get february;

  /// No description provided for @march.
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get march;

  /// No description provided for @april.
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get april;

  /// No description provided for @may.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get may;

  /// No description provided for @june.
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get june;

  /// No description provided for @july.
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get july;

  /// No description provided for @august.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get august;

  /// No description provided for @september.
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get september;

  /// No description provided for @october.
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get october;

  /// No description provided for @november.
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get november;

  /// No description provided for @december.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get december;

  /// No description provided for @pleaseEnterAValidFirstName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid first name'**
  String get pleaseEnterAValidFirstName;

  /// No description provided for @pleaseEnterAValidLastName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid last name'**
  String get pleaseEnterAValidLastName;

  /// No description provided for @birthdayMonth.
  ///
  /// In en, this message translates to:
  /// **'Birthday / Month'**
  String get birthdayMonth;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @pastOrder.
  ///
  /// In en, this message translates to:
  /// **'Past Order'**
  String get pastOrder;

  /// No description provided for @storePhone.
  ///
  /// In en, this message translates to:
  /// **'Store Phone'**
  String get storePhone;

  /// No description provided for @reorder.
  ///
  /// In en, this message translates to:
  /// **'Reorder'**
  String get reorder;

  /// Number of items reordered
  ///
  /// In en, this message translates to:
  /// **'Added {numberOfItemsReordered, plural, =1 {{numberOfItemsReordered} item} other {{numberOfItemsReordered} items}} to My Order'**
  String reorderedItemsToTheOrder(int numberOfItemsReordered);

  /// No description provided for @promoCode.
  ///
  /// In en, this message translates to:
  /// **'Promo Code'**
  String get promoCode;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @applied.
  ///
  /// In en, this message translates to:
  /// **'Applied'**
  String get applied;

  /// No description provided for @applyToOrder.
  ///
  /// In en, this message translates to:
  /// **'Apply to Order'**
  String get applyToOrder;

  /// No description provided for @createYourOwnPizza.
  ///
  /// In en, this message translates to:
  /// **'Create Your Own Pizza'**
  String get createYourOwnPizza;

  /// No description provided for @earnEvenMore.
  ///
  /// In en, this message translates to:
  /// **'EARN EVEN MORE!'**
  String get earnEvenMore;

  /// Message informing how many Papa Dough points will be earned.
  ///
  /// In en, this message translates to:
  /// **'{customerFirstName}, you\'re getting \${papaDoughPoints} Papa Dough with this order! Add \${dollarsAmount} to your order to get an extra \$2 in Papa Dough.'**
  String earnEvenMoreBannerText(
    String customerFirstName,
    int papaDoughPoints,
    int dollarsAmount,
  );

  /// Message informing how many Papa Dough points will be earned.
  ///
  /// In en, this message translates to:
  /// **'This purchase will earn you \${papaDoughPoints} in Papa Dough.'**
  String thisPurchaseWillEarn(int papaDoughPoints);

  /// Message informing how many dollars the customer needs to win another papa dough.
  ///
  /// In en, this message translates to:
  /// **'Add \${dollarsAmount} to your order to get an extra \$2 in Papa Dough.'**
  String addDollarsAmountToPurchase(int dollarsAmount);

  /// Congratulations message to the customer
  ///
  /// In en, this message translates to:
  /// **'CONGRATS, {customerName}!'**
  String congratsCustomer(String customerName);

  /// No description provided for @youAreSoClose.
  ///
  /// In en, this message translates to:
  /// **'YOU\'RE SO CLOSE!'**
  String get youAreSoClose;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @removeAllItemsConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Do you want to remove all items from your cart?'**
  String get removeAllItemsConfirmation;

  /// No description provided for @youCouldEarnPointsForThisOrder.
  ///
  /// In en, this message translates to:
  /// **'You could Earn Points for This Order!'**
  String get youCouldEarnPointsForThisOrder;

  /// No description provided for @claimYourPointsBySigningUp.
  ///
  /// In en, this message translates to:
  /// **'Claim your points by signing up for Papa Rewards'**
  String get claimYourPointsBySigningUp;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @pleaseEnterAValidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email'**
  String get pleaseEnterAValidEmail;

  /// No description provided for @pleaseEnterAValidPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid password. Must be between 8 - 25 characters and include 1 uppercase letter and 1 number.'**
  String get pleaseEnterAValidPassword;

  /// No description provided for @orderingAgain.
  ///
  /// In en, this message translates to:
  /// **'Ordering Again?'**
  String get orderingAgain;

  /// No description provided for @previousOrderSubmitted.
  ///
  /// In en, this message translates to:
  /// **'We see you recently placed an order. Do you want to continue with this order?'**
  String get previousOrderSubmitted;

  /// No description provided for @items.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get items;

  /// No description provided for @checkout.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// No description provided for @ct.
  ///
  /// In en, this message translates to:
  /// **'ct'**
  String get ct;

  /// No description provided for @thanksForYourOrder.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your order'**
  String get thanksForYourOrder;

  /// No description provided for @loadingPapaTrackInfo.
  ///
  /// In en, this message translates to:
  /// **'Loading Papa Track information...'**
  String get loadingPapaTrackInfo;

  /// No description provided for @cardDeleted.
  ///
  /// In en, this message translates to:
  /// **'Card deleted'**
  String get cardDeleted;

  /// No description provided for @youHaveNoSavedPaymentsYet.
  ///
  /// In en, this message translates to:
  /// **'You have no saved payment methods. Add one for quicker checkout.'**
  String get youHaveNoSavedPaymentsYet;

  /// No description provided for @deleteCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete it?'**
  String get deleteCardTitle;

  /// Message informing the user about the card being deleted
  ///
  /// In en, this message translates to:
  /// **'Note: Any pending orders with this {brand} card ending in {lastFourDigits} will be cancelled.'**
  String deleteCardConfirmation(String brand, String lastFourDigits);

  /// No description provided for @promoPercentageOffYourOrder.
  ///
  /// In en, this message translates to:
  /// **'{value}% off your order'**
  String promoPercentageOffYourOrder(int value);

  /// No description provided for @createAccountForFasterCheckout.
  ///
  /// In en, this message translates to:
  /// **'Create an account to earn Papa Rewards.'**
  String get createAccountForFasterCheckout;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get termsAndConditions;

  /// No description provided for @selectPayment.
  ///
  /// In en, this message translates to:
  /// **'Select Payment'**
  String get selectPayment;

  /// No description provided for @payWithCash.
  ///
  /// In en, this message translates to:
  /// **'Pay with Cash'**
  String get payWithCash;

  /// No description provided for @applyGiftCard.
  ///
  /// In en, this message translates to:
  /// **'Apply a Gift Card'**
  String get applyGiftCard;

  /// No description provided for @papaTrack.
  ///
  /// In en, this message translates to:
  /// **'Papa Track'**
  String get papaTrack;

  /// No description provided for @papaTrackYourOrder.
  ///
  /// In en, this message translates to:
  /// **'Papa Track Your Order'**
  String get papaTrackYourOrder;

  /// No description provided for @doorDelivery.
  ///
  /// In en, this message translates to:
  /// **'Door Delivery'**
  String get doorDelivery;

  /// No description provided for @inStore.
  ///
  /// In en, this message translates to:
  /// **'In Store'**
  String get inStore;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @enterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter New Password'**
  String get enterNewPassword;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'email@email.com'**
  String get emailHint;

  /// No description provided for @youAreNowCreatingAnAccount.
  ///
  /// In en, this message translates to:
  /// **'You are now creating an account.'**
  String get youAreNowCreatingAnAccount;

  /// No description provided for @additionalTerms.
  ///
  /// In en, this message translates to:
  /// **'additional terms'**
  String get additionalTerms;

  /// No description provided for @andReadOur.
  ///
  /// In en, this message translates to:
  /// **'and read our'**
  String get andReadOur;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @iUnderstandAndAgreeTo.
  ///
  /// In en, this message translates to:
  /// **'I understand and agree to the'**
  String get iUnderstandAndAgreeTo;

  /// No description provided for @and.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get and;

  /// No description provided for @noticeOfFinancialIncentive.
  ///
  /// In en, this message translates to:
  /// **'Notice of Financial Incentive'**
  String get noticeOfFinancialIncentive;

  /// No description provided for @andThatMyInformation.
  ///
  /// In en, this message translates to:
  /// **'and that my information will be used as described here, the'**
  String get andThatMyInformation;

  /// No description provided for @noticeOfCollection.
  ///
  /// In en, this message translates to:
  /// **'Notice of Collection'**
  String get noticeOfCollection;

  /// No description provided for @andOur.
  ///
  /// In en, this message translates to:
  /// **'and our'**
  String get andOur;

  /// No description provided for @privacyNotice.
  ///
  /// In en, this message translates to:
  /// **'Privacy Notice.*'**
  String get privacyNotice;

  /// No description provided for @myOrder.
  ///
  /// In en, this message translates to:
  /// **'My Order'**
  String get myOrder;

  /// No description provided for @selectOne.
  ///
  /// In en, this message translates to:
  /// **'Select One'**
  String get selectOne;

  /// No description provided for @showMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get showMore;

  /// No description provided for @showLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get showLess;

  /// No description provided for @estimatedOrderType.
  ///
  /// In en, this message translates to:
  /// **'Estimated {orderType}'**
  String estimatedOrderType(String orderType);

  /// No description provided for @normal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normal;

  /// No description provided for @extra.
  ///
  /// In en, this message translates to:
  /// **'Extra'**
  String get extra;

  /// No description provided for @meats.
  ///
  /// In en, this message translates to:
  /// **'Meats'**
  String get meats;

  /// No description provided for @veggies.
  ///
  /// In en, this message translates to:
  /// **'Veggies'**
  String get veggies;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get viewDetails;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @favorited.
  ///
  /// In en, this message translates to:
  /// **'Favorited'**
  String get favorited;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @makeGoTo.
  ///
  /// In en, this message translates to:
  /// **'Make GoTo'**
  String get makeGoTo;

  /// No description provided for @renameFavorite.
  ///
  /// In en, this message translates to:
  /// **'Rename Favorite'**
  String get renameFavorite;

  /// No description provided for @addFavorite.
  ///
  /// In en, this message translates to:
  /// **'Add Favorite'**
  String get addFavorite;

  /// No description provided for @removeFavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove Favorite'**
  String get removeFavorite;

  /// No description provided for @removeFavoriteDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove this favorite?'**
  String get removeFavoriteDialogMessage;

  /// No description provided for @addFavoriteDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'What would you like to name your favorite?'**
  String get addFavoriteDialogMessage;

  /// No description provided for @requiredFavoriteNameField.
  ///
  /// In en, this message translates to:
  /// **'Missing favorite name.'**
  String get requiredFavoriteNameField;

  /// No description provided for @goToFavoriteLabel.
  ///
  /// In en, this message translates to:
  /// **'Go-To'**
  String get goToFavoriteLabel;

  /// No description provided for @noFavoritesItemsMessage.
  ///
  /// In en, this message translates to:
  /// **'You haven’t added any favorite items yet. Tap the heart on a menu item screen to save it to your favorites for easy reordering.'**
  String get noFavoritesItemsMessage;

  /// No description provided for @noFavoritesOrdersMessage.
  ///
  /// In en, this message translates to:
  /// **'You don’t have any favorite orders saved yet. Name your favorites at the top of “My Order” to save them for easy reordering.'**
  String get noFavoritesOrdersMessage;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @wouldYouLikeBiometricsAuth.
  ///
  /// In en, this message translates to:
  /// **'Would you like to sign in using your biometrics next time?'**
  String get wouldYouLikeBiometricsAuth;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// N selected items
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {{count} Selected item not showing} other {{count} Selected items not showing}}'**
  String nSelectedItem(int count);

  /// No description provided for @maxNumberOfToppings.
  ///
  /// In en, this message translates to:
  /// **'Max number of toppings'**
  String get maxNumberOfToppings;

  /// No description provided for @youReachedMaxToppings.
  ///
  /// In en, this message translates to:
  /// **'You’ve reached the max toppings for this item. Please remove one to continue.'**
  String get youReachedMaxToppings;

  /// No description provided for @cheese.
  ///
  /// In en, this message translates to:
  /// **'Cheese'**
  String get cheese;

  /// No description provided for @noCheese.
  ///
  /// In en, this message translates to:
  /// **'No Cheese'**
  String get noCheese;

  /// No description provided for @additionalCheeseToppings.
  ///
  /// In en, this message translates to:
  /// **'Additional Cheese Toppings'**
  String get additionalCheeseToppings;

  /// No description provided for @chooseEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Choose Environment'**
  String get chooseEnvironment;

  /// No description provided for @whatsOnIt.
  ///
  /// In en, this message translates to:
  /// **'What\'s on it'**
  String get whatsOnIt;

  /// No description provided for @removeChanges.
  ///
  /// In en, this message translates to:
  /// **'Remove Changes'**
  String get removeChanges;

  /// No description provided for @removeChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Changes?'**
  String get removeChangesTitle;

  /// No description provided for @removeChangesConfirmation.
  ///
  /// In en, this message translates to:
  /// **'This will remove all the toppings you added and will revert the pizza back to its base form. Do you want to continue?'**
  String get removeChangesConfirmation;

  /// No description provided for @removeSauceTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Sauce?'**
  String get removeSauceTitle;

  /// No description provided for @removeSauceConfirmation.
  ///
  /// In en, this message translates to:
  /// **'This will remove the base sauce from your pizza. Do you want to continue?'**
  String get removeSauceConfirmation;

  /// No description provided for @removeCheeseTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Cheese?'**
  String get removeCheeseTitle;

  /// No description provided for @removeCheeseConfirmation.
  ///
  /// In en, this message translates to:
  /// **'This will remove the cheese from your pizza. Do you want to continue?'**
  String get removeCheeseConfirmation;

  /// Message indicating the amount of dough and its expiration date.
  ///
  /// In en, this message translates to:
  /// **'{expireDough} expires {expireDate}'**
  String expireDoughMessage(String expireDough, String expireDate);

  /// Message indicating how many points are needed for the next reward.
  ///
  /// In en, this message translates to:
  /// **'{remainingPoints, plural, one{{remainingPoints} more point to get \$2 in Papa Dough.} other{{remainingPoints} more points to get \$2 in Papa Dough.}}'**
  String pointsToWinPapaDough(int remainingPoints);

  /// No description provided for @failedToEditCartProduct.
  ///
  /// In en, this message translates to:
  /// **'Failed to edit cart product'**
  String get failedToEditCartProduct;

  /// No description provided for @info.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get info;

  /// No description provided for @bake.
  ///
  /// In en, this message translates to:
  /// **'Bake'**
  String get bake;

  /// No description provided for @utensils.
  ///
  /// In en, this message translates to:
  /// **'Utensils'**
  String get utensils;

  /// No description provided for @pastOffers.
  ///
  /// In en, this message translates to:
  /// **'Past Offers'**
  String get pastOffers;

  /// No description provided for @offerHistoryClaimedOn.
  ///
  /// In en, this message translates to:
  /// **'Offered on'**
  String get offerHistoryClaimedOn;

  /// No description provided for @inactiveOffer.
  ///
  /// In en, this message translates to:
  /// **'No longer active'**
  String get inactiveOffer;

  /// No description provided for @offerHistory.
  ///
  /// In en, this message translates to:
  /// **'Offer History'**
  String get offerHistory;

  /// No description provided for @noOfferHistory.
  ///
  /// In en, this message translates to:
  /// **'You have no events in your history'**
  String get noOfferHistory;

  /// No description provided for @redeemed.
  ///
  /// In en, this message translates to:
  /// **'Redeemed'**
  String get redeemed;

  /// No description provided for @redeem.
  ///
  /// In en, this message translates to:
  /// **'Redeem'**
  String get redeem;

  /// No description provided for @dealAppliedToCart.
  ///
  /// In en, this message translates to:
  /// **'Deal Applied to Cart!'**
  String get dealAppliedToCart;

  /// No description provided for @promoCodeAppliedToCart.
  ///
  /// In en, this message translates to:
  /// **'Promo Code Applied to Cart!'**
  String get promoCodeAppliedToCart;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load More'**
  String get loadMore;

  /// No description provided for @wholeTopping.
  ///
  /// In en, this message translates to:
  /// **'Whole'**
  String get wholeTopping;

  /// No description provided for @leftTopping.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get leftTopping;

  /// No description provided for @rightTopping.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get rightTopping;

  /// No description provided for @side.
  ///
  /// In en, this message translates to:
  /// **'Side'**
  String get side;

  /// No description provided for @utensil.
  ///
  /// In en, this message translates to:
  /// **'Utensil'**
  String get utensil;

  /// No description provided for @hideDetails.
  ///
  /// In en, this message translates to:
  /// **'Hide details'**
  String get hideDetails;

  /// No description provided for @showDetails.
  ///
  /// In en, this message translates to:
  /// **'Show details'**
  String get showDetails;

  /// No description provided for @mobilePhoneIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Mobile Phone is required to enable'**
  String get mobilePhoneIsRequired;

  /// No description provided for @bySelectingThisOption.
  ///
  /// In en, this message translates to:
  /// **'By selecting this option some selections you’ve made will change:'**
  String get bySelectingThisOption;

  /// No description provided for @papaDoughAmountApplied.
  ///
  /// In en, this message translates to:
  /// **'{amount} in Papa Dough has been applied.'**
  String papaDoughAmountApplied(String amount);

  /// No description provided for @choosePapaDoughAmount.
  ///
  /// In en, this message translates to:
  /// **'Choose the amount below to apply your Papa Dough to this order'**
  String get choosePapaDoughAmount;

  /// No description provided for @enterCustomPapaDoughAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter custom amount'**
  String get enterCustomPapaDoughAmount;

  /// No description provided for @papaDoughAppliedToCart.
  ///
  /// In en, this message translates to:
  /// **'Papa Dough Applied to Cart!'**
  String get papaDoughAppliedToCart;

  /// No description provided for @papaDoughRemovedFromCart.
  ///
  /// In en, this message translates to:
  /// **'Your Papa Dough has been successfully returned to your wallet'**
  String get papaDoughRemovedFromCart;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get or;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @forgotYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get forgotYourPassword;

  /// No description provided for @forgotPasswordText.
  ///
  /// In en, this message translates to:
  /// **'Happens all the time. Enter your email address and we\'ll send you a link to reset it.'**
  String get forgotPasswordText;

  /// No description provided for @weSentAnEmail.
  ///
  /// In en, this message translates to:
  /// **'We sent an email to {email}'**
  String weSentAnEmail(String email);

  /// No description provided for @withALink.
  ///
  /// In en, this message translates to:
  /// **'with a link to create a new password.'**
  String get withALink;

  /// No description provided for @checkSpamFolder.
  ///
  /// In en, this message translates to:
  /// **'Make sure to check your spam folder if you don\'t see it in your inbox. This may take up to 15 minutes.'**
  String get checkSpamFolder;

  /// No description provided for @sendRequest.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get sendRequest;

  /// No description provided for @resendRequest.
  ///
  /// In en, this message translates to:
  /// **'Resend request'**
  String get resendRequest;

  /// No description provided for @logInToPapaJohns.
  ///
  /// In en, this message translates to:
  /// **'Log in to Papa Johns'**
  String get logInToPapaJohns;

  /// No description provided for @logInBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Use biometrics to log in?'**
  String get logInBiometrics;

  /// No description provided for @biometricsUnknownError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while trying to authenticate with biometrics.'**
  String get biometricsUnknownError;

  /// No description provided for @biometricsAuthTooManyAttemptsError.
  ///
  /// In en, this message translates to:
  /// **'Too many failed attempts. Biometric authentication is temporarily disabled. Please try again later or use another login method.'**
  String get biometricsAuthTooManyAttemptsError;

  /// No description provided for @passcodeNotSetError.
  ///
  /// In en, this message translates to:
  /// **'Device passcode is not set. Please set up a passcode to use biometrics.'**
  String get passcodeNotSetError;

  /// No description provided for @notEnrolledError.
  ///
  /// In en, this message translates to:
  /// **'No biometric data found. Please enroll your fingerprint or face ID in device settings.'**
  String get notEnrolledError;

  /// No description provided for @otherOperatingSystemError.
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication is not supported on this operating system.'**
  String get otherOperatingSystemError;

  /// No description provided for @permanentlyLockedOutError.
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication is permanently locked. Use your device passcode to unlock it.'**
  String get permanentlyLockedOutError;

  /// No description provided for @biometricOnlyNotSupportedError.
  ///
  /// In en, this message translates to:
  /// **'Biometric-only authentication is not supported on this platform. Please use an alternative method.'**
  String get biometricOnlyNotSupportedError;

  /// No description provided for @fingerprintLogin.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint Login'**
  String get fingerprintLogin;

  /// No description provided for @biometricHint.
  ///
  /// In en, this message translates to:
  /// **'Touch the fingerprint sensor'**
  String get biometricHint;

  /// No description provided for @biometricRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Biometric Authentication Required'**
  String get biometricRequiredTitle;

  /// No description provided for @goToSettingsButton.
  ///
  /// In en, this message translates to:
  /// **'Go to Settings'**
  String get goToSettingsButton;

  /// No description provided for @goToSettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Enable biometric authentication in your device settings.'**
  String get goToSettingsDescription;

  /// No description provided for @localizedFallbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Use Passcode'**
  String get localizedFallbackTitle;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @exceedsOrderTotal.
  ///
  /// In en, this message translates to:
  /// **'Entry exceeds usable amount for this order'**
  String get exceedsOrderTotal;

  /// No description provided for @exceedsMaxPapaDough.
  ///
  /// In en, this message translates to:
  /// **'Entry exceeds max Papa Dough allowed'**
  String get exceedsMaxPapaDough;

  /// No description provided for @insufficientPapaDough.
  ///
  /// In en, this message translates to:
  /// **'Insufficient Papa Dough'**
  String get insufficientPapaDough;

  /// No description provided for @passwordsMustMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords must match'**
  String get passwordsMustMatch;

  /// No description provided for @creditCardSecurityCode.
  ///
  /// In en, this message translates to:
  /// **'Credit Card Security Code'**
  String get creditCardSecurityCode;

  /// No description provided for @securityCode.
  ///
  /// In en, this message translates to:
  /// **'Security Code'**
  String get securityCode;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @failedLoadCards.
  ///
  /// In en, this message translates to:
  /// **'Failed to load your cards.'**
  String get failedLoadCards;

  /// No description provided for @paymentTypeNotAccepted.
  ///
  /// In en, this message translates to:
  /// **'The payment type is not supported on this store.'**
  String get paymentTypeNotAccepted;

  /// No description provided for @earn.
  ///
  /// In en, this message translates to:
  /// **'Earn'**
  String get earn;

  /// No description provided for @andRedeemAnyMenuItem.
  ///
  /// In en, this message translates to:
  /// **'and redeem towards any menu item.'**
  String get andRedeemAnyMenuItem;

  /// No description provided for @failedLoadDeals.
  ///
  /// In en, this message translates to:
  /// **'Failed to load the deals.'**
  String get failedLoadDeals;

  /// No description provided for @youNeedUpdateApp.
  ///
  /// In en, this message translates to:
  /// **'You Knead an Update'**
  String get youNeedUpdateApp;

  /// No description provided for @updateAppDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'We\'ve made some updates to serve you better. To keep your app experience hot and fresh, you\'ll need to update to the latest version.'**
  String get updateAppDisclaimer;

  /// No description provided for @updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update Now'**
  String get updateNow;

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @selectYourOrderType.
  ///
  /// In en, this message translates to:
  /// **'Select your order type'**
  String get selectYourOrderType;

  /// No description provided for @youAreFewTapsAway.
  ///
  /// In en, this message translates to:
  /// **'You\'re only a few taps away from'**
  String get youAreFewTapsAway;

  /// No description provided for @betterIngredientsBetterPizza.
  ///
  /// In en, this message translates to:
  /// **'Better Ingredients. Better Pizza.®'**
  String get betterIngredientsBetterPizza;

  /// No description provided for @skipAndOrder.
  ///
  /// In en, this message translates to:
  /// **'Skip and Order'**
  String get skipAndOrder;

  /// No description provided for @thisAreaIsUnderConstruction.
  ///
  /// In en, this message translates to:
  /// **'This area is still under construction. We\'re working hard to bring you new features soon. Thanks for your patience!'**
  String get thisAreaIsUnderConstruction;

  /// No description provided for @mobilePhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile Phone Number'**
  String get mobilePhoneNumber;

  /// No description provided for @see.
  ///
  /// In en, this message translates to:
  /// **'See'**
  String get see;

  /// No description provided for @accountCreated.
  ///
  /// In en, this message translates to:
  /// **'Account Created'**
  String get accountCreated;

  /// No description provided for @duplicatePhoneNumberIssue.
  ///
  /// In en, this message translates to:
  /// **'There was an issue saving your mobile phone number. Please go to the Contact information section of the Account screen to update.'**
  String get duplicatePhoneNumberIssue;

  /// No description provided for @special.
  ///
  /// In en, this message translates to:
  /// **'Special'**
  String get special;

  /// No description provided for @store.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get store;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @addToOrderMinToppings.
  ///
  /// In en, this message translates to:
  /// **'Add to order ({minToppings} top min.)'**
  String addToOrderMinToppings(int minToppings);

  /// No description provided for @chooseAtLeastXToppings.
  ///
  /// In en, this message translates to:
  /// **'Choose at least {minToppings} toppings before adding to cart'**
  String chooseAtLeastXToppings(int minToppings);

  /// No description provided for @promos.
  ///
  /// In en, this message translates to:
  /// **'Promos'**
  String get promos;

  /// No description provided for @deliveryTipCallout.
  ///
  /// In en, this message translates to:
  /// **'Any delivery fee charged is not a tip for the delivery driver. Please reward your driver with a tip for the outstanding service.'**
  String get deliveryTipCallout;

  /// No description provided for @expiredCard.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get expiredCard;

  /// No description provided for @half.
  ///
  /// In en, this message translates to:
  /// **'Half'**
  String get half;

  /// No description provided for @cardEnding.
  ///
  /// In en, this message translates to:
  /// **'Card ending'**
  String get cardEnding;

  /// No description provided for @signUpForPapaRewards.
  ///
  /// In en, this message translates to:
  /// **'Sign up for Papa Rewards®'**
  String get signUpForPapaRewards;

  /// No description provided for @dontForgetTip.
  ///
  /// In en, this message translates to:
  /// **'Don\'t forget a tip!'**
  String get dontForgetTip;

  /// No description provided for @tipAmountError.
  ///
  /// In en, this message translates to:
  /// **'The tip amount cannot exceed the order amount. Please update the tip amount.'**
  String get tipAmountError;

  /// No description provided for @invalidTipValue.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid tip amount'**
  String get invalidTipValue;

  /// No description provided for @earnFreePizzaFasterAndSignUp.
  ///
  /// In en, this message translates to:
  /// **'Earn free pizza faster than ever with Papa Rewards. Sign up to start earning Papa Dough® to redeem toward any menu item.'**
  String get earnFreePizzaFasterAndSignUp;

  /// No description provided for @earnFreePizzaFaster.
  ///
  /// In en, this message translates to:
  /// **'Earn Papa Dough faster than ever, and redeem it toward any menu item.'**
  String get earnFreePizzaFaster;

  /// No description provided for @pizzaEqualsPapaDoughTitle.
  ///
  /// In en, this message translates to:
  /// **'Pizza = Papa Dough'**
  String get pizzaEqualsPapaDoughTitle;

  /// No description provided for @pizzaEqualsPapaDoughDescription.
  ///
  /// In en, this message translates to:
  /// **'Every \$15 dollars spent earns you \$2 Papa Dough to use toward FREE pizza, sides, desserts and more.'**
  String get pizzaEqualsPapaDoughDescription;

  /// No description provided for @exclusiveDealsTitle.
  ///
  /// In en, this message translates to:
  /// **'Exclusive Deals'**
  String get exclusiveDealsTitle;

  /// No description provided for @exclusiveDealsDescription.
  ///
  /// In en, this message translates to:
  /// **'Enjoy members-only discounts and special surprises.'**
  String get exclusiveDealsDescription;

  /// No description provided for @birthdayFreebieTitle.
  ///
  /// In en, this message translates to:
  /// **'Birthday Freebie'**
  String get birthdayFreebieTitle;

  /// No description provided for @birthdayFreebiesDescription.
  ///
  /// In en, this message translates to:
  /// **'Celebrate your birthday with a free dessert on us!'**
  String get birthdayFreebiesDescription;

  /// No description provided for @firstDibsTitle.
  ///
  /// In en, this message translates to:
  /// **'First Dibs'**
  String get firstDibsTitle;

  /// No description provided for @firstDibsDescription.
  ///
  /// In en, this message translates to:
  /// **'Try our latest creations before anyone else.'**
  String get firstDibsDescription;

  /// No description provided for @miles.
  ///
  /// In en, this message translates to:
  /// **'miles'**
  String get miles;

  /// No description provided for @carryoutOpensSoon.
  ///
  /// In en, this message translates to:
  /// **'Carryout opens soon - {time}'**
  String carryoutOpensSoon(String time);

  /// No description provided for @maxReplacementsReached.
  ///
  /// In en, this message translates to:
  /// **'Only {count} specialty toppings can be removed.'**
  String maxReplacementsReached(int count);

  /// No description provided for @confirmYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Confirm Your Account'**
  String get confirmYourAccount;

  /// No description provided for @signInToUseCash.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to select Cash as a payment method'**
  String get signInToUseCash;

  /// Number of items added
  ///
  /// In en, this message translates to:
  /// **'{numberOfItems, plural, =1 { Item} other { Items}} added'**
  String itemsAdded(int numberOfItems);

  /// No description provided for @item.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get item;

  /// No description provided for @itemAddedToCart.
  ///
  /// In en, this message translates to:
  /// **'Item added to cart'**
  String get itemAddedToCart;

  /// No description provided for @completeYourOrder.
  ///
  /// In en, this message translates to:
  /// **'Complete your order'**
  String get completeYourOrder;

  /// No description provided for @specialNotSupportedForOrderType.
  ///
  /// In en, this message translates to:
  /// **'This special is only available for {orderType} ordering. Please select a different one, or switch to {orderType}.'**
  String specialNotSupportedForOrderType(String orderType);

  /// No description provided for @addDealToCart.
  ///
  /// In en, this message translates to:
  /// **'Add deal to cart'**
  String get addDealToCart;

  /// No description provided for @buildMyDeal.
  ///
  /// In en, this message translates to:
  /// **'Build my deal'**
  String get buildMyDeal;

  /// No description provided for @redemptionProcessingMessage.
  ///
  /// In en, this message translates to:
  /// **'Redemption Processing.\nPoint balances refresh overnight'**
  String get redemptionProcessingMessage;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get goBack;

  /// No description provided for @exit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exit;

  /// No description provided for @doYouWantToExitApp.
  ///
  /// In en, this message translates to:
  /// **'Do you want to exit the app?'**
  String get doYouWantToExitApp;

  /// No description provided for @reorderAll.
  ///
  /// In en, this message translates to:
  /// **'Reorder All'**
  String get reorderAll;

  /// No description provided for @carryoutOrder.
  ///
  /// In en, this message translates to:
  /// **'Carryout Order'**
  String get carryoutOrder;

  /// No description provided for @deliveryTo.
  ///
  /// In en, this message translates to:
  /// **'Delivery To'**
  String get deliveryTo;

  /// No description provided for @deliveryFrom.
  ///
  /// In en, this message translates to:
  /// **'Delivery From'**
  String get deliveryFrom;

  /// No description provided for @applySpecialOffer.
  ///
  /// In en, this message translates to:
  /// **'Apply Special Offer'**
  String get applySpecialOffer;

  /// No description provided for @selectYourItem.
  ///
  /// In en, this message translates to:
  /// **'Select your item'**
  String get selectYourItem;

  /// No description provided for @selectYourNextItem.
  ///
  /// In en, this message translates to:
  /// **'Select your next item'**
  String get selectYourNextItem;

  /// No description provided for @selectYourItemInCategory.
  ///
  /// In en, this message translates to:
  /// **'Select your {category}.'**
  String selectYourItemInCategory(String category);

  /// Ordinal position from 1 to 20
  ///
  /// In en, this message translates to:
  /// **'{position, select, 1{first} 2{second} 3{third} 4{fourth} 5{fifth} 6{sixth} 7{seventh} 8{eighth} 9{ninth} 10{tenth} 11{eleventh} 12{twelfth} 13{thirteenth} 14{fourteenth} 15{fifteenth} 16{sixteenth} 17{seventeenth} 18{eighteenth} 19{nineteenth} 20{twentieth} other{#th}}'**
  String ordinal(String position);

  /// No description provided for @selectYourOrdinalPositionItem.
  ///
  /// In en, this message translates to:
  /// **'Select your {position} item.'**
  String selectYourOrdinalPositionItem(String position);

  /// No description provided for @selectedComplimentarySides.
  ///
  /// In en, this message translates to:
  /// **'Selected {added} of {required}'**
  String selectedComplimentarySides(int added, int required);

  /// No description provided for @yourSauceSelectionChanged.
  ///
  /// In en, this message translates to:
  /// **'Your sauce selections were adjusted due to the size change'**
  String get yourSauceSelectionChanged;

  /// No description provided for @temporaryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Temporarily Unavailable'**
  String get temporaryUnavailable;

  /// No description provided for @seeYouSoon.
  ///
  /// In en, this message translates to:
  /// **'See you soon!'**
  String get seeYouSoon;

  /// No description provided for @seeYouSoonUser.
  ///
  /// In en, this message translates to:
  /// **'See you soon, {userName}!'**
  String seeYouSoonUser(String userName);

  /// No description provided for @yourCarryoutOrderIsProcessing.
  ///
  /// In en, this message translates to:
  /// **'Your carryout order is processing!'**
  String get yourCarryoutOrderIsProcessing;

  /// No description provided for @yourDeliveryOrderIsProcessing.
  ///
  /// In en, this message translates to:
  /// **'Your delivery order is processing!'**
  String get yourDeliveryOrderIsProcessing;

  /// No description provided for @checkYourConfirmationEmail.
  ///
  /// In en, this message translates to:
  /// **'Check your confirmation email for your estimated order ready time.'**
  String get checkYourConfirmationEmail;

  /// No description provided for @storeInformation.
  ///
  /// In en, this message translates to:
  /// **'Store information'**
  String get storeInformation;

  /// No description provided for @storeDataNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Store data isn\'t available at the moment. Please check back shortly.'**
  String get storeDataNotAvailable;

  /// No description provided for @orderConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Order confirmation'**
  String get orderConfirmation;

  /// No description provided for @customerService.
  ///
  /// In en, this message translates to:
  /// **'Customer Service'**
  String get customerService;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUse;

  /// No description provided for @legalesePapaTrack.
  ///
  /// In en, this message translates to:
  /// **'Papa Track is provided purely for entertainment purposes. Papa John’s does not guarantee the accuracy of Papa Track and disclaims all warranties, express or implied. All Papa John’s delivery drivers will operate their vehicles in a safe and professional manner while working for Papa John’s and will abide by all applicable local, state and federal laws, rules, and regulations. The primary responsibility of a delivery driver is the safe and legal operation of their delivery vehicle while'**
  String get legalesePapaTrack;

  /// No description provided for @making.
  ///
  /// In en, this message translates to:
  /// **'Making'**
  String get making;

  /// No description provided for @baking.
  ///
  /// In en, this message translates to:
  /// **'Baking'**
  String get baking;

  /// No description provided for @preparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing'**
  String get preparing;

  /// No description provided for @ready.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get ready;

  /// No description provided for @delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get delivered;

  /// No description provided for @mapLoadingError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while loading the map.'**
  String get mapLoadingError;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @discardDeal.
  ///
  /// In en, this message translates to:
  /// **'Discard Deal'**
  String get discardDeal;

  /// No description provided for @wouldYouLikeToLeave.
  ///
  /// In en, this message translates to:
  /// **'Would you like to leave this deal and discard your progress?'**
  String get wouldYouLikeToLeave;

  /// No description provided for @leaveDeal.
  ///
  /// In en, this message translates to:
  /// **'Leave Deal'**
  String get leaveDeal;

  /// No description provided for @onlineOrderingAvailable.
  ///
  /// In en, this message translates to:
  /// **'Online ordering Available'**
  String get onlineOrderingAvailable;

  /// No description provided for @itemCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{numberOfItems, plural, =1 {Item} other {Items}}'**
  String itemCountLabel(int numberOfItems);

  /// No description provided for @addToDealAndNextItem.
  ///
  /// In en, this message translates to:
  /// **'Add to deal & select next item'**
  String get addToDealAndNextItem;

  /// No description provided for @knowYourZipCode.
  ///
  /// In en, this message translates to:
  /// **'Know your Zip Code?'**
  String get knowYourZipCode;

  /// No description provided for @knowYourPostalCode.
  ///
  /// In en, this message translates to:
  /// **'Know your Postal Code?'**
  String get knowYourPostalCode;

  /// No description provided for @dontKnowYourZipCode.
  ///
  /// In en, this message translates to:
  /// **'Don\'t know your Zip Code?'**
  String get dontKnowYourZipCode;

  /// No description provided for @dontKnowYourPostalCode.
  ///
  /// In en, this message translates to:
  /// **'Don\'t know your Postal Code?'**
  String get dontKnowYourPostalCode;

  /// No description provided for @selectState.
  ///
  /// In en, this message translates to:
  /// **'Select State'**
  String get selectState;

  /// No description provided for @selectProvince.
  ///
  /// In en, this message translates to:
  /// **'Select Province'**
  String get selectProvince;

  /// No description provided for @pastOrders.
  ///
  /// In en, this message translates to:
  /// **'Past Orders'**
  String get pastOrders;

  /// No description provided for @previousOrdersFromLastDays.
  ///
  /// In en, this message translates to:
  /// **'Your previous orders from the last 90 days'**
  String get previousOrdersFromLastDays;

  /// No description provided for @rewardPoints.
  ///
  /// In en, this message translates to:
  /// **'Reward Points'**
  String get rewardPoints;

  /// No description provided for @pointsAwardedDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Points are awarded within 24 hours following your order completion'**
  String get pointsAwardedDisclaimer;

  /// No description provided for @viewRewards.
  ///
  /// In en, this message translates to:
  /// **'View Rewards'**
  String get viewRewards;

  /// No description provided for @crossSellAddedToCartAlert.
  ///
  /// In en, this message translates to:
  /// **' has been added to cart.'**
  String get crossSellAddedToCartAlert;

  /// No description provided for @upSellAddedToCartAlert.
  ///
  /// In en, this message translates to:
  /// **'Upgrade added to pizza.'**
  String get upSellAddedToCartAlert;

  /// No description provided for @upSellPriceDescription.
  ///
  /// In en, this message translates to:
  /// **' /More'**
  String get upSellPriceDescription;

  /// No description provided for @cityRequired.
  ///
  /// In en, this message translates to:
  /// **'City is required'**
  String get cityRequired;

  /// No description provided for @failedToEditCartDeal.
  ///
  /// In en, this message translates to:
  /// **'Failed to edit cart deal'**
  String get failedToEditCartDeal;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @itemSuccessfullyAdded.
  ///
  /// In en, this message translates to:
  /// **'Item successfully added.'**
  String get itemSuccessfullyAdded;

  /// No description provided for @includesDeals.
  ///
  /// In en, this message translates to:
  /// **'Includes deals, promo codes, coupons and Papa Dough redeemed at checkout.'**
  String get includesDeals;

  /// No description provided for @deal.
  ///
  /// In en, this message translates to:
  /// **'Deal'**
  String get deal;

  /// No description provided for @deliveryFee.
  ///
  /// In en, this message translates to:
  /// **'Delivery Fee'**
  String get deliveryFee;

  /// No description provided for @orderTotalDue.
  ///
  /// In en, this message translates to:
  /// **'Order Total Due'**
  String get orderTotalDue;

  /// No description provided for @totalSavings.
  ///
  /// In en, this message translates to:
  /// **'Total Savings'**
  String get totalSavings;

  /// No description provided for @totalBeforeDiscounts.
  ///
  /// In en, this message translates to:
  /// **'Total Before Discounts'**
  String get totalBeforeDiscounts;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @orderItAgain.
  ///
  /// In en, this message translates to:
  /// **'Order it Again'**
  String get orderItAgain;

  /// No description provided for @myDeals.
  ///
  /// In en, this message translates to:
  /// **'My Deals'**
  String get myDeals;

  /// No description provided for @limitedTime.
  ///
  /// In en, this message translates to:
  /// **'Limited Time'**
  String get limitedTime;

  /// No description provided for @dealAvailable.
  ///
  /// In en, this message translates to:
  /// **'Deal Available'**
  String get dealAvailable;

  /// No description provided for @autoSelectStore.
  ///
  /// In en, this message translates to:
  /// **'Auto Select Store'**
  String get autoSelectStore;

  /// No description provided for @creditDebitCartPayment.
  ///
  /// In en, this message translates to:
  /// **'Credit/Debit Cart Payment'**
  String get creditDebitCartPayment;

  /// No description provided for @asap.
  ///
  /// In en, this message translates to:
  /// **'asap'**
  String get asap;

  /// No description provided for @at.
  ///
  /// In en, this message translates to:
  /// **'at'**
  String get at;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @planAheadOrder.
  ///
  /// In en, this message translates to:
  /// **'Plan-Ahead Order'**
  String get planAheadOrder;

  /// No description provided for @whenLikeToPlaceOrder.
  ///
  /// In en, this message translates to:
  /// **'When would you like to place your order?'**
  String get whenLikeToPlaceOrder;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get selectDate;

  /// No description provided for @timesBelowTimezone.
  ///
  /// In en, this message translates to:
  /// **'Times below reflect local store time: {timeZone}!'**
  String timesBelowTimezone(String timeZone);

  /// No description provided for @planAheadCarryoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Carryout Time'**
  String get planAheadCarryoutTitle;

  /// No description provided for @planAheadDeliveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery Time'**
  String get planAheadDeliveryTitle;

  /// No description provided for @planAheadQuestion.
  ///
  /// In en, this message translates to:
  /// **'When would you like your order?'**
  String get planAheadQuestion;

  /// No description provided for @planAheadAsapTitle.
  ///
  /// In en, this message translates to:
  /// **'asap'**
  String get planAheadAsapTitle;

  /// No description provided for @planAheadAsapSubtitle.
  ///
  /// In en, this message translates to:
  /// **'As soon as possible'**
  String get planAheadAsapSubtitle;

  /// No description provided for @planAheadDayAndTime.
  ///
  /// In en, this message translates to:
  /// **'Day & Time'**
  String get planAheadDayAndTime;

  /// No description provided for @doorDeliveryName.
  ///
  /// In en, this message translates to:
  /// **'Door Delivery'**
  String get doorDeliveryName;

  /// No description provided for @doorDeliverySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Driver will hand the order directly to you.'**
  String get doorDeliverySubtitle;

  /// No description provided for @leaveAtTheDoorName.
  ///
  /// In en, this message translates to:
  /// **'Leave at my door'**
  String get leaveAtTheDoorName;

  /// No description provided for @leaveAtTheDoorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'No Contact Delivery allows us to delivery with no person contact. Driver will leave the order at your door, protected by a barrier from the ground, knock, step back a safe distance and wait for you to pick it up. Since this is no contact please consider pre-tipping prior to check out.'**
  String get leaveAtTheDoorSubtitle;

  /// No description provided for @storeClosed.
  ///
  /// In en, this message translates to:
  /// **'Store Closed'**
  String get storeClosed;

  /// No description provided for @deliveryOptions.
  ///
  /// In en, this message translates to:
  /// **'Delivery Options'**
  String get deliveryOptions;

  /// No description provided for @driverInstructions.
  ///
  /// In en, this message translates to:
  /// **'Driver Instructions'**
  String get driverInstructions;

  /// No description provided for @originServer.
  ///
  /// In en, this message translates to:
  /// **'Origin Server'**
  String get originServer;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @orderHasBeenCancelled.
  ///
  /// In en, this message translates to:
  /// **'Order #{orderNumber} has been cancelled'**
  String orderHasBeenCancelled(int orderNumber);

  /// No description provided for @pleaseContact.
  ///
  /// In en, this message translates to:
  /// **'Please contact'**
  String get pleaseContact;

  /// No description provided for @customerSupport.
  ///
  /// In en, this message translates to:
  /// **'Customer Support'**
  String get customerSupport;

  /// No description provided for @withAnyQuestions.
  ///
  /// In en, this message translates to:
  /// **'with any questions'**
  String get withAnyQuestions;

  /// No description provided for @selectTime.
  ///
  /// In en, this message translates to:
  /// **'Select a time'**
  String get selectTime;

  /// No description provided for @planAheadStoreOpensToday.
  ///
  /// In en, this message translates to:
  /// **'Opens Today at {openTime}'**
  String planAheadStoreOpensToday(String openTime);

  /// No description provided for @planAheadStoreOpensTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Opens Tomorrow at {openTime}'**
  String planAheadStoreOpensTomorrow(String openTime);

  /// No description provided for @minItemCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{numberOfItems, plural, =1 {{numberOfItems} Item min.} other {{numberOfItems} Items min.}}'**
  String minItemCountLabel(int numberOfItems);

  /// No description provided for @onItsWay.
  ///
  /// In en, this message translates to:
  /// **'On It\'s Way'**
  String get onItsWay;

  /// No description provided for @pickedUp.
  ///
  /// In en, this message translates to:
  /// **'Picked Up'**
  String get pickedUp;

  /// No description provided for @storeInfoCarryoutFrom.
  ///
  /// In en, this message translates to:
  /// **'Carryout from:'**
  String get storeInfoCarryoutFrom;

  /// No description provided for @storeInfoDeliveryFrom.
  ///
  /// In en, this message translates to:
  /// **'Delivery from:'**
  String get storeInfoDeliveryFrom;

  /// No description provided for @selectNewTime.
  ///
  /// In en, this message translates to:
  /// **'Select a new time'**
  String get selectNewTime;

  /// No description provided for @selectValidTime.
  ///
  /// In en, this message translates to:
  /// **'Please select a valid date and time to continue with your order'**
  String get selectValidTime;

  /// No description provided for @pleaseUpdatePaoTime.
  ///
  /// In en, this message translates to:
  /// **'Please update your {orderType} date and time to continue, based on the current payment type'**
  String pleaseUpdatePaoTime(String orderType);

  /// No description provided for @placeOrderWithinSameDay.
  ///
  /// In en, this message translates to:
  /// **'Place orders within the same business day.'**
  String get placeOrderWithinSameDay;

  /// No description provided for @placeOrderUpToDays.
  ///
  /// In en, this message translates to:
  /// **'Place {paymentMethod} orders up to {numberOfDays, plural, =1 {{numberOfDays} day} other {{numberOfDays} days}} in advance.'**
  String placeOrderUpToDays(String paymentMethod, int numberOfDays);

  /// No description provided for @availableTimesPerTimeZone.
  ///
  /// In en, this message translates to:
  /// **'Available times are based on local store time: {timeZone}'**
  String availableTimesPerTimeZone(String timeZone);

  /// No description provided for @dealTotal.
  ///
  /// In en, this message translates to:
  /// **'Deal Total'**
  String get dealTotal;

  /// No description provided for @removeDeal.
  ///
  /// In en, this message translates to:
  /// **'Remove Deal'**
  String get removeDeal;

  /// No description provided for @addedToOrder.
  ///
  /// In en, this message translates to:
  /// **'Added to order'**
  String get addedToOrder;

  /// No description provided for @replaceOfferAlertTitle.
  ///
  /// In en, this message translates to:
  /// **'Limit one Offer per order'**
  String get replaceOfferAlertTitle;

  /// No description provided for @replaceOfferAlertMessage.
  ///
  /// In en, this message translates to:
  /// **'Would you like to replace the Offer you currently have in Cart?'**
  String get replaceOfferAlertMessage;

  /// No description provided for @errorProcessingPaypalPayment.
  ///
  /// In en, this message translates to:
  /// **'Error while processing PayPal payment'**
  String get errorProcessingPaypalPayment;

  /// No description provided for @errorProcessingVenmoPayment.
  ///
  /// In en, this message translates to:
  /// **'Error while processing Venmo payment'**
  String get errorProcessingVenmoPayment;

  /// No description provided for @errorProcessingApplePayPayment.
  ///
  /// In en, this message translates to:
  /// **'Error while processing Apple Pay payment'**
  String get errorProcessingApplePayPayment;

  /// No description provided for @errorProcessingGooglePayPayment.
  ///
  /// In en, this message translates to:
  /// **'Error while processing Google Pay payment'**
  String get errorProcessingGooglePayPayment;

  /// No description provided for @arrivingSoon.
  ///
  /// In en, this message translates to:
  /// **'Arriving Soon'**
  String get arrivingSoon;

  /// No description provided for @thanksUserName.
  ///
  /// In en, this message translates to:
  /// **'Thanks, {userName}!'**
  String thanksUserName(String userName);

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @outOfDeliveryArea.
  ///
  /// In en, this message translates to:
  /// **'The address you selected is outside our delivery service area. To continue, please choose a carryout location'**
  String get outOfDeliveryArea;

  /// No description provided for @setupApplePay.
  ///
  /// In en, this message translates to:
  /// **'Set up Apple Pay'**
  String get setupApplePay;

  /// Add Items
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {No items} =1 {Add ({count}) item} other {Add ({count}) items}}'**
  String addItems(int count);

  /// Number of items removed
  ///
  /// In en, this message translates to:
  /// **'Removed {numberOfItemsRemoved, plural, =1 {{numberOfItemsRemoved} item} other {{numberOfItemsRemoved} items}} from My Order'**
  String removedItemsFromTheOrder(int numberOfItemsRemoved);

  /// No description provided for @yourOrderDeliveredDoordash.
  ///
  /// In en, this message translates to:
  /// **'Your order is being delivered by doordash.'**
  String get yourOrderDeliveredDoordash;

  /// No description provided for @toEnsureASeamlessExperience.
  ///
  /// In en, this message translates to:
  /// **'To ensure a seamless and transparent ordering experience for our customers, we have partnered with DoorDash as our fulfillment provider. By leveraging DoorDash’s extensive delivery network, we can efficiently process and deliver more orders directly from our native channel. This partnership enables us to meet our customers\' needs more effectively while maintaining the quality and reliability they expect.'**
  String get toEnsureASeamlessExperience;

  /// No description provided for @trackYourDeliveryWithDoordash.
  ///
  /// In en, this message translates to:
  /// **'Track your Delivery with DoorDash'**
  String get trackYourDeliveryWithDoordash;

  /// No description provided for @storeNotAvailableErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Your store may not be open at this time or the location you entered is not close enough for carryout or delivery.'**
  String get storeNotAvailableErrorMessage;

  /// No description provided for @storeClosedPlanAheadDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This store is currently closed, but you can schedule a plan-ahead order'**
  String get storeClosedPlanAheadDisclaimer;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @switchToOrderType.
  ///
  /// In en, this message translates to:
  /// **'Switch to {orderType}'**
  String switchToOrderType(String orderType);

  /// No description provided for @dealNotFound.
  ///
  /// In en, this message translates to:
  /// **'Sorry, the deal you selected isn\'t available for this store.'**
  String get dealNotFound;

  /// No description provided for @deliveryInstructionsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Second building on the left'**
  String get deliveryInstructionsHint;

  /// No description provided for @ourDriversMessage.
  ///
  /// In en, this message translates to:
  /// **'Our drivers do their best to make sure your food arrives fresh & fast. We appreciate you appreciating them.'**
  String get ourDriversMessage;

  /// No description provided for @placeOrderWithTip.
  ///
  /// In en, this message translates to:
  /// **'Place Order with {amount} tip'**
  String placeOrderWithTip(Object amount);

  /// No description provided for @placeOrderWithNoTip.
  ///
  /// In en, this message translates to:
  /// **'Place Order with no tip'**
  String get placeOrderWithNoTip;

  /// No description provided for @enterCustomAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter Custom Address'**
  String get enterCustomAddress;

  /// No description provided for @noInternetConnection.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get noInternetConnection;

  /// No description provided for @havingTroubleConnection.
  ///
  /// In en, this message translates to:
  /// **'Having trouble?\nJust connect to Wi-Fi\nor use your data plan\n to keep ordering.'**
  String get havingTroubleConnection;

  /// No description provided for @callStoreToOrder.
  ///
  /// In en, this message translates to:
  /// **'Otherwise, you’ll need to call the store to order.'**
  String get callStoreToOrder;

  /// No description provided for @relaunchAppAgain.
  ///
  /// In en, this message translates to:
  /// **'Relaunch App Again'**
  String get relaunchAppAgain;

  /// No description provided for @yourCartHasBeenUpdated.
  ///
  /// In en, this message translates to:
  /// **'Your cart has been updated'**
  String get yourCartHasBeenUpdated;

  /// No description provided for @invalidStoreStatusError.
  ///
  /// In en, this message translates to:
  /// **'The store selected is unavailable at the present time. Please select another store or change your order type.'**
  String get invalidStoreStatusError;

  /// No description provided for @favoriteUnavailableInSelectedStore.
  ///
  /// In en, this message translates to:
  /// **'This item is not available at your selected store.'**
  String get favoriteUnavailableInSelectedStore;

  /// No description provided for @itemUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Item unavailable'**
  String get itemUnavailable;

  /// No description provided for @cartModified.
  ///
  /// In en, this message translates to:
  /// **'Cart modified'**
  String get cartModified;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @nutritionalInformationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Nutritional information isn’t available at this time.'**
  String get nutritionalInformationUnavailable;

  /// No description provided for @noNutritionalInformation.
  ///
  /// In en, this message translates to:
  /// **'No nutritional information available for this item.'**
  String get noNutritionalInformation;

  /// No description provided for @noCartError.
  ///
  /// In en, this message translates to:
  /// **'The current cart is invalid.'**
  String get noCartError;

  /// No description provided for @stateNotSelectedErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Please select a state.'**
  String get stateNotSelectedErrorMessage;

  /// No description provided for @noFavoriteErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'No favorite found.'**
  String get noFavoriteErrorMessage;

  /// No description provided for @missingGuestInformationErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Missing guest information.'**
  String get missingGuestInformationErrorMessage;

  /// No description provided for @missingCardInformationErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Missing card information.'**
  String get missingCardInformationErrorMessage;

  /// No description provided for @customerRewards.
  ///
  /// In en, this message translates to:
  /// **'{customerName}\'s Rewards'**
  String customerRewards(String customerName);

  /// No description provided for @makeAPurchaseNowToStartEarning.
  ///
  /// In en, this message translates to:
  /// **'Make a purchase now to start earning'**
  String get makeAPurchaseNowToStartEarning;

  /// No description provided for @includePointsTooltipMessage.
  ///
  /// In en, this message translates to:
  /// **'Includes points earned for this purchase. Rewards deposited 24 hours following order completion.'**
  String get includePointsTooltipMessage;

  /// No description provided for @rewardsDepositedTooltipMessage.
  ///
  /// In en, this message translates to:
  /// **'Rewards deposited 24 hours following order completion.'**
  String get rewardsDepositedTooltipMessage;

  /// No description provided for @startYourOrder.
  ///
  /// In en, this message translates to:
  /// **'Start your order'**
  String get startYourOrder;

  /// No description provided for @storeClosedPlanAheadNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'The store you have selected is now closed and does not allow future day ordering. Please select another store.'**
  String get storeClosedPlanAheadNotAllowed;

  /// No description provided for @switchStore.
  ///
  /// In en, this message translates to:
  /// **'Switch store'**
  String get switchStore;

  /// No description provided for @startEarningPapaDough.
  ///
  /// In en, this message translates to:
  /// **'Start earning Papa Dough® to redeem toward any menu item.'**
  String get startEarningPapaDough;

  /// No description provided for @somethingUnexpectedHappened.
  ///
  /// In en, this message translates to:
  /// **'Something unexpected happened, please try again or contact support.'**
  String get somethingUnexpectedHappened;

  /// No description provided for @specialCharactersAndNumbersNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Special characters and numbers are not allowed'**
  String get specialCharactersAndNumbersNotAllowed;

  /// No description provided for @youReachedTheMaximumNumberOfSavedCards.
  ///
  /// In en, this message translates to:
  /// **'You reached the maximum number of saved cards. Please delete a card to add a new one.'**
  String get youReachedTheMaximumNumberOfSavedCards;

  /// No description provided for @createAccountSmsConsentForCA.
  ///
  /// In en, this message translates to:
  /// **'Canada residents\n\nBy entering my mobile number to receive Papa Johns latest rewards and offers, I consent to receiving future auto-dialed promotional text messages containing marketing offers from Papa Johns or its third-party service provider, Braze. Consent is not required and is not a condition for purchase. You may withdraw your consent at any time. To opt out, text STOP to {smsShortCodeNumber} (confirmation will be sent) to unsubscribe. By checking this box, I am providing my digital signature. Standard message and data rates may apply. 6 messages per month. For help, text HELP to {smsShortCodeNumber}.'**
  String createAccountSmsConsentForCA(String smsShortCodeNumber);

  /// No description provided for @canadaSMSMoreInformation.
  ///
  /// In en, this message translates to:
  /// **'For more information, visit our Mobile Terms'**
  String get canadaSMSMoreInformation;

  /// No description provided for @canadaSMSContactLinkIntro.
  ///
  /// In en, this message translates to:
  /// **'If you have any questions, you may contact us here:'**
  String get canadaSMSContactLinkIntro;

  /// No description provided for @canadaSMSContactLink.
  ///
  /// In en, this message translates to:
  /// **'contact us'**
  String get canadaSMSContactLink;

  /// No description provided for @papaSizeWithPrice.
  ///
  /// In en, this message translates to:
  /// **'Make it {sizeName} + {price}'**
  String papaSizeWithPrice(String sizeName, String price);

  /// No description provided for @wontBeMovedToCart.
  ///
  /// In en, this message translates to:
  /// **'Won’t be moved to cart'**
  String get wontBeMovedToCart;

  /// No description provided for @giftCardPaymentsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Gift card payments are currently unavailable online.'**
  String get giftCardPaymentsUnavailable;

  /// No description provided for @pleaseCallStoreGiftCard.
  ///
  /// In en, this message translates to:
  /// **'Please call store #'**
  String get pleaseCallStoreGiftCard;

  /// No description provided for @toPlaceYourOrderWithAGiftCard.
  ///
  /// In en, this message translates to:
  /// **'to place your order with a gift card.'**
  String get toPlaceYourOrderWithAGiftCard;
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
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
