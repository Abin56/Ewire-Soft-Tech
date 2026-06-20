extension PriceFormatting on num {
  String get asPrice => _formatRupees(toDouble(), 2);

  String get asPriceCompact {
    final value = toDouble();
    return _formatRupees(value, value == value.roundToDouble() ? 0 : 2);
  }
}

String _formatRupees(double value, int decimals) {
  final fixed = value.abs().toStringAsFixed(decimals);
  final dot = fixed.indexOf('.');
  final whole = dot == -1 ? fixed : fixed.substring(0, dot);
  final fraction = dot == -1 ? '' : fixed.substring(dot);
  final sign = value < 0 ? '-' : '';
  return '$sign₹${_groupIndian(whole)}$fraction';
}

String _groupIndian(String digits) {
  if (digits.length <= 3) return digits;

  final last3 = digits.substring(digits.length - 3);
  var rest = digits.substring(0, digits.length - 3);

  final groups = <String>[];
  while (rest.length > 2) {
    groups.insert(0, rest.substring(rest.length - 2));
    rest = rest.substring(0, rest.length - 2);
  }
  if (rest.isNotEmpty) groups.insert(0, rest);

  return '${groups.join(',')},$last3';
}
