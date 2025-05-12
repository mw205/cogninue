enum AuthTokenType {
  /// Requires the Parent's authentication token
  parent,

  /// Requires the Child's authentication token
  child,

  /// No authentication token needed (public endpoint)
  none
}
