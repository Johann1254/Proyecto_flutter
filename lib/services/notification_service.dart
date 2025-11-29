import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');

    const settings = InitializationSettings(android: android);

    await _plugin.initialize(settings);
  }

  static Future<void> showProveedorNotification(String nombre) async {
    const androidDetails = AndroidNotificationDetails(
      'proveedores_channel',
      'Proveedores',
      channelDescription: 'Notificaciones de proveedores registrados',
      importance: Importance.max,
      priority: Priority.high,
    );

    const notificationDetails = NotificationDetails(android: androidDetails);

    await _plugin.show(
      0,
      'Proveedor registrado ✅',
      'Se registró el proveedor: $nombre',
      notificationDetails,
    );
  }
}
