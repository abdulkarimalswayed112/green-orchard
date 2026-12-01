import 'package:intl/intl.dart';

double toDouble(dynamic v) =>
    v is num ? v.toDouble() : double.tryParse('$v') ?? 0;

String money(double v, {String locale = 'en'}) => NumberFormat.currency(
      locale: locale,
      name: 'SAR',
      symbol: locale.startsWith('ar') ? 'ر.س.' : 'SAR',
      decimalDigits: 2,
    ).format(v);

/// "771e8400-e29b-..." → "#771E"
String shortId(String id) =>
    '#${id.replaceAll('-', '').substring(0, 4).toUpperCase()}';

String niceDate(DateTime? d, {String locale = 'en'}) => d == null
    ? ''
    : DateFormat('d MMM yyyy · h:mm a', locale).format(d.toLocal());
