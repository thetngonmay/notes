import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/bloc/home_page_bloc/note_bloc.dart';
import 'package:notes_app/ui/details/note_details.dart';

class HomePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return HomePageState();
  }
}

class HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<NoteBloc>().add(LoadNotes());
  }
  // List<NoteModel> notes = [
  //   NoteModel("Meeting", "Discuss project deadline", "2025-10-01"),
  //   NoteModel("Shopping", "Milk, Egg, Bread", "2025-09-12"),
  //   NoteModel("Workout", "Morning run", "2025-09-23"),
  //   NoteModel("Workout plan", "Cardio and yoga", "2025-10-25"),
  // ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 15, right: 15, top: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.only(left: 15, bottom: 15, top: 15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Colors.grey[200],
                ),
                child: Row(
                  children: [
                    Icon(Icons.search),
                    SizedBox(width: 10),
                    Text("Search notes"),
                  ],
                ),
              ),
              SizedBox(height: 15),
              BlocBuilder<NoteBloc, NoteState>(
                builder: (context, state) {
                  if (state is NoteLoaded) {
                    final visibleNotes = state.notes.where((note) => !note.isHidden).toList();

                    if (visibleNotes.isEmpty) {
                      return Center(
                        child: Text("No notes yet"),
                      );
                    }
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: visibleNotes.length,
                      itemBuilder: (context, index) {
                        final note = visibleNotes[index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(15),
                            onTap: () {
                              Navigator.push(
                                context, MaterialPageRoute(builder: (context) => NoteDetails(note: note,)),
                              );
                              context.read<NoteBloc>().add(LoadNotes());
                            },
                            child: Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 20, horizontal: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      note.title,
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18),
                                    ),
                                    Text(
                                      note.description,
                                      style: TextStyle(
                                          fontSize: 15,
                                          color: Colors.grey),
                                    ),
                                    Text(
                                      note.date,
                                      style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }
                  return SizedBox();
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}

