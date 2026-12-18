import 'package:flutter/material.dart';

import 'package:mehnatse_product/pages/course/LiveChat.dart';
import 'package:get/get.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:mehnatse_product/controller/CourseControllerl.dart';
import 'package:mehnatse_product/repositories/CourseRepository.dart';



class LiveClassPage extends StatefulWidget {
  final String title;
  final String roomName;

  const LiveClassPage({
    super.key,
    required this.title,
    required this.roomName,
  });

  @override
  State<LiveClassPage> createState() => _LiveClassPageState();
}

class _LiveClassPageState extends State<LiveClassPage> {

  // ==========================================================
  // CONTROLLER
  // ==========================================================

  late CourseController viewModel;

  // ==========================================================
  // LIVEKIT ROOM
  // ==========================================================

  Room? room;

  bool isConnecting = true;
  bool isConnected = false;

  String errorMessage = "";

  @override
  void initState() {
    super.initState();

    viewModel = Get.put(
      CourseController(
        repository: CourseRepository(),
      ),
    );

    _connectToLiveKit();
  }

  // ==========================================================
  // CONNECT TO LIVEKIT
  // ==========================================================

  Future<void> _connectToLiveKit() async {

    try {

      setState(() {
        isConnecting = true;
        errorMessage = "";
      });

      // ======================================================
      // GET TOKEN FROM PHP
      // ======================================================

      await viewModel.generateLiveKitToken(
        roomName: widget.roomName,
      );

      // ======================================================
      // CHECK TOKEN
      // ======================================================

      final tokenData = viewModel.liveKitToken.value;

      if (tokenData == null) {

        throw Exception(
          viewModel.liveKitError.value.isNotEmpty ? viewModel.liveKitError.value : "LiveKit token not received",
        );
      }

      final token = tokenData.token;
      final liveKitUrl = tokenData.livekitUrl;

      if (token.isEmpty) {
        throw Exception("LiveKit token is empty");
      }

      if (liveKitUrl.isEmpty) {
        throw Exception("LiveKit URL is empty");
      }

      /* diagnostic logging removed for security */
      /* diagnostic logging removed for security */
      /* diagnostic logging removed for security */
      /* diagnostic logging removed for security */
      /* diagnostic logging removed for security */

      // ======================================================
      // CREATE ROOM
      // ======================================================

      final newRoom = Room(
        roomOptions: const RoomOptions(
          adaptiveStream: true,
          dynacast: true,
        ),
      );

      // ======================================================
      // CONNECT
      // ======================================================

      await newRoom.connect(
        liveKitUrl,
        token,
      );

      room = newRoom;

      // ======================================================
      // SUCCESS
      // ======================================================

      if (mounted) {

        setState(() {
          isConnecting = false;
          isConnected = true;
        });
      }

      /* diagnostic logging removed for security */
      /* diagnostic logging removed for security */
      /* diagnostic logging removed for security */
      /* diagnostic logging removed for security */

    } catch (e) {

      /* diagnostic logging removed for security */
      /* diagnostic logging removed for security */
      /* diagnostic logging removed for security */
      /* diagnostic logging removed for security */

      if (mounted) {
        setState(() {
          isConnecting = false;
          isConnected = false;
          errorMessage = e.toString();
        });
      }
    }
  }

  // ==========================================================
  // DISCONNECT
  // ==========================================================

  Future<void> _disconnect() async {

    try {

      if (room != null) {

        await room!.disconnect();

        await room!.dispose();

        room = null;
      }

    } catch (e) {

      /* diagnostic logging removed for security */
    }
  }

