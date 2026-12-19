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

  static const tips = [
    'Create an empty public repository. Push main and check that lib/main.dart appears on GitHub.',
    'Use git branch to check for feature-ui and git log --oneline to review your commits.',
    'Build the web app with the repository name in the base path. Open the published URL and test a checkbox.',
    'Build a release APK and attach it to a tagged release. Check the download under Assets.',
    'Include the app purpose, setup steps, screenshots, live demo and APK download link.',
  ];
  final completed = <int>{};

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final count = completed.length;

    final covered = completed.fold<int>(0, (sum, i) => sum + tasks[i].$4);
    final total = tasks.fold<int>(0, (sum, task) => sum + task.$4);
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
                    const Spacer(),
                    TextButton(
                      onPressed: completed.isEmpty ? null : resetProgress,
                      child: const Text('Reset'),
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
                      const SizedBox(height: 6),
                      Text(
                        'Completed tasks cover $covered of $total marks',
                        style: const TextStyle(color: Colors.white),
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
                for (var i = 0; i < tasks.length; i++) buildTask(i, colors),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void resetProgress() {
    final previous = Set<int>.of(completed);
    setState(completed.clear);
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: const Text('Progress reset'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => setState(() => completed.addAll(previous)),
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
        secondary: IconButton(
          tooltip: 'Help for $title',
          icon: Icon(icon, color: colors.primary),
          onPressed: () => showDialog<void>(
            context: context,
            builder: (context) => AlertDialog(
              title: Text(title),
              content: Text(tips[index]),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              ],
            ),
          ),
        ),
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
