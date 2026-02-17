import 'package:flutter/material.dart';

class ChatInvestors extends StatefulWidget {
  const ChatInvestors({super.key});

  @override
  State<ChatInvestors> createState() => _ChatInvestorsState();
}

class _ChatInvestorsState extends State<ChatInvestors> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, dynamic>> _messages = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: Colors.green,
              child: Icon(Icons.trending_up, size: 16, color: Colors.white),
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Investment Assistant',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Text(
                  'Online • Expert advice',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
                ),
              ],
            ),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.blue),
            onPressed: _showQuickActions,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: Colors.grey.shade200,
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Color(0xFFF8F9FA)],
          ),
        ),
        child: Column(
          children: [
            // Quick Action Chips
            _buildQuickActionChips(),
            
            // Messages List
            Expanded(
              child: _messages.isEmpty
                  ? _buildWelcomeState()
                  : NotificationListener<ScrollNotification>(
                      onNotification: (_) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          _scrollToBottom();
                        });
                        return true;
                      },
                      child: ListView.builder(
                        controller: _scrollController,
                        reverse: false,
                        itemCount: _messages.length,
                        padding: const EdgeInsets.all(16),
                        itemBuilder: (context, index) {
                          return _buildMessageBubble(_messages[index]);
                        },
                      ),
                    ),
            ),
            
            // Input Section
            _buildInputSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionChips() {
    final List<Map<String, String>> quickActions = [
      {'text': '💰 Portfolio', 'emoji': '💰'},
      {'text': '📈 Market News', 'emoji': '📈'},
      {'text': '💼 Investment Tips', 'emoji': '💼'},
      {'text': '📊 Risk Analysis', 'emoji': '📊'},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: quickActions.map((action) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => _sendQuickAction(action['text']!),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.blue.shade100, width: 1),
                ),
                child: Row(
                  children: [
                    Text(action['emoji']!),
                    const SizedBox(width: 6),
                    Text(
                      action['text']!,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.blue.shade800,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildWelcomeState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Colors.blue.shade100, Colors.green.shade100],
              ),
            ),
            child: const Icon(
              Icons.trending_up,
              size: 60,
              color: Colors.blue,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Welcome to Investment Assistant',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              'I can help you with portfolio analysis, market trends, and investment strategies.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildWelcomeChip('💹 Stock Analysis'),
              _buildWelcomeChip('📊 Portfolio Review'),
              _buildWelcomeChip('🌐 Market Trends'),
              _buildWelcomeChip('💎 Crypto Insights'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeChip(String text) {
    return GestureDetector(
      onTap: () => _sendMessage(text),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 14,
            color: Colors.blue.shade700,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildMessageBubble(Map<String, dynamic> message) {
    final bool isUser = message['isUser'];
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isUser)
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.trending_up, size: 18, color: Colors.white),
            ),
          if (!isUser) const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isUser ? Colors.blue : Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                    border: isUser ? null : Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        message['text'],
                        style: TextStyle(
                          fontSize: 15,
                          color: isUser ? Colors.white : Colors.black87,
                          height: 1.4,
                        ),
                      ),
                      if (message['additionalInfo'] != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isUser ? Colors.white.withOpacity(0.1) : Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              message['additionalInfo']!,
                              style: TextStyle(
                                fontSize: 13,
                                color: isUser ? Colors.white70 : Colors.blue.shade800,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Padding(
                  padding: EdgeInsets.only(left: isUser ? 0 : 8, right: isUser ? 8 : 0),
                  child: Text(
                    message['time'],
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (isUser) const SizedBox(width: 8),
          if (isUser)
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.blue.shade600,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.person, size: 18, color: Colors.white),
            ),
        ],
      ),
    );
  }

  Widget _buildInputSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.attach_file, color: Colors.blue),
            onPressed: _attachFile,
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        controller: _controller,
                        decoration: const InputDecoration(
                          hintText: 'Ask about investments...',
                          border: InputBorder.none,
                          hintStyle: TextStyle(color: Colors.grey),
                        ),
                        maxLines: 4,
                        minLines: 1,
                        onSubmitted: (_) => _sendMessage(),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(Icons.send, size: 20, color: Colors.white),
                    ),
                    onPressed: _sendMessage,
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.mic, color: Colors.blue),
            onPressed: _startVoiceInput,
          ),
        ],
      ),
    );
  }

  void _sendMessage([String? customText]) {
    final text = customText ?? _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add({
        'text': text,
        'isUser': true,
        'time': _getCurrentTime(),
      });
    });

    if (customText == null) {
      _controller.clear();
    }

    Future.delayed(const Duration(milliseconds: 500), () {
      _generateInvestmentResponse(text);
    });

    _scrollToBottom();
  }

  void _sendQuickAction(String text) {
    _sendMessage(text);
  }

  void _generateInvestmentResponse(String userMessage) {
    final msg = userMessage.toLowerCase();
    String response;
    String? additionalInfo;

    if (msg.contains('hi') || msg.contains('hello')) {
      response = "Hello! I'm your Investment Assistant. How can I help you with your financial goals today?";
      additionalInfo = "I can analyze portfolios, suggest strategies, and provide market insights.";
    } else if (msg.contains('portfolio') || msg.contains('investment')) {
      response = "Based on current market conditions, I recommend diversifying your portfolio.";
      additionalInfo = "Consider adding 30% tech stocks, 40% bonds, and 30% international funds.";
    } else if (msg.contains('market') || msg.contains('trend')) {
      response = "Market is showing bullish trends in tech sector. NASDAQ is up 2.5% this week.";
      additionalInfo = "Top performers: Tech (+3.2%), Healthcare (+1.8%), Renewable Energy (+2.1%)";
    } else if (msg.contains('stock') || msg.contains('share')) {
      response = "For long-term growth, consider blue-chip stocks with consistent dividends.";
      additionalInfo = "Recommended: AAPL, MSFT, GOOGL - All showing strong fundamentals";
    } else if (msg.contains('crypto') || msg.contains('bitcoin')) {
      response = "Cryptocurrency market is volatile. Consider allocating only 5-10% of portfolio.";
      additionalInfo = "Top cryptos: Bitcoin (BTC), Ethereum (ETH), Solana (SOL)";
    } else if (msg.contains('risk') || msg.contains('safe')) {
      response = "Risk assessment: Your current portfolio has moderate risk (6/10).";
      additionalInfo = "For lower risk, increase bond allocation to 50%";
    } else {
      response = "I can help you with:\n• Portfolio analysis\n• Investment strategies\n• Market trends\n• Risk assessment";
      additionalInfo = "Try asking about specific stocks, crypto, or portfolio review";
    }

    setState(() {
      _messages.add({
        'text': response,
        'additionalInfo': additionalInfo,
        'isUser': false,
        'time': _getCurrentTime(),
      });
    });

    _scrollToBottom();
  }

  String _getCurrentTime() {
    final now = DateTime.now();
    return '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _showQuickActions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Quick Actions',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _buildActionTile(Icons.pie_chart, 'Portfolio Analysis', 'Get detailed portfolio insights'),
            _buildActionTile(Icons.timeline, 'Market Report', 'Latest market trends'),
            _buildActionTile(Icons.security, 'Risk Assessment', 'Check your risk level'),
            _buildActionTile(Icons.lightbulb, 'Investment Tips', 'Daily investment tips'),
            const SizedBox(height: 20),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionTile(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.blue),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(subtitle, style: TextStyle(color: Colors.grey.shade600)),
      onTap: () {
        Navigator.pop(context);
        _sendMessage(title);
      },
    );
  }

  void _attachFile() {
    // Implementation for file attachment
  }

  void _startVoiceInput() {
    // Implementation for voice input
  }
}