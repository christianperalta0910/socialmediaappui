import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final TextEditingController _ctrl = TextEditingController();
  String? _imageUrl;
  bool _isPosting = false;

  final List<Map<String, dynamic>> _suggestions = [
    {'icon': Icons.wb_sunny_outlined, 'label': 'What\'s on your mind?'},
    {'icon': Icons.photo_camera_outlined, 'label': 'Share a photo'},
    {'icon': Icons.location_on_outlined, 'label': 'Check in somewhere'},
    {'icon': Icons.mood_outlined, 'label': 'How are you feeling?'},
  ];

  final List<String> _sampleImages = [
    'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=600',
    'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=600',
    'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?w=600',
    'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=600',
  ];

  void _post() async {
    if (_ctrl.text.trim().isEmpty && _imageUrl == null) return;
    setState(() => _isPosting = true);
    await Future.delayed(const Duration(milliseconds: 600));
    if (mounted) {
      Navigator.pop(context, {
        'content': _ctrl.text.trim(),
        'imageUrl': _imageUrl,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        backgroundColor: AppTheme.bgCard,
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel',
              style: TextStyle(color: Colors.white54, fontSize: 14)),
        ),
        leadingWidth: 80,
        title: const Text('Create Post'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _isPosting
                ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                    color: AppTheme.purpleLight, strokeWidth: 2))
                : GradientButton(
              label: 'Post',
              onTap: _post,
              borderRadius: 10,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Author row
            Row(
              children: [
                AvatarWidget(url: currentUser.avatarUrl, size: 48),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(currentUser.name,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 15)),
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppTheme.bgCardAlt,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.public_rounded,
                              color: AppTheme.purpleLight, size: 12),
                          SizedBox(width: 4),
                          Text('Everyone',
                              style: TextStyle(
                                  color: AppTheme.purpleLight,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Text input
            TextField(
              controller: _ctrl,
              maxLines: 5,
              minLines: 3,
              autofocus: true,
              style: const TextStyle(
                  color: Colors.white, fontSize: 16, height: 1.5),
              decoration: const InputDecoration(
                hintText: "What's happening?",
                hintStyle: TextStyle(color: Colors.white24, fontSize: 16),
                border: InputBorder.none,
                fillColor: Colors.transparent,
              ),
            ),

            // Image preview
            if (_imageUrl != null) ...[
              const SizedBox(height: 12),
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.network(_imageUrl!,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () => setState(() => _imageUrl = null),
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: const BoxDecoration(
                            color: Colors.black54,
                            shape: BoxShape.circle),
                        child: const Icon(Icons.close,
                            color: Colors.white, size: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ],

            const SizedBox(height: 24),

            // Quick actions
            const Text('Add to your post',
                style: TextStyle(
                    color: Colors.white54,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    letterSpacing: 0.5)),
            const SizedBox(height: 12),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _AddBtn(
                  icon: Icons.photo_library_outlined,
                  label: 'Photo',
                  color: const Color(0xFF22C55E),
                  onTap: () {
                    setState(() {
                      _imageUrl = _sampleImages[
                      DateTime.now().millisecond % _sampleImages.length];
                    });
                  },
                ),
                _AddBtn(
                  icon: Icons.location_on_outlined,
                  label: 'Location',
                  color: const Color(0xFFEF4444),
                  onTap: () {},
                ),
                _AddBtn(
                  icon: Icons.mood_outlined,
                  label: 'Feeling',
                  color: const Color(0xFFF59E0B),
                  onTap: () {},
                ),
                _AddBtn(
                  icon: Icons.tag_rounded,
                  label: 'Tag',
                  color: AppTheme.cyan,
                  onTap: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AddBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _AddBtn(
      {required this.icon,
        required this.label,
        required this.color,
        required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 6),
            Text(label,
                style: TextStyle(
                    color: color, fontWeight: FontWeight.w600, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}