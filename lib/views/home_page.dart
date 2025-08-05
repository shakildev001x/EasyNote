import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_blocapp/cubit/note_cubit.dart';
import 'package:flutter_blocapp/cubit/note_state.dart';
import 'package:flutter_blocapp/views/add_note_page.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:intl/intl.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NoteCubit()..loadNotes(),
      child: const _HomePageContent(),
    );
  }
}

class _HomePageContent extends StatelessWidget {
  const _HomePageContent();

  @override
  Widget build(BuildContext context) {
    final noteCubit = context.read<NoteCubit>();

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddNotePage()),
          );
          if (result == true) {
            context.read<NoteCubit>().loadNotes();
          }
        },
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: BlocBuilder<NoteCubit, NoteState>(
          builder: (context, state) {
            final notes = state.notes;
            final selected = state.selectedIds;

            return Stack(
              children: [
                CustomScrollView(
                  slivers: [
                    const SliverAppBar(
                      pinned: true,
                      floating: true,
                      expandedHeight: 60,
                      flexibleSpace: FlexibleSpaceBar(title: Text('Notes')),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.all(8),
                      sliver: notes.isEmpty
                          ? const SliverToBoxAdapter(
                              child: Center(child: Text('No notes available')),
                            )
                          : SliverMasonryGrid.count(
                              crossAxisCount: 2,
                              mainAxisSpacing: 8,
                              crossAxisSpacing: 8,
                              childCount: notes.length,
                              itemBuilder: (context, index) {
                                final note = notes[index];
                                final isSelected = selected.contains(note.id);
                                final formattedDate = DateFormat(
                                  'MMM d,yyyy-h:mm a',
                                ).format(note.dateTimeAt);
                                return GestureDetector(
                                  onLongPress: () {
                                    noteCubit.toggleSelection(note.id);
                                  },
                                  onTap: () {
                                    if (selected.isNotEmpty) {
                                      noteCubit.toggleSelection(note.id);
                                    } else {}
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: Color(note.theme).withOpacity(.4),
                                      border: isSelected
                                          ? Border.all(
                                              color: Colors.blue,
                                              width: 2,
                                            )
                                          : null,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            note.title,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            note.description,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Colors.black54,
                                            ),
                                          ),
                                          Text(
                                            formattedDate,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey.shade600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),

                // Bottom action bar
                if (selected.isNotEmpty)
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      color: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 20,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _ActionButton(
                            icon: Icons.delete,
                            label: "Delete",
                            onTap: () => noteCubit.deleteSelected(),
                          ),
                          _ActionButton(
                            icon: Icons.visibility_off,
                            label: "Hide",
                            onTap: () => noteCubit.hideSelected(),
                          ),
                          _ActionButton(
                            icon: Icons.drive_file_move,
                            label: "Move",
                            onTap: () => noteCubit.moveSelected(),
                          ),
                          _ActionButton(
                            icon: Icons.push_pin,
                            label: "Pin",
                            onTap: () => noteCubit.pinSelected(),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(onPressed: onTap, icon: Icon(icon)),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
