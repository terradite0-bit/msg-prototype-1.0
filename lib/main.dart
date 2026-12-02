
import 'package:flutter/material.dart';

const pink = Color(0xFFFF6095);
const softPink = Color(0xFFFFCFDF);
const green = Color(0xFF2F5920);
const ink = Color(0xFF263126);
const paper = Color(0xFFFFFBFC);

void main() {
  runApp(const MSGApp());
}

class MSGApp extends StatelessWidget {
  const MSGApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'M.S.G. - My Study Guide',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: paper,
        colorScheme: ColorScheme.fromSeed(
          seedColor: pink,
          primary: pink,
          secondary: green,
          surface: paper,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: paper,
          foregroundColor: ink,
          elevation: 0,
        ),
      ),
      home: const MainShell(),
    );
  }
}

// MAIN NAVIGATION

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomePage(),
    StylesPage(),
    StudyPage(),
    ProgressPage(),
  ];

  final List<String> titles = [
    'My Study Guide',
    'Learning Styles',
    'Study Guide',
    'My Progress',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          titles[selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) => const ProfileSheet(),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: paper,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: softPink),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: const [
                  Icon(Icons.menu_book, size: 45, color: green),
                  SizedBox(height: 10),
                  Text(
                    'M.S.G.',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: green,
                    ),
                  ),
                  Text('My Study Guide'),
                ],
              ),
            ),
            _drawerItem(Icons.home, 'Home', 0),
            _drawerItem(Icons.psychology, 'Learning Styles', 1),
            _drawerItem(Icons.menu_book, 'Study Guide', 2),
            _drawerItem(Icons.trending_up, 'My Progress', 3),
          ],
        ),
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        backgroundColor: Colors.white,
        indicatorColor: softPink,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: green),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.psychology_outlined),
            selectedIcon: Icon(Icons.psychology, color: green),
            label: 'Styles',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book, color: green),
            label: 'Study',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart, color: green),
            label: 'Progress',
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, int index) {
    return ListTile(
      leading: Icon(icon, color: green),
      title: Text(title),
      selected: selectedIndex == index,
      onTap: () {
        setState(() => selectedIndex = index);
        Navigator.pop(context);
      },
    );
  }
}

// PROFILE

class ProfileSheet extends StatelessWidget {
  const ProfileSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircleAvatar(
            radius: 35,
            backgroundColor: softPink,
            child: Icon(Icons.person, color: green, size: 40),
          ),
          const SizedBox(height: 12),
          const Text(
            'Student Profile',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Text('Welcome to My Study Guide!'),
          const SizedBox(height: 20),
          const Text('M.S.G. Prototype Version 1.0'),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

// HOME PAGE

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: softPink,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Learn at your own pace!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: green,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Discover how you learn best and make studying easier.',
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AssessmentPage(),
                    ),
                  );
                },
                icon: const Icon(Icons.play_arrow),
                label: const Text('Take Learning Assessment'),
                style: FilledButton.styleFrom(
                  backgroundColor: green,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const SectionHeading(title: 'Your Overview'),
        const SizedBox(height: 12),
        const Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.menu_book,
                title: 'Lessons',
                value: '5',
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: StatCard(
                icon: Icons.quiz,
                title: 'Quizzes',
                value: '3',
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: StatCard(
                icon: Icons.star,
                title: 'Average',
                value: '85%',
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const SectionHeading(title: 'Your Learning Preference'),
        const SizedBox(height: 12),
        Card(
          color: Colors.white,
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: softPink,
              child: Icon(Icons.visibility, color: green),
            ),
            title: const Text(
              'Visual + Read/Write',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text('Your sample learning preference'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AssessmentPage(),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 24),
        const SectionHeading(title: 'Continue Learning'),
        const SizedBox(height: 12),
        LessonTile(
          title: 'The Water Cycle',
          subject: 'Science',
          icon: Icons.water_drop,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const LessonPage(),
              ),
            );
          },
        ),
        LessonTile(
          title: 'Basic Mathematics',
          subject: 'Mathematics',
          icon: Icons.calculate,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const LessonPage(),
              ),
            );
          },
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

// LEARNING STYLES PAGE

