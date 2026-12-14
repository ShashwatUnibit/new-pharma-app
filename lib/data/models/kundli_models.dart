class KundliResponse<T> {
  final String? status;
  final String? message;
  final T? data;

  const KundliResponse({this.status, this.message, this.data});

  factory KundliResponse.fromJson(Map<String, dynamic> json, T Function(Object? json) fromJsonT) {
    return KundliResponse(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null ? null : fromJsonT(json['data']),
    );
  }

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) {
    return {'status': status, 'message': message, 'data': data == null ? null : toJsonT(data as T)};
  }
}

class BirthDetails {
  final num? year;
  final num? month;
  final num? day;
  final num? hour;
  final num? minute;
  final num? latitude;
  final num? longitude;
  final num? timezone;
  final num? seconds;
  final num? ayanamsha;
  final String? sunrise;
  final String? sunset;

  const BirthDetails({
    this.year,
    this.month,
    this.day,
    this.hour,
    this.minute,
    this.latitude,
    this.longitude,
    this.timezone,
    this.seconds,
    this.ayanamsha,
    this.sunrise,
    this.sunset,
  });

  factory BirthDetails.fromJson(Map<String, dynamic> json) {
    return BirthDetails(
      year: _toNum(json['year']),
      month: _toNum(json['month']),
      day: _toNum(json['day']),
      hour: _toNum(json['hour']),
      minute: _toNum(json['minute']),
      latitude: _toNum(json['latitude']),
      longitude: _toNum(json['longitude']),
      timezone: _toNum(json['timezone']),
      seconds: _toNum(json['seconds']),
      ayanamsha: _toNum(json['ayanamsha']),
      sunrise: json['sunrise'] as String?,
      sunset: json['sunset'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'year': year,
      'month': month,
      'day': day,
      'hour': hour,
      'minute': minute,
      'latitude': latitude,
      'longitude': longitude,
      'timezone': timezone,
      'seconds': seconds,
      'ayanamsha': ayanamsha,
      'sunrise': sunrise,
      'sunset': sunset,
    };
  }
}

class AstroDetails {
  final String? ascendant;
  final String? ascendantLord;
  final String? varna;
  final String? vashya;
  final String? yoni;
  final String? gan;
  final String? nadi;
  final String? signLord;
  final String? sign;
  final String? naksahtra;
  final String? naksahtraLord;
  final num? charan;
  final String? yog;
  final String? karan;
  final String? tithi;
  final String? yunja;
  final String? tatva;
  final String? nameAlphabet;
  final String? paya;

  const AstroDetails({
    this.ascendant,
    this.ascendantLord,
    this.varna,
    this.vashya,
    this.yoni,
    this.gan,
    this.nadi,
    this.signLord,
    this.sign,
    this.naksahtra,
    this.naksahtraLord,
    this.charan,
    this.yog,
    this.karan,
    this.tithi,
    this.yunja,
    this.tatva,
    this.nameAlphabet,
    this.paya,
  });

