class DiscoveredDevice {
  const DiscoveredDevice({required this.id, this.name});

  final String id;

  /// Falls back to the localized default name when null.
  final String? name;
}
