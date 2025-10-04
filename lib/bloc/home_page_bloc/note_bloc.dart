import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../model/note_model.dart';
import '../../database/generic_dao.dart';

part 'note_event.dart';
part 'note_state.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {

  final GenericDao<NoteModel> dao = GenericDao<NoteModel>(
    tableName: 'notes',
    uniqueColumn: 'id',
    fromMap: (map) => NoteModel.fromMap(map),
  );

  List<NoteModel> allNotes = [];

  NoteBloc() : super(NoteInitial()) {
    on<LoadNotes>((event, emit) async {
      emit(NoteLoading());
      try {
        allNotes = await dao.getAll();

        emit(NoteLoaded(List.from(allNotes)));
      } catch (e) {
        emit(NoteError(e.toString()));
      }
    });

    on<SaveNote>((event, emit) async {
      try {
        final note = event.note;
        if (note.id != null) {

          await dao.update(note, note.id);
          int index = allNotes.indexWhere((n) => n.id == note.id);
          if (index != -1) allNotes[index] = note;
        } else {

          final newId = await dao.insert(note);
          final savedNote = NoteModel(
            note.title,
            note.description,
            note.date,
            note.isHidden,
            id: newId,

          );
          allNotes.insert(0, savedNote);
        }
final visibleNotes = allNotes.where((n)=>!n.isHidden).toList();
        emit(NoteLoaded(List.from(allNotes)));
      } catch (e) {
        emit(NoteError(e.toString()));
      }
    });
    on<DeleteNote>((event, emit) async {
      try {
        final note = event.note;
        if (note.id != null) {
          await dao.delete(note.id!);
          allNotes.removeWhere((n) => n.id == note.id);
        }

        final visibleNotes = allNotes.where((n) => !n.isHidden).toList();
        emit(NoteLoaded(visibleNotes));
      } catch (e) {
        emit(NoteError(e.toString()));
      }
    });
    on<LoadHiddenNotes>((event, emit) async {
      emit(NoteLoading());
      try {
        final hiddenNotes = allNotes.where((n) => n.isHidden).toList();
        emit(NoteLoaded(hiddenNotes));
      } catch (e) {
        emit(NoteError(e.toString()));
      }
    });

  }
}
