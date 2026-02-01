import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/platform_utils.dart';
import '../cubit/bucket_cubit.dart';
import '../cubit/bucket_state.dart';

class BucketListPage extends StatefulWidget {
  const BucketListPage({super.key});

  @override
  State<BucketListPage> createState() => _BucketListPageState();
}

class _BucketListPageState extends State<BucketListPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<BucketCubit>().loadTasks();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mini Bucket List"),
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: responsive.pagePadding,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Enter a task...",
                      suffixIcon: IconButton(
                        onPressed: () {
                          if (_controller.text.isNotEmpty) {
                            context.read<BucketCubit>().createTask(_controller.text);
                            _controller.clear();
                            PlatformUtils.lightHaptic();
                          }
                        },
                        icon: const Icon(Icons.add),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<BucketCubit, BucketState>(
              builder: (context, state) {
                if (state is BucketLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is BucketError) {
                  return Center(
                    child: Text(
                      'Error: ${state.message}',
                      style: const TextStyle(color: Colors.red),
                    ),
                  );
                }

                if (state is BucketLoaded) {
                  if (state.tasks.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.list_alt,
                            size: responsive.wp(20),
                            color: Colors.pink[200],
                          ),
                          SizedBox(height: responsive.hp(2)),
                          Text(
                            'No tasks yet!',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          SizedBox(height: responsive.hp(1)),
                          Text(
                            'Add your first bucket list item',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    physics: PlatformUtils.scrollPhysics,
                    padding: responsive.pagePadding,
                    itemCount: state.tasks.length,
                    cacheExtent: 500,
                    itemBuilder: (context, index) {
                      final task = state.tasks[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        elevation: responsive.cardElevation,
                        child: ListTile(
                          leading: Checkbox(
                            value: task.done,
                            onChanged: (val) {
                              context.read<BucketCubit>().toggleTaskStatus(task.id);
                              PlatformUtils.lightHaptic();
                            },
                          ),
                          title: Text(
                            task.task,
                            style: TextStyle(
                              decoration: task.done
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                          ),
                          subtitle: Text(
                            'Created: ${task.createdAt.toString().split(' ')[0]}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          trailing: task.done
                              ? IconButton(
                                  icon: const Icon(Icons.delete),
                                  onPressed: () {
                                    context.read<BucketCubit>().removeTask(task.id);
                                    PlatformUtils.mediumHaptic();
                                  },
                                )
                              : null,
                        ),
                      );
                    },
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}