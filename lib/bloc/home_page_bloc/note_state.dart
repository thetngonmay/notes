part of 'note_bloc.dart';

sealed class NoteState extends Equatable {
  const NoteState();
}

final class NoteInitial extends NoteState {
  @override
  List<Object> get props => [];
}
final class NoteLoading extends NoteState {
  @override

  List<Object?> get props => [];
}
 final class NoteLoaded extends NoteState{
  final List<NoteModel> notes;

  NoteLoaded(this.notes);

  @override

  List<Object?> get props => [notes];
 }
final class NoteError extends NoteState {
  final String message;

  NoteError(this.message);

  @override
  List<Object?> get props => [message];
}
final class NoteDelete extends NoteState{
  @override

  List<Object?> get props => [];


}