class StylesPage extends StatelessWidget {
  const StylesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Discover how you learn best.',
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 20),
        const StyleCard(
          icon: Icons.visibility,
          title: 'Visual',
          description:
              'Learn through pictures, diagrams, videos, and visual demonstrations.',
        ),
        const StyleCard(
          icon: Icons.hearing,
          title: 'Auditory',
          description:
              'Learn through listening, discussions, explanations, and spoken instructions.',
        ),
        const StyleCard(
          icon: Icons.menu_book,
          title: 'Read/Write',
          description:
              'Learn through reading, writing notes, reviewing texts, and making lists.',
        ),
        const StyleCard(
          icon: Icons.touch_app,
          title: 'Kinesthetic',
          description:
              'Learn through activities, experiments, demonstrations, and hands-on experiences.',
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const AssessmentPage(),
              ),
            );
          },
          icon: const Icon(Icons.assignment),
          label: const Text('Start VARK Assessment'),
          style: FilledButton.styleFrom(
            backgroundColor: pink,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(16),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Note: Learning preferences can vary depending on the subject and situation. '
          'This assessment is a study preference activity, not a measure of ability.',
          style: TextStyle(color: Colors.grey, fontSize: 12),
        ),
      ],
    );
  }
}

// STUDY PAGE

class StudyPage extends StatefulWidget {
  const StudyPage({super.key});

  @override
  State<StudyPage> createState() => _StudyPageState();
}

class _StudyPageState extends State<StudyPage> {
  final TextEditingController topicController = TextEditingController();
  String selectedSubject = 'Science';

  final List<String> subjects = [
    'Science',
    'Mathematics',
    'English',
    'Filipino',
    'Social Studies',
  ];

  @override
  void dispose() {
    topicController.dispose();
    super.dispose();
  }

  void openLesson() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const LessonPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'What would you like to study today?',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          value: selectedSubject,
          decoration: const InputDecoration(
            labelText: 'Select Subject',
            border: OutlineInputBorder(),
          ),
          items: subjects.map((subject) {
            return DropdownMenuItem(
              value: subject,
              child: Text(subject),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              setState(() => selectedSubject = value);
            }
          },
        ),
        const SizedBox(height: 16),
        TextField(
          controller: topicController,
          decoration: InputDecoration(
            labelText: 'Enter a topic',
            hintText: 'Example: The Water Cycle',
            border: const OutlineInputBorder(),
            suffixIcon: IconButton(
              icon: const Icon(Icons.search),
              onPressed: openLesson,
            ),
          ),
          onSubmitted: (_) => openLesson(),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: openLesson,
          icon: const Icon(Icons.menu_book),
          label: const Text('Generate Study Guide'),
          style: FilledButton.styleFrom(
            backgroundColor: green,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(16),
          ),
        ),
        const SizedBox(height: 28),
        const SectionHeading(title: 'Sample Study Materials'),
        const SizedBox(height: 12),
        LessonTile(
          title: 'The Water Cycle',
          subject: 'Science',
          icon: Icons.water_drop,
          onTap: openLesson,
        ),
        LessonTile(
          title: 'Basic Mathematics',
          subject: 'Mathematics',
          icon: Icons.calculate,
          onTap: openLesson,
        ),
        LessonTile(
          title: 'Parts of Speech',
          subject: 'English',
          icon: Icons.text_fields,
          onTap: openLesson,
        ),
        const SizedBox(height: 16),
        const Text(
          'This prototype currently uses sample study material. '
          'Automatic content generation and file uploads are not connected yet.',
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}

// PROGRESS PAGE

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SectionHeading(title: 'Your Learning Progress'),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Overall Average',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 8),
                const Text(
                  '85%',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: green,
                  ),
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: 0.85,
                  minHeight: 10,
                  backgroundColor: softPink,
                  color: pink,
                  borderRadius: BorderRadius.circular(10),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        const SectionHeading(title: 'Subject Performance'),
        const SizedBox(height: 12),
        const ProgressItem(subject: 'Science', score: 0.90, grade: '90%'),
        const ProgressItem(
          subject: 'Mathematics',
          score: 0.82,
          grade: '82%',
        ),
        const ProgressItem(subject: 'English', score: 0.88, grade: '88%'),
        const ProgressItem(
          subject: 'Social Studies',
          score: 0.80,
          grade: '80%',
        ),
        const SizedBox(height: 24),
        const SectionHeading(title: 'Recent Activity'),
        const SizedBox(height: 12),
        const ListTile(
          leading: CircleAvatar(
            backgroundColor: softPink,
            child: Icon(Icons.quiz, color: green),
          ),
          title: Text('Water Cycle Quiz'),
          subtitle: Text('Completed sample quiz'),
          trailing: Text('4/5'),
        ),
        const ListTile(
          leading: CircleAvatar(
            backgroundColor: softPink,
            child: Icon(Icons.menu_book, color: green),
          ),
          title: Text('Water Cycle Lesson'),
          subtitle: Text('Opened study material'),
          trailing: Icon(Icons.check_circle, color: green),
        ),
        const Text(
          'Progress information is sample data for demonstration purposes.',
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}

// VARK ASSESSMENT

class AssessmentPage extends StatefulWidget {
  const AssessmentPage({super.key});

