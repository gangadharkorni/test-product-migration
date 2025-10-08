enum OriginServer {
  defaultServer('default'),
  canary('canary'),
  ecm('ecm');

  const OriginServer(this.value);

  final String value;
}
