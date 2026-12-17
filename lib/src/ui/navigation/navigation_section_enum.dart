/// The pages in the drawer, in order; the admin-only ones last.
enum NavigationSectionEnum {
  everyone(isAdminOnly: false),
  yours(isAdminOnly: false),
  aiHosts(isAdminOnly: false),
  privacy(isAdminOnly: false),
  account(isAdminOnly: false),
  appearance(isAdminOnly: false),
  admin(isAdminOnly: true),
  infrastructure(isAdminOnly: true),
  aiProviders(isAdminOnly: true),
  testData(isAdminOnly: true);

  const NavigationSectionEnum({required this.isAdminOnly});

  final bool isAdminOnly;
}
