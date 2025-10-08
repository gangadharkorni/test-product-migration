enum Environment {
  localhostIos('Localhost (iOS)', 'http://localhost:8080'),
  localhostAndroid('Localhost (Android)', 'http://10.0.2.2:8080'),
  dev('Development', 'https://dev-api.papajohns.com/mobile'),
  qa('QA', 'https://qa-api.papajohns.com/mobile'),
  staging('Staging', 'https://stage-api.papajohns.com/mobile'),
  prod('Production', 'https://api.papajohns.com/mobile');

  const Environment(this.environmentName, this.bffUrl);

  final String environmentName;
  final String bffUrl;
}
