import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/bloc/home_page_bloc/note_bloc.dart';
import 'package:notes_app/model/note_model.dart';

class HiddenNote extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    context.read<NoteBloc>().add(LoadHiddenNotes());

    return Scaffold(
      appBar: AppBar(title: Text("Hidden Notes")),
      body: BlocBuilder<NoteBloc, NoteState>(
        builder: (context, state) {
          if (state is NoteLoading) return Center(child: CircularProgressIndicator());

          if (state is NoteLoaded) {
            if (state.notes.isEmpty) return Center(child: Text("No hidden notes"));

            return ListView.builder(
              itemCount: state.notes.length,
              itemBuilder: (context, index) {
                final note = state.notes[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  child: ListTile(
                    title: Text(note.title),
                    subtitle: Text(note.description),
                    trailing: IconButton(
                      icon: Icon(Icons.visibility),
                      onPressed: () {

                        final unhiddenNote = NoteModel(
                          note.title,
                          note.description,
                          note.date,
                          false,
                          id: note.id,
                        );


                        context.read<NoteBloc>().add(SaveNote(unhiddenNote));

                        context.read<NoteBloc>().add(LoadHiddenNotes());

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Note unhidden")),
                        );
                      },
                    ),
                  ),
                );
              },
            );
          }

          return Center(child: Text("Error"));
        },
      ),
    );
  }
}
