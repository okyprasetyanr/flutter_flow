import 'package:flutter_flow/features/login/domain/model/model_account.dart';
import 'package:flutter_flow/shared/helper/helper_common/helper_common.dart';
import 'package:rxdart/rxdart.dart';

class UserCache {
  final _controller = BehaviorSubject<Set<ModelAccount>>.seeded({});

  Stream<Set<ModelAccount>> get stream {
    devLog("Log UserCache: stream: data: ${_controller.value.length}");
    return _controller.stream;
  }

  Set<ModelAccount> get users => _controller.value;

  void setUsers(Set<ModelAccount> data) {
    devLog("Log UserCache: setUser: data: ${data.length}");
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
