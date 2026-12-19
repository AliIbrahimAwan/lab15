import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 15',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5144BF)),
        scaffoldBackgroundColor: const Color(0xFFF5F5FC),
      ),
      home: const LabChecklist(),
    );
  }
}

enum TaskFilter { all, pending, completed }

class LabChecklist extends StatefulWidget {
  const LabChecklist({super.key});

  @override
  State<LabChecklist> createState() => _LabChecklistState();
}

class _LabChecklistState extends State<LabChecklist> {
  static const tasks = [
    (
      Icons.folder_outlined,
      'Public repository',
      'Upload the project to a new public GitHub repo.',
      20,
    ),
    (
      Icons.account_tree_outlined,
      'Git workflow',
      'Make 5 meaningful commits and create the feature-ui branch.',
      20,
    ),
    (Icons.language, 'GitHub Pages', 'Deploy the Flutter web app.', 25),
    (
      Icons.android,
      'Android release',
      'Publish the APK on GitHub Releases.',
      20,
    ),
    (
      Icons.description_outlined,
      'Documentation',
      'Write a professional README.md.',
      15,
    ),
  ];

  TaskFilter filter = TaskFilter.all;
  final completed = <int>{};

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final count = completed.length;

    return Scaffold(
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
              children: [
                Row(
                  children: [
                    Icon(Icons.flutter_dash, color: colors.primary),
                    const SizedBox(width: 8),
                    Text(
                      'LAB 15',
                      style: TextStyle(
                        color: colors.primary,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Flutter checklist',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF393092), Color(0xFF6552CF)],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        count == tasks.length
                            ? 'All tasks complete!'
                            : '$count of ${tasks.length} tasks complete',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 14),
                      LinearProgressIndicator(
                        value: count / tasks.length,
                        minHeight: 9,
                        borderRadius: BorderRadius.circular(10),
                        backgroundColor: Colors.white24,
                        color: const Color(0xFF8DF0CF),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final option in TaskFilter.values)
                      ChoiceChip(
                        label: Text(switch (option) {
                          TaskFilter.all => 'All',
                          TaskFilter.pending => 'Pending',
                          TaskFilter.completed => 'Completed',
                        }),
                        selected: filter == option,
                        onSelected: (_) => setState(() => filter = option),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                if (filter == TaskFilter.completed && count == 0)
                  const Text('No completed tasks yet.'),
                if (filter == TaskFilter.pending && count == tasks.length)
                  const Text('No pending tasks.'),
                for (var i = 0; i < tasks.length; i++)
                  if (filter == TaskFilter.all ||
                      completed.contains(i) == (filter == TaskFilter.completed))
                    buildTask(i, colors),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTask(int index, ColorScheme colors) {
    final (icon, title, description, marks) = tasks[index];
    final done = completed.contains(index);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      color: Colors.white,
      child: CheckboxListTile(
        value: done,
        secondary: Icon(icon, color: colors.primary),
        title: Text(
          '$title · $marks marks',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            decoration: done ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(description),
        onChanged: (checked) {
          setState(() {
            if (checked == true) {
              completed.add(index);
            } else {
              completed.remove(index);
            }
          });
        },
      ),
    );
  }
}
