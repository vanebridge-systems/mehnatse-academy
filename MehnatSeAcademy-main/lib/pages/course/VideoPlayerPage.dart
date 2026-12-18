import 'dart:async';

import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
class StudentCourseVideoPage extends StatefulWidget {
  final int lectureId;
  final String title;
  final String videoUrl;

  final String liveUrl;
  final String archiveUrl;
  final bool isLive;

  const StudentCourseVideoPage({
    super.key,
    required this.lectureId,
    required this.title,
    required this.videoUrl,
    required this.liveUrl,
    required this.archiveUrl,
    required this.isLive,
  });

  @override
  State<StudentCourseVideoPage> createState() =>
      _StudentCourseVideoPageState();
}
class _StudentCourseVideoPageState extends State<StudentCourseVideoPage> {
  bool isLiveMode = true;
  bool isSwitchingStream = false;
  late final Player player;
  late final VideoController videoController;

  final TextEditingController chatController =
  TextEditingController();

  final ScrollController chatScrollController =
  ScrollController();

  final List<ChatMessage> messages = [];

  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<Duration>? _durationSubscription;
  StreamSubscription<bool>? _playingSubscription;

  Duration position = Duration.zero;
  Duration duration = Duration.zero;

  bool isPlaying = false;
  bool isMuted = false;

  double playbackSpeed = 1.0;

  String selectedQuality = "Auto";

  bool showControls = true;

  Timer? controlsTimer;

  // @override
  // void initState() {
  //   super.initState();
  //
  //   player = Player(
  //     configuration: const PlayerConfiguration(
  //       title: "MehnatSe",
  //     ),
  //   );
  //
  //   videoController = VideoController(player);
  //
  //   _listenPlayer();
  //
  //   _openVideo();
  //
  //   _addDemoMessages();
  // }

  @override
  void initState() {
    super.initState();

    isLiveMode = widget.isLive;

    player = Player(
      configuration: const PlayerConfiguration(
        title: "MehnatSe",
      ),
    );

    videoController = VideoController(player);

    _listenPlayer();
    _openVideo();
    _addDemoMessages();
  }

  // Future<void> _openVideo() async {
  //   try {
  //     await player.open(
  //       Media(widget.videoUrl),
  //       play: true,
  //     );
  //
  //     await player.setRate(1.0);
  //
  //     if (mounted) {
  //       setState(() {
  //         isPlaying = true;
  //       });
  //     }
  //
  //     _startControlsTimer();
  //   } catch (e) {
  //     /* diagnostic logging removed for security */
  //   }
  // }
  Future<void> _openVideo() async {
    try {
      final url = isLiveMode
          ? widget.liveUrl
          : widget.archiveUrl;

      if (!url.startsWith('http')) {
        throw Exception("Valid video URL not found");
      }

      await player.open(
        Media(url),
        play: true,
      );

      await player.setRate(playbackSpeed);

      if (!mounted) return;

      setState(() {
        isPlaying = true;
        isSwitchingStream = false;
      });

      _startControlsTimer();
    } catch (e) {
      /* diagnostic logging removed for security */

      if (mounted) {
        setState(() {
          isSwitchingStream = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Video error: $e"),
          ),
        );
      }
    }
  }

  Future<void> _switchStream({required bool live}) async {
    if (isSwitchingStream) return;

    final targetUrl = live
        ? widget.liveUrl
        : widget.archiveUrl;

    if (!targetUrl.startsWith('http')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("This video is not available yet"),
        ),
      );
      return;
    }

    if (live == isLiveMode) return;

    setState(() {
      isSwitchingStream = true;
      isLiveMode = live;
      position = Duration.zero;
      duration = Duration.zero;
    });

    try {
      await player.stop();
      await _openVideo();
    } catch (e) {
      /* diagnostic logging removed for security */

      if (mounted) {
        setState(() {
          isSwitchingStream = false;
        });
      }
    }
  }
  void _listenPlayer() {
    _positionSubscription =
        player.stream.position.listen((value) {
          if (!mounted) return;

          setState(() {
            position = value;
          });
        });

    _durationSubscription =
        player.stream.duration.listen((value) {
          if (!mounted) return;

          setState(() {
            duration = value;
          });
        });

    _playingSubscription =
        player.stream.playing.listen((value) {
          if (!mounted) return;

          setState(() {
            isPlaying = value;
          });
        });
  }

// ============================================================
// DEMO CHAT
// ============================================================

  void _addDemoMessages() {
    messages.add(
      ChatMessage(
        sender: "Rahul",
        message: "Sir ye question ek baar explain kar dijiye.",
        isMe: false,
      ),
    );

    messages.add(
      ChatMessage(
        sender: "Teacher",
        message: "Bilkul, next example me explain karunga.",
        isMe: false,
      ),
    );
  }

