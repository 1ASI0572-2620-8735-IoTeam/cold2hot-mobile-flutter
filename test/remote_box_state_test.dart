import 'package:flutter_test/flutter_test.dart';
import 'package:cold2hot_mobile/core/models/delivery_models.dart';

void main() {
  group('RemoteBoxState.fromJson', () {
    test('lee el estado que el ESP32 reporta por internet', () {
      final state = RemoteBoxState.fromJson({
        'smartBoxId': 'SB-022',
        'online': true,
        'lastSeenAt': '2026-11-30T12:00:00.000Z',
        'state': {
          'temperature': 21.75,
          'lidOpen': true,
          'packagePresent': true,
          'locked': false,
        },
      });
      expect(state.online, isTrue);
      expect(state.temperature, 21.75);
      expect(state.lidOpen, isTrue);
      expect(state.packagePresent, isTrue);
      expect(state.locked, isFalse);
    });

    test('una caja que nunca sincronizó queda fuera de línea y sin temperatura', () {
      final state = RemoteBoxState.fromJson({
        'smartBoxId': 'SB-022',
        'online': false,
        'lastSeenAt': null,
        'state': null,
      });
      expect(state.online, isFalse);
      expect(state.temperature, isNull);
      expect(state.locked, isFalse);
    });

    test('un DS18B20 desconectado llega como temperatura null', () {
      final state = RemoteBoxState.fromJson({
        'online': true,
        'state': {'temperature': null, 'locked': true},
      });
      expect(state.temperature, isNull);
      expect(state.locked, isTrue);
    });
  });
}
