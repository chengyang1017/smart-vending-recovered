import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_browser_client.dart';

class MqttService {
  MqttService() {
    _client = MqttBrowserClient(
      'ws://127.0.0.1',
      'kiosk-${DateTime.now().millisecondsSinceEpoch}',
    );

    _client.port = 9001;
    _client.keepAlivePeriod = 20;
    _client.connectTimeoutPeriod = 5000;

    _client.setProtocolV311();

    _client.logging(on: true);

    _client.websocketProtocols = ['mqtt'];
  }

  late final MqttClient _client;

  bool get isConnected =>
      _client.connectionStatus?.state ==
      MqttConnectionState.connected;

  Future<void> connect() async {
    if (isConnected) return;

    try {
      await _client.connect();

      if (!isConnected) {
        throw StateError('MQTT connection failed');
      }
    } catch (_) {
      _client.disconnect();
      rethrow;
    }
  }

  Stream<String> subscribe(String topic) async* {
    await connect();

    final updates = _client.updates;

    if (updates == null) {
      throw StateError('MQTT updates unavailable');
    }

    _client.subscribe(
      topic,
      MqttQos.atLeastOnce,
    );

    await for (final messages in updates) {
      for (final message in messages) {
        if (message.topic != topic) continue;

        final payload =
            message.payload as MqttPublishMessage;

        yield MqttPublishPayload.bytesToStringAsString(
          payload.payload.message,
        );
      }
    }
  }

  void disconnect() {
    _client.disconnect();
  }
}