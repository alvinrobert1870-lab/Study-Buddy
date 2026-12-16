import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:shimmer/shimmer.dart';
import '../theme/app_theme.dart';

class StudyHome extends StatefulWidget {
  const StudyHome({super.key, required this.onAsk});

  final Future<String> Function(String text) onAsk;

  @override
  State<StudyHome> createState() => _StudyHomeState();
}

class _StudyHomeState extends State<StudyHome> {
  final _controller = TextEditingController();
  String? _answer;
  bool _loading = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final text = _controller.text.trim();
    if (text.isEmpty || _loading) return;

    setState(() {
      _loading = true;
      _answer = null;
    });

    String result;
    try {
      result = await widget.onAsk(text);
    } catch (_) {
      result = 'Something went wrong. Check that the server is running and try again.';
    }

    if (!mounted) return;
    setState(() {
      _answer = result;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0B0F19), Color(0xFF1A1333)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Header
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [AppTheme.accent, AppTheme.accent2],
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(Icons.auto_awesome, color: Colors.white),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Study Buddy',
                                style: theme.textTheme.headlineSmall
                                    ?.copyWith(fontWeight: FontWeight.w700)),
                            Text('Paste your notes. Get clear answers.',
                                style: theme.textTheme.bodyMedium
                                    ?.copyWith(color: Colors.white60)),
                          ],
                        ),
                      ],
                    ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.1),

                    const SizedBox(height: 32),

                    // Input
                    TextField(
                      controller: _controller,
                      minLines: 3,
                      maxLines: 6,
                      decoration: const InputDecoration(
                        hintText: 'Paste your notes or ask a question...',
                      ),
                    ).animate().fadeIn(delay: 150.ms, duration: 400.ms),

                    const SizedBox(height: 16),

                    FilledButton.icon(
                      onPressed: _loading ? null : _submit,
                      icon: const Icon(Icons.send_rounded),
                      label: const Text('Ask Study Buddy'),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ).animate().fadeIn(delay: 250.ms),

                    const SizedBox(height: 28),

                    // Answer
                    if (_loading)
                      Shimmer.fromColors(
                        baseColor: AppTheme.surface,
                        highlightColor: Colors.white12,
                        child: Container(
                          height: 140,
                          decoration: BoxDecoration(
                            color: AppTheme.surface,
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                      ),

                    if (_answer != null)
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppTheme.surface,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: Colors.white10),
                        ),
                        child: MarkdownBody(
                          data: _answer!,
                          styleSheet: MarkdownStyleSheet.fromTheme(theme).copyWith(
                            p: const TextStyle(height: 1.6, fontSize: 15),
                          ),
                        ),
                      ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.05),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}