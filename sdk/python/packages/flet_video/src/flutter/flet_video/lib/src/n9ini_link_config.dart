// ---------------------------------------------------------------------------
// N9INI link-vault client configuration (HARD-CODED per app build)
// ---------------------------------------------------------------------------
//
// The Python/Flet side supplies the video playlist and the client id. The
// master key, server name, host and accepted version are compiled into this
// Flutter app here.
//
// When you build a new app release, change [kN9iniLinkVersion] to the version
// that release is allowed to use. The server decides which versions it is
// willing to encrypt; this client simply requires an exact match.
//
// Replace [kN9iniLinkMasterKey] with the same secret used by the server-side
// `LinkVault(master_key=...)`. Keep this file out of public repositories.
// ---------------------------------------------------------------------------

/// Turn link decryption on/off for this build.
const bool kN9iniLinkDecryptEnabled = true;

/// Master key used by the server-side `LinkVault`.
///
/// IMPORTANT: Paste your real key here. When this is empty, encrypted links
/// are not decoded and an error is sent to `on_error`.
const String kN9iniLinkMasterKey = 'rumsCj71XPreXdYmBTYaUUxdEtB3L_7V9KnXW00Z9V0=';

/// How [kN9iniLinkMasterKey] is encoded:
/// `utf8` (default), `base64`, `base64url` or `hex`.
const String kN9iniLinkMasterKeyEncoding = 'utf8';

/// The link version this app build accepts.
///
/// Bump this for each new app release and keep it in sync with the server's
/// `CURRENT_VERSION`.
const int kN9iniLinkVersion = 24110538;

/// Name bound into the server's per-version key schedule.
const String kN9iniLinkServerName = 'N9INI-SRV-01';

/// Host used by encrypted links. Only URLs on this host that match the
/// encrypted-link shape are accepted; every other playlist resource is
/// rejected and reported through `on_error`.
const String kN9iniLinkHost = 'n9inivideo.cdr';

/// Whether expired links should still be decoded and played.
const bool kN9iniLinkAllowExpired = false;
