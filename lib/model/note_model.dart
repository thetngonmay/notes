import 'base_model.dart';

class NoteModel extends BaseModel {
  int? id;
  final String title;
  final String description;
  final String date;
  final bool isHidden;

  NoteModel(this.title, this.description, this.date, this.isHidden , {this.id});

  @override
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date,
      'isHidden': isHidden?1:0,
    };
  }

  factory NoteModel.fromMap(Map<String, dynamic> map) {
    return NoteModel(
      map['title'],
      map['description'],
      map['date'],
      map['isHidden']==1,
      id: map['id'],
    );
  }
}
