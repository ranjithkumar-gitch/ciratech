import 'dart:async';
import 'package:flutter/material.dart';

enum WorldZone { indiaIst, gulfGst, usEastern }

Duration _zoneOffset(WorldZone zone, DateTime utcNow) {
  switch (zone) {
    case WorldZone.indiaIst:
      return const Duration(hours: 5, minutes: 30);
    case WorldZone.gulfGst:
      return const Duration(hours: 4);
    case WorldZone.usEastern:
      return _isUsEasternDaylightSaving(utcNow)
          ? const Duration(hours: -4)
          : const Duration(hours: -5);
  }
}

// US DST: 2am local, second Sunday in March -> 2am local, first Sunday in November.
bool _isUsEasternDaylightSaving(DateTime utc) {
  final year = utc.year;
  final dstStart = _nthSundayUtc(year, 3, 2).add(const Duration(hours: 7));
  final dstEnd = _nthSundayUtc(year, 11, 1).add(const Duration(hours: 6));
  return utc.isAfter(dstStart) && utc.isBefore(dstEnd);
}

DateTime _nthSundayUtc(int year, int month, int n) {
  final firstOfMonth = DateTime.utc(year, month, 1);
  final daysUntilSunday = (DateTime.sunday - firstOfMonth.weekday) % 7;
  final firstSunday = firstOfMonth.add(Duration(days: daysUntilSunday));
  return firstSunday.add(Duration(days: 7 * (n - 1)));
}

String formatClock(DateTime localTime) {
  var hour = localTime.hour % 12;
  if (hour == 0) hour = 12;
  final minute = localTime.minute.toString().padLeft(2, '0');
  final period = localTime.hour >= 12 ? 'PM' : 'AM';
  return '$hour:$minute $period';
}

/// Live-updating clock text for a fixed world zone, matching the reference
/// site's `updateClocks()` behavior (refreshes every 30s).
class LiveClockText extends StatefulWidget {
  final WorldZone zone;
  final TextStyle? style;
  const LiveClockText({super.key, required this.zone, this.style});

  @override
  State<LiveClockText> createState() => _LiveClockTextState();
}

class _LiveClockTextState extends State<LiveClockText> {
  late Timer _timer;
  late String _text;

  @override
  void initState() {
    super.initState();
    _text = _compute();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() => _text = _compute());
    });
  }

  String _compute() {
    final utcNow = DateTime.now().toUtc();
    final local = utcNow.add(_zoneOffset(widget.zone, utcNow));
    return formatClock(local);
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(_text, style: widget.style);
  }
}
