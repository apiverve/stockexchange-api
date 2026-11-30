/// Response models for the Stock Exchange API.

/// API Response wrapper.
class StockexchangeResponse {
  final String status;
  final dynamic error;
  final StockexchangeData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  StockexchangeResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory StockexchangeResponse.fromJson(Map<String, dynamic> json) => StockexchangeResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? StockexchangeData.fromJson(json['data']) : null,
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

/// Response data for the Stock Exchange API.

class StockexchangeData {
  num? count;
  List<StockexchangeDataExchangesItem>? exchanges;

  StockexchangeData({
    this.count,
    this.exchanges,
  });

  factory StockexchangeData.fromJson(Map<String, dynamic> json) => StockexchangeData(
      count: json['count'],
      exchanges: (json['exchanges'] as List?)?.map((e) => StockexchangeDataExchangesItem.fromJson(e)).toList(),
    );
}

class StockexchangeDataExchangesItem {
  String? mic;
  String? operatingMic;
  String? type;
  String? name;
  String? acronym;
  String? category;
  String? country;
  String? city;
  String? website;
  String? lei;
  String? creationDate;

  StockexchangeDataExchangesItem({
    this.mic,
    this.operatingMic,
    this.type,
    this.name,
    this.acronym,
    this.category,
    this.country,
    this.city,
    this.website,
    this.lei,
    this.creationDate,
  });

  factory StockexchangeDataExchangesItem.fromJson(Map<String, dynamic> json) => StockexchangeDataExchangesItem(
      mic: json['mic'],
      operatingMic: json['operatingMic'],
      type: json['type'],
      name: json['name'],
      acronym: json['acronym'],
      category: json['category'],
      country: json['country'],
      city: json['city'],
      website: json['website'],
      lei: json['lei'],
      creationDate: json['creationDate'],
    );
}

class StockexchangeRequest {
  String mic;

  StockexchangeRequest({
    required this.mic,
  });

  Map<String, dynamic> toJson() => {
      'mic': mic,
    };
}
