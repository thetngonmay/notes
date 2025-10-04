import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/bloc/home_page_bloc/note_bloc.dart';
import 'package:notes_app/ui/home_page.dart';
import 'package:notes_app/ui/details/note_details.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<NoteBloc>(create: (context)=>NoteBloc()..add(LoadNotes())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.orange,
        ),
        home: const MyHomePage(
            title: 'Notes',

        ),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Notes"),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.settings_outlined))
        ],
      ),
      body: HomePage(),
     floatingActionButton: CircleAvatar(
       radius: 40,
       backgroundColor: Colors.orange,
       child:IconButton(
           onPressed: ()async{
             Navigator.push(context, MaterialPageRoute(builder: (context)=>NoteDetails()));
             context.read<NoteBloc>().add(LoadNotes());
           },
           icon: Icon(Icons.add,color: Colors.white,size: 50,))
     ),
    );
  }
}


