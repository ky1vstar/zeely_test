enum AgeGroup {
  youngAdults,
  adults,
  middleAged,
  olderAdults;

  factory AgeGroup.fromAge(int age) {
    return AgeGroup.values.firstWhere((ageGroup) {
      return age >= ageGroup.minAge && age <= (ageGroup.maxAge ?? 999);
    });
  }

  int get minAge {
    switch (this) {
      case AgeGroup.youngAdults:
        return 18;
      case AgeGroup.adults:
        return 25;
      case AgeGroup.middleAged:
        return 40;
      case AgeGroup.olderAdults:
        return 65;
    }
  }

  int? get maxAge {
    switch (this) {
      case AgeGroup.youngAdults:
        return 24;
      case AgeGroup.adults:
        return 39;
      case AgeGroup.middleAged:
        return 64;
      case AgeGroup.olderAdults:
        return null;
    }
  }
}
