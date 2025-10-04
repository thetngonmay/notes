part of 'note_bloc.dart';

sealed class NoteEvent extends Equatable {
  const NoteEvent();
  @override

  List<Object?> get props => [];
}
class LoadNotes extends NoteEvent{}
class AddNote extends NoteEvent{
  final NoteModel note;

  const AddNote(this.note);
  @override
  List<Object?> get props => [note];

}
class SaveNote extends NoteEvent {
  final NoteModel note;

  const SaveNote(this.note);

  @override
  List<Object?> get props => [note];
}
class DeleteNote extends NoteEvent {
  final NoteModel note;

  const DeleteNote(this.note);

  @override
  List<Object?> get props => [note];
}
class LoadHiddenNotes extends NoteEvent {}
