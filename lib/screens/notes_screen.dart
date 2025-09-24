// Creating the note screen

import 'package:flutter/material.dart';
import 'package:intl/number_symbols_data.dart';
import 'package:notes_app/database/notes_db.dart';
import 'package:notes_app/screens/note_dialog.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<Map<String, dynamic>> notes = [];

  @override
  void initState() {
    super.initState();
  }

  Future<void> fetchNotes() async {
    final fetchedNotes = await NotesDatabase.instance.getNotes();
    setState(() {
      notes = fetchedNotes;
    });
  }

final List<Color> noteColors = [
  const Color(0xFFF3E5F5),
  const Color(0xFFF8BBD0),
  const Color(0xFFFFCCBC),
  const Color(0xFFFFE0B2),
  const Color(0xFFFFECB3),
  const Color(0xFFE6EE9C),
  const Color(0xFFDCEDC8),



];
  void showNoteDialog({int? id, String? title, String? content, int colorIndex = 0}){
    showDialog(context: context, 
    builder: (dialogContext){
      return NoteDialogue(colorIndex: colorIndex, noteColors: noteColors, 
      noteId: id,
      title: title,
      content: content,
      onNoteSaved: (
        newTitle, newDescription, newColorIndex, currentDate) async {
          if(id == null){
            await NotesDatabase.instance.addNote(newTitle, newDescription, currentDate, newColorIndex);
          }else{
            await NotesDatabase.instance.updateNote(id, newTitle,  newDescription, currentDate, newColorIndex);
          }
        });
    
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          "Notes",
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      ),
      // Making a Floatting button for adding tasks
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showNoteDialog();
        },
        backgroundColor: Colors.black87,
        child: Icon(
          Icons.add,
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      body: notes.isEmpty
          ?
            // if the notes are empty
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notes_outlined, size: 80, color: Colors.grey[600]),

                  SizedBox(height: 20),
                  Text(
                    "No Notes Found",
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            )
          :
            // When notes exist in db
            Padding(
              padding: EdgeInsets.all(16),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.85,
                ),
                itemCount: notes.length,
                itemBuilder: (context, index) {
                  final note = notes[index];
                  return Text(note['title']);
                },
              ),
            ),
    );
  }
}
