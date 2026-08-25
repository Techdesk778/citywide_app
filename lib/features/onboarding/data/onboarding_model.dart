class OnboardingItem {
  final String title;
  final String description;
  final String primaryImage;
  final String secondaryImage;


  const OnboardingItem({
    required this.title,
    required this.description,
    required this.primaryImage,
    required this.secondaryImage
  });

  static const List<OnboardingItem> items = [
    OnboardingItem(
      title: 'The Card That\n Works anywhere\n',
      description: 'Create your account and enjoy seamless\n transaction anywhere, anytime',
      primaryImage: 'lib/assets/images/CWcard 1.png',
      secondaryImage: 'lib/assets/images/CWcard2 1.png',
    ),
    OnboardingItem(
      title: 'Easy Credits at\nyour finger tips\n',
      description: 'Get access to quick credits, never run out of cash,\n never be left stranded on that shopping',
      primaryImage: 'lib/assets/images/CWcard 1.png',
      secondaryImage: 'lib/assets/images/CWcard2 1.png',
    ),
    OnboardingItem(
      title: 'Life just got\n alot easier\n',
      description: 'Save on the worries and stress, \nour banking system got you at heart',
        primaryImage: 'lib/assets/images/CWcard 1.png',
        secondaryImage: 'lib/assets/images/CWcard2 1.png',
    ),
  ];
}