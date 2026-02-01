import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/platform_utils.dart';
import '../cubit/gratitude_cubit.dart';
import '../cubit/gratitude_state.dart';
import '../widgets/animated_jar.dart';

class GratitudeJarPage extends StatefulWidget {
  const GratitudeJarPage({super.key});

  @override
  State<GratitudeJarPage> createState() => _GratitudeJarPageState();
}

class _GratitudeJarPageState extends State<GratitudeJarPage> {
  final TextEditingController _controller = TextEditingController();
  bool _isAnimating = false;

  @override
  void initState() {
    super.initState();
    context.read<GratitudeCubit>().loadNotes();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showNotes(BuildContext context, List notes) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: BoxDecoration(
            color: Colors.pink[50],
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.pink[200],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Text(
                "Your Gratitude Notes",
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 10),
              Expanded(
                child: notes.isEmpty
                    ? const Center(child: Text("No notes yet!"))
                    : ListView.builder(
                        physics: PlatformUtils.scrollPhysics,
                        itemCount: notes.length,
                        itemBuilder: (context, index) {
                          final note = notes[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 8),
                            child: ListTile(
                              title: Text(note.note),
                              subtitle: Text(
                                note.createdAt.toString().split(' ')[0],
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () {
                                  context.read<GratitudeCubit>().removeNote(note.id);
                                  Navigator.pop(context);
                                  PlatformUtils.mediumHaptic();
                                },
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Gratitude Jar"),
        elevation: 0,
      ),
      body: BlocConsumer<GratitudeCubit, GratitudeState>(
        listener: (context, state) {
          if (state is GratitudeError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          if (state is GratitudeLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is GratitudeLoaded) {
            return SingleChildScrollView(
              physics: PlatformUtils.scrollPhysics,
              child: Column(
                children: [
                  SizedBox(height: responsive.hp(3)),
                  Center(
                    child: AnimatedJar(
                      noteCount: state.notes.length,
                      isAnimating: _isAnimating,
                      onTap: state.notes.isNotEmpty
                          ? () {
                              setState(() => _isAnimating = true);
                              Future.delayed(const Duration(milliseconds: 500), () {
                                if (mounted) {
                                  setState(() => _isAnimating = false);
                                  _showNotes(context, state.notes);
                                }
                              });
                              PlatformUtils.mediumHaptic();
                            }
                          : null,
                    ),
                  ),
                  SizedBox(height: responsive.hp(4)),
                  Padding(
                    padding: responsive.pagePadding,
                    child: TextField(
                      controller: _controller,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        hintText: "Write something you're grateful for...",
                      ),
                    ),
                  ),
                  SizedBox(height: responsive.hp(2)),
                  ElevatedButton.icon(
                    onPressed: () {
                      if (_controller.text.isNotEmpty) {
                        context.read<GratitudeCubit>().createNote(_controller.text);
                        _controller.clear();
                        PlatformUtils.lightHaptic();
                      }
                    },
                    icon: const Icon(Icons.add),
                    label: const Text("Add to Jar"),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: state.notes.isNotEmpty
                        ? () {
                            showDialog(
                              context: context,
                              builder: (dialogContext) => AlertDialog(
                                title: const Text("Empty Jar?"),
                                content: const Text(
                                    "Are you sure you want to delete all notes?"),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(dialogContext),
                                    child: const Text("Cancel"),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      context.read<GratitudeCubit>().clearJar();
                                      Navigator.pop(dialogContext);
                                      PlatformUtils.heavyHaptic();
                                    },
                                    child: const Text("Delete"),
                                  ),
                                ],
                              ),
                            );
                          }
                        : null,
                    icon: const Icon(Icons.delete_sweep),
                    label: const Text("Empty Jar"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red[300],
                      foregroundColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: responsive.hp(2)),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}