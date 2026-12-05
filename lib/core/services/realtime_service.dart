import 'dart:async';

import 'package:eldersafe_app/core/models/activity_update.dart';
import 'package:eldersafe_app/core/models/fall_event.dart';
import 'package:eldersafe_app/core/models/incident_closed.dart';
import 'package:flutter/foundation.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class RealtimeService {
  io.Socket? _socket;

  final _fallController = StreamController<FallEvent>.broadcast();
  final _incidentClosedController =
      StreamController<IncidentClosed>.broadcast();
  final _activityController = StreamController<ActivityUpdate>.broadcast();
  final _connectionController = StreamController<bool>.broadcast();

  // أي حد عايز يسمع للأحداث بيشترك في الـ Streams دي
  Stream<FallEvent> get fallEvents => _fallController.stream;
  Stream<IncidentClosed> get incidentClosedEvents =>
      _incidentClosedController.stream;
  Stream<ActivityUpdate> get activityUpdates => _activityController.stream;
  Stream<bool> get connectionChanges => _connectionController.stream;

  bool get isConnected => _socket?.connected ?? false;

  // اتصال واحد بس. لو اتنادت تاني وهو موجود، مش بتعمل اتصال جديد.
  void connect({required String serverUrl}) {
    if (_socket != null) return;

    final socket = io.io(
      serverUrl,
      io.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .build(),
    );

    socket.onConnect((_) {
      debugPrint('Socket.IO connected');
      _emitConnection(true);
    });

    socket.onDisconnect((reason) {
      debugPrint('Socket.IO disconnected: $reason');
      _emitConnection(false);
    });

    socket.onConnectError((error) {
      debugPrint('Socket.IO connection error: $error');
    });

    socket.on('FALL_DETECTED', (data) {
      final event = FallEvent.tryParse(data);
      if (event == null) {
        debugPrint('Ignored invalid FALL_DETECTED payload: $data');
        return;
      }
      if (!_fallController.isClosed) _fallController.add(event);
    });

    socket.on('INCIDENT_CLOSED', (data) {
      final event = IncidentClosed.tryParse(data);
      if (event == null) {
        debugPrint('Ignored invalid INCIDENT_CLOSED payload: $data');
        return;
      }
      if (!_incidentClosedController.isClosed) {
        _incidentClosedController.add(event);
      }
    });

    socket.on('ACTIVITY_UPDATED', (data) {
      final update = ActivityUpdate.tryParse(data);
      if (update == null) {
        debugPrint('Ignored invalid ACTIVITY_UPDATED payload: $data');
        return;
      }
      if (!_activityController.isClosed) _activityController.add(update);
    });

    _socket = socket;
    socket.connect();
  }

  // بيقفل الاتصال وينضّف الـ listeners. ينفع نعمل connect تاني بعده.
  void disconnect() {
    final socket = _socket;
    if (socket == null) return;
    _socket = null;
    socket.dispose();
    _emitConnection(false);
  }

  // بتتنادى مرة واحدة لما التطبيق يخلص خالص
  void dispose() {
    disconnect();
    _fallController.close();
    _incidentClosedController.close();
    _activityController.close();
    _connectionController.close();
  }

  void _emitConnection(bool connected) {
    if (!_connectionController.isClosed) _connectionController.add(connected);
  }
}