// ============================================================
// PLAY / PAUSE
// ============================================================

  Future<void> _togglePlay() async {
    await player.playOrPause();

    _showControlsTemporarily();
  }

// ============================================================
// SEEK BACK
// ============================================================

  Future<void> _seekBack() async {
    final newPosition =
        position - const Duration(seconds: 10);

    await player.seek(
      newPosition < Duration.zero
          ? Duration.zero
          : newPosition,
    );

    _showControlsTemporarily();
  }

// ============================================================
// SEEK FORWARD
// ============================================================

  Future<void> _seekForward() async {
    final newPosition =
        position + const Duration(seconds: 10);

    final maxDuration = duration;

    await player.seek(
      newPosition > maxDuration
          ? maxDuration
          : newPosition,
    );

    _showControlsTemporarily();
  }

// ============================================================
// SEEK BAR
// ============================================================

  Future<void> _seek(double value) async {
    if (duration == Duration.zero) return;

    final newPosition = Duration(
      milliseconds:
      (duration.inMilliseconds * value).round(),
    );

    await player.seek(newPosition);
  }

// ============================================================
// SPEED
// ============================================================


  Future<void> _changeSpeed(double speed) async {
    try {
      await player.setRate(speed);

      if (!mounted) return;

      setState(() {
        playbackSpeed = speed;
      });

      _showControlsTemporarily();

      /* diagnostic logging removed for security */
    } catch (e) {
      /* diagnostic logging removed for security */
    }
  }


// ============================================================
// VOLUME
// ============================================================

  Future<void> _toggleMute() async {
    if (isMuted) {
      await player.setVolume(100);

      setState(() {
        isMuted = false;
      });
    } else {
      await player.setVolume(0);

      setState(() {
        isMuted = true;
      });
    }
  }

// ============================================================
// VOLUME SLIDER
// ============================================================

  Future<void> _setVolume(double value) async {
    await player.setVolume(value);

    if (mounted) {
      setState(() {
        isMuted = value == 0;
      });
    }
  }

// ============================================================
// CONTROLS TIMER
// ============================================================

  void _startControlsTimer() {
    controlsTimer?.cancel();

    setState(() {
      showControls = true;
    });

    controlsTimer = Timer(
      const Duration(seconds: 4),
          () {
        if (!mounted) return;

        setState(() {
          showControls = false;
        });
      },
    );
  }

  void _showControlsTemporarily() {
    controlsTimer?.cancel();

    if (!mounted) return;

    setState(() {
      showControls = true;
    });

    controlsTimer = Timer(
      const Duration(seconds: 4),
          () {
        if (!mounted) return;

        setState(() {
          showControls = false;
        });
      },
    );
  }



  void _sendMessage() {
    final text = chatController.text.trim();

    if (text.isEmpty) return;

    setState(() {
      messages.add(
        ChatMessage(
          sender: "You",
          message: text,
          isMe: true,
        ),
      );
    });

    chatController.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!chatScrollController.hasClients) return;

      chatScrollController.animateTo(
        chatScrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

// ============================================================
// FORMAT TIME
// ============================================================

  String _formatDuration(Duration value) {
    final hours = value.inHours;

    final minutes =
    value.inMinutes.remainder(60).toString().padLeft(2, '0');

    final seconds =
    value.inSeconds.remainder(60).toString().padLeft(2, '0');

    if (hours > 0) {
      return "$hours:$minutes:$seconds";
    }

    return "$minutes:$seconds";
  }

// ============================================================
// QUALITY
// ============================================================

  Future<void> _changeQuality(String quality) async {
    setState(() {
      selectedQuality = quality;
    });

/*
      IMPORTANT:

      master.m3u8 me multiple variants hone chahiye.

      Actual HLS quality switching ko hum next step me
      master playlist ke variants ke according connect karenge.

      Filhaal menu UI ready hai.
    */

    _showControlsTemporarily();
  }



  @override
  void dispose() {
    controlsTimer?.cancel();

    _positionSubscription?.cancel();
    _durationSubscription?.cancel();
    _playingSubscription?.cancel();

    chatController.dispose();
    chatScrollController.dispose();

    player.dispose();

    super.dispose();
  }

// ============================================================
// BUILD
// ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6f8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Text(
          widget.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 750) {
            return _buildMobile();
          }

          return _buildDesktop(constraints.maxWidth);
        },
      ),
    );
  }

