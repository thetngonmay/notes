import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/ui/details/hidden_note.dart';
import 'package:share_plus/share_plus.dart';

import '../../bloc/home_page_bloc/note_bloc.dart';
import '../../model/note_model.dart';

class NoteDetails extends StatefulWidget {
  final NoteModel? note;

  const NoteDetails({this.note});

  @override
  State<StatefulWidget> createState() {
    return NoteDetailsState();
  }
}

class NoteDetailsState extends State<NoteDetails> {
  Color backgroundColor = Colors.white;
  late TextEditingController titleController = TextEditingController(
    text: widget.note?.title ?? "",
  );
  late TextEditingController contentController = TextEditingController(
    text: widget.note?.description ?? "",
  );

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: backgroundColor,
        actions: [
          IconButton(
            icon: Icon(Icons.save_outlined),
            onPressed: () {
              final title = titleController.text.trim();
              final content = contentController.text.trim();

              if (title.isEmpty || content.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Title and content cannot be empty")),
                );
                return;
              }

              final note = NoteModel(
                title,
                content,
                widget.note?.date??
                DateTime.now().toString().split(' ')[0],
                widget.note?.isHidden ?? false,
                id: widget.note?.id,
              );

              context.read<NoteBloc>().add(SaveNote(note));

              Navigator.pop(context);
              context.read<NoteBloc>().add(LoadNotes());
            },
          ),
          IconButton(
            onPressed: onShareClick,
            icon: Icon(Icons.ios_share_outlined),
          ),
          IconButton(
            onPressed: onWallpaperClick,
            icon: Icon(Icons.wallpaper_outlined),
          ),
          PopupMenuButton<String>(
            onSelected: (String result) {
              if (result == 'reminder') {
                showModalBottomSheet(
                  context: context,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                  ),
                  builder: (context) {
                    return Container(
                      height: 300,
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Text(
                            "Set date and time",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Expanded(
                            child: CupertinoDatePicker(
                              mode: CupertinoDatePickerMode.dateAndTime,
                              onDateTimeChanged: (value) {},
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text("Cancel"),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text("OK"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              }
              else if (result == 'hide') {
                if (widget.note != null) {
                  final hiddenNote = NoteModel(
                    widget.note!.title,
                    widget.note!.description,
                    widget.note!.date,
                    true,
                    id: widget.note!.id,
                  );

                  context.read<NoteBloc>().add(SaveNote(hiddenNote));
                  Future.delayed(Duration(milliseconds: 200), () {
                    context.read<NoteBloc>().add(LoadHiddenNotes());
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => HiddenNote()),
                    );
                  });
                }
              }
              else if (result == 'place on home') {
                showModalBottomSheet(
                  context: context,
                  builder: (BuildContext context) {
                    return Container(
                      width: double.infinity,
                      height: 350,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(30.0),
                            child: Text(
                              "Select size",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          ListTile(title: Text("Small")),
                          ListTile(title: Text("Medium")),
                          ListTile(title: Text("Large")),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 30),
                            child: Container(
                              width: double.infinity,
                              height: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Colors.grey[200],
                              ),
                              child: Center(
                                child: Text(
                                  "Cancel",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              } else if (result == 'move') {
                showModalBottomSheet(
                  context: context,
                  builder: (BuildContext context) {
                    return Container(
                      width: double.infinity,
                      height: 230,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 25, bottom: 20),
                            child: Text(
                              "New Folder",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 30),
                            child: TextFormField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                )
                              )
                            ),
                          ),
                          SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 40,
                                  ),
                                  child: TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text("Cancel"),
                                  ),
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 40,
                                  ),
                                  child: TextButton(
                                    onPressed: () { },
                                    child: Text("OK",style: TextStyle(color: Colors.white),),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              } else if (result == 'delete') {
                showModalBottomSheet(
                  context: context,
                  builder: (BuildContext context) {
                    return Container(
                      width: double.infinity,
                      height: 200,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 25, bottom: 20),
                            child: Text(
                              "Delete notes",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          Text(
                            "Delete this note?",
                            style: TextStyle(fontSize: 18),
                          ),
                          SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 40,
                                  ),
                                  child: TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text("Cancel"),
                                  ),
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 40,
                                  ),
                                  child: TextButton(
                                    onPressed: () {
                                      if (widget.note != null) {
                                        context.read<NoteBloc>().add(
                                          DeleteNote(widget.note!),
                                        );

                                        Navigator.pop(context);
                                        Navigator.pop(context);
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text("Note deleted"),
                                          ),
                                        );
                                      }
                                    },
                                    child: Text(
                                      "Delete",
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              }
            },

            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'reminder',
                child: Text('Reminder'),
              ),
              const PopupMenuItem<String>(value: 'hide', child: Text('Hide')),
              const PopupMenuItem<String>(
                value: 'place on home',
                child: Text('Place on Home screen'),
              ),
              const PopupMenuItem<String>(
                value: 'move',
                child: Text('Move to'),
              ),
              const PopupMenuItem<String>(
                value: 'delete',
                child: Text('Delete'),
              ),
            ],
          ),
        ],
      ),
      body: Container(
        color: backgroundColor,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Title",style: TextStyle(color: Colors.grey,fontWeight: FontWeight.bold,fontSize: 22),),
              SizedBox(height: 15,),
              Text(
                widget.note?.date ?? DateTime.now().toString().split(' ')[0],
                style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey),
              ),
              SizedBox(height: 20,),
              TextField(
                controller: titleController,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                decoration: InputDecoration(hintText: "Title"),
              ),
              SizedBox(height: 15),
              Expanded(
                child: TextField(
                  controller: contentController,
                  style: TextStyle(fontSize: 18),
                  decoration: InputDecoration(hintText: "Start typing"),
                  maxLines: null,
                  expands: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onShareClick() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          width: double.infinity,
          height: 350,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(30.0),
                child: Text(
                  "Share Notes",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              ListTile(
                title: Text("Share note as text"),
                onTap: () {
                  SharePlus.instance.share(
                    ShareParams(
                      title: widget.note?.title,
                      text: widget.note?.description,
                      subject: widget.note?.date,
                    ),
                  );
                },
              ),
              ListTile(
                title: Text("Share note as picture"),
                onTap: () {
                  SharePlus.instance.share(
                    ShareParams(
                      title: widget.note?.title,
                      text: widget.note?.description,
                      subject: widget.note?.date,
                    ),
                  );
                },
              ),
              ListTile(title: Text("Export as Markdown"), onTap: () {}),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: Colors.grey[200],
                  ),
                  child: Center(
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void onWallpaperClick() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        final colors = [
          Colors.white,
          Colors.yellow[100],
          Colors.blue[100],
          Colors.green[100],
          Colors.pink[100],
          Colors.red[100],
          Colors.purple[100],


        ];
        return Container(
          height: 80,
          padding: EdgeInsets.all(8),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: colors.length,
            separatorBuilder: (_, __) => SizedBox(width: 10),
            itemBuilder: (context, index) {
              final color = colors[index];
              return GestureDetector(
                onTap: () {
                  setState(() {
                    backgroundColor = color!;
                  });
                  Navigator.pop(context);
                },
                child: Container(
                  width: 60,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: backgroundColor == color
                          ? Colors.black
                          : Colors.transparent,
                      width: 1,
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  void onMoreClick() {}
}
