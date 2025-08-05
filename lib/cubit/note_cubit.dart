import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_blocapp/cubit/note_state.dart';
import 'package:flutter_blocapp/models/note_model.dart';
import 'package:hive/hive.dart';

class NoteCubit extends Cubit<NoteState> {
  NoteCubit() : super(NoteState(notes: [], selectedIds: [])) {
    loadNotes();
  }

  void loadNotes() {
    final box = Hive.box<NoteModel>('notesBox');
    emit(state.copyWith(notes: box.values.toList(), selectedIds: []));
  }

  void addNote(NoteModel note) {
    final box = Hive.box<NoteModel>('notesBox');
    box.add(note);
    loadNotes();
  }

  void deleteSelected() {
    final box = Hive.box<NoteModel>('notesBox');
    for (var id in state.selectedIds) {
      final key = box.keys.firstWhere(
        (k) => box.get(k)!.id == id,
        orElse: () => null,
      );
      if (key != null) {
        box.delete(key);
      }
    }
    loadNotes();
  }

  void toggleSelection(String id) {
    final current = List<String>.from(state.selectedIds);
    if (current.contains(id)) {
      current.remove(id);
    } else {
      current.add(id);
    }
    emit(state.copyWith(selectedIds: current));
  }

  void clearSelection() {
    emit(state.copyWith(selectedIds: []));
  }

  void pinSelected() {
    clearSelection();
  }

  void moveSelected() {
    clearSelection();
  }

  void hideSelected() {
    clearSelection();
  }
}