// ============================================================
// DESKTOP
// ============================================================

  Widget _buildDesktop(double width) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableHeight = constraints.maxHeight;

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 1450,
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                height: availableHeight - 40,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: _buildVideoContent(),
                      ),
                    ),

                    const SizedBox(width: 18),

                    SizedBox(
                      width: width < 1000 ? 320 : 370,
                      height: availableHeight - 40,
                      child: _buildChat(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }


// ============================================================
// MOBILE
// ============================================================

  Widget _buildMobile() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          _buildVideoContent(),

          const SizedBox(height: 14),

          SizedBox(
            height: 480,
            child: _buildChat(),
          ),
        ],
      ),
    );
  }

// ============================================================
// VIDEO CONTENT
// ============================================================

  Widget _buildVideoContent() {
    return Column(
      children: [
        _buildPlayer(),

        const SizedBox(height: 14),

        _buildLectureInfo(),

        const SizedBox(height: 12),

        // _buildNavigation(),
      ],
    );
  }

// ============================================================
// VIDEO PLAYER
// ============================================================




  Widget _buildPlayer() {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: GestureDetector(
          onTap: _showControlsTemporarily,
          child: Container(
            color: Colors.black,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Video(
                  controller: videoController,
                  fit: BoxFit.contain,
                  controls: NoVideoControls,
                ),

                if (showControls)
                  _buildVideoOverlay(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVideoOverlay() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [
            0.0,
            0.25,
            0.7,
            1.0,
          ],
          colors: [
            Colors.black.withOpacity(0.65),
            Colors.transparent,
            Colors.transparent,
            Colors.black.withOpacity(0.85),
          ],
        ),
      ),
      child: Column(
        children: [
// TOP
          Padding(
            padding: const EdgeInsets.fromLTRB(
              14,
              12,
              14,
              0,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Text(
                    "RECORDED",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

// CENTER CONTROLS
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _playerButton(
                icon: Icons.replay_10,
                size: 35,
                onTap: _seekBack,
              ),

              const SizedBox(width: 30),

              Container(
                width: 58,
                height: 58,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  onPressed: _togglePlay,
                  icon: Icon(
                    isPlaying
                        ? Icons.pause
                        : Icons.play_arrow,
                    color: Colors.black,
                    size: 32,
                  ),
                ),
              ),

              const SizedBox(width: 30),

              _playerButton(
                icon: Icons.forward_10,
                size: 35,
                onTap: _seekForward,
              ),
            ],
          ),

          const Spacer(),

// BOTTOM CONTROLS
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 8,
            ),
            child: Column(
              children: [
// PROGRESS
                Row(
                  children: [
                    Text(
                      _formatDuration(position),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                      ),
                    ),

                    const SizedBox(width: 5),

                    Expanded(
                      child: SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 3,
                          thumbShape:
                          const RoundSliderThumbShape(
                            enabledThumbRadius: 5,
                          ),
                          overlayShape:
                          const RoundSliderOverlayShape(
                            overlayRadius: 10,
                          ),
                        ),
                        child: Slider(
                          value: duration.inMilliseconds == 0
                              ? 0
                              : (position.inMilliseconds /
                              duration.inMilliseconds)
                              .clamp(0.0, 1.0),
                          onChanged: (value) {
                            _seek(value);
                          },
                        ),
                      ),
                    ),

                    const SizedBox(width: 5),

                    Text(
                      _formatDuration(duration),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),

                Row(
                  children: [
                    IconButton(
                      onPressed: _togglePlay,
                      icon: Icon(
                        isPlaying
                            ? Icons.pause
                            : Icons.play_arrow,
                        color: Colors.white,
                      ),
                    ),

                    IconButton(
                      onPressed: _toggleMute,
                      icon: Icon(
                        isMuted
                            ? Icons.volume_off
                            : Icons.volume_up,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(
                      width: 90,
                      child: SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 3,
                          thumbShape:
                          const RoundSliderThumbShape(
                            enabledThumbRadius: 5,
                          ),
                        ),
                        child: Slider(
                          value: isMuted ? 0 : 100,
                          min: 0,
                          max: 100,
                          onChanged: _setVolume,
                        ),
                      ),
                    ),

                    const Spacer(),

                    _qualityMenu(),

                    const SizedBox(width: 5),

                    _speedMenu(),

                    const SizedBox(width: 5),

                    IconButton(
                      tooltip: "Fullscreen",
                      onPressed: _openFullscreen,
                      icon: const Icon(
                        Icons.fullscreen,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _openFullscreen() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          body: SafeArea(
            child: Stack(
              children: [
                Center(
                  child: Video(
                    controller: videoController,
                    fit: BoxFit.contain,
                    controls: NoVideoControls,
                  ),
                ),

                Positioned(
                  top: 10,
                  left: 10,
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.fullscreen_exit,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }





  Widget _playerButton({
    required IconData icon,
    required double size,
    required VoidCallback onTap,
  }) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(
        icon,
        color: Colors.white,
        size: size,
      ),
    );
  }

// ============================================================
// QUALITY MENU
// ============================================================

  Widget _qualityMenu() {
    return PopupMenuButton<String>(
      tooltip: "Quality",
      color: Colors.white,
      onSelected: _changeQuality,
      itemBuilder: (context) {
        return const [
          PopupMenuItem(
            value: "Auto",
            child: Text("Auto"),
          ),
          PopupMenuItem(
            value: "360p",
            child: Text("360p"),
          ),
          PopupMenuItem(
            value: "480p",
            child: Text("480p"),
          ),
          PopupMenuItem(
            value: "720p",
            child: Text("720p HD"),
          ),
          PopupMenuItem(
            value: "1080p",
            child: Text("1080p Full HD"),
          ),
        ];
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 7,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.4),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.settings,
              color: Colors.white,
              size: 17,
            ),
            const SizedBox(width: 4),
            Text(
              selectedQuality,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }




  Widget _speedMenu() {
    return PopupMenuButton<double>(
      tooltip: "Playback Speed",
      color: Colors.white,
      initialValue: playbackSpeed,
      onSelected: (speed) {
        _changeSpeed(speed);
      },
      itemBuilder: (context) {
        return [
          const PopupMenuItem(
            value: 0.5,
            child: Text("0.5x - Slow"),
          ),
          const PopupMenuItem(
            value: 0.75,
            child: Text("0.75x"),
          ),
          const PopupMenuItem(
            value: 1.0,
            child: Text("1.0x - Normal"),
          ),
          const PopupMenuItem(
            value: 1.25,
            child: Text("1.25x"),
          ),
          const PopupMenuItem(
            value: 1.5,
            child: Text("1.5x"),
          ),
          const PopupMenuItem(
            value: 1.75,
            child: Text("1.75x"),
          ),
          const PopupMenuItem(
            value: 2.0,
            child: Text("2.0x"),
          ),
        ];
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 9,
          vertical: 7,
        ),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.5),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.speed,
              color: Colors.white,
              size: 17,
            ),
            const SizedBox(width: 5),
            Text(
              "${playbackSpeed.toStringAsFixed(2).replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '')}x",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }


// ============================================================
// LECTURE INFO
// ============================================================

  Widget _buildLectureInfo() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "Lecture ${widget.lectureId}",
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }


// ============================================================
// CHAT
// ============================================================

  Widget _buildChat() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Column(
        children: [
// HEADER
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 13,
            ),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey.shade200,
                ),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: const Color(0xffeef2ff),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.chat_bubble_outline,
                    size: 20,
                  ),
                ),

                const SizedBox(width: 10),

                const Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Discussion",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        "Ask your doubt",
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                Text(
                  "${messages.length}",
                  style: TextStyle(
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),

// MESSAGES
          Expanded(
            child: messages.isEmpty
                ? const Center(
              child: Text(
                "No messages yet",
              ),
            )
                : ListView.builder(
              controller: chatScrollController,
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return _buildChatMessage(
                  messages[index],
                );
              },
            ),
          ),

// INPUT
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: Colors.grey.shade200,
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: chatController,
                    textInputAction:
                    TextInputAction.send,
                    onSubmitted: (_) {
                      _sendMessage();
                    },
                    decoration: InputDecoration(
                      hintText: "Type message...",
                      filled: true,
                      fillColor:
                      const Color(0xfff5f6f8),
                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(22),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding:
                      const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 11,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 6),

                Material(
                  color:
                  Theme.of(context).primaryColor,
                  shape: const CircleBorder(),
                  child: IconButton(
                    onPressed: _sendMessage,
                    icon: const Icon(
                      Icons.send,
                      color: Colors.white,
                      size: 19,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

// ============================================================
// CHAT MESSAGE
// ============================================================

  Widget _buildChatMessage(ChatMessage message) {
    return Align(
      alignment: message.isMe
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(
          maxWidth: 290,
        ),
        margin: const EdgeInsets.only(
          bottom: 10,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: message.isMe
              ? const Color(0xffe8f0fe)
              : const Color(0xfff1f3f4),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12),
            topRight: const Radius.circular(12),
            bottomLeft: Radius.circular(
              message.isMe ? 12 : 3,
            ),
            bottomRight: Radius.circular(
              message.isMe ? 3 : 12,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Text(
              message.isMe
                  ? "You"
                  : message.sender,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              message.message,
              style: const TextStyle(
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// CHAT MODEL
// ============================================================

class ChatMessage {
  final String sender;
  final String message;
  final bool isMe;

  ChatMessage({
    required this.sender,
    required this.message,
    required this.isMe,
  });
}





