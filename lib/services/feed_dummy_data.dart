import '../models/feed_post_model.dart';

class FeedDummyData {
  static const List<FeedPostModel> posts = [
    FeedPostModel(
      id: 'P001',
      authorName: 'Ariana Shah',
      authorRole: 'Senior Mobile Architect at Cloudverse',
      timeAgo: '1h',
      content:
          'We are hiring Flutter engineers for our AI talent platform. Clean architecture and performance optimization experience is a plus.',
      likes: 128,
      comments: 22,
      reposts: 11,
    ),
    FeedPostModel(
      id: 'P002',
      authorName: 'HireX AI',
      authorRole: 'Promoted',
      timeAgo: '3h',
      content:
          'New: Skill Gap Analysis now maps missing skills to high-demand roles and curated learning tracks.',
      likes: 284,
      comments: 37,
      reposts: 59,
      isPromoted: true,
    ),
    FeedPostModel(
      id: 'P003',
      authorName: 'Marco Lin',
      authorRole: 'Engineering Manager | Hiring',
      timeAgo: '5h',
      content:
          'Interview tip: Structure answers with context, challenge, action, and measurable outcome.',
      likes: 96,
      comments: 14,
      reposts: 7,
    ),
    FeedPostModel(
      id: 'P004',
      authorName: 'Career Growth Daily',
      authorRole: 'Career Coaching',
      timeAgo: '8h',
      content:
          'Resume screening bots prioritize clarity and keywords. Keep achievements quantitative and easy to scan.',
      likes: 401,
      comments: 64,
      reposts: 142,
    ),
  ];

  static const List<Map<String, String>> connectionSuggestions = [
    {
      'name': 'Elena Park',
      'role': 'Product Designer at Meta',
      'mutual': '14 mutual connections',
    },
    {
      'name': 'Rahul Menon',
      'role': 'Senior Recruiter at Stripe',
      'mutual': '8 mutual connections',
    },
    {
      'name': 'Karla James',
      'role': 'CTO at TalentForge',
      'mutual': '21 mutual connections',
    },
  ];

  static const List<Map<String, String>> notifications = [
    {
      'title': 'New job match: Senior Flutter Engineer',
      'subtitle': 'Aurora Labs • 96% match score',
      'time': '12m',
    },
    {
      'title': 'Elena Park accepted your connection request',
      'subtitle': 'Say hi and start a conversation',
      'time': '2h',
    },
    {
      'title': 'Application viewed by BrightPath AI',
      'subtitle': 'AI Product Designer application status updated',
      'time': '4h',
    },
    {
      'title': 'Interview reminder tomorrow at 10:00 AM',
      'subtitle': 'Backend Engineer (Hiring Intelligence)',
      'time': '1d',
    },
  ];
}
