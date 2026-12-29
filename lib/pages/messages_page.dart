import 'package:material_ui/material_ui.dart';

import '../app_routes.dart';
import '../widgets/bottom_navigation_widget.dart';

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  static const _conversations = [
    _Conversation(
      name: 'PrimePack Ltd',
      message: 'Your shipment is on the way. ETA is 3 PM today.',
      time: '10:42 AM',
      initials: 'P',
      unread: 2,
      color: Color(0xFFE5EDFF),
    ),
    _Conversation(
      name: 'AeroPlast Industries',
      message: 'We have sent the revised quotation for your review.',
      time: 'Yesterday',
      initials: 'A',
      unread: 1,
      color: Color(0xFFE1F4EF),
    ),
    _Conversation(
      name: 'Nordic Components',
      message: 'Thanks for confirming the delivery.',
      time: 'Dec 24',
      initials: 'N',
      unread: 0,
      color: Color(0xFFFFEEDC),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text('Messages'),
        actions: [
          IconButton(
            onPressed: () {},
            tooltip: 'Compose message',
            icon: const Icon(Icons.edit_square),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
        children: [
          const Text(
            'Supplier conversations',
            style: TextStyle(
              color: Color(0xFF182033),
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Keep your orders and supplier discussions in one place.',
            style: TextStyle(color: Color(0xFF6D7483)),
          ),
          const SizedBox(height: 12),
          ..._conversations.map(
            (conversation) => _ConversationTile(conversation: conversation),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationWidget(
        selectedIndex: 3,
        onTap: (index) => navigateToSection(context, index, 3),
      ),
    );
  }
}

class _Conversation {
  final String name;
  final String message;
  final String time;
  final String initials;
  final int unread;
  final Color color;

  const _Conversation({
    required this.name,
    required this.message,
    required this.time,
    required this.initials,
    required this.unread,
    required this.color,
  });
}

class _ConversationTile extends StatelessWidget {
  final _Conversation conversation;

  const _ConversationTile({required this.conversation});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(top: 8),
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Color(0xFFE6EAF1)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: conversation.color,
          child: Text(
            conversation.initials,
            style: const TextStyle(
              color: Color(0xFF123B8C),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          conversation.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            conversation.message,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              conversation.time,
              style: const TextStyle(color: Color(0xFF6D7483), fontSize: 11),
            ),
            if (conversation.unread > 0) ...[
              const SizedBox(height: 6),
              CircleAvatar(
                radius: 10,
                backgroundColor: const Color(0xFF2146B8),
                child: Text(
                  '${conversation.unread}',
                  style: const TextStyle(color: Colors.white, fontSize: 10),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
