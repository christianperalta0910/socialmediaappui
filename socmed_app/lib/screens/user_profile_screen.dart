import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';
import 'settings_screen.dart'; // 1. Import your new settings screen

class UserProfileScreen extends StatefulWidget {
  final UserModel? user; // 2. Made this nullable so main.dart doesn't crash

  const UserProfileScreen({super.key, this.user});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  bool _isFollowing = false;

  // 3. Fallback logic: If widget.user is null, use the first sample user
  late UserModel user = widget.user ?? sampleUsers[0];

  List<PostModel> get _userPosts =>
      samplePosts.where((p) => p.author.id == user.id).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: CustomScrollView(
        slivers: [
          // Header
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            stretch: true,
            backgroundColor: AppTheme.bgDark,
            // Back button only shows if we can pop (not on the main tab)
            leading: Navigator.canPop(context)
                ? IconButton(
              icon: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            )
                : null,
            actions: [
              // 4. ADDED SETTINGS BUTTON HERE
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.settings_outlined, color: Colors.white, size: 20),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SettingsScreen()),
                  );
                },
              ),
              const SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                        decoration: BoxDecoration(gradient: AppTheme.purpleGradient)),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppTheme.bgDark.withOpacity(0.9),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      AvatarWidget(
                          url: user.avatarUrl,
                          size: 72,
                          isOnline: user.isOnline,
                          hasStory: user.hasStory),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => setState(() => _isFollowing = !_isFollowing),
                                child: Container(
                                  height: 38,
                                  decoration: BoxDecoration(
                                    gradient: _isFollowing ? null : AppTheme.purpleGradient,
                                    color: _isFollowing ? AppTheme.bgCardAlt : null,
                                    borderRadius: BorderRadius.circular(12),
                                    border: _isFollowing
                                        ? Border.all(color: AppTheme.purple.withOpacity(0.4))
                                        : null,
                                  ),
                                  child: Center(
                                    child: Text(
                                      _isFollowing ? 'Following' : 'Edit Profile', // Changed for "Your" profile
                                      style: TextStyle(
                                        color: _isFollowing ? AppTheme.purpleLight : Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              height: 38,
                              width: 38,
                              decoration: BoxDecoration(
                                color: AppTheme.bgCardAlt,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppTheme.purple.withOpacity(0.3)),
                              ),
                              child: const Icon(Icons.share_outlined, // Changed to share for your profile
                                  color: AppTheme.purpleLight, size: 18),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  Text(user.name,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 22)),
                  Text(user.username,
                      style: const TextStyle(
                          color: AppTheme.purpleLight, fontSize: 14)),

                  if (user.bio.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(user.bio,
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 13, height: 1.4)),
                  ],

                  const SizedBox(height: 20),

                  // Stats Row
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    decoration: BoxDecoration(
                      color: AppTheme.bgCard,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppTheme.purple.withOpacity(0.1)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _Stat('Posts', '${user.posts}'),
                        _Divider(),
                        _Stat('Followers', _fmt(user.followers)),
                        _Divider(),
                        _Stat('Following', _fmt(user.following)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                  const Text('My Posts',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 18)),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),

          // Posts List
          _userPosts.isEmpty
              ? SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(40),
              child: Column(
                children: const [
                  Icon(Icons.photo_library_outlined, color: Colors.white24, size: 48),
                  SizedBox(height: 12),
                  Text('No posts yet', style: TextStyle(color: Colors.white38)),
                ],
              ),
            ),
          )
              : SliverList(
            delegate: SliverChildBuilderDelegate(
                  (ctx, i) => PostCard(post: _userPosts[i]),
              childCount: _userPosts.length,
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  String _fmt(int n) => n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}k' : '$n';
}

// Sub-widgets remain same but with minor style tweaks
class _Stat extends StatelessWidget {
  final String label;
  final String value;
  const _Stat(this.label, this.value);
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(value,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
      const SizedBox(height: 4),
      Text(label, style: const TextStyle(color: Colors.white38, fontSize: 12)),
    ],
  );
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    width: 1,
    height: 30,
    color: AppTheme.purple.withOpacity(0.2),
  );
}