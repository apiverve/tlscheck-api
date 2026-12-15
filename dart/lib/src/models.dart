/// Response models for the TLS Checker API.

/// API Response wrapper.
class TlscheckResponse {
  final String status;
  final dynamic error;
  final TlscheckData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TlscheckResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TlscheckResponse.fromJson(Map<String, dynamic> json) => TlscheckResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TlscheckData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the TLS Checker API.

class TlscheckData {
  String? domain;
  TlscheckDataTlsversions? tlsVersions;
  String? highestVersion;
  String? negotiatedCipher;
  bool? forwardSecrecy;
  bool? certificateTrusted;
  dynamic certificateError;
  bool? hasDeprecatedTLS;
  bool? isSecure;
  num? riskScore;
  String? riskLevel;
  String? grade;
  List<dynamic>? gradeReasons;
  List<dynamic>? inconclusiveVersions;

  TlscheckData({
    this.domain,
    this.tlsVersions,
    this.highestVersion,
    this.negotiatedCipher,
    this.forwardSecrecy,
    this.certificateTrusted,
    this.certificateError,
    this.hasDeprecatedTLS,
    this.isSecure,
    this.riskScore,
    this.riskLevel,
    this.grade,
    this.gradeReasons,
    this.inconclusiveVersions,
  });

  factory TlscheckData.fromJson(Map<String, dynamic> json) => TlscheckData(
      domain: json['domain'],
      tlsVersions: json['tlsVersions'] != null ? TlscheckDataTlsversions.fromJson(json['tlsVersions']) : null,
      highestVersion: json['highestVersion'],
      negotiatedCipher: json['negotiatedCipher'],
      forwardSecrecy: json['forwardSecrecy'],
      certificateTrusted: json['certificateTrusted'],
      certificateError: json['certificateError'],
      hasDeprecatedTLS: json['hasDeprecatedTLS'],
      isSecure: json['isSecure'],
      riskScore: json['riskScore'],
      riskLevel: json['riskLevel'],
      grade: json['grade'],
      gradeReasons: (json['gradeReasons'] as List?)?.cast<dynamic>(),
      inconclusiveVersions: (json['inconclusiveVersions'] as List?)?.cast<dynamic>(),
    );
}

class TlscheckDataTlsversions {
  bool? TLSv1;
  bool? tLSv11;
  bool? tLSv12;
  bool? tLSv13;

  TlscheckDataTlsversions({
    this.TLSv1,
    this.tLSv11,
    this.tLSv12,
    this.tLSv13,
  });

  factory TlscheckDataTlsversions.fromJson(Map<String, dynamic> json) => TlscheckDataTlsversions(
      TLSv1: json['TLSv1'],
      tLSv11: json['TLSv1.1'],
      tLSv12: json['TLSv1.2'],
      tLSv13: json['TLSv1.3'],
    );
}

class TlscheckRequest {
  String domain;
  int? port;

  TlscheckRequest({
    required this.domain,
    this.port,
  });

  Map<String, dynamic> toJson() => {
      'domain': domain,
      if (port != null) 'port': port,
    };
}
