enum AppBuildEnvironment {
  canary,
  beta,
  stable;

  String get desktopDisplayName => switch (this) {
    AppBuildEnvironment.stable => 'Larixy',
    AppBuildEnvironment.beta => 'Larixy Beta',
    AppBuildEnvironment.canary => 'Larixy Canary',
  };
}
