import 'package:flutter/material.dart';
import 'package:urok40/detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomeScreen(),
    );
  }
}

enum Status {
  initial,
  loading,
  success,
  error,
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final TextEditingController _taskContorller;
  late final List<String> _tasks;
  late Status screenStatus;

  @override
  void initState() {
    super.initState();
    _taskContorller = TextEditingController();
    _tasks = [];
    screenStatus = .initial;
  }

  @override
  void dispose() {
    _taskContorller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  key: ValueKey("TaskTitle"),
                  controller: _taskContorller,
                ),
              ),
              const SizedBox(
                width: 7,
              ),
              IconButton(
                onPressed: () async {
                  if (_taskContorller.text.isNotEmpty) {
                    screenStatus = .loading;
                    showDialog(
                      context: context,
                      builder: (context) {
                        return Container(
                          color: const Color.fromARGB(136, 0, 0, 0),
                          child: Center(
                            child: Container(
                              padding: const .all(20),
                              color: Colors.blue,
                              child: CircularProgressIndicator.adaptive(),
                            ),
                          ),
                        );
                      },
                      useRootNavigator: true,
                      barrierDismissible: false,
                    );
                    screenStatus = _tasks.length < 5 ? .success : .error;

                    if (screenStatus == .success) {
                      _tasks.add(_taskContorller.text);
                      _taskContorller.clear();
                    }
                    await Future.delayed(Duration(seconds: 1));

                    if (context.mounted) {
                      Navigator.of(context).pop();
                    }

                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          duration: Duration(seconds: 1),
                          content: Text(
                            screenStatus == .success ? "Success" : "Error",
                          ),
                        ),
                      );
                    }

                    setState(() {});
                  }
                },
                icon: Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                final item = _tasks[index];
                return GestureDetector(
                  child: ListText(text: item),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => DetailScreen(text: item),
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => const SizedBox(
                height: 10,
              ),
              itemCount: _tasks.length,
            ),
          ),
        ],
      ),
    );
  }
}

class ListText extends StatelessWidget {
  const ListText({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text);
  }
}