  @override
  void dispose() {

    _disconnect();

    super.dispose();
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xfff5f6f8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Text(
          widget.title,
          style: const TextStyle(
            fontWeight:
            FontWeight.w600,
          ),
        ),
        actions: [
          if (isConnected)
            Container(
              margin:
              const EdgeInsets.only(
                right: 15,
              ),

              alignment:
              Alignment.center,

              child: Row(
                children: [

                  Container(
                    width: 9,
                    height: 9,

                    decoration:
                    const BoxDecoration(
                      color: Colors.red,
                      shape:
                      BoxShape.circle,
                    ),
                  ),

                  const SizedBox(
                    width: 6,
                  ),

                  const Text(
                    "LIVE",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),

      body: LayoutBuilder(

        builder: (context, constraints) {

          final width = constraints.maxWidth;

          final isMobile = width < 700;

          final isTablet = width >= 700 && width < 1100;

          return SingleChildScrollView(

            padding: EdgeInsets.all(
              isMobile ? 10 : 20,
            ),

            child: Center(

              child: ConstrainedBox(

                constraints:
                const BoxConstraints(
                  maxWidth: 1400,
                ),

                child: isMobile

                    ? Column(
                  children: [

                    _buildLiveVideo(
                      isMobile,
                    ),

                    const SizedBox(
                      height: 16,
                    ),

                    // if (isConnected && room != null)
                    //   LiveChat(
                    //     room: room!,
                    //   )
                    // else
                    //   const SizedBox(
                    //     height: 600,
                    //     child: Center(
                    //       child: CircularProgressIndicator(),
                    //     ),
                    //   ),
                  ],
                )

                    : Row(

                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

                  children: [

                    Expanded(
                      flex: 7,

                      child:
                      _buildLiveVideo(
                        isMobile,
                      ),
                    ),

                    const SizedBox(
                      width: 18,
                    ),

                    // if (isConnected && room != null)
                    //   LiveChat(
                    //     room: room!,
                    //   )
                    // else
                    //   const SizedBox(
                    //     height: 600,
                    //     child: Center(
                    //       child: CircularProgressIndicator(),
                    //     ),
                    //   ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ==========================================================
  // LIVE VIDEO
  // ==========================================================

  Widget _buildLiveVideo(
      bool isMobile,
      ) {

    return Column(

      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        Container(

          width:
          double.infinity,

          decoration:
          BoxDecoration(

            color:
            Colors.black,

            borderRadius:
            BorderRadius.circular(
              isMobile ? 8 : 12,
            ),

            boxShadow: [

              BoxShadow(
                color:
                Colors.black
                    .withOpacity(.08),

                blurRadius: 10,

                offset:
                const Offset(0, 4),
              ),
            ],
          ),

          child: ClipRRect(

            borderRadius:
            BorderRadius.circular(
              isMobile ? 8 : 12,
            ),

            child: AspectRatio(

              aspectRatio:
              16 / 9,

              child:
              _buildVideoContent(),
            ),
          ),
        ),

        const SizedBox(
          height: 18,
        ),

        Text(

          widget.title,

          style: TextStyle(

            fontSize:
            isMobile ? 19 : 25,

            fontWeight:
            FontWeight.bold,

            color:
            const Color(
              0xff202124,
            ),
          ),
        ),

        const SizedBox(
          height: 15,
        ),

        _buildLiveInfo(),
      ],
    );
  }

  // ==========================================================
  // VIDEO CONTENT
  // ==========================================================

  Widget _buildVideoContent() {

    if (isConnecting) {

      return const Center(

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            CircularProgressIndicator(
              color: Colors.white,
            ),

            SizedBox(
              height: 15,
            ),

            Text(
              "Connecting to live class...",
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ],
        ),
      );
    }

    if (errorMessage.isNotEmpty) {

      return Center(

        child: Padding(

          padding:
          const EdgeInsets.all(20),

          child: Column(

            mainAxisAlignment:
            MainAxisAlignment.center,

            children: [

              const Icon(
                Icons.error_outline,
                color: Colors.red,
                size: 45,
              ),

              const SizedBox(
                height: 12,
              ),

              const Text(
                "Unable to join live class",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              Text(
                errorMessage,
                textAlign:
                TextAlign.center,

                style:
                const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),

              const SizedBox(
                height: 15,
              ),

              ElevatedButton(

                onPressed:
                _connectToLiveKit,

                child:
                const Text(
                  "Retry",
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (!isConnected ||
        room == null) {

      return const Center(

        child: Text(
          "Live class is not connected",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      );
    }

    // ========================================================
    // GET REMOTE PARTICIPANTS
    // ========================================================

    final participants =
    room!.remoteParticipants.values
        .toList();

    // ========================================================
    // FIND REMOTE VIDEO TRACK
    // ========================================================

    for (final participant
    in participants) {

      for (final publication
      in participant
          .videoTrackPublications) {

        final track =
            publication.track;

        if (track != null) {

          return VideoTrackRenderer(
            track,
          );
        }
      }
    }

    // ========================================================
    // TEACHER NOT PUBLISHING VIDEO
    // ========================================================

    return const Center(

      child: Column(

        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [

          Icon(
            Icons.videocam_off,
            color: Colors.white54,
            size: 55,
          ),

          SizedBox(
            height: 12,
          ),

          Text(
            "Waiting for teacher...",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // LIVE INFORMATION
  // ==========================================================

  Widget _buildLiveInfo() {

    return Container(

      width:
      double.infinity,

      padding:
      const EdgeInsets.all(16),

      decoration:
      BoxDecoration(

        color:
        Colors.white,

        borderRadius:
        BorderRadius.circular(12),

        border:
        Border.all(
          color:
          Colors.grey.shade200,
        ),
      ),

      child: Row(

        children: [

          Container(

            width: 10,
            height: 10,

            decoration:
            const BoxDecoration(

              color:
              Colors.red,

              shape:
              BoxShape.circle,
            ),
          ),

          const SizedBox(
            width: 8,
          ),

          const Text(

            'LIVE',

            style:
            TextStyle(

              color:
              Colors.red,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(
            width: 15,
          ),

          Text(
            'Room: ${widget.roomName}',

            style:
            const TextStyle(
              color:
              Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}