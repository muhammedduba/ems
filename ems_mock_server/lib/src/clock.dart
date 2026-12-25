/// Time helpers shared by the store and the series generator.
String two(int n) => n.toString().padLeft(2, '0');

/// The format the dashboard shows as-is for alerts and readings.
String displayDate(DateTime d) =>
    '${two(d.day)}/${two(d.month)}/${d.year} - ${two(d.hour)}:${two(d.minute)}:${two(d.second)}';

/// ISO without milliseconds or zone, the way the .NET API writes dates.
String isoDate(DateTime d) =>
    '${d.year}-${two(d.month)}-${two(d.day)}T${two(d.hour)}:${two(d.minute)}:${two(d.second)}';

const String noDate = '0001-01-01T00:00:00';
