class DiscoveredDevice {
  const DiscoveredDevice({required this.id, this.name, this.rssi = 0});

  final String id;
  final String? name;

  /// Signal strength in dBm (closer to 0 = stronger).
  final int rssi;
}
