enum Plans {
  free,
  pro,
  max;

  String get displayName {
    switch (this) {
      case Plans.free:
        return 'Free';
      case Plans.pro:
        return 'Pro';
      case Plans.max:
        return 'Max';
    }
  }
}