  @override
  State<AssessmentPage> createState() => _AssessmentPageState();
}

class _AssessmentPageState extends State<AssessmentPage> {
  int currentQuestion = 0;

  final List<int?> answers = List.filled(12, null);

  final List<String> questions = [
    'When learning something new, I prefer to:',
    'When following instructions, I prefer:',
    'When remembering information, I usually:',
    'When studying for a test, I prefer:',
    'When learning a new skill, I prefer:',
    'When explaining something, I usually:',
    'When solving a problem, I prefer:',
    'When attending a lesson, I enjoy:',
    'When remembering directions, I prefer:',
    'When reviewing a topic, I usually:',
    'When learning about a process, I prefer:',
    'When working on an activity, I enjoy:',
  ];

  final List<List<String>> choices = [
    ['Look at diagrams or pictures', 'Listen to an explanation', 'Read instructions', 'Try it myself'],
    ['See a demonstration', 'Hear someone explain', 'Read the steps', 'Perform the steps'],
    ['Pictures and images', 'Sounds and conversations', 'Written notes', 'Things I have done'],
    ['Watch videos', 'Listen to recordings', 'Read reviewers', 'Practice activities'],
    ['Watch someone do it', 'Listen to instructions', 'Read a guide', 'Try it hands-on'],
    ['Draw or show an example', 'Talk about it', 'Write an explanation', 'Demonstrate it'],
    ['Use diagrams', 'Discuss possible answers', 'Write the steps', 'Experiment with solutions'],
    ['Visual presentations', 'Class discussions', 'Reading materials', 'Practical activities'],
    ['Look at a map', 'Listen to directions', 'Read written directions', 'Explore the route'],
    ['Review diagrams', 'Discuss the topic', 'Rewrite my notes', 'Practice questions'],
    ['See a diagram', 'Hear an explanation', 'Read a description', 'Perform an experiment'],
    ['Create visual materials', 'Work with a group', 'Write a report', 'Build or create something'],
  ];

