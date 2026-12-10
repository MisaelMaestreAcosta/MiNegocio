/// Exact quantity stored in thousandths of base units (1 unit = 1,000 milli).
///
/// Supports both integer counts (e.g., notebooks, pens) and fractional units
/// (e.g., meters, sheets) without binary floating-point drift.
class Quantity implements Comparable<Quantity> {
  /// Number of sub-units per 1 base unit.
  static const int scale = 1000;

  /// Zero quantity.
  static const Quantity zero = Quantity.fromMilli(0);

  /// Raw amount in thousandths of a base unit.
  final int milli;

  const Quantity.fromMilli(this.milli);

  /// Creates a [Quantity] from whole units.
  const Quantity.fromUnits(int units) : milli = units * scale;

  /// Parses integer or decimal strings using `.` or `,` (up to 3 decimals).
  static Quantity? tryParse(String raw) {
    final normalized = raw.trim().replaceAll(',', '.');
    if (normalized.isEmpty) return null;

    final match = RegExp(r'^([+-]?)(\d+)(?:\.(\d+))?$').firstMatch(normalized);
    if (match == null) return null;

    final sign = match.group(1) == '-' ? -1 : 1;
    final whole = int.tryParse(match.group(2)!);
    if (whole == null) return null;

    final fracRaw = match.group(3) ?? '';
    if (fracRaw.length > 3) {
      // Round half-up to 3 decimal places when extra digits are present.
      final padded = fracRaw.padRight(4, '0');
      final firstThree = int.parse(padded.substring(0, 3));
      final fourth = int.parse(padded.substring(3, 4));
      final roundedFrac = fourth >= 5 ? firstThree + 1 : firstThree;
      return Quantity.fromMilli(sign * (whole * scale + roundedFrac));
    }

    final fracMilli = fracRaw.isEmpty
        ? 0
        : int.parse(fracRaw.padRight(3, '0'));
    return Quantity.fromMilli(sign * (whole * scale + fracMilli));
  }

  bool get isZero => milli == 0;
  bool get isNegative => milli < 0;
  bool get isPositive => milli > 0;

  /// Rounded whole units (used when integer presentation is required).
  int toWholeUnits() => (milli / scale).round();

  Quantity operator +(Quantity other) => Quantity.fromMilli(milli + other.milli);
  Quantity operator -(Quantity other) => Quantity.fromMilli(milli - other.milli);
  Quantity operator -() => Quantity.fromMilli(-milli);

  /// Formats the quantity cleanly using comma as decimal separator when fractional.
  String format() {
    final absMilli = milli.abs();
    final whole = absMilli ~/ scale;
    final rem = absMilli % scale;
    final prefix = milli < 0 ? '-' : '';
    if (rem == 0) {
      return '$prefix$whole';
    }
    final frac = rem.toString().padLeft(3, '0').replaceFirst(RegExp(r'0+$'), '');
    return '$prefix$whole,$frac';
  }

  @override
  int compareTo(Quantity other) => milli.compareTo(other.milli);

  @override
  bool operator ==(Object other) => other is Quantity && other.milli == milli;

  @override
  int get hashCode => milli.hashCode;

  @override
  String toString() => format();
}
