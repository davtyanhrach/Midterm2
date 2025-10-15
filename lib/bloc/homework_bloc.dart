import 'dart:async';
import '../models/homework.dart';

abstract class HomeworkEvent {}
class AddHomeworkEvent extends HomeworkEvent { final Homework homework; AddHomeworkEvent(this.homework); }
class ToggleCompleteEvent extends HomeworkEvent { final int index; ToggleCompleteEvent(this.index); }

class HomeworkState { final List<Homework> items; const HomeworkState(this.items); }

class HomeworkBloc {
  final _eventController = StreamController<HomeworkEvent>();
  Sink<HomeworkEvent> get eventSink => _eventController.sink;

  final _stateController = StreamController<HomeworkState>.broadcast();
  Stream<HomeworkState> get stateStream => _stateController.stream;

  List<Homework> _items = const [];

  HomeworkBloc() {
    _eventController.stream.listen(_mapEventToState);
    _emit();
  }

  void _emit() => _stateController.add(HomeworkState(List.unmodifiable(_items)));

  void _mapEventToState(HomeworkEvent e) {
    if (e is AddHomeworkEvent) {
      _items = List.of(_items)..add(e.homework);
    } else if (e is ToggleCompleteEvent) {
      if (e.index >= 0 && e.index < _items.length) {
        final hw = _items[e.index];
        _items = List.of(_items)..[e.index] = hw.copyWith(isCompleted: !hw.isCompleted);
      }
    }
    _emit();
  }

  void dispose() {
    _eventController.close();
    _stateController.close();
  }
}