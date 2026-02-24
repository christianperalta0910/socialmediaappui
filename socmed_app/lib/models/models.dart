class UserModel {
  final String id;
  final String name;
  final String username;
  final String avatarUrl;
  final bool isOnline;
  final bool hasStory;
  final String bio;
  final int followers;
  final int following;
  final int posts;

  const UserModel({
    required this.id,
    required this.name,
    required this.username,
    required this.avatarUrl,
    this.isOnline = false,
    this.hasStory = false,
    this.bio = '',
    this.followers = 0,
    this.following = 0,
    this.posts = 0,
  });
}

class PostModel {
  final String id;
  final UserModel author;
  final String content;
  final String? imageUrl;
  final int likes;
  final int comments;
  final int shares;
  final String timeAgo;
  final bool isLiked;
  final PostType type;

  const PostModel({
    required this.id,
    required this.author,
    required this.content,
    this.imageUrl,
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
    required this.timeAgo,
    this.isLiked = false,
    this.type = PostType.text,
  });
}

enum PostType { text, image, video, reel }

class StoryModel {
  final String id;
  final UserModel user;
  final String previewUrl;
  final bool isSeen;

  const StoryModel({
    required this.id,
    required this.user,
    required this.previewUrl,
    this.isSeen = false,
  });
}

// ── Sample Data ──────────────────────────────────────────────────────────────

const UserModel currentUser = UserModel(
  id: 'me',
  name: 'Alex Rivera',
  username: '@alexrivera',
  avatarUrl: 'https://i.pravatar.cc/150?img=8',
  isOnline: true,
  hasStory: false,
  bio: '🌍 Explorer | 📸 Photographer | ✨ Living the SocialLife',
  followers: 1204,
  following: 398,
  posts: 47,
);

final List<UserModel> sampleUsers = [
  const UserModel(id: '1', name: 'Jenny Wei',    username: '@jennywei',    avatarUrl: 'https://i.pravatar.cc/150?img=1', isOnline: true,  hasStory: true),
  const UserModel(id: '2', name: 'Roman Lee',    username: '@romanlee',    avatarUrl: 'https://i.pravatar.cc/150?img=3', isOnline: true,  hasStory: true),
  const UserModel(id: '3', name: 'Sofia Mills',  username: '@sofiamills',  avatarUrl: 'https://i.pravatar.cc/150?img=5', isOnline: false, hasStory: true),
  const UserModel(id: '4', name: 'Kai Tanaka',   username: '@kaitanaka',   avatarUrl: 'https://i.pravatar.cc/150?img=7', isOnline: true,  hasStory: false),
  const UserModel(id: '5', name: 'Leila Hassan', username: '@leilahassan', avatarUrl: 'https://i.pravatar.cc/150?img=9', isOnline: false, hasStory: true),
  const UserModel(id: '6', name: 'Marco Ruiz',   username: '@marcoruiz',   avatarUrl: 'https://i.pravatar.cc/150?img=11', isOnline: true, hasStory: false),
];

final List<PostModel> samplePosts = [
  PostModel(
    id: 'p1',
    author: sampleUsers[0],
    content: 'Golden hour never disappoints 🌅 Caught this shot on my evening walk. Nature is the best photographer!',
    imageUrl: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=600',
    likes: 312,
    comments: 24,
    shares: 8,
    timeAgo: '2 min ago',
    isLiked: true,
    type: PostType.image,
  ),
  PostModel(
    id: 'p2',
    author: sampleUsers[1],
    content: 'Just shipped a new feature at work 🚀 Sometimes the late nights are absolutely worth it. Who else codes till 2am?',
    likes: 89,
    comments: 15,
    shares: 3,
    timeAgo: '18 min ago',
    type: PostType.text,
  ),
  PostModel(
    id: 'p3',
    author: sampleUsers[2],
    content: 'Sunday brunch hits different when you make it yourself 🥑☕',
    imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=600',
    likes: 476,
    comments: 38,
    shares: 12,
    timeAgo: '1 hr ago',
    isLiked: false,
    type: PostType.image,
  ),
  PostModel(
    id: 'p4',
    author: sampleUsers[3],
    content: 'New city, new adventures! Tokyo never gets old 🗾 The lights, the food, the culture… unmatched.',
    imageUrl: 'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?w=600',
    likes: 921,
    comments: 74,
    shares: 29,
    timeAgo: '3 hrs ago',
    type: PostType.image,
  ),
  PostModel(
    id: 'p5',
    author: sampleUsers[4],
    content: 'Reading challenge update: 12 books down, 40 to go! 📚 Currently loving "Project Hail Mary" — anyone else read it?',
    likes: 134,
    comments: 42,
    shares: 7,
    timeAgo: '5 hrs ago',
    isLiked: true,
    type: PostType.text,
  ),
];

final List<PostModel> sampleReels = [
  PostModel(
    id: 'r1',
    author: sampleUsers[0],
    content: 'Morning routine ✨',
    imageUrl: 'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=400',
    likes: 4201,
    comments: 180,
    shares: 95,
    timeAgo: '1 day ago',
    type: PostType.reel,
  ),
  PostModel(
    id: 'r2',
    author: sampleUsers[1],
    content: 'City vibes 🌆',
    imageUrl: 'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df?w=400',
    likes: 7832,
    comments: 302,
    shares: 241,
    timeAgo: '2 days ago',
    type: PostType.reel,
  ),
  PostModel(
    id: 'r3',
    author: sampleUsers[2],
    content: 'Cooking magic 🍳',
    imageUrl: 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=400',
    likes: 3441,
    comments: 98,
    shares: 56,
    timeAgo: '3 days ago',
    type: PostType.reel,
  ),
  PostModel(
    id: 'r4',
    author: sampleUsers[3],
    content: 'Dance time 💃',
    imageUrl: 'https://images.unsplash.com/photo-1547153760-18fc86324498?w=400',
    likes: 11203,
    comments: 441,
    shares: 389,
    timeAgo: '4 days ago',
    type: PostType.reel,
  ),
];