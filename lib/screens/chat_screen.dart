import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        backgroundColor: AppTheme.lightGrey,
        iconTheme: const IconThemeData(color: AppTheme.black),
        title: Row(
          children: [
            const CircleAvatar(
              radius: 16,
              backgroundColor: AppTheme.black,
              child: Icon(Icons.person, color: AppTheme.white, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Bapak Kos', style: TextStyle(color: AppTheme.black, fontSize: 16, fontWeight: FontWeight.bold)),
                Text('Sedang online', style: TextStyle(color: AppTheme.accentGrey, fontSize: 12)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                _buildMessageBubble(
                  context: context,
                  text: 'Assalamualaikum pak, mau nanya soal WiFi bulan ini.',
                  isMe: true,
                ),
                const SizedBox(height: 16),
                _buildMessageBubble(
                  context: context,
                  text: 'Walaikumsalam, iya Mas kenapa wifinya?',
                  isMe: false,
                ),
                const SizedBox(height: 16),
                _buildMessageBubble(
                  context: context,
                  text: 'Ini bukti PAP transfer WiFi ya pak.',
                  isMe: true,
                  hasImage: true,
                ),
              ],
            ),
          ),
          
          // Chat Input Area
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppTheme.lightGrey,
              border: Border(top: BorderSide(color: Colors.grey.withAlpha(50))),
            ),
            child: Row(
              children: [
                // Tombol Plus (Upload PAP)
                Container(
                  decoration: const BoxDecoration(
                    color: AppTheme.black,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.add, color: AppTheme.white),
                    onPressed: () {
                      _showPapMenu(context);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                // Input Text
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Ketik pesan...',
                      hintStyle: const TextStyle(color: Colors.black45),
                      filled: true,
                      fillColor: AppTheme.white,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Tombol Send
                IconButton(
                  icon: const Icon(Icons.send_rounded, color: AppTheme.black),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble({required BuildContext context, required String text, required bool isMe, bool hasImage = false}) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isMe ? AppTheme.black : AppTheme.lightGrey,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(20),
            topRight: const Radius.circular(20),
            bottomLeft: Radius.circular(isMe ? 20 : 0),
            bottomRight: Radius.circular(isMe ? 0 : 20),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hasImage) 
              Container(
                height: 150,
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(child: Icon(Icons.image, color: Colors.white54, size: 40)),
              ),
            Text(
              text,
              style: TextStyle(color: isMe ? AppTheme.white : AppTheme.black, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  void _showPapMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildPapOption(Icons.camera_alt, 'Kamera'),
            _buildPapOption(Icons.photo_library, 'Galeri'),
            _buildPapOption(Icons.insert_drive_file, 'Dokumen'),
          ],
        ),
      ),
    );
  }

  Widget _buildPapOption(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: AppTheme.lightGrey,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppTheme.black, size: 28),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
      ],
    );
  }
}
