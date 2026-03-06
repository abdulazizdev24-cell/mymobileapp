class ConversionService {
  static const Map<String, Map<String, double>> factors = {
    'Length': {
      'm': 1,
      'ft': 3.28084,
      'mm': 1000,
    },
    'Pressure': {
      'MPa': 1,
      'psi': 145.038,
      'kPa': 1000,
    },
    'Force': {
      'kN': 1,
      'N': 1000,
      'lbf': 224.809,
    },
    'Volume': {
      'm³': 1,
      'ft³': 35.3147,
      'L': 1000,
    },
  };

  static double convert({
    required String category,
    required String from,
    required String to,
    required double value,
  }) {
    final table = factors[category]!;
    final baseValue = value / table[from]!;
    return baseValue * table[to]!;
  }
}
