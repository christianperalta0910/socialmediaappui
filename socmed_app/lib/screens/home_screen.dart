import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';
import 'create_post_screen.dart';
import 'user_profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  String _search = '';
  List<PostModel> _posts = List.from(samplePosts);

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<PostModel> get _filtered {
    if (_search.isEmpty) return _posts;
    return _posts
        .where((p) =>
    p.content.toLowerCase().contains(_search.toLowerCase()) ||
        p.author.name.toLowerCase().contains(_search.toLowerCase()))
        .toList();
  }

  void _addPost(String content, String? imageUrl) {
    setState(() {
      _posts.insert(
        0,
        PostModel(
          id: DateTime.now().toString(),
          author: currentUser,
          content: content,
          imageUrl: imageUrl,
          timeAgo: 'Just now',
          type: imageUrl != null ? PostType.image : PostType.text,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: SafeArea(
        child: NestedScrollView(
          headerSliverBuilder: (ctx, inner) => [
            SliverToBoxAdapter(child: _buildHeader()),
          ],
          body: CustomScrollView(
            slivers: [
              // 1. Stories Row
              SliverToBoxAdapter(child: _buildStoriesRow()),

              // 2. Main Post Feed Header
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16, 18, 16, 8),
                  child: Text(
                    'Your Feed',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 17,
                    ),
                  ),
                ),
              ),

              // 3. Posts List
              SliverList(
                delegate: SliverChildBuilderDelegate(
                      (ctx, i) => PostCard(
                    post: _filtered[i],
                    onAuthorTap: () => _openUserProfile(_filtered[i].author),
                  ),
                  childCount: _filtered.length,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: AppTheme.bgDark,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        children: [
          Row(
            children: [
              const Row(
                children: [
                  Text('Social',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 22)),
                  Text('Life',
                      style: TextStyle(
                          color: AppTheme.purpleLight,
                          fontWeight: FontWeight.w900,
                          fontSize: 22)),
                ],
              ),
              const Spacer(),
              _HeaderActionBtn(
                icon: Icons.add_box_outlined,
                onTap: _openCreatePost,
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _searchCtrl,
            onChanged: (v) => setState(() => _search = v),
            style: const TextStyle(color: Colors.white, fontSize: 14),
            decoration: InputDecoration(
              hintText: 'Search people or posts...',
              hintStyle: const TextStyle(color: Colors.white38),
              prefixIcon: const Icon(Icons.search_rounded,
                  color: AppTheme.purpleLight, size: 20),
              filled: true,
              fillColor: AppTheme.bgCard,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none),
              suffixIcon: _search.isNotEmpty
                  ? IconButton(
                icon: const Icon(Icons.clear,
                    color: Colors.white38, size: 18),
                onPressed: () {
                  _searchCtrl.clear();
                  setState(() => _search = '');
                },
              )
                  : null,
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildStoriesRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 4, 16, 12),
          child: Text('Discover',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 17)),
        ),
        SizedBox(
          height: 100,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: sampleUsers.length,
            separatorBuilder: (_, __) => const SizedBox(width: 15),
            itemBuilder: (ctx, i) {
              final user = sampleUsers[i];
              return GestureDetector(
                onTap: () => _openUserProfile(user),
                child: Column(
                  children: [
                    AvatarWidget(
                        url: user.avatarUrl,
                        size: 64,
                        isOnline: user.isOnline,
                        hasStory: user.hasStory),
                    const SizedBox(height: 8),
                    Text(user.name.split(' ').first,
                        style: TextStyle(
                            color:
                            user.isOnline ? Colors.white : Colors.white54,
                            fontSize: 11,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Divider(color: AppTheme.purple.withOpacity(0.1), height: 1),
      ],
    );
  }

  void _openCreatePost() async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(builder: (_) => const CreatePostScreen()),
    );
    if (result != null) {
      _addPost(result['content'] as String, result['imageUrl'] as String?);
    }
  }

  void _openUserProfile(UserModel user) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => UserProfileScreen(user: user)),
    );
  }
}

class _HeaderActionBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _HeaderActionBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppTheme.bgCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.purple.withOpacity(0.1)),
        ),
        child: Icon(icon, color: Colors.white, size: 24),
      ),
    );
  }
}