  void finishAssessment() {
    final scores = [0, 0, 0, 0];

    for (final answer in answers) {
      if (answer != null) {
        scores[answer]++;
      }
    }

    const names = ['Visual', 'Auditory', 'Read/Write', 'Kinesthetic'];

    final highest = scores.reduce((a, b) => a > b ? a : b);
    final result = <String>[];

    for (int i = 0; i < scores.length; i++) {
      if (scores[i] == highest) {
        result.add(names[i]);
      }
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => AssessmentResultPage(
          result: result.join(' + '),
          scores: scores,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('VARK Assessment')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Question ${currentQuestion + 1} of ${questions.length}',
              style: const TextStyle(
                color: green,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: (currentQuestion + 1) / questions.length,
              color: pink,
              backgroundColor: softPink,
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 28),
            Text(
              questions[currentQuestion],
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: 4,
                itemBuilder: (context, index) {
                  return Card(
                    color: answers[currentQuestion] == index
                        ? softPink
                        : Colors.white,
                    child: RadioListTile<int>(
                      value: index,
                      groupValue: answers[currentQuestion],
                      activeColor: green,
                      title: Text(choices[currentQuestion][index]),
                      onChanged: (value) {
                        setState(() {
                          answers[currentQuestion] = value;
                        });
                      },
                    ),
                  );
                },
              ),
            ),
            Row(
              children: [
                if (currentQuestion > 0)
                  OutlinedButton(
                    onPressed: () {
                      setState(() => currentQuestion--);
                    },
                    child: const Text('Previous'),
                  ),
                const Spacer(),
                FilledButton(
                  onPressed: answers[currentQuestion] == null
                      ? null
                      : () {
                          if (currentQuestion < questions.length - 1) {
                            setState(() => currentQuestion++);
                          } else {
                            finishAssessment();
                          }
                        },
                  style: FilledButton.styleFrom(
                    backgroundColor: green,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(
                    currentQuestion == questions.length - 1
                        ? 'Finish'
                        : 'Next',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ASSESSMENT RESULT

class AssessmentResultPage extends StatelessWidget {
  final String result;
  final List<int> scores;

  const AssessmentResultPage({
    super.key,
    required this.result,
    required this.scores,
  });

  @override
  Widget build(BuildContext context) {
    const names = ['Visual', 'Auditory', 'Read/Write', 'Kinesthetic'];
    const icons = [
      Icons.visibility,
      Icons.hearing,
      Icons.menu_book,
      Icons.touch_app,
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Your Results')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const CircleAvatar(
            radius: 45,
            backgroundColor: softPink,
            child: Icon(Icons.emoji_events, size: 48, color: green),
          ),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'Assessment Complete!',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Your highest-scoring learning preference:',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            result,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 25,
              color: green,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 28),
          const SectionHeading(title: 'Your VARK Scores'),
          const SizedBox(height: 12),
          ...List.generate(4, (index) {
            return Card(
              child: ListTile(
                leading: Icon(icons[index], color: green),
                title: Text(names[index]),
                subtitle: LinearProgressIndicator(
                  value: scores[index] / 12,
                  color: pink,
                  backgroundColor: softPink,
                ),
                trailing: Text('${scores[index]}'),
              ),
            );
          }),
          const SizedBox(height: 16),
          const Text(
            'These results show your responses in this sample assessment. '
            'They are intended to help you explore study preferences, '
            'not to label your ability or limit how you learn.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: FilledButton.styleFrom(
              backgroundColor: green,
              foregroundColor: Colors.white,
            ),
            child: const Text('Back to App'),
          ),
        ],
      ),
    );
  }
}

// SAMPLE LESSON

class LessonPage extends StatefulWidget {
  const LessonPage({super.key});

  @override
  State<LessonPage> createState() => _LessonPageState();
}

class _LessonPageState extends State<LessonPage> {
  int selectedMode = 0;
  bool isSaved = false;

  final String lessonText =
      'The water cycle is the continuous movement of water '
      'between the Earth and the atmosphere. It is powered mainly '
      'by the Sun and involves evaporation, condensation, and precipitation.';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('The Water Cycle'),
        actions: [
          IconButton(
            icon: Icon(
              isSaved ? Icons.bookmark : Icons.bookmark_border,
              color: green,
            ),
            onPressed: () {
              setState(() => isSaved = !isSaved);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isSaved ? 'Lesson saved!' : 'Lesson removed from saved items.',
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: softPink,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              children: [
                Icon(Icons.water_drop, size: 55, color: green),
                SizedBox(height: 10),
                Text(
                  'THE WATER CYCLE',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: green,
                  ),
                ),
                Text('Science • Sample Lesson'),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Choose how you want to study:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
          ),
          const SizedBox(height: 12),
          SegmentedButton<int>(
            segments: const [
              ButtonSegment(
                value: 0,
                icon: Icon(Icons.visibility),
                label: Text('Visual'),
              ),
              ButtonSegment(
                value: 1,
                icon: Icon(Icons.volume_up),
                label: Text('Audio'),
              ),
              ButtonSegment(
                value: 2,
                icon: Icon(Icons.notes),
                label: Text('Notes'),
              ),
            ],
            selected: {selectedMode},
            onSelectionChanged: (selection) {
              setState(() => selectedMode = selection.first);
            },
          ),
          const SizedBox(height: 20),
          if (selectedMode == 0) _visualLesson(),
          if (selectedMode == 1) _audioLesson(),
          if (selectedMode == 2) _notesLesson(),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const QuizPage(),
                ),
              );
            },
            icon: const Icon(Icons.quiz),
            label: const Text('Take Lesson Quiz'),
            style: FilledButton.styleFrom(
              backgroundColor: green,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.all(16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _visualLesson() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'How the Water Cycle Works',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Column(
            children: [
              Icon(Icons.wb_sunny, color: Colors.orange, size: 48),
              Text('1. Evaporation'),
              Icon(Icons.arrow_downward, color: green),
              Icon(Icons.cloud, color: Colors.blueGrey, size: 48),
              Text('2. Condensation'),
              Icon(Icons.arrow_downward, color: green),
              Icon(Icons.water_drop, color: Colors.blue, size: 48),
              Text('3. Precipitation'),
              Icon(Icons.arrow_downward, color: green),
              Icon(Icons.water, color: Colors.blue, size: 48),
              Text('4. Collection'),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(lessonText),
      ],
    );
  }

  Widget _audioLesson() {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.headphones, size: 55, color: green),
            const SizedBox(height: 12),
            const Text(
              'Audio Learning',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(lessonText),
            const SizedBox(height: 12),
            const Text(
              'Audio playback is not connected in this prototype.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _notesLesson() {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Study Notes',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'THE WATER CYCLE\n\n'
              '• Evaporation: The Sun heats water, turning it into water vapor.\n\n'
              '• Condensation: Water vapor cools and forms clouds.\n\n'
              '• Precipitation: Water falls as rain, snow, or hail.\n\n'
              '• Collection: Water gathers in rivers, lakes, and oceans.',
            ),
            const SizedBox(height: 12),
            const Text(
              'Remember: The water cycle repeats continuously.',
              style: TextStyle(
                color: green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// QUIZ PAGE

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestion = 0;
  int? selectedAnswer;
  int score = 0;
  bool answered = false;

  final List<Map<String, dynamic>> questions = [
    {
      'question': 'What mainly powers the water cycle?',
      'answers': ['The Moon', 'The Sun', 'The Wind', 'The Soil'],
      'correct': 1,
    },
    {
      'question': 'What happens during evaporation?',
      'answers': [
        'Water turns into vapor',
        'Clouds form',
        'Rain falls',
        'Water freezes',
      ],
      'correct': 0,
    },
    {
      'question': 'What forms when water vapor cools?',
      'answers': ['Rivers', 'Oceans', 'Clouds', 'Mountains'],
      'correct': 2,
    },
    {
      'question': 'What is precipitation?',
      'answers': [
        'Water becoming vapor',
        'Water falling from clouds',
        'Water becoming clouds',
        'Water flowing underground',
      ],
      'correct': 1,
    },
    {
      'question': 'Where does collected water gather?',
      'answers': [
        'Only in clouds',
        'Only in the atmosphere',
        'Rivers, lakes, and oceans',
        'Only in mountains',
      ],
      'correct': 2,
    },
  ];

  void nextQuestion() {
    if (selectedAnswer == questions[currentQuestion]['correct']) {
      score++;
    }

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedAnswer = null;
        answered = false;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => QuizResultPage(
            score: score,
            total: questions.length,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestion];
    final answers = question['answers'] as List<String>;

    return Scaffold(
      appBar: AppBar(title: const Text('Lesson Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Question ${currentQuestion + 1} of ${questions.length}',
              style: const TextStyle(
                color: green,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: (currentQuestion + 1) / questions.length,
              color: pink,
              backgroundColor: softPink,
              minHeight: 8,
            ),
            const SizedBox(height: 28),
            Text(
              question['question'] as String,
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: answers.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: selectedAnswer == index
                        ? softPink
                        : Colors.white,
                    child: RadioListTile<int>(
                      value: index,
                      groupValue: selectedAnswer,
                      activeColor: green,
                      title: Text(answers[index]),
                      onChanged: answered
                          ? null
                          : (value) {
                              setState(() {
                                selectedAnswer = value;
                                answered = true;
                              });
                            },
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: selectedAnswer == null ? null : nextQuestion,
                style: FilledButton.styleFrom(
                  backgroundColor: green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
                child: Text(
                  currentQuestion == questions.length - 1
                      ? 'Finish Quiz'
                      : 'Next Question',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// QUIZ RESULT

class QuizResultPage extends StatelessWidget {
  final int score;
  final int total;

  const QuizResultPage({
    super.key,
    required this.score,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = (score / total * 100).round();

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Results')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.emoji_events, color: pink, size: 80),
              const SizedBox(height: 20),
              const Text(
                'Quiz Completed!',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '$score / $total',
                style: const TextStyle(
                  fontSize: 45,
                  fontWeight: FontWeight.bold,
                  color: green,
                ),
              ),
              Text(
                '$percentage%',
                style: const TextStyle(fontSize: 22, color: green),
              ),
              const SizedBox(height: 12),
              Text(
                percentage >= 80
                    ? 'Great job! Keep learning!'
                    : 'Keep practicing. You can do it!',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 28),
              FilledButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: green,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Back to Lesson'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// REUSABLE COMPONENTS

class SectionHeading extends StatelessWidget {
  final String title;

  const SectionHeading({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.bold,
        color: ink,
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const StatCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Column(
          children: [
            Icon(icon, color: pink, size: 25),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: green,
              ),
            ),
            Text(
              title,
              style: const TextStyle(fontSize: 11),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class LessonTile extends StatelessWidget {
  final String title;
  final String subject;
  final IconData icon;
  final VoidCallback onTap;

  const LessonTile({
    super.key,
    required this.title,
    required this.subject,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: softPink,
          child: Icon(icon, color: green),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subject),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class StyleCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const StyleCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: softPink,
              child: Icon(icon, color: green),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(description),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProgressItem extends StatelessWidget {
  final String subject;
  final double score;
  final String grade;

  const ProgressItem({
    super.key,
    required this.subject,
    required this.score,
    required this.grade,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    subject,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  grade,
                  style: const TextStyle(
                    color: green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: score,
              minHeight: 8,
              backgroundColor: softPink,
              color: pink,
              borderRadius: BorderRadius.circular(10),
            ),
          ],
        ),
      ),
    );
  }
}
