/// Response models for the World Holidays API.

/// API Response wrapper.
class WorldholidaysResponse {
  final String status;
  final dynamic error;
  final WorldholidaysData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WorldholidaysResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WorldholidaysResponse.fromJson(Map<String, dynamic> json) => WorldholidaysResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WorldholidaysData.fromJson(json['data']) : null,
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

/// Response data for the World Holidays API.

class WorldholidaysData {
  String? country;
  num? year;
  List<WorldholidaysDataHolidaysItem>? holidays;

  WorldholidaysData({
    this.country,
    this.year,
    this.holidays,
  });

  factory WorldholidaysData.fromJson(Map<String, dynamic> json) => WorldholidaysData(
      country: json['country'],
      year: json['year'],
      holidays: (json['holidays'] as List?)?.map((e) => WorldholidaysDataHolidaysItem.fromJson(e)).toList(),
    );
}

class WorldholidaysDataHolidaysItem {
  String? date;
  String? start;
  String? end;
  String? name;
  String? type;
  String? dayOfWeek;
  String? englishName;

  WorldholidaysDataHolidaysItem({
    this.date,
    this.start,
    this.end,
    this.name,
    this.type,
    this.dayOfWeek,
    this.englishName,
  });

  factory WorldholidaysDataHolidaysItem.fromJson(Map<String, dynamic> json) => WorldholidaysDataHolidaysItem(
      date: json['date'],
      start: json['start'],
      end: json['end'],
      name: json['name'],
      type: json['type'],
      dayOfWeek: json['dayOfWeek'],
      englishName: json['englishName'],
    );
}

class WorldholidaysRequest {
  String country;
  int? year;
  String? region;
  String? type;
  String? date;

  WorldholidaysRequest({
    required this.country,
    this.year,
    this.region,
    this.type,
    this.date,
  });

  Map<String, dynamic> toJson() => {
      'country': country,
      if (year != null) 'year': year,
      if (region != null) 'region': region,
      if (type != null) 'type': type,
      if (date != null) 'date': date,
    };
}
