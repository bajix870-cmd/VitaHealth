import 'dart:async';

import 'package:flutter/material.dart';

class ConsultationRoomScreen extends StatefulWidget {
  const ConsultationRoomScreen({super.key});

  @override
  State<ConsultationRoomScreen> createState() => _ConsultationRoomScreenState();
}

class _ConsultationRoomScreenState extends State<ConsultationRoomScreen> {
  static const Color background = Color(0xFF0B1424);
  static const Color surface = Color(0xFF121D2F);
  static const Color teal = Color(0xFF16B8A6);
  static const Color muted = Color(0xFF8995A8);

  bool microphoneEnabled = true;
  bool cameraEnabled = true;
  bool speakerEnabled = true;

  int selectedTab = 0;
  int elapsedSeconds = 0;

  final TextEditingController messageController = TextEditingController();

  Timer? consultationTimer;

  final List<Map<String, String>> messages = [
    {
      'sender': 'Dr. Sarah Mansour',
      'message': 'Hello Ali, how are you feeling today?',
      'time': '05:30 PM',
    },
    {
      'sender': 'You',
      'message': 'I have been experiencing headaches.',
      'time': '05:31 PM',
    },
    {
      'sender': 'Dr. Sarah Mansour',
      'message': 'I understand. How long have you had these symptoms?',
      'time': '05:32 PM',
    },
  ];

