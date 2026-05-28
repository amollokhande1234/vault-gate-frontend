// notification_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';

import 'notication_state.dart';
import 'notification_model.dart';
import 'notification_repo.dart';

class NotificationCubit extends Cubit<NotificationState> {
  final NotificationRepository repository;

  NotificationCubit(this.repository) : super(NotificationInitial());

  List<NotificationModel> _cache = [];

  Future<void> getNotifications() async {
    emit(NotificationLoading());

    final result = await repository.getNotifications();

    if (result.success) {
      _cache = result.data ?? [];
      emit(NotificationLoaded(_cache));
    } else {
      emit(NotificationError(result.message));
    }
  }

  Future<void> markAsRead(String id) async {
    final result = await repository.markAsRead(id);

    if (result.success) {
      _cache = _cache.map((n) {
        if (n.id == id) {
          return n.copyWith(isRead: true);
        }
        return n;
      }).toList();

      emit(NotificationLoaded(_cache));
    } else {
      emit(NotificationError(result.message));
    }
  }

  Future<void> markAllAsRead() async {
    final result = await repository.markAllAsRead();

    if (result.success) {
      _cache = _cache.map((n) => n.copyWith(isRead: true)).toList();

      emit(NotificationLoaded(_cache));
    } else {
      emit(NotificationError(result.message));
    }
  }

  Future<void> deleteNotification(String id) async {
    final result = await repository.deleteNotification(id);

    if (result.success) {
      _cache.removeWhere((n) => n.id == id);
      emit(NotificationLoaded(_cache));
    } else {
      emit(NotificationError(result.message));
    }
  }
}
