/// TLS Checker API client for Dart/Flutter
///
/// TLS Checker tests which TLS protocol versions a server accepts by running a live handshake for each of TLS 1.0, 1.1, 1.2 and 1.3. It reports the highest version, the cipher the server picks, whether the certificate validates, whether deprecated protocols are still exposed, a risk score and a letter grade from a published rubric.
///
/// For more information, visit: https://apiverve.com/marketplace/tlscheck?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_tlscheck;

export 'src/client.dart';
export 'src/models.dart';
