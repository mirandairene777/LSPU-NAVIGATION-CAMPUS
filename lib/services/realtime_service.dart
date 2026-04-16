import 'package:socket_io_client/socket_io_client.dart' as IO;

class RealtimeService {
  static final RealtimeService _instance = RealtimeService._internal();
  late IO.Socket _socket;
  
  bool _isConnected = false;
  
  factory RealtimeService() {
    return _instance;
  }

  RealtimeService._internal();

  // Initialize WebSocket connection
  void connect(String url) {
    _socket = IO.io(
      url,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .build(),
    );

    _socket.onConnect((_) {
      _isConnected = true;
      print('✅ Connected to real-time server');
    });

    _socket.onDisconnect((_) {
      _isConnected = false;
      print('❌ Disconnected from real-time server');
    });

    _socket.onError((error) {
      print('❌ Socket error: $error');
    });

    _socket.connect();
  }

  // Start navigation
  void startNavigation(String navigationId, String userId) {
    _socket.emit('start_navigation', {
      'navigationId': navigationId,
      'userId': userId,
    });
  }

  // Send location update
  void updateLocation(
    String navigationId,
    String userId,
    double latitude,
    double longitude,
  ) {
    _socket.emit('update_location', {
      'navigationId': navigationId,
      'userId': userId,
      'latitude': latitude,
      'longitude': longitude,
    });
  }

  // Notify destination reached
  void destinationReached(String navigationId, String userId) {
    _socket.emit('destination_reached', {
      'navigationId': navigationId,
      'userId': userId,
    });
  }

  // Listen for location updates
  void onLocationUpdate(Function(Map<String, dynamic>) callback) {
    _socket.on('location_update', (data) {
      callback(data);
    });
  }

  // Listen for navigation completion
  void onNavigationComplete(Function(Map<String, dynamic>) callback) {
    _socket.on('navigation_complete', (data) {
      callback(data);
    });
  }

  // Check if connected
  bool get isConnected => _isConnected;

  // Disconnect
  void disconnect() {
    if (_socket.connected) {
      _socket.disconnect();
    }
  }

  // Dispose
  void dispose() {
    _socket.dispose();
  }
}
