class AssetPaths {
  static const String onboardingStart = 'assets/being-creative.png';
  static const List<String> onboarding = [
    'assets/illustration.png',
    'assets/illustraion.png',
    'assets/illusration.png',
  ];

  static String categoryImage(String categoryId) {
    switch (categoryId) {
      case 'bookClub':
        return 'assets/Book Club.png';
      case 'sport':
        return 'assets/Sport.png';
      case 'birthday':
        return 'assets/Birthday.png';
      case 'meeting':
        return 'assets/Meeting.png';
      case 'art':
        return 'assets/Exhibition.png';
      default:
        return 'assets/illustration.png';
    }
  }
}
