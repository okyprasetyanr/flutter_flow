import 'package:flutter_flow/features/shared/model/model_notification.dart';
import 'package:flutter_flow/shared/helper/helper_common/helper_common.dart';
import 'package:rxdart/rxdart.dart';

class NotificationCache {
  final BehaviorSubject<Set<ModelNotification>> _controller =
      BehaviorSubject.seeded({});

  Stream<Set<ModelNotification>> get stream {
    devLog("Log NotificationCache: stream: data: ${_controller.value.length}");
    return _controller.stream;
  }

  void setNotification(Set<ModelNotification> data) {
    devLog("Log NotificationCache: setNotification: data: ${data.length}");
    if (!_controller.isClosed) {
      _controller.add(data);
    }
  }

  void clear() {
    _controller.add({});
  }

  void dispose() {
    _controller.close();
  }
}