  @override
  void initState() {
    super.initState();

    consultationTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          elapsedSeconds++;
        });
      }
    });
  }

  @override
  void dispose() {
    consultationTimer?.cancel();
    messageController.dispose();
    super.dispose();
  }

  String get formattedTime {
    final minutes = elapsedSeconds ~/ 60;
    final seconds = elapsedSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  void sendMessage() {
    final message = messageController.text.trim();

    if (message.isEmpty) return;

    setState(() {
      messages.add({
        'sender': 'You',
        'message': message,
        'time': formattedTime,
      });

      messageController.clear();
    });
  }

  void showNotice(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message), backgroundColor: surface));
  }

  void endConsultation() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: surface,
          title: const Text(
            'End Consultation?',
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            'Are you sure you want to leave this consultation room?',
            style: TextStyle(color: muted),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel', style: TextStyle(color: muted)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.maybePop(context);
              },
              child: const Text('End Call'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth >= 900) {
                    return Row(
                      children: [
                        Expanded(child: _buildVideoSection()),
                        SizedBox(width: 350, child: _buildSidePanel()),
                      ],
                    );
                  }

                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(height: 430, child: _buildVideoSection()),
                        SizedBox(height: 460, child: _buildSidePanel()),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TOP BAR

  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: const BoxDecoration(
        color: surface,
        border: Border(bottom: BorderSide(color: Color(0xFF263449))),
      ),
      child: Row(
        children: [
          const Icon(Icons.monitor_heart_outlined, color: teal, size: 28),
          const SizedBox(width: 10),

          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'VitaHealth',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'VIRTUAL HOSPITAL',
                style: TextStyle(color: muted, fontSize: 9, letterSpacing: 1.5),
              ),
            ],
          ),

          const Spacer(),

          const Icon(Icons.circle, color: teal, size: 9),
          const SizedBox(width: 7),

          const Text(
            'Live Consultation',
            style: TextStyle(color: Colors.white, fontSize: 13),
          ),

          const SizedBox(width: 24),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.timer_outlined, color: teal, size: 17),
                const SizedBox(width: 7),
                Text(
                  formattedTime,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 15),

          IconButton(
            onPressed: () {
              showNotice('Consultation settings');
            },
            icon: const Icon(Icons.settings_outlined, color: muted),
          ),
        ],
      ),
    );
  }

  // VIDEO SECTION

  Widget _buildVideoSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      color: background,
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFF263449)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: teal.withValues(alpha: 0.6),
                      width: 3,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: teal.withValues(alpha: 0.15),
                        blurRadius: 35,
                        spreadRadius: 8,
                      ),
                    ],
                  ),
                  child: const CircleAvatar(
                    radius: 65,
                    backgroundColor: Color(0xFF24364B),
                    child: Icon(Icons.person, color: Colors.white, size: 75),
                  ),
                ),

                const SizedBox(height: 22),

                const Text(
                  'Dr. Sarah Mansour',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 7),

                const Text(
                  'Cardiologist',
                  style: TextStyle(color: muted, fontSize: 14),
                ),

                const SizedBox(height: 18),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: teal.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.circle, color: teal, size: 8),
                      SizedBox(width: 7),
                      Text(
                        'Connected',
                        style: TextStyle(color: teal, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // PATIENT VIDEO PREVIEW
          Positioned(
            top: 15,
            right: 15,
            child: Container(
              width: 125,
              height: 105,
              decoration: BoxDecoration(
                color: const Color(0xFF263449),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF46566B)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundColor: Color(0xFF40536A),
                    child: Icon(Icons.person, color: Colors.white, size: 30),
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'Ali Mohammed',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                  if (!cameraEnabled)
                    const Icon(
                      Icons.videocam_off,
                      color: Colors.redAccent,
                      size: 13,
                    ),
                ],
              ),
            ),
          ),

          // CALL CONTROLS
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: _buildCallControls(),
          ),
        ],
      ),
    );
  }

  Widget _buildCallControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _controlButton(
          icon: microphoneEnabled ? Icons.mic : Icons.mic_off,
          label: 'Mic',
          isActive: microphoneEnabled,
          onPressed: () {
            setState(() {
              microphoneEnabled = !microphoneEnabled;
            });
          },
        ),

        const SizedBox(width: 12),

        _controlButton(
          icon: cameraEnabled ? Icons.videocam : Icons.videocam_off,
          label: 'Camera',
          isActive: cameraEnabled,
          onPressed: () {
            setState(() {
              cameraEnabled = !cameraEnabled;
            });
          },
        ),

        const SizedBox(width: 12),

        _controlButton(
          icon: Icons.screen_share_outlined,
          label: 'Share',
          onPressed: () {
            showNotice('Screen sharing is not connected yet.');
          },
        ),

        const SizedBox(width: 12),

        _controlButton(
          icon: speakerEnabled ? Icons.volume_up : Icons.volume_off,
          label: 'Speaker',
          isActive: speakerEnabled,
          onPressed: () {
            setState(() {
              speakerEnabled = !speakerEnabled;
            });
          },
        ),

        const SizedBox(width: 12),

        _controlButton(
          icon: Icons.call_end,
          label: 'End Call',
          backgroundColor: Colors.redAccent,
          onPressed: endConsultation,
        ),
      ],
    );
  }

  Widget _controlButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
    bool isActive = true,
    Color? backgroundColor,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color:
                  backgroundColor ??
                  (isActive
                      ? const Color(0xFF263449)
                      : Colors.redAccent.withValues(alpha: 0.2)),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.white, size: 21),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(color: muted, fontSize: 10)),
      ],
    );
  }

  // SIDE PANEL

  Widget _buildSidePanel() {
    return Container(
      decoration: const BoxDecoration(
        color: surface,
        border: Border(left: BorderSide(color: Color(0xFF263449))),
      ),
      child: Column(
        children: [
          _buildPanelTabs(),
          Expanded(
            child: IndexedStack(
              index: selectedTab,
              children: [_buildChatTab(), _buildFilesTab(), _buildNotesTab()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPanelTabs() {
    final tabs = [
      {'icon': Icons.chat_bubble_outline, 'title': 'Chat'},
      {'icon': Icons.folder_outlined, 'title': 'Files'},
      {'icon': Icons.notes, 'title': 'Notes'},
    ];

    return Row(
      children: List.generate(tabs.length, (index) {
        final isSelected = selectedTab == index;

        return Expanded(
          child: InkWell(
            onTap: () {
              setState(() {
                selectedTab = index;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isSelected ? teal : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    tabs[index]['icon'] as IconData,
                    color: isSelected ? teal : muted,
                    size: 20,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    tabs[index]['title'] as String,
                    style: TextStyle(
                      color: isSelected ? teal : muted,
                      fontSize: 12,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  // CHAT TAB

  Widget _buildChatTab() {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Text(
                'Consultation Chat',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              Spacer(),
              Icon(Icons.lock_outline, color: teal, size: 15),
              SizedBox(width: 5),
              Text('Private', style: TextStyle(color: muted, fontSize: 11)),
            ],
          ),
        ),

        const Divider(color: Color(0xFF263449), height: 1),

        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: messages.length,
            itemBuilder: (context, index) {
              final message = messages[index];
              final isMe = message['sender'] == 'You';

              return Align(
                alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 260),
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isMe ? teal.withValues(alpha: 0.17) : background,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isMe
                          ? teal.withValues(alpha: 0.3)
                          : const Color(0xFF263449),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        message['sender']!,
                        style: TextStyle(
                          color: isMe ? teal : Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        message['message']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Text(
                          message['time']!,
                          style: const TextStyle(color: muted, fontSize: 9),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        _buildMessageInput(),
      ],
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFF263449))),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: messageController,
              style: const TextStyle(color: Colors.white, fontSize: 12),
              decoration: InputDecoration(
                hintText: 'Type a message...',
                hintStyle: const TextStyle(color: muted, fontSize: 12),
                filled: true,
                fillColor: background,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
              onSubmitted: (_) => sendMessage(),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: sendMessage,
            style: IconButton.styleFrom(
              backgroundColor: teal,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            icon: const Icon(Icons.send, size: 18),
          ),
        ],
      ),
    );
  }

  // FILES TAB

  Widget _buildFilesTab() {
    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Shared Medical Files',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),

          const SizedBox(height: 18),

          _fileItem(
            icon: Icons.picture_as_pdf,
            name: 'Blood Test Results.pdf',
            details: 'Uploaded by you',
          ),

          _fileItem(
            icon: Icons.image_outlined,
            name: 'Medical Report.png',
            details: 'Shared by Dr. Sarah',
          ),

          const SizedBox(height: 20),

          OutlinedButton.icon(
            onPressed: () {
              showNotice('File upload is not connected yet.');
            },
            icon: const Icon(Icons.upload_file),
            label: const Text('Upload File'),
            style: OutlinedButton.styleFrom(
              foregroundColor: teal,
              side: const BorderSide(color: teal),
              minimumSize: const Size(double.infinity, 45),
            ),
          ),
        ],
      ),
    );
  }

  Widget _fileItem({
    required IconData icon,
    required String name,
    required String details,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF263449)),
      ),
      child: Row(
        children: [
          Icon(icon, color: teal, size: 25),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  details,
                  style: const TextStyle(color: muted, fontSize: 10),
                ),
              ],
            ),
          ),
          const Icon(Icons.download_outlined, color: muted, size: 19),
        ],
      ),
    );
  }

  // NOTES TAB

  Widget _buildNotesTab() {
    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Consultation Notes',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),

          const SizedBox(height: 15),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF263449)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Patient Information',
                  style: TextStyle(
                    color: teal,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Name: Ali Mohammed\n'
                  'Doctor: Dr. Sarah Mansour\n'
                  'Specialty: Cardiology\n'
                  'Consultation: Video Call',
                  style: TextStyle(color: muted, fontSize: 12, height: 1.8),
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'Private Notes',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: TextField(
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              style: const TextStyle(color: Colors.white, fontSize: 12),
              decoration: InputDecoration(
                hintText: 'Write your consultation notes...',
                hintStyle: const TextStyle(color: muted, fontSize: 12),
                filled: true,
                fillColor: background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFF263449)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
