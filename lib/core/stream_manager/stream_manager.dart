import 'dart:async';

import 'package:flutter_flow/shared/enum/enum.dart';

mixin StreamSubscriptionManager {
  final Map<EnumTableName, StreamSubscription> _streamSubscriptions = {};

  void addStreamSubscription(
    EnumTableName key,
    StreamSubscription subscription,
  ) {
    _streamSubscriptions[key]?.cancel();
    _streamSubscriptions[key] = subscription;
  }

  void cancelStreamSubscription(EnumTableName key) {
    _streamSubscriptions.remove(key)?.cancel();
  }

  void clearStreamSubscriptions() {
    for (final sub in _streamSubscriptions.values) {
      sub.cancel();
    }
    _streamSubscriptions.clear();
  }
}
