import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SavedPage {
  const SavedPage({
    required this.key,
    required this.title,
    required this.route,
    required this.subtitle,
    required this.icon,
  });

  final String key;
  final String title;
  final String route;
  final String subtitle;
  final IconData icon;

  static const all = [
    SavedPage(
      key: 'student_life',
      title: 'Student Life',
      route: '/student_life',
      subtitle: 'Events, activities, and campus life',
      icon: Icons.emoji_people_outlined,
    ),
    SavedPage(
      key: 'living_at_k',
      title: 'Living at K',
      route: '/living_at_k',
      subtitle: 'Housing, dining, and campus services',
      icon: Icons.home_work_outlined,
    ),
    SavedPage(
      key: 'academics',
      title: 'Academics',
      route: '/academics',
      subtitle: 'Academic resources and campus information',
      icon: Icons.school_outlined,
    ),
    SavedPage(
      key: 'get_involved',
      title: 'Get Involved',
      route: '/get_involved',
      subtitle: 'Jobs, career resources, and organizations',
      icon: Icons.groups_outlined,
    ),
  ];

  static SavedPage? fromKey(String key) {
    for (final page in all) {
      if (page.key == key) return page;
    }
    return null;
  }
}

class SavedPages {
  static final _client = Supabase.instance.client;

  static Future<Set<String>> loadKeys(String userId) async {
    final rows = await _client
        .from('saved_pages')
        .select('page_key')
        .eq('user_id', userId)
        .order('created_at', ascending: false);
    return rows.map((row) => row['page_key'] as String).toSet();
  }

  static Future<bool> contains(String userId, String pageKey) async {
    final row = await _client
        .from('saved_pages')
        .select('page_key')
        .eq('user_id', userId)
        .eq('page_key', pageKey)
        .maybeSingle();
    return row != null;
  }

  static Future<void> setSaved({
    required String userId,
    required String pageKey,
    required bool saved,
  }) async {
    if (saved) {
      await _client.from('saved_pages').insert({
        'user_id': userId,
        'page_key': pageKey,
      });
    } else {
      await _client
          .from('saved_pages')
          .delete()
          .eq('user_id', userId)
          .eq('page_key', pageKey);
    }
  }
}

class SavedPageButton extends StatefulWidget {
  const SavedPageButton({required this.pageKey, super.key});

  final String pageKey;

  @override
  State<SavedPageButton> createState() => _SavedPageButtonState();
}

class _SavedPageButtonState extends State<SavedPageButton> {
  bool _isSaved = false;
  bool _isLoading = true;
  bool _isUpdating = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadSavedState();
  }

  Future<void> _loadSavedState() async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error = 'Sign in to save pages.';
      });
      return;
    }

    try {
      final isSaved = await SavedPages.contains(user.id, widget.pageKey);
      if (!mounted) return;
      setState(() {
        _isSaved = isSaved;
        _isLoading = false;
        _error = null;
      });
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error = 'Could not load saved status: $error';
      });
    }
  }

  Future<void> _toggleSaved() async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) {
      _showMessage('Sign in to save pages.');
      return;
    }

    final nextSavedState = !_isSaved;
    setState(() => _isUpdating = true);
    try {
      await SavedPages.setSaved(
        userId: user.id,
        pageKey: widget.pageKey,
        saved: nextSavedState,
      );
      if (!mounted) return;
      setState(() {
        _isSaved = nextSavedState;
        _error = null;
      });
      _showMessage(nextSavedState ? 'Page saved.' : 'Page removed from Saved.');
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() => _error = 'Could not update saved page: $error');
      _showMessage(_error!);
    } finally {
      if (mounted) setState(() => _isUpdating = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading || _error != null) {
      return IconButton(
        tooltip: _error ?? 'Loading saved status',
        onPressed: _error == null ? null : _loadSavedState,
        icon: _error == null
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.bookmark_border),
      );
    }

    return IconButton(
      tooltip: _isSaved ? 'Remove from Saved' : 'Save page',
      onPressed: _isUpdating ? null : _toggleSaved,
      icon: Icon(
        _isSaved ? Icons.bookmark : Icons.bookmark_border,
        color: const Color(0xFF110C26),
      ),
    );
  }
}
