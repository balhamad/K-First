import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../widgets/saved_page_button.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  List<SavedPage> _pages = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadSavedPages();
  }

  Future<void> _loadSavedPages() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final user = Supabase.instance.client.auth.currentUser;
      if (user == null) {
        throw Exception('Sign in to view your saved pages.');
      }

      final savedKeys = await SavedPages.loadKeys(user.id);
      final pages = savedKeys
          .map(SavedPage.fromKey)
          .whereType<SavedPage>()
          .toList();

      if (!mounted) return;
      setState(() {
        _pages = pages;
        _isLoading = false;
      });
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load saved pages: $error';
        _isLoading = false;
      });
    }
  }

  Future<void> _removePage(SavedPage page) async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) {
      setState(() => _error = 'Sign in to manage saved pages.');
      return;
    }

    try {
      await SavedPages.setSaved(
        userId: user.id,
        pageKey: page.key,
        saved: false,
      );
      if (!mounted) return;
      setState(
        () => _pages.removeWhere((savedPage) => savedPage.key == page.key),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${page.title} removed from Saved.')),
      );
    } on Exception catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not remove saved page: $error')),
      );
    }
  }

  Future<void> _openPage(SavedPage page) async {
    await Navigator.pushNamed(context, page.route);
    if (mounted) await _loadSavedPages();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isWide = screenSize.width > 450;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Color(0xFF110C26),
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Saved',
          style: TextStyle(
            color: Color(0xFF110C26),
            fontFamily: 'Inria Serif',
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Refresh saved pages',
            onPressed: _isLoading ? null : _loadSavedPages,
            icon: const Icon(Icons.refresh, color: Color(0xFF110C26)),
          ),
        ],
      ),
      body: Center(
        child: SizedBox(
          width: isWide ? 400 : screenSize.width,
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _error != null
              ? _MessageState(
                  message: _error!,
                  actionLabel: 'Retry',
                  onPressed: _loadSavedPages,
                )
              : _pages.isEmpty
              ? const _MessageState(
                  message: 'No saved pages yet. Use the bookmark icon on a page to save it here.',
                )
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(bottom: 16),
                      child: Text(
                        'Your saved pages',
                        style: TextStyle(
                          color: Color(0xFF110C26),
                          fontSize: 20,
                          fontFamily: 'Inria Serif',
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    for (final page in _pages)
                      Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        color: Colors.white,
                        elevation: 2,
                        child: ListTile(
                          leading: Icon(
                            page.icon,
                            color: const Color(0xFF110C26),
                          ),
                          title: Text(
                            page.title,
                            style: const TextStyle(
                              fontFamily: 'Inria Serif',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          subtitle: Text(page.subtitle),
                          onTap: () => _openPage(page),
                          trailing: IconButton(
                            tooltip: 'Remove ${page.title} from Saved',
                            onPressed: () => _removePage(page),
                            icon: const Icon(
                              Icons.bookmark_remove_outlined,
                              color: Color(0xFF747688),
                            ),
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

class _MessageState extends StatelessWidget {
  const _MessageState({
    required this.message,
    this.actionLabel,
    this.onPressed,
  });

  final String message;
  final String? actionLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            if (actionLabel != null && onPressed != null) ...[
              const SizedBox(height: 12),
              TextButton(onPressed: onPressed, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}
