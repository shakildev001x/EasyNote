import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_blocapp/cubit/description_cubit.dart';
import 'package:flutter_blocapp/cubit/note_cubit.dart';
import 'package:flutter_blocapp/models/note_model.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

class AddNotePage extends StatelessWidget {
  const AddNotePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final titelController = TextEditingController();
    final descriptionController = TextEditingController();
    final int randomColorValue = (0xFF000000 + Random().nextInt(0x00FFFFFF));
    final uid = Uuid();
    final now = DateTime.now();
    final formattedDate = DateFormat('MMM d, yyyy - h:mm a').format(now);

    Future<bool> onWillPop(BuildContext ctx, String title, String desc) async {
      if (title.trim().isNotEmpty || desc.trim().isNotEmpty) {
        final note = NoteModel(
          title: title.trim(),
          description: desc.trim(),
          theme: randomColorValue,
          dateTimeAt: now,
          id: uid.v4(),
        );
        ctx.read<NoteCubit>().addNote(note);
      }
      return true;
    }

    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () =>
          onWillPop(context, titelController.text, descriptionController.text),
      child: Scaffold(
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                floating: true,
                expandedHeight: 60,

                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () async {
                    if (await onWillPop(
                      context,
                      titelController.text,
                      descriptionController.text,
                    )) {
                      Navigator.pop(context, true);
                    }
                  },
                ),

                actions: [
                  IconButton(
                    onPressed: () {
                      if (titelController.text.trim().isNotEmpty || descriptionController.text.trim().isNotEmpty) {
                        final note = NoteModel(
                        title: titelController.text,
                        description: descriptionController.text,
                        theme: randomColorValue,
                        dateTimeAt: DateTime.now(),
                        id: uid.v4(),
                      );
                      context.read<NoteCubit>().addNote(note);
                      Navigator.pop(context, true);
                      }
                      
                    },
                    icon: Icon(Icons.check),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(title: Text('Add Note')),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: titelController,
                        decoration: const InputDecoration(
                          hintText: 'Title',
                          border: InputBorder.none,
                        ),
                        style: const TextStyle(fontSize: 18),
                        textInputAction: TextInputAction.next,
                      ),

                      Align(
                        alignment: Alignment.topLeft,
                        child: Row(
                          children: [
                            Text(formattedDate),
                            SizedBox(width: 10),
                            BlocBuilder<DescriptionCubit, int>(
                              builder: (context, lenght) {
                                return Text(
                                  'Characters typed: $lenght',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Description
                      SizedBox(
                        height: screenHeight * 0.7,
                        child: TextField(
                          controller: descriptionController,
                          decoration: const InputDecoration(
                            hintText: 'Start typing',
                          ),
                          onChanged: (text) {
                            context.read<DescriptionCubit>().updateLength(text);
                          },
                          keyboardType: TextInputType.multiline,
                          maxLines: null,
                          expands: true,
                          style: const TextStyle(fontSize: 16),
                          textAlignVertical: TextAlignVertical.top,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
