/// Larixy V1 feature gates.
///
/// Features the Larixy server does not implement yet, and in-app commerce,
/// stay hidden until the server and store billing support them. Each flag
/// can be re-enabled at build time once the matching server support ships,
/// e.g. `--dart-define=LARIXY_ENABLE_POLLS=true`.
abstract final class LarixyFeatureFlags {
  static const bool polls = bool.fromEnvironment('LARIXY_ENABLE_POLLS');
  static const bool stageChannels = bool.fromEnvironment(
    'LARIXY_ENABLE_STAGE_CHANNELS',
  );
  static const bool selfAssignableRoles = bool.fromEnvironment(
    'LARIXY_ENABLE_SELF_ASSIGNABLE_ROLES',
  );
  static const bool giftLinks = bool.fromEnvironment(
    'LARIXY_ENABLE_GIFT_LINKS',
  );

  /// The revamped favorites system (`/users/@me/favorites`). Larixy keeps
  /// the legacy favorite channels and bookmarks, which stay visible.
  static const bool favoritesV2 = bool.fromEnvironment(
    'LARIXY_ENABLE_FAVORITES_V2',
  );

  /// Buying Premium inside the app. V1 shows Premium status read-only;
  /// purchases happen on the web until store billing is wired end to end.
  static const bool inAppCommerce = bool.fromEnvironment(
    'LARIXY_ENABLE_IN_APP_COMMERCE',
  );
}
