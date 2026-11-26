import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Whether Quick Add still asks "¿Guardar sin comprobante?" before saving
/// an expense with no photo (backend spec 014). Kept in the phone: "No
/// volver a mostrar" turns it off.
abstract interface class ReceiptReminderStorage {
  Future<bool> isOn();
  Future<void> turnOff();
}

class SecureReceiptReminderStorage implements ReceiptReminderStorage {
  SecureReceiptReminderStorage([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  static const _key = 'receipt_reminder_off';

  final FlutterSecureStorage _storage;

  @override
  Future<bool> isOn() async => await _storage.read(key: _key) == null;

  @override
  Future<void> turnOff() => _storage.write(key: _key, value: '1');
}

/// No platform channels. Used by demo mode and tests.
class InMemoryReceiptReminderStorage implements ReceiptReminderStorage {
  InMemoryReceiptReminderStorage({this.on = true});

  bool on;

  @override
  Future<bool> isOn() async => on;

  @override
  Future<void> turnOff() async => on = false;
}

final receiptReminderStorageProvider = Provider<ReceiptReminderStorage>(
  (ref) => SecureReceiptReminderStorage(),
);
