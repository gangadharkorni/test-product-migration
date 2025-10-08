// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get defaultErrorTitle => 'Error';

  @override
  String get papaJohns => 'Papa Johns';

  @override
  String get home => 'Home';

  @override
  String get menu => 'Menu';

  @override
  String get deals => 'Deals';

  @override
  String get rewards => 'Rewards';

  @override
  String get cart => 'Cart';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get forgotPassword => 'Forgot Password';

  @override
  String get logIn => 'Log In';

  @override
  String get createAccount => 'Create Account';

  @override
  String get createAnAccount => 'Create an Account';

  @override
  String get welcome => 'Welcome';

  @override
  String get delivery => 'Delivery';

  @override
  String get carryout => 'Carryout';

  @override
  String createAccountSmsConsentForUS(String smsShortCodeNumber) {
    return 'US residents\n\nI agree to receive auto-dialed text messages at the mobile phone number I entered above from and on behalf of Papa Johns, including marketing offers. Consent is not required and is not a condition for purchase. By checking this box, I am providing my digital signature. Message and data rates may apply. 6 message per month. To opt out, text STOP to $smsShortCodeNumber (confirmation will be sent); for help, text HELP to $smsShortCodeNumber. Available only in the U.S.';
  }

  @override
  String get deliveryHours => 'Delivery Hours';

  @override
  String get carryoutHours => 'Carryout Hours';

  @override
  String get primaryAddress => 'Primary Address';

  @override
  String get unavailable => 'Unavailable';

  @override
  String get directions => 'Directions';

  @override
  String get getDirections => 'Get Directions';

  @override
  String get carryoutFromThisStore => 'Carryout from this Store';

  @override
  String get viewMenu => 'View Menu';

  @override
  String get searchType => 'Search Residence/Business/Hotel';

  @override
  String get zipCode => 'Zip Code';

  @override
  String get postalCode => 'Postal Code';

  @override
  String get zipCodePostalCode => 'Zip Code/Postal Code';

  @override
  String get zip => 'Zip';

  @override
  String get deliverTo => 'Deliver to';

  @override
  String get address => 'Address';

  @override
  String get addressComplement => 'APT/Suite/Floor';

  @override
  String get city => 'City';

  @override
  String get state => 'State';

  @override
  String get province => 'Province';

  @override
  String get country => 'Country';

  @override
  String get chooseCountry => 'Choose Country';

  @override
  String get deliverToThisLocation => 'Deliver to this location';

  @override
  String get tellUsAboutYourself => 'Tell us about yourself';

  @override
  String get createPassword => 'Create Password';

  @override
  String get continueWord => 'Continue';

  @override
  String get firstName => 'First Name';

  @override
  String get lastName => 'Last Name';

  @override
  String get invalidEmail => 'Invalid Email';

  @override
  String get receiveEmailAndAlerts => 'Receive email offers and alerts';

  @override
  String get receiveTextAndAlerts => 'Receive text offers and alerts';

  @override
  String get phone => 'Phone';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get invalidPhone => 'Invalid Phone Number';

  @override
  String get order => 'Order';

  @override
  String get orderItems => 'Order Items';

  @override
  String get orders => 'Orders';

  @override
  String get orderHistory => 'Order History';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get orderTotal => 'Order Total';

  @override
  String get tax => 'Tax';

  @override
  String get tip => 'Tip';

  @override
  String get qty => 'Qty';

  @override
  String get add => 'Add';

  @override
  String get guestInformation => 'Guest Information';

  @override
  String get choose => 'Choose';

  @override
  String get paymentMethod => 'Payment Method';

  @override
  String get selectPaymentMethod => 'Select a Payment Method';

  @override
  String get placeOrder => 'Place Order';

  @override
  String get save => 'Save';

  @override
  String get almostDone => 'You\'re Almost Done!';

  @override
  String get guestInstructions =>
      'To continue checkout as guest, we first need to confirm your contact information.';

  @override
  String get size => 'Size';

  @override
  String get crust => 'Crust';

  @override
  String get cut => 'Cut';

  @override
  String get crustType => 'Crust Type';

  @override
  String get flavor => 'Flavor';

  @override
  String get addToOrder => 'Add to order';

  @override
  String get addToDeal => 'Add to deal';

  @override
  String get addPayment => 'Add Payment';

  @override
  String get addCardInformation => 'Add Card Information';

  @override
  String get cardInformation => 'Card Information';

  @override
  String get expiryHint => 'MM/YY';

  @override
  String get addCard => 'Add Card';

  @override
  String get updateCard => 'Update Card';

  @override
  String get cardNumber => 'Card Number';

  @override
  String get nameOnCard => 'Name on Card';

  @override
  String get expiresMonthYear => 'Expires MM/YY';

  @override
  String get cvv => 'CVV';

  @override
  String get orderComplete => 'Order Complete';

  @override
  String get overview => 'Overview';

  @override
  String get orderDetails => 'Order Details';

  @override
  String numberOfItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '$count item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get theresNothingHere =>
      'There\'s nothing here yet.\nWhy not start with a pizza?';

  @override
  String get goToMenu => 'Go to the menu';

  @override
  String get requiredField => 'This field is required';

  @override
  String invalidField(String field) {
    return 'Invalid $field';
  }

  @override
  String get expirationDate => 'Expiration Date';

  @override
  String get defaultAppError =>
      'Looks like there\'s an issue. Please check your connection & try again.';

  @override
  String get addToFavorites => 'Add to Favorites';

  @override
  String get topping => 'Topping';

  @override
  String get toppings => 'Toppings';

  @override
  String get instructions => 'Instructions';

  @override
  String get sauce => 'Sauce';

  @override
  String get crustFlavor => 'Crust Flavor';

  @override
  String get couldReceivePointsDisclaimer =>
      'You could\'ve received reward points';

  @override
  String get createAccountToEarn =>
      'Create an account and earn Papa Reward points toward Papa Dough to earn free food on your next order!';

  @override
  String get payment => 'Payment';

  @override
  String get general => 'General';

  @override
  String get debug => 'Debug';

  @override
  String get platform => 'Platform';

  @override
  String get packageName => 'Package Name';

  @override
  String get version => 'Version';

  @override
  String get buildNumber => 'Build Number';

  @override
  String get customerId => 'Customer ID';

  @override
  String get guest => 'Guest';

  @override
  String get deviceIdentifier => 'Device Identifier';

  @override
  String get fcmPushToken => 'FCM Push Token';

  @override
  String get apnsToken => 'APNS Token';

  @override
  String get timestamp => 'Timestamp';

  @override
  String get httpInspector => 'HTTP Inspector';

  @override
  String get analyticsInspector => 'Analytics Inspector';

  @override
  String get clearAppData => 'Clear App Data';

  @override
  String get featureFlags => 'Feature Flags';

  @override
  String get remoteConfigurations => 'Remote Configurations';

  @override
  String get turnOnLocationForBenefits =>
      'Turn on your Location -\nGet More Benefits.';

  @override
  String get checkInFaster => 'Check in faster with Drive-up Pickup';

  @override
  String get findClosestStore => 'Find the closest store to you';

  @override
  String get turnOnLocationToImproveExperience =>
      'Turn your location on for the best Papa Johns app experience';

  @override
  String get noThanks => 'No thanks';

  @override
  String get yesPlease => 'Yes please!';

  @override
  String get turnOnNotificationsAndDontMissAThing =>
      'Turn on notifications and don\'t miss a thing.';

  @override
  String get enablePushNotifications =>
      'Enable push notifications for Papa Track & exclusive deals';

  @override
  String get signMeUp => 'Sign me up!';

  @override
  String get yourOrderIsInTheOven => 'Your order is in the oven!';

  @override
  String get goodNews => 'Good News!';

  @override
  String get yourOrderIsInTheWay => 'Your order from Papa Johns is on its way!';

  @override
  String get yourOrderWillBeDeliveredSoon =>
      'Your order will be delivered soon!';

  @override
  String get seeALiveMap => 'See a live map of your driver here.';

  @override
  String get freeContentNotification =>
      'A FREE bread side is waiting for you! Check out your rewards section!';

  @override
  String get now => 'now';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get on => 'On';

  @override
  String get off => 'Off';

  @override
  String get system => 'System';

  @override
  String get about => 'About';

  @override
  String get legal => 'Legal';

  @override
  String get pointsLabel => 'Points';

  @override
  String points(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points',
      one: '$count point',
      zero: 'No points',
    );
    return '$_temp0';
  }

  @override
  String get joinNow => 'Join Now';

  @override
  String get trademarkPapaDough => 'Papa Dough®';

  @override
  String get papaDough => 'Papa Dough';

  @override
  String get discount => 'Discount';

  @override
  String get selectPapaDoughAmount => 'Select Papa Dough Amount';

  @override
  String get customAmount => 'Custom Amount';

  @override
  String get enterCustomAmount => 'Enter Custom Amount';

  @override
  String get better => 'Better';

  @override
  String get withEveryBite => 'With Every Bite!';

  @override
  String get deliveryEmptyStoreMessage =>
      'The address you selected is outside our delivery service area. To continue, please choose a carryout location.';

  @override
  String get warning => 'Warning';

  @override
  String get rewardsTerms => 'Rewards Terms';

  @override
  String get selectCountry => 'Select Country';

  @override
  String get saved => 'Saved';

  @override
  String get nearby => 'Nearby';

  @override
  String get turnOnLocation => 'Turn on Location';

  @override
  String get loginForFastCheckout =>
      'Log in to save your address for faster checkout';

  @override
  String get addressType => 'Address Type';

  @override
  String get results => 'Results';

  @override
  String get residenceBusinessHotel => 'Residence/Business/Hotel';

  @override
  String get university => 'University';

  @override
  String get military => 'Military';

  @override
  String get campus => 'Campus';

  @override
  String get building => 'Building';

  @override
  String get room => 'Room';

  @override
  String get dontSeeYourCampus => 'Don\'t see your campus?';

  @override
  String get suggestItHere => 'Suggest it here!';

  @override
  String get selectStateOrProvince => 'Select State or Province';

  @override
  String get chooseCampus => 'Choose a Campus';

  @override
  String get chooseBase => 'Choose a Base';

  @override
  String get dormBuilding => 'Dorm/Building';

  @override
  String get suggestCampus => 'Suggest Campus';

  @override
  String get send => 'Send';

  @override
  String get additionalInformation => 'Additional information';

  @override
  String get success => 'Success';

  @override
  String get thankYouSubmittingLocation =>
      'Thank you for submitting your location!';

  @override
  String get edit => 'Edit';

  @override
  String get remove => 'Remove';

  @override
  String get replace => 'Replace';

  @override
  String get removeAll => 'Remove All';

  @override
  String get notifications => 'Notifications';

  @override
  String get payments => 'Payments';

  @override
  String get addressesAndStores => 'Addresses & Stores';

  @override
  String get updateCarryoutInfo => 'Update Carryout Info';

  @override
  String get updateDeliveryInfo => 'Update Delivery Info';

  @override
  String get changePassword => 'Change Password';

  @override
  String get currentPassword => 'Current Password';

  @override
  String get newPassword => 'New Password';

  @override
  String get passwordUpdated => 'Password updated successfully';

  @override
  String get logOutOfAccount => 'Log out of account';

  @override
  String get expires => 'Expires';

  @override
  String get failedLoadPayments => 'Failed to load the payments';

  @override
  String get placeAFutureOrder => 'Place a future order';

  @override
  String get available => 'Available';

  @override
  String get opensSoon => 'Opens Soon';

  @override
  String get closed => 'Closed';

  @override
  String get closesSoon => 'Closes Soon';

  @override
  String get giftCards => 'Gift Cards';

  @override
  String get updatedNotificationsPreferences =>
      'Updated Notifications Preferences!';

  @override
  String get receiveEmailOffers => 'Receive emails offers and alerts';

  @override
  String get receiveTextOffers => 'Receive text offers and alerts';

  @override
  String smsConsentText(String smsShortCodeNumber) {
    return 'I agree to receive auto-dialed text messages at the mobile phone number I entered above from and on behalf of Papa Johns, including marketing offers. Consent is not required and is not a condition for purchase. By checking this box, I am providing my digital signature.\n\nMessage and data rates may apply. 6 message per month. To opt out, text STOP to $smsShortCodeNumber (confirmation will be sent); for help, text HELP to $smsShortCodeNumber. Available only in the U.S.';
  }

  @override
  String get optInConfirmationMessage =>
      'Upon save or resending, you will receive an opt-in confirmation to your phone. Please accept the confirmation to start receiving text offers and alerts. You will have 48 hours to confirm your opt-in. After 48 hours, you will need to request a new text confirmation to be opted in. Didn\'t receive one?';

  @override
  String get pushNotifications => 'Push Notifications';

  @override
  String get offers => 'Offers';

  @override
  String get rewardHistory => 'Reward History';

  @override
  String get requestPoints => 'Request Points';

  @override
  String get orderNow => 'Order Now';

  @override
  String get orderNowToEarnMorePoints => 'Order now to earn more points';

  @override
  String get rewardsFAQ => 'Rewards FAQ';

  @override
  String get noOffersMessage =>
      'You don\'t have any offers right now! Check back later!';

  @override
  String get noRewardActivityMessage =>
      'No reward activity at this moment. Once you get points, you\'ll see the history in here.';

  @override
  String get earnOnPastOrder => 'Earn on past order';

  @override
  String get enterReceiptCodeMessage =>
      'Enter the 12-digit code from your receipt to claim your Rewards points.';

  @override
  String get viewAllDeals => 'View all Deals';

  @override
  String get failedLoadRewardsPapaDough => 'Failed load rewards Papa Dough';

  @override
  String get failedLoadRewardsOffers => 'Failed load rewards Offers';

  @override
  String get failedLoadRewardsHistory => 'Failed load rewards History';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get areYouSureWantDelete =>
      'Are you sure you want to delete your account?';

  @override
  String get deleteDisclaimer =>
      'By taking this action you WILL:\n- LOSE ALL accumulated Papa Dough\n- LOSE ALL Papa Rewards points \n- LOSE ALL offers & free rewards\n- LOSE ALL access to your order history\n \nTaking this action WILL NOT:\n- Delete your app \n- Delete all information about you from our systems (if applicable under regional privacy laws)\n \nPlease note that your account deletion request may take up to 45 days to complete';

  @override
  String get yesDeleteIt => 'Yes, delete it';

  @override
  String get no => 'No';

  @override
  String get cal => 'cal';

  @override
  String get accountDeletion => 'Account Deletion';

  @override
  String get redeemCode => 'Redeem Code';

  @override
  String get more => 'more';

  @override
  String get nutritionInformation => 'Nutritional Information';

  @override
  String get allergenInformation => 'Allergen Information';

  @override
  String get allergenGuide => 'Allergen Guide';

  @override
  String get basedOnNonCustomizedProducts => 'Based on non-customized products';

  @override
  String get additionalNutritionDetailsAllergenGuide =>
      'Additional Nutrition Details & Allergen Guide';

  @override
  String get nutritionDetailsAllergenGuide =>
      'Nutrition Details &\nAllergen Guide';

  @override
  String get caloriesADay =>
      '2,000 calories a day is used for general nutrition advice, but calorie needs vary.';

  @override
  String get orderSize => 'Order Size';

  @override
  String get servingSize => 'Serving Size';

  @override
  String get caloriesFromFat => 'Calories from Fat';

  @override
  String get cholesterol => 'Cholesterol';

  @override
  String get dietaryFiber => 'Dietary Fiber';

  @override
  String get itemSize => 'Item Size';

  @override
  String get protein => 'Protein';

  @override
  String get saturatedFat => 'Saturated Fat';

  @override
  String get sodium => 'Sodium';

  @override
  String get sugars => 'Sugars';

  @override
  String get totalCalories => 'Total Calories';

  @override
  String get totalCarbohydrate => 'Total Carbohydrate';

  @override
  String get totalFat => 'Total Fat';

  @override
  String get transFat => 'Trans Fat';

  @override
  String get saveCardForNextTime => 'Save this card for next time.';

  @override
  String get headsUp => 'Heads Up';

  @override
  String get ok => 'Ok';

  @override
  String get cancel => 'Cancel';

  @override
  String get none => 'None';

  @override
  String get menuError => 'Error getting the menu for the store';

  @override
  String get dippingSauce => 'Dipping Sauce';

  @override
  String get contactInformation => 'Contact Information';

  @override
  String get birthday => 'Birthday';

  @override
  String get updateEmail => 'Update Email';

  @override
  String get updateEmailAddress => 'Update email address';

  @override
  String get errorGettingOrders => 'Error while trying to get last orders';

  @override
  String get january => 'January';

  @override
  String get february => 'February';

  @override
  String get march => 'March';

  @override
  String get april => 'April';

  @override
  String get may => 'May';

  @override
  String get june => 'June';

  @override
  String get july => 'July';

  @override
  String get august => 'August';

  @override
  String get september => 'September';

  @override
  String get october => 'October';

  @override
  String get november => 'November';

  @override
  String get december => 'December';

  @override
  String get pleaseEnterAValidFirstName => 'Please enter a valid first name';

  @override
  String get pleaseEnterAValidLastName => 'Please enter a valid last name';

  @override
  String get birthdayMonth => 'Birthday / Month';

  @override
  String get day => 'Day';

  @override
  String get pastOrder => 'Past Order';

  @override
  String get storePhone => 'Store Phone';

  @override
  String get reorder => 'Reorder';

  @override
  String reorderedItemsToTheOrder(int numberOfItemsReordered) {
    String _temp0 = intl.Intl.pluralLogic(
      numberOfItemsReordered,
      locale: localeName,
      other: '$numberOfItemsReordered items',
      one: '$numberOfItemsReordered item',
    );
    return 'Added $_temp0 to My Order';
  }

  @override
  String get promoCode => 'Promo Code';

  @override
  String get apply => 'Apply';

  @override
  String get applied => 'Applied';

  @override
  String get applyToOrder => 'Apply to Order';

  @override
  String get createYourOwnPizza => 'Create Your Own Pizza';

  @override
  String get earnEvenMore => 'EARN EVEN MORE!';

  @override
  String earnEvenMoreBannerText(
    String customerFirstName,
    int papaDoughPoints,
    int dollarsAmount,
  ) {
    return '$customerFirstName, you\'re getting \$$papaDoughPoints Papa Dough with this order! Add \$$dollarsAmount to your order to get an extra \$2 in Papa Dough.';
  }

  @override
  String thisPurchaseWillEarn(int papaDoughPoints) {
    return 'This purchase will earn you \$$papaDoughPoints in Papa Dough.';
  }

  @override
  String addDollarsAmountToPurchase(int dollarsAmount) {
    return 'Add \$$dollarsAmount to your order to get an extra \$2 in Papa Dough.';
  }

  @override
  String congratsCustomer(String customerName) {
    return 'CONGRATS, $customerName!';
  }

  @override
  String get youAreSoClose => 'YOU\'RE SO CLOSE!';

  @override
  String get profile => 'Profile';

  @override
  String get confirm => 'Confirm';

  @override
  String get removeAllItemsConfirmation =>
      'Do you want to remove all items from your cart?';

  @override
  String get youCouldEarnPointsForThisOrder =>
      'You could Earn Points for This Order!';

  @override
  String get claimYourPointsBySigningUp =>
      'Claim your points by signing up for Papa Rewards';

  @override
  String get signUp => 'Sign Up';

  @override
  String get signIn => 'Sign In';

  @override
  String get pleaseEnterAValidEmail => 'Please enter a valid email';

  @override
  String get pleaseEnterAValidPassword =>
      'Please enter a valid password. Must be between 8 - 25 characters and include 1 uppercase letter and 1 number.';

  @override
  String get orderingAgain => 'Ordering Again?';

  @override
  String get previousOrderSubmitted =>
      'We see you recently placed an order. Do you want to continue with this order?';

  @override
  String get items => 'Items';

  @override
  String get checkout => 'Checkout';

  @override
  String get ct => 'ct';

  @override
  String get thanksForYourOrder => 'Thanks for your order';

  @override
  String get loadingPapaTrackInfo => 'Loading Papa Track information...';

  @override
  String get cardDeleted => 'Card deleted';

  @override
  String get youHaveNoSavedPaymentsYet =>
      'You have no saved payment methods. Add one for quicker checkout.';

  @override
  String get deleteCardTitle => 'Are you sure you want to delete it?';

  @override
  String deleteCardConfirmation(String brand, String lastFourDigits) {
    return 'Note: Any pending orders with this $brand card ending in $lastFourDigits will be cancelled.';
  }

  @override
  String promoPercentageOffYourOrder(int value) {
    return '$value% off your order';
  }

  @override
  String get createAccountForFasterCheckout =>
      'Create an account to earn Papa Rewards.';

  @override
  String get termsAndConditions => 'Terms and Conditions';

  @override
  String get selectPayment => 'Select Payment';

  @override
  String get payWithCash => 'Pay with Cash';

  @override
  String get applyGiftCard => 'Apply a Gift Card';

  @override
  String get papaTrack => 'Papa Track';

  @override
  String get papaTrackYourOrder => 'Papa Track Your Order';

  @override
  String get doorDelivery => 'Door Delivery';

  @override
  String get inStore => 'In Store';

  @override
  String get favorites => 'Favorites';

  @override
  String get viewAll => 'View all';

  @override
  String get enterNewPassword => 'Enter New Password';

  @override
  String get emailHint => 'email@email.com';

  @override
  String get youAreNowCreatingAnAccount => 'You are now creating an account.';

  @override
  String get additionalTerms => 'additional terms';

  @override
  String get andReadOur => 'and read our';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get iUnderstandAndAgreeTo => 'I understand and agree to the';

  @override
  String get and => 'and';

  @override
  String get noticeOfFinancialIncentive => 'Notice of Financial Incentive';

  @override
  String get andThatMyInformation =>
      'and that my information will be used as described here, the';

  @override
  String get noticeOfCollection => 'Notice of Collection';

  @override
  String get andOur => 'and our';

  @override
  String get privacyNotice => 'Privacy Notice.*';

  @override
  String get myOrder => 'My Order';

  @override
  String get selectOne => 'Select One';

  @override
  String get showMore => 'Show more';

  @override
  String get showLess => 'Show less';

  @override
  String estimatedOrderType(String orderType) {
    return 'Estimated $orderType';
  }

  @override
  String get normal => 'Normal';

  @override
  String get extra => 'Extra';

  @override
  String get meats => 'Meats';

  @override
  String get veggies => 'Veggies';

  @override
  String get viewDetails => 'View Details';

  @override
  String get quantity => 'Quantity';

  @override
  String get favorited => 'Favorited';

  @override
  String get rename => 'Rename';

  @override
  String get makeGoTo => 'Make GoTo';

  @override
  String get renameFavorite => 'Rename Favorite';

  @override
  String get addFavorite => 'Add Favorite';

  @override
  String get removeFavorite => 'Remove Favorite';

  @override
  String get removeFavoriteDialogMessage =>
      'Are you sure you want to remove this favorite?';

  @override
  String get addFavoriteDialogMessage =>
      'What would you like to name your favorite?';

  @override
  String get requiredFavoriteNameField => 'Missing favorite name.';

  @override
  String get goToFavoriteLabel => 'Go-To';

  @override
  String get noFavoritesItemsMessage =>
      'You haven’t added any favorite items yet. Tap the heart on a menu item screen to save it to your favorites for easy reordering.';

  @override
  String get noFavoritesOrdersMessage =>
      'You don’t have any favorite orders saved yet. Name your favorites at the top of “My Order” to save them for easy reordering.';

  @override
  String get update => 'Update';

  @override
  String get wouldYouLikeBiometricsAuth =>
      'Would you like to sign in using your biometrics next time?';

  @override
  String get yes => 'Yes';

  @override
  String nSelectedItem(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Selected items not showing',
      one: '$count Selected item not showing',
    );
    return '$_temp0';
  }

  @override
  String get maxNumberOfToppings => 'Max number of toppings';

  @override
  String get youReachedMaxToppings =>
      'You’ve reached the max toppings for this item. Please remove one to continue.';

  @override
  String get cheese => 'Cheese';

  @override
  String get noCheese => 'No Cheese';

  @override
  String get additionalCheeseToppings => 'Additional Cheese Toppings';

  @override
  String get chooseEnvironment => 'Choose Environment';

  @override
  String get whatsOnIt => 'What\'s on it';

  @override
  String get removeChanges => 'Remove Changes';

  @override
  String get removeChangesTitle => 'Remove Changes?';

  @override
  String get removeChangesConfirmation =>
      'This will remove all the toppings you added and will revert the pizza back to its base form. Do you want to continue?';

  @override
  String get removeSauceTitle => 'Remove Sauce?';

  @override
  String get removeSauceConfirmation =>
      'This will remove the base sauce from your pizza. Do you want to continue?';

  @override
  String get removeCheeseTitle => 'Remove Cheese?';

  @override
  String get removeCheeseConfirmation =>
      'This will remove the cheese from your pizza. Do you want to continue?';

  @override
  String expireDoughMessage(String expireDough, String expireDate) {
    return '$expireDough expires $expireDate';
  }

  @override
  String pointsToWinPapaDough(int remainingPoints) {
    String _temp0 = intl.Intl.pluralLogic(
      remainingPoints,
      locale: localeName,
      other: '$remainingPoints more points to get \$2 in Papa Dough.',
      one: '$remainingPoints more point to get \$2 in Papa Dough.',
    );
    return '$_temp0';
  }

  @override
  String get failedToEditCartProduct => 'Failed to edit cart product';

  @override
  String get info => 'Info';

  @override
  String get bake => 'Bake';

  @override
  String get utensils => 'Utensils';

  @override
  String get pastOffers => 'Past Offers';

  @override
  String get offerHistoryClaimedOn => 'Offered on';

  @override
  String get inactiveOffer => 'No longer active';

  @override
  String get offerHistory => 'Offer History';

  @override
  String get noOfferHistory => 'You have no events in your history';

  @override
  String get redeemed => 'Redeemed';

  @override
  String get redeem => 'Redeem';

  @override
  String get dealAppliedToCart => 'Deal Applied to Cart!';

  @override
  String get promoCodeAppliedToCart => 'Promo Code Applied to Cart!';

  @override
  String get loadMore => 'Load More';

  @override
  String get wholeTopping => 'Whole';

  @override
  String get leftTopping => 'Left';

  @override
  String get rightTopping => 'Right';

  @override
  String get side => 'Side';

  @override
  String get utensil => 'Utensil';

  @override
  String get hideDetails => 'Hide details';

  @override
  String get showDetails => 'Show details';

  @override
  String get mobilePhoneIsRequired => 'Mobile Phone is required to enable';

  @override
  String get bySelectingThisOption =>
      'By selecting this option some selections you’ve made will change:';

  @override
  String papaDoughAmountApplied(String amount) {
    return '$amount in Papa Dough has been applied.';
  }

  @override
  String get choosePapaDoughAmount =>
      'Choose the amount below to apply your Papa Dough to this order';

  @override
  String get enterCustomPapaDoughAmount => 'Enter custom amount';

  @override
  String get papaDoughAppliedToCart => 'Papa Dough Applied to Cart!';

  @override
  String get papaDoughRemovedFromCart =>
      'Your Papa Dough has been successfully returned to your wallet';

  @override
  String get or => 'OR';

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get forgotYourPassword => 'Forgot your password?';

  @override
  String get forgotPasswordText =>
      'Happens all the time. Enter your email address and we\'ll send you a link to reset it.';

  @override
  String weSentAnEmail(String email) {
    return 'We sent an email to $email';
  }

  @override
  String get withALink => 'with a link to create a new password.';

  @override
  String get checkSpamFolder =>
      'Make sure to check your spam folder if you don\'t see it in your inbox. This may take up to 15 minutes.';

  @override
  String get sendRequest => 'Send request';

  @override
  String get resendRequest => 'Resend request';

  @override
  String get logInToPapaJohns => 'Log in to Papa Johns';

  @override
  String get logInBiometrics => 'Use biometrics to log in?';

  @override
  String get biometricsUnknownError =>
      'Something went wrong while trying to authenticate with biometrics.';

  @override
  String get biometricsAuthTooManyAttemptsError =>
      'Too many failed attempts. Biometric authentication is temporarily disabled. Please try again later or use another login method.';

  @override
  String get passcodeNotSetError =>
      'Device passcode is not set. Please set up a passcode to use biometrics.';

  @override
  String get notEnrolledError =>
      'No biometric data found. Please enroll your fingerprint or face ID in device settings.';

  @override
  String get otherOperatingSystemError =>
      'Biometric authentication is not supported on this operating system.';

  @override
  String get permanentlyLockedOutError =>
      'Biometric authentication is permanently locked. Use your device passcode to unlock it.';

  @override
  String get biometricOnlyNotSupportedError =>
      'Biometric-only authentication is not supported on this platform. Please use an alternative method.';

  @override
  String get fingerprintLogin => 'Fingerprint Login';

  @override
  String get biometricHint => 'Touch the fingerprint sensor';

  @override
  String get biometricRequiredTitle => 'Biometric Authentication Required';

  @override
  String get goToSettingsButton => 'Go to Settings';

  @override
  String get goToSettingsDescription =>
      'Enable biometric authentication in your device settings.';

  @override
  String get localizedFallbackTitle => 'Use Passcode';

  @override
  String get undo => 'Undo';

  @override
  String get exceedsOrderTotal => 'Entry exceeds usable amount for this order';

  @override
  String get exceedsMaxPapaDough => 'Entry exceeds max Papa Dough allowed';

  @override
  String get insufficientPapaDough => 'Insufficient Papa Dough';

  @override
  String get passwordsMustMatch => 'Passwords must match';

  @override
  String get creditCardSecurityCode => 'Credit Card Security Code';

  @override
  String get securityCode => 'Security Code';

  @override
  String get next => 'Next';

  @override
  String get failedLoadCards => 'Failed to load your cards.';

  @override
  String get paymentTypeNotAccepted =>
      'The payment type is not supported on this store.';

  @override
  String get earn => 'Earn';

  @override
  String get andRedeemAnyMenuItem => 'and redeem towards any menu item.';

  @override
  String get failedLoadDeals => 'Failed to load the deals.';

  @override
  String get youNeedUpdateApp => 'You Knead an Update';

  @override
  String get updateAppDisclaimer =>
      'We\'ve made some updates to serve you better. To keep your app experience hot and fresh, you\'ll need to update to the latest version.';

  @override
  String get updateNow => 'Update Now';

  @override
  String get view => 'View';

  @override
  String get selectYourOrderType => 'Select your order type';

  @override
  String get youAreFewTapsAway => 'You\'re only a few taps away from';

  @override
  String get betterIngredientsBetterPizza =>
      'Better Ingredients. Better Pizza.®';

  @override
  String get skipAndOrder => 'Skip and Order';

  @override
  String get thisAreaIsUnderConstruction =>
      'This area is still under construction. We\'re working hard to bring you new features soon. Thanks for your patience!';

  @override
  String get mobilePhoneNumber => 'Mobile Phone Number';

  @override
  String get see => 'See';

  @override
  String get accountCreated => 'Account Created';

  @override
  String get duplicatePhoneNumberIssue =>
      'There was an issue saving your mobile phone number. Please go to the Contact information section of the Account screen to update.';

  @override
  String get special => 'Special';

  @override
  String get store => 'Store';

  @override
  String get time => 'Time';

  @override
  String addToOrderMinToppings(int minToppings) {
    return 'Add to order ($minToppings top min.)';
  }

  @override
  String chooseAtLeastXToppings(int minToppings) {
    return 'Choose at least $minToppings toppings before adding to cart';
  }

  @override
  String get promos => 'Promos';

  @override
  String get deliveryTipCallout =>
      'Any delivery fee charged is not a tip for the delivery driver. Please reward your driver with a tip for the outstanding service.';

  @override
  String get expiredCard => 'Expired';

  @override
  String get half => 'Half';

  @override
  String get cardEnding => 'Card ending';

  @override
  String get signUpForPapaRewards => 'Sign up for Papa Rewards®';

  @override
  String get dontForgetTip => 'Don\'t forget a tip!';

  @override
  String get tipAmountError =>
      'The tip amount cannot exceed the order amount. Please update the tip amount.';

  @override
  String get invalidTipValue => 'Please enter a valid tip amount';

  @override
  String get earnFreePizzaFasterAndSignUp =>
      'Earn free pizza faster than ever with Papa Rewards. Sign up to start earning Papa Dough® to redeem toward any menu item.';

  @override
  String get earnFreePizzaFaster =>
      'Earn Papa Dough faster than ever, and redeem it toward any menu item.';

  @override
  String get pizzaEqualsPapaDoughTitle => 'Pizza = Papa Dough';

  @override
  String get pizzaEqualsPapaDoughDescription =>
      'Every \$15 dollars spent earns you \$2 Papa Dough to use toward FREE pizza, sides, desserts and more.';

  @override
  String get exclusiveDealsTitle => 'Exclusive Deals';

  @override
  String get exclusiveDealsDescription =>
      'Enjoy members-only discounts and special surprises.';

  @override
  String get birthdayFreebieTitle => 'Birthday Freebie';

  @override
  String get birthdayFreebiesDescription =>
      'Celebrate your birthday with a free dessert on us!';

  @override
  String get firstDibsTitle => 'First Dibs';

  @override
  String get firstDibsDescription =>
      'Try our latest creations before anyone else.';

  @override
  String get miles => 'miles';

  @override
  String carryoutOpensSoon(String time) {
    return 'Carryout opens soon - $time';
  }

  @override
  String maxReplacementsReached(int count) {
    return 'Only $count specialty toppings can be removed.';
  }

  @override
  String get confirmYourAccount => 'Confirm Your Account';

  @override
  String get signInToUseCash =>
      'Please sign in to select Cash as a payment method';

  @override
  String itemsAdded(int numberOfItems) {
    String _temp0 = intl.Intl.pluralLogic(
      numberOfItems,
      locale: localeName,
      other: ' Items',
      one: ' Item',
    );
    return '$_temp0 added';
  }

  @override
  String get item => 'Item';

  @override
  String get itemAddedToCart => 'Item added to cart';

  @override
  String get completeYourOrder => 'Complete your order';

  @override
  String specialNotSupportedForOrderType(String orderType) {
    return 'This special is only available for $orderType ordering. Please select a different one, or switch to $orderType.';
  }

  @override
  String get addDealToCart => 'Add deal to cart';

  @override
  String get buildMyDeal => 'Build my deal';

  @override
  String get redemptionProcessingMessage =>
      'Redemption Processing.\nPoint balances refresh overnight';

  @override
  String get goBack => 'Go Back';

  @override
  String get exit => 'Exit';

  @override
  String get doYouWantToExitApp => 'Do you want to exit the app?';

  @override
  String get reorderAll => 'Reorder All';

  @override
  String get carryoutOrder => 'Carryout Order';

  @override
  String get deliveryTo => 'Delivery To';

  @override
  String get deliveryFrom => 'Delivery From';

  @override
  String get applySpecialOffer => 'Apply Special Offer';

  @override
  String get selectYourItem => 'Select your item';

  @override
  String get selectYourNextItem => 'Select your next item';

  @override
  String selectYourItemInCategory(String category) {
    return 'Select your $category.';
  }

  @override
  String ordinal(String position) {
    String _temp0 = intl.Intl.selectLogic(position, {
      '1': 'first',
      '2': 'second',
      '3': 'third',
      '4': 'fourth',
      '5': 'fifth',
      '6': 'sixth',
      '7': 'seventh',
      '8': 'eighth',
      '9': 'ninth',
      '10': 'tenth',
      '11': 'eleventh',
      '12': 'twelfth',
      '13': 'thirteenth',
      '14': 'fourteenth',
      '15': 'fifteenth',
      '16': 'sixteenth',
      '17': 'seventeenth',
      '18': 'eighteenth',
      '19': 'nineteenth',
      '20': 'twentieth',
      'other': '#th',
    });
    return '$_temp0';
  }

  @override
  String selectYourOrdinalPositionItem(String position) {
    return 'Select your $position item.';
  }

  @override
  String selectedComplimentarySides(int added, int required) {
    return 'Selected $added of $required';
  }

  @override
  String get yourSauceSelectionChanged =>
      'Your sauce selections were adjusted due to the size change';

  @override
  String get temporaryUnavailable => 'Temporarily Unavailable';

  @override
  String get seeYouSoon => 'See you soon!';

  @override
  String seeYouSoonUser(String userName) {
    return 'See you soon, $userName!';
  }

  @override
  String get yourCarryoutOrderIsProcessing =>
      'Your carryout order is processing!';

  @override
  String get yourDeliveryOrderIsProcessing =>
      'Your delivery order is processing!';

  @override
  String get checkYourConfirmationEmail =>
      'Check your confirmation email for your estimated order ready time.';

  @override
  String get storeInformation => 'Store information';

  @override
  String get storeDataNotAvailable =>
      'Store data isn\'t available at the moment. Please check back shortly.';

  @override
  String get orderConfirmation => 'Order confirmation';

  @override
  String get customerService => 'Customer Service';

  @override
  String get termsOfUse => 'Terms of Use';

  @override
  String get legalesePapaTrack =>
      'Papa Track is provided purely for entertainment purposes. Papa John’s does not guarantee the accuracy of Papa Track and disclaims all warranties, express or implied. All Papa John’s delivery drivers will operate their vehicles in a safe and professional manner while working for Papa John’s and will abide by all applicable local, state and federal laws, rules, and regulations. The primary responsibility of a delivery driver is the safe and legal operation of their delivery vehicle while';

  @override
  String get making => 'Making';

  @override
  String get baking => 'Baking';

  @override
  String get preparing => 'Preparing';

  @override
  String get ready => 'Ready';

  @override
  String get delivered => 'Delivered';

  @override
  String get mapLoadingError => 'Something went wrong while loading the map.';

  @override
  String get unknown => 'Unknown';

  @override
  String get discardDeal => 'Discard Deal';

  @override
  String get wouldYouLikeToLeave =>
      'Would you like to leave this deal and discard your progress?';

  @override
  String get leaveDeal => 'Leave Deal';

  @override
  String get onlineOrderingAvailable => 'Online ordering Available';

  @override
  String itemCountLabel(int numberOfItems) {
    String _temp0 = intl.Intl.pluralLogic(
      numberOfItems,
      locale: localeName,
      other: 'Items',
      one: 'Item',
    );
    return '$_temp0';
  }

  @override
  String get addToDealAndNextItem => 'Add to deal & select next item';

  @override
  String get knowYourZipCode => 'Know your Zip Code?';

  @override
  String get knowYourPostalCode => 'Know your Postal Code?';

  @override
  String get dontKnowYourZipCode => 'Don\'t know your Zip Code?';

  @override
  String get dontKnowYourPostalCode => 'Don\'t know your Postal Code?';

  @override
  String get selectState => 'Select State';

  @override
  String get selectProvince => 'Select Province';

  @override
  String get pastOrders => 'Past Orders';

  @override
  String get previousOrdersFromLastDays =>
      'Your previous orders from the last 90 days';

  @override
  String get rewardPoints => 'Reward Points';

  @override
  String get pointsAwardedDisclaimer =>
      'Points are awarded within 24 hours following your order completion';

  @override
  String get viewRewards => 'View Rewards';

  @override
  String get crossSellAddedToCartAlert => ' has been added to cart.';

  @override
  String get upSellAddedToCartAlert => 'Upgrade added to pizza.';

  @override
  String get upSellPriceDescription => ' /More';

  @override
  String get cityRequired => 'City is required';

  @override
  String get failedToEditCartDeal => 'Failed to edit cart deal';

  @override
  String get optional => 'Optional';

  @override
  String get itemSuccessfullyAdded => 'Item successfully added.';

  @override
  String get includesDeals =>
      'Includes deals, promo codes, coupons and Papa Dough redeemed at checkout.';

  @override
  String get deal => 'Deal';

  @override
  String get deliveryFee => 'Delivery Fee';

  @override
  String get orderTotalDue => 'Order Total Due';

  @override
  String get totalSavings => 'Total Savings';

  @override
  String get totalBeforeDiscounts => 'Total Before Discounts';

  @override
  String get free => 'Free';

  @override
  String get orderItAgain => 'Order it Again';

  @override
  String get myDeals => 'My Deals';

  @override
  String get limitedTime => 'Limited Time';

  @override
  String get dealAvailable => 'Deal Available';

  @override
  String get autoSelectStore => 'Auto Select Store';

  @override
  String get creditDebitCartPayment => 'Credit/Debit Cart Payment';

  @override
  String get asap => 'asap';

  @override
  String get at => 'at';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get planAheadOrder => 'Plan-Ahead Order';

  @override
  String get whenLikeToPlaceOrder => 'When would you like to place your order?';

  @override
  String get selectDate => 'Select Date';

  @override
  String timesBelowTimezone(String timeZone) {
    return 'Times below reflect local store time: $timeZone!';
  }

  @override
  String get planAheadCarryoutTitle => 'Carryout Time';

  @override
  String get planAheadDeliveryTitle => 'Delivery Time';

  @override
  String get planAheadQuestion => 'When would you like your order?';

  @override
  String get planAheadAsapTitle => 'asap';

  @override
  String get planAheadAsapSubtitle => 'As soon as possible';

  @override
  String get planAheadDayAndTime => 'Day & Time';

  @override
  String get doorDeliveryName => 'Door Delivery';

  @override
  String get doorDeliverySubtitle =>
      'Driver will hand the order directly to you.';

  @override
  String get leaveAtTheDoorName => 'Leave at my door';

  @override
  String get leaveAtTheDoorSubtitle =>
      'No Contact Delivery allows us to delivery with no person contact. Driver will leave the order at your door, protected by a barrier from the ground, knock, step back a safe distance and wait for you to pick it up. Since this is no contact please consider pre-tipping prior to check out.';

  @override
  String get storeClosed => 'Store Closed';

  @override
  String get deliveryOptions => 'Delivery Options';

  @override
  String get driverInstructions => 'Driver Instructions';

  @override
  String get originServer => 'Origin Server';

  @override
  String get cancelled => 'Cancelled';

  @override
  String orderHasBeenCancelled(int orderNumber) {
    return 'Order #$orderNumber has been cancelled';
  }

  @override
  String get pleaseContact => 'Please contact';

  @override
  String get customerSupport => 'Customer Support';

  @override
  String get withAnyQuestions => 'with any questions';

  @override
  String get selectTime => 'Select a time';

  @override
  String planAheadStoreOpensToday(String openTime) {
    return 'Opens Today at $openTime';
  }

  @override
  String planAheadStoreOpensTomorrow(String openTime) {
    return 'Opens Tomorrow at $openTime';
  }

  @override
  String minItemCountLabel(int numberOfItems) {
    String _temp0 = intl.Intl.pluralLogic(
      numberOfItems,
      locale: localeName,
      other: '$numberOfItems Items min.',
      one: '$numberOfItems Item min.',
    );
    return '$_temp0';
  }

  @override
  String get onItsWay => 'On It\'s Way';

  @override
  String get pickedUp => 'Picked Up';

  @override
  String get storeInfoCarryoutFrom => 'Carryout from:';

  @override
  String get storeInfoDeliveryFrom => 'Delivery from:';

  @override
  String get selectNewTime => 'Select a new time';

  @override
  String get selectValidTime =>
      'Please select a valid date and time to continue with your order';

  @override
  String pleaseUpdatePaoTime(String orderType) {
    return 'Please update your $orderType date and time to continue, based on the current payment type';
  }

  @override
  String get placeOrderWithinSameDay =>
      'Place orders within the same business day.';

  @override
  String placeOrderUpToDays(String paymentMethod, int numberOfDays) {
    String _temp0 = intl.Intl.pluralLogic(
      numberOfDays,
      locale: localeName,
      other: '$numberOfDays days',
      one: '$numberOfDays day',
    );
    return 'Place $paymentMethod orders up to $_temp0 in advance.';
  }

  @override
  String availableTimesPerTimeZone(String timeZone) {
    return 'Available times are based on local store time: $timeZone';
  }

  @override
  String get dealTotal => 'Deal Total';

  @override
  String get removeDeal => 'Remove Deal';

  @override
  String get addedToOrder => 'Added to order';

  @override
  String get replaceOfferAlertTitle => 'Limit one Offer per order';

  @override
  String get replaceOfferAlertMessage =>
      'Would you like to replace the Offer you currently have in Cart?';

  @override
  String get errorProcessingPaypalPayment =>
      'Error while processing PayPal payment';

  @override
  String get errorProcessingVenmoPayment =>
      'Error while processing Venmo payment';

  @override
  String get errorProcessingApplePayPayment =>
      'Error while processing Apple Pay payment';

  @override
  String get errorProcessingGooglePayPayment =>
      'Error while processing Google Pay payment';

  @override
  String get arrivingSoon => 'Arriving Soon';

  @override
  String thanksUserName(String userName) {
    return 'Thanks, $userName!';
  }

  @override
  String get today => 'Today';

  @override
  String get outOfDeliveryArea =>
      'The address you selected is outside our delivery service area. To continue, please choose a carryout location';

  @override
  String get setupApplePay => 'Set up Apple Pay';

  @override
  String addItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add ($count) items',
      one: 'Add ($count) item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String removedItemsFromTheOrder(int numberOfItemsRemoved) {
    String _temp0 = intl.Intl.pluralLogic(
      numberOfItemsRemoved,
      locale: localeName,
      other: '$numberOfItemsRemoved items',
      one: '$numberOfItemsRemoved item',
    );
    return 'Removed $_temp0 from My Order';
  }

  @override
  String get yourOrderDeliveredDoordash =>
      'Your order is being delivered by doordash.';

  @override
  String get toEnsureASeamlessExperience =>
      'To ensure a seamless and transparent ordering experience for our customers, we have partnered with DoorDash as our fulfillment provider. By leveraging DoorDash’s extensive delivery network, we can efficiently process and deliver more orders directly from our native channel. This partnership enables us to meet our customers\' needs more effectively while maintaining the quality and reliability they expect.';

  @override
  String get trackYourDeliveryWithDoordash =>
      'Track your Delivery with DoorDash';

  @override
  String get storeNotAvailableErrorMessage =>
      'Your store may not be open at this time or the location you entered is not close enough for carryout or delivery.';

  @override
  String get storeClosedPlanAheadDisclaimer =>
      'This store is currently closed, but you can schedule a plan-ahead order';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String switchToOrderType(String orderType) {
    return 'Switch to $orderType';
  }

  @override
  String get dealNotFound =>
      'Sorry, the deal you selected isn\'t available for this store.';

  @override
  String get deliveryInstructionsHint => 'e.g. Second building on the left';

  @override
  String get ourDriversMessage =>
      'Our drivers do their best to make sure your food arrives fresh & fast. We appreciate you appreciating them.';

  @override
  String placeOrderWithTip(Object amount) {
    return 'Place Order with $amount tip';
  }

  @override
  String get placeOrderWithNoTip => 'Place Order with no tip';

  @override
  String get enterCustomAddress => 'Enter Custom Address';

  @override
  String get noInternetConnection => 'No internet connection';

  @override
  String get havingTroubleConnection =>
      'Having trouble?\nJust connect to Wi-Fi\nor use your data plan\n to keep ordering.';

  @override
  String get callStoreToOrder =>
      'Otherwise, you’ll need to call the store to order.';

  @override
  String get relaunchAppAgain => 'Relaunch App Again';

  @override
  String get yourCartHasBeenUpdated => 'Your cart has been updated';

  @override
  String get invalidStoreStatusError =>
      'The store selected is unavailable at the present time. Please select another store or change your order type.';

  @override
  String get favoriteUnavailableInSelectedStore =>
      'This item is not available at your selected store.';

  @override
  String get itemUnavailable => 'Item unavailable';

  @override
  String get cartModified => 'Cart modified';

  @override
  String get retry => 'Retry';

  @override
  String get nutritionalInformationUnavailable =>
      'Nutritional information isn’t available at this time.';

  @override
  String get noNutritionalInformation =>
      'No nutritional information available for this item.';

  @override
  String get noCartError => 'The current cart is invalid.';

  @override
  String get stateNotSelectedErrorMessage => 'Please select a state.';

  @override
  String get noFavoriteErrorMessage => 'No favorite found.';

  @override
  String get missingGuestInformationErrorMessage =>
      'Missing guest information.';

  @override
  String get missingCardInformationErrorMessage => 'Missing card information.';

  @override
  String customerRewards(String customerName) {
    return '$customerName\'s Rewards';
  }

  @override
  String get makeAPurchaseNowToStartEarning =>
      'Make a purchase now to start earning';

  @override
  String get includePointsTooltipMessage =>
      'Includes points earned for this purchase. Rewards deposited 24 hours following order completion.';

  @override
  String get rewardsDepositedTooltipMessage =>
      'Rewards deposited 24 hours following order completion.';

  @override
  String get startYourOrder => 'Start your order';

  @override
  String get storeClosedPlanAheadNotAllowed =>
      'The store you have selected is now closed and does not allow future day ordering. Please select another store.';

  @override
  String get switchStore => 'Switch store';

  @override
  String get startEarningPapaDough =>
      'Start earning Papa Dough® to redeem toward any menu item.';

  @override
  String get somethingUnexpectedHappened =>
      'Something unexpected happened, please try again or contact support.';

  @override
  String get specialCharactersAndNumbersNotAllowed =>
      'Special characters and numbers are not allowed';

  @override
  String get youReachedTheMaximumNumberOfSavedCards =>
      'You reached the maximum number of saved cards. Please delete a card to add a new one.';

  @override
  String createAccountSmsConsentForCA(String smsShortCodeNumber) {
    return 'Canada residents\n\nBy entering my mobile number to receive Papa Johns latest rewards and offers, I consent to receiving future auto-dialed promotional text messages containing marketing offers from Papa Johns or its third-party service provider, Braze. Consent is not required and is not a condition for purchase. You may withdraw your consent at any time. To opt out, text STOP to $smsShortCodeNumber (confirmation will be sent) to unsubscribe. By checking this box, I am providing my digital signature. Standard message and data rates may apply. 6 messages per month. For help, text HELP to $smsShortCodeNumber.';
  }

  @override
  String get canadaSMSMoreInformation =>
      'For more information, visit our Mobile Terms';

  @override
  String get canadaSMSContactLinkIntro =>
      'If you have any questions, you may contact us here:';

  @override
  String get canadaSMSContactLink => 'contact us';

  @override
  String papaSizeWithPrice(String sizeName, String price) {
    return 'Make it $sizeName + $price';
  }

  @override
  String get wontBeMovedToCart => 'Won’t be moved to cart';

  @override
  String get giftCardPaymentsUnavailable =>
      'Gift card payments are currently unavailable online.';

  @override
  String get pleaseCallStoreGiftCard => 'Please call store #';

  @override
  String get toPlaceYourOrderWithAGiftCard =>
      'to place your order with a gift card.';
}
