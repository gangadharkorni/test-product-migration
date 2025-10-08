enum Config {
  deleteAccountUrl(
    'deleteAccountUrl',
    'https://privacyportal.onetrust.com/webform/24528fbe-3e9a-4ba1-b316-39ca27517543/c5559cc4-e338-44a4-a100-02223040acb6.html',
  ),
  forceUpgradeUrl('forceUpgradeUrl', ''),
  customerServiceUrl('customerServiceUrl', 'https://www.papajohns.com/customer-service'),
  termsOfUseUrl('termsOfUseUrl', 'https://www.papajohns.com/terms-and-conditions.html'),
  customerSupportUrl('customerSupportUrl', 'https://www.papajohns.com/contact-us/customer-service-feedback.html'),
  maxTimeToWaitForRecommendation('maxTimeToWaitForRecommendation', 2),
  retailDeliveryFeeStates('retailDeliveryFeeStates', 'CO'),
  retailDeliveryFeeLabel('retailDeliveryFeeLabel', 'Retail Delivery Fee'),
  retailDeliveryFeeValue('retailDeliveryFeeValue', 0.28),
  upSellCount('upSellCount', 1),
  crossSellCount('crossSellCount', 5),
  maxRecommendationsPerSession('maxRecommendationsPerSession', 2),
  recommendationSessionCooldown('recommendationSessionCooldown', 30),
  defaultAutoSelectStoreId('defaultAutoSelectStoreId', 16),
  maxQuantityPerItem('maxQuantityPerItem', 50),
  papaTrackOrderDetailsMaxPollingAttempts('papaTrackOrderDetailsMaxPollingAttempts', 1),
  papaTrackOrderDetailsPollingDelayInSeconds('papaTrackOrderDetailsPollingDelayInSeconds', 30),
  papaTrackOrderStatusPollingDelayInSeconds('papaTrackOrderStatusPollingDelayInSeconds', 30),
  papaTrackTabInfoMaxPollingAttempts('papaTrackTabInfoMaxPollingAttempts', 5),
  papaTrackTabInfoPollingDelayInSeconds('papaTrackTabInfoPollingDelayInSeconds', 5),
  homeDealsSectionTitle('homeDealsSectionTitle', 'Great Deals'),
  maxRegisteredCardsLimit('maxRegisteredCardsLimit', 5),
  cartSauceUpSellMap('cartSauceUpSellMap', ''),
  cartToppingsUpSellMap('cartToppingsUpSellMap', ''),
  smsShortCodeNumbers('smsShortCodeNumbers', '');

  const Config(this.key, this.defaultValue);

  final String key;
  final dynamic defaultValue;
}
