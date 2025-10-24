import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:overgate/data/repository/history_events_repository.dart';
import 'package:overgate/data/repository/user_repository.dart';
import 'package:overgate/domain/models/history_event.dart';
import 'package:overgate/domain/models/user.dart';
import 'package:overgate/providers/user_provider.dart';

var historyRepositoryProvider = Provider<HistoryEventsRepository>((ref) {
  return HistoryEventsRepository();
});

var historyProvider = FutureProvider<List<HistoryEvent>>((ref) async {
  final user = await ref.watch(userProvider.future);

  return ref.watch(historyRepositoryProvider).getHistoryEvents(user);
});


