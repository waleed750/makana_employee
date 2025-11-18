enum NamedRoutes {
  splash('/'),
  login("login"),
  forgetPassword("forgetPassword"),
  changePassword("changePassword"),
  resetPassword("resetPassword"),
  order('/order'),
  orderInvoice('/invoice'),
  home('/home'),
  notifications('/notifications'),
  profile('/profile'),
  updateProfile('/updateProfile'),
  updatePhone('/updatePhone'),
  settings('/settings'),
  terms('/terms'),
  contactUs('/contact-us'),
  about('/about'),
  selectLang('/selectLang'),
  complaints('/complaints'),
  privacyPolicy('/privacyPolicy'),
  otp('/otp');

  final String routeName;
  const NamedRoutes(this.routeName);
}
