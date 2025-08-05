import 'package:flutter_blocapp/models/note_model.dart';

class NoteState {
  final List<NoteModel> notes;
  final List<String> selectedIds;

  NoteState({
    required this.notes,
    this.selectedIds = const [],
  });

  NoteState copyWith({
    List<NoteModel>? notes,
    List<String>? selectedIds,
  }) {
    return NoteState(
      notes: notes ?? this.notes,
      selectedIds: selectedIds ?? this.selectedIds,
    );
  }
}