  factory AstroDetails.fromJson(Map<String, dynamic> json) {
    return AstroDetails(
      ascendant: json['ascendant'] as String?,
      ascendantLord: json['ascendant_lord'] as String?,
      varna: json['Varna'] as String?,
      vashya: json['Vashya'] as String?,
      yoni: json['Yoni'] as String?,
      gan: json['Gan'] as String?,
      nadi: json['Nadi'] as String?,
      signLord: json['SignLord'] as String?,
      sign: json['sign'] as String?,
      naksahtra: json['Naksahtra'] as String?,
      naksahtraLord: json['NaksahtraLord'] as String?,
      charan: _toNum(json['Charan']),
      yog: json['Yog'] as String?,
      karan: json['Karan'] as String?,
      tithi: json['Tithi'] as String?,
      yunja: json['yunja'] as String?,
      tatva: json['tatva'] as String?,
      nameAlphabet: json['name_alphabet'] as String?,
      paya: json['paya'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ascendant': ascendant,
      'ascendant_lord': ascendantLord,
      'Varna': varna,
      'Vashya': vashya,
      'Yoni': yoni,
      'Gan': gan,
      'Nadi': nadi,
      'SignLord': signLord,
      'sign': sign,
      'Naksahtra': naksahtra,
      'NaksahtraLord': naksahtraLord,
      'Charan': charan,
      'Yog': yog,
      'Karan': karan,
      'Tithi': tithi,
      'yunja': yunja,
      'tatva': tatva,
      'name_alphabet': nameAlphabet,
      'paya': paya,
    };
  }
}

class PlanetEntry {
  final num? id;
  final String? name;
  final num? fullDegree;
  final num? normDegree;
  final num? speed;
  final String? isRetro;
  final String? sign;
  final String? signLord;
  final String? nakshatra;
  final String? nakshatraLord;
  final num? nakshatraPad;
  final num? house;
  final bool? isPlanetSet;
  final String? planetAwastha;

  const PlanetEntry({
    this.id,
    this.name,
    this.fullDegree,
    this.normDegree,
    this.speed,
    this.isRetro,
    this.sign,
    this.signLord,
    this.nakshatra,
    this.nakshatraLord,
    this.nakshatraPad,
    this.house,
    this.isPlanetSet,
    this.planetAwastha,
  });

  factory PlanetEntry.fromJson(Map<String, dynamic> json) {
    return PlanetEntry(
      id: _toNum(json['id']),
      name: json['name'] as String?,
      fullDegree: _toNum(json['fullDegree']),
      normDegree: _toNum(json['normDegree']),
      speed: _toNum(json['speed']),
      isRetro: json['isRetro']?.toString(),
      sign: json['sign'] as String?,
      signLord: json['signLord'] as String?,
      nakshatra: json['nakshatra'] as String?,
      nakshatraLord: json['nakshatraLord'] as String?,
      nakshatraPad: _toNum(json['nakshatra_pad']),
      house: _toNum(json['house']),
      isPlanetSet: json['is_planet_set'] as bool?,
      planetAwastha: json['planet_awastha'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'fullDegree': fullDegree,
      'normDegree': normDegree,
      'speed': speed,
      'isRetro': isRetro,
      'sign': sign,
      'signLord': signLord,
      'nakshatra': nakshatra,
      'nakshatraLord': nakshatraLord,
      'nakshatra_pad': nakshatraPad,
      'house': house,
      'is_planet_set': isPlanetSet,
      'planet_awastha': planetAwastha,
    };
  }
}

class GhatChakra {
  final String? month;
  final String? tithi;
  final String? day;
  final String? nakshatra;
  final String? yog;
  final String? karan;
  final String? pahar;
  final String? moon;

  const GhatChakra({this.month, this.tithi, this.day, this.nakshatra, this.yog, this.karan, this.pahar, this.moon});

  factory GhatChakra.fromJson(Map<String, dynamic> json) {
    return GhatChakra(
      month: json['month'] as String?,
      tithi: json['tithi'] as String?,
      day: json['day'] as String?,
      nakshatra: json['nakshatra'] as String?,
      yog: json['yog'] as String?,
      karan: json['karan'] as String?,
      pahar: json['pahar'] as String?,
      moon: json['moon'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'month': month, 'tithi': tithi, 'day': day, 'nakshatra': nakshatra, 'yog': yog, 'karan': karan, 'pahar': pahar, 'moon': moon};
  }
}

class CurrentDasha {
  final DashaPeriod? major;
  final DashaPeriod? minor;
  final DashaPeriod? subMinor;
  final DashaPeriod? subSubMinor;
  final DashaPeriod? subSubSubMinor;

  const CurrentDasha({this.major, this.minor, this.subMinor, this.subSubMinor, this.subSubSubMinor});

