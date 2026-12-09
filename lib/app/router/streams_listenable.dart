import 'dart:async';

import 'package:flutter/foundation.dart';

/// Notifies go_router to re-run its redirect whenever a stream emits.
class StreamsListenable extends ChangeNotifier {
  StreamsListenable(Iterable<Stream<Object?>> streams) {
    _subscriptions = [
      for (final stream in streams) stream.listen((_) => notifyListeners()),
    ];
  }

  late final List<StreamSubscription<Object?>> _subscriptions;

  @override
  void dispose() {
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }
    super.dispose();
  }
}
