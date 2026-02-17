import 'package:flutter/material.dart';

class LikePage extends StatefulWidget {
  const LikePage({super.key});

  @override
  State<LikePage> createState() => _LikePageState();
}

class _LikePageState extends State<LikePage> {
  // Dummy investment ideas data
  final List<Map<String, dynamic>> _ideas = [
    {
      'title': 'Tesla Long-Term Investment',
      'category': 'Stocks',
      'likes': 12,
      'isLiked': false,
    },
    {
      'title': 'Bitcoin Halving Strategy',
      'category': 'Crypto',
      'likes': 25,
      'isLiked': true,
    },
    {
      'title': 'Rental Income Property',
      'category': 'Real Estate',
      'likes': 8,
      'isLiked': false,
    },
  ];

  void _toggleLike(int index) {
    setState(() {
      if (_ideas[index]['isLiked']) {
        _ideas[index]['likes']--;
      } else {
        _ideas[index]['likes']++;
      }
      _ideas[index]['isLiked'] = !_ideas[index]['isLiked'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Investment Ideas'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _ideas.length,
        itemBuilder: (context, index) {
          final idea = _ideas[index];
          return _ideaCard(idea, index);
        },
      ),
    );
  }

  Widget _ideaCard(Map<String, dynamic> idea, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              idea['title'],
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            // Category
            Text(
              idea['category'],
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 12),

            // Like row
            Row(
              children: [
                IconButton(
                  icon: Icon(
                    idea['isLiked']
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: idea['isLiked'] ? Colors.red : Colors.grey,
                  ),
                  onPressed: () => _toggleLike(index),
                ),
                Text(
                  '${idea['likes']} likes',
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  child: const Text('View Details'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