  factory CurrentDasha.fromJson(Map<String, dynamic> json) {
    return CurrentDasha(
      major: json['major'] is Map<String, dynamic> ? DashaPeriod.fromJson(json['major'] as Map<String, dynamic>) : null,
      minor: json['minor'] is Map<String, dynamic> ? DashaPeriod.fromJson(json['minor'] as Map<String, dynamic>) : null,
      subMinor: json['sub_minor'] is Map<String, dynamic> ? DashaPeriod.fromJson(json['sub_minor'] as Map<String, dynamic>) : null,
      subSubMinor: json['sub_sub_minor'] is Map<String, dynamic> ? DashaPeriod.fromJson(json['sub_sub_minor'] as Map<String, dynamic>) : null,
      subSubSubMinor: json['sub_sub_sub_minor'] is Map<String, dynamic>
          ? DashaPeriod.fromJson(json['sub_sub_sub_minor'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'major': major?.toJson(),
      'minor': minor?.toJson(),
      'sub_minor': subMinor?.toJson(),
      'sub_sub_minor': subSubMinor?.toJson(),
      'sub_sub_sub_minor': subSubSubMinor?.toJson(),
    };
  }
}

class DashaPeriod {
  final String? planet;
  final num? planetId;
  final String? start;
  final String? end;

  const DashaPeriod({this.planet, this.planetId, this.start, this.end});

  factory DashaPeriod.fromJson(Map<String, dynamic> json) {
    return DashaPeriod(
      planet: json['planet'] as String?,
      planetId: _toNum(json['planet_id']),
      start: json['start'] as String?,
      end: json['end'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'planet': planet, 'planet_id': planetId, 'start': start, 'end': end};
  }
}

class KalsarpaDetails {
  final bool? present;
  final String? oneLine;

  const KalsarpaDetails({this.present, this.oneLine});

  factory KalsarpaDetails.fromJson(Map<String, dynamic> json) {
    return KalsarpaDetails(present: json['present'] as bool?, oneLine: json['one_line'] as String?);
  }

  Map<String, dynamic> toJson() {
    return {'present': present, 'one_line': oneLine};
  }
}

class NumeroTable {
  final String? name;
  final String? date;
  final num? destinyNumber;
  final num? radicalNumber;
  final num? nameNumber;
  final String? evilNum;
  final String? favColor;
  final String? favDay;
  final String? favGod;
  final String? favMantra;
  final String? favMetal;
  final String? favStone;
  final String? favSubstone;
  final String? friendlyNum;
  final String? neutralNum;
  final String? radicalNum;
  final String? radicalRuler;

  const NumeroTable({
    this.name,
    this.date,
    this.destinyNumber,
    this.radicalNumber,
    this.nameNumber,
    this.evilNum,
    this.favColor,
    this.favDay,
    this.favGod,
    this.favMantra,
    this.favMetal,
    this.favStone,
    this.favSubstone,
    this.friendlyNum,
    this.neutralNum,
    this.radicalNum,
    this.radicalRuler,
  });

  factory NumeroTable.fromJson(Map<String, dynamic> json) {
    return NumeroTable(
      name: json['name'] as String?,
      date: json['date'] as String?,
      destinyNumber: _toNum(json['destiny_number']),
      radicalNumber: _toNum(json['radical_number']),
      nameNumber: _toNum(json['name_number']),
      evilNum: json['evil_num'] as String?,
      favColor: json['fav_color'] as String?,
      favDay: json['fav_day'] as String?,
      favGod: json['fav_god'] as String?,
      favMantra: json['fav_mantra'] as String?,
      favMetal: json['fav_metal'] as String?,
      favStone: json['fav_stone'] as String?,
      favSubstone: json['fav_substone'] as String?,
      friendlyNum: json['friendly_num'] as String?,
      neutralNum: json['neutral_num'] as String?,
      radicalNum: json['radical_num'] as String?,
      radicalRuler: json['radical_ruler'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'date': date,
      'destiny_number': destinyNumber,
      'radical_number': radicalNumber,
      'name_number': nameNumber,
      'evil_num': evilNum,
      'fav_color': favColor,
      'fav_day': favDay,
      'fav_god': favGod,
      'fav_mantra': favMantra,
      'fav_metal': favMetal,
      'fav_stone': favStone,
      'fav_substone': favSubstone,
      'friendly_num': friendlyNum,
      'neutral_num': neutralNum,
      'radical_num': radicalNum,
      'radical_ruler': radicalRuler,
    };
  }
}

class BasicPanchang {
  final String? day;
  final String? tithi;
  final String? nakshatra;
  final String? yog;
  final String? karan;
  final String? sunrise;
  final String? sunset;
  final String? vedicSunrise;
  final String? vedicSunset;

  const BasicPanchang({this.day, this.tithi, this.nakshatra, this.yog, this.karan, this.sunrise, this.sunset, this.vedicSunrise, this.vedicSunset});

  factory BasicPanchang.fromJson(Map<String, dynamic> json) {
    return BasicPanchang(
      day: json['day'] as String?,
      tithi: json['tithi'] as String?,
      nakshatra: json['nakshatra'] as String?,
      yog: json['yog'] as String?,
      karan: json['karan'] as String?,
      sunrise: json['sunrise'] as String?,
      sunset: json['sunset'] as String?,
      vedicSunrise: json['vedic_sunrise'] as String?,
      vedicSunset: json['vedic_sunset'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'day': day,
      'tithi': tithi,
      'nakshatra': nakshatra,
      'yog': yog,
      'karan': karan,
      'sunrise': sunrise,
      'sunset': sunset,
      'vedic_sunrise': vedicSunrise,
      'vedic_sunset': vedicSunset,
    };
  }
}

class GeneralAscendantReport {
  final AscendantReport? ascReport;

  const GeneralAscendantReport({this.ascReport});

  factory GeneralAscendantReport.fromJson(Map<String, dynamic> json) {
    return GeneralAscendantReport(
      ascReport: json['asc_report'] is Map<String, dynamic> ? AscendantReport.fromJson(json['asc_report'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {'asc_report': ascReport?.toJson()};
  }
}

class AscendantReport {
  final String? ascendant;
  final String? report;

  const AscendantReport({this.ascendant, this.report});

  factory AscendantReport.fromJson(Map<String, dynamic> json) {
    return AscendantReport(ascendant: json['ascendant'] as String?, report: json['report'] as String?);
  }

  Map<String, dynamic> toJson() {
    return {'ascendant': ascendant, 'report': report};
  }
}

class HoroChartEntry {
  final num? sign;
  final String? signName;
  final List<String> planet;
  final List<String> planetSmall;
  final List<String> planetDegree;

  const HoroChartEntry({this.sign, this.signName, this.planet = const [], this.planetSmall = const [], this.planetDegree = const []});

  factory HoroChartEntry.fromJson(Map<String, dynamic> json) {
    return HoroChartEntry(
      sign: _toNum(json['sign']),
      signName: json['sign_name'] as String?,
      planet: _toStringList(json['planet']),
      planetSmall: _toStringList(json['planet_small']),
      planetDegree: _toStringList(json['planet_degree']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'sign': sign, 'sign_name': signName, 'planet': planet, 'planet_small': planetSmall, 'planet_degree': planetDegree};
  }
}

class HoroChartImage {
  final String? svg;

  const HoroChartImage({this.svg});

  factory HoroChartImage.fromJson(Map<String, dynamic> json) {
    return HoroChartImage(svg: json['svg'] as String?);
  }

  Map<String, dynamic> toJson() {
    return {'svg': svg};
  }
}

num? _toNum(Object? value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value);
  return null;
}

List<String> _toStringList(Object? value) {
  if (value is List) {
    return value.map((item) => item.toString()).toList();
  }
  return [];
}
