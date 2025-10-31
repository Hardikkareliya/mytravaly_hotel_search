class EnvConfig {
  static const String authToken = String.fromEnvironment(
    'AUTH_TOKEN',
    defaultValue: '71523fdd8d26f585315b4233e39d9263',
  );
  static const String _protocol = 'https';
  static const String host = 'api.mytravaly.com';
  static const String baseUrl = '$_protocol://$host/public/v1/';

}
