import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/mqtt/mqtt_service.dart';

final mqttServiceProvider = Provider.autoDispose<MqttService>((ref) {
  final service = MqttService();

  ref.onDispose(service.disconnect);

  return service;
});

final machineStatusProvider =
    StreamProvider.autoDispose.family<String, String>(
  (ref, machineCode) {
    final service = ref.watch(mqttServiceProvider);

    return service.subscribe(
      'vending/$machineCode/status',
    );
  },
);