import 'package:get/get.dart';

import 'package:mehnatse_product/models/course/Course.dart';
import 'package:mehnatse_product/models/course/CourseDetails.dart';
import 'package:mehnatse_product/models/course/LiveKitTokenResponse.dart';
import 'package:mehnatse_product/models/course/MyCourse.dart';
import 'package:mehnatse_product/models/course/StartEgressResponse.dart';
import 'package:mehnatse_product/repositories/CourseRepository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CourseController extends GetxController {

  final CourseRepository repository;

  CourseController({
    required this.repository,
  });

  // ============================================================
  // STATE
  // ============================================================

  final RxList<Course> courses =
      <Course>[].obs;

  final Rxn<CourseDetailsResponse>
  courseDetails =
  Rxn<CourseDetailsResponse>();

  final RxBool isLoading =
      false.obs;

  final RxBool isLoadingDetials =
      false.obs;

  final RxString errorMessage =
      "".obs;

  final RxString errordetailMessage =
      "".obs;


  // ============================================================
  // LIVEKIT STATE
  // ============================================================

  final Rxn<LiveKitTokenResponse>
  liveKitToken =
  Rxn<LiveKitTokenResponse>();

  final RxBool isLiveKitLoading =
      false.obs;

  final RxString liveKitError =
      "".obs;


  // ============================================================
  // EGRESS / RECORDING STATE
  // ============================================================

  final Rxn<StartEgressResponse>
  egressResponse =
  Rxn<StartEgressResponse>();

  final RxBool isRecordingLoading =
      false.obs;

  final RxBool isRecording = false.obs;

  final RxString egressError = "".obs;

  String? egressId;


  // ============================================================
  // GET COURSES
  // ============================================================

  Future<void> getCourses() async {

    try {

      errorMessage.value = "";

      final response =
      await repository.getCourses();

      /* diagnostic logging removed for security */

      if (response.success) {

        courses.value =
            response.data ?? [];

      } else {

        errorMessage.value =
            response.message;
      }

    } catch (e) {

      errorMessage.value =
      "Something went wrong";
    }
  }


  // ============================================================
  // MY COURSES
  // ============================================================

  final RxList<PurchaseCourses>myCourses = <PurchaseCourses>[].obs;


  Future<void> getMyCourses() async {

    try {

      final prefs =
      await SharedPreferences
          .getInstance();

      final userid =
      prefs.getString("user_id");

      if (userid == null ||
          userid.isEmpty) {

        errorMessage.value =
        "User ID not found";

        return;
      }

      final response =
      await repository.getMyCourselist(
        userId:
        int.parse(userid),
      );

      if (response.success &&
          response.data != null) {

        /* diagnostic logging removed for security */

        myCourses.clear();

        myCourses.value =
        response.data!.courses!;

      } else {

        myCourses.clear();

        errorMessage.value =
        response.message.isNotEmpty
            ? response.message
            : "No purchased courses found";
      }

    } catch (e) {

      /* diagnostic logging removed for security */

      myCourses.clear();

      errorMessage.value =
      "Something went wrong";

    } finally {

      isLoading.value =
      false;
    }
  }


  // ============================================================
  // REFRESH COURSES
  // ============================================================

  Future<void> refreshCourses() async {

    await getCourses();
  }


  // ============================================================
  // COURSE DETAILS
  // ============================================================

  Future<void> getCourseDetails({
    required int courseId,
    required int userId,
  }) async {

    try {

      isLoadingDetials.value =
      true;

      errordetailMessage.value =
      '';

      final response =
      await repository.getCourseDetails(
        courseId: courseId,
        userId: userId,
      );

      if (response.success &&
          response.data != null) {

        courseDetails.value =
            response.data;

      } else {
        errordetailMessage.value = response.message.isNotEmpty ? response.message : 'Course details not found';
      }

    } catch (e) {

      errordetailMessage.value = e.toString();

    } finally {

      isLoadingDetials.value =
      false;
    }
  }


  // ============================================================
  // GENERATE LIVEKIT TOKEN
  // ============================================================

  Future<void> generateLiveKitToken({
    required String roomName,
  }) async {

    try {

      isLiveKitLoading.value =
      true;

      liveKitError.value =
      "";

      liveKitToken.value =
      null;


      // ========================================================
      // GET USER ID
      // ========================================================

      final prefs =
      await SharedPreferences
          .getInstance();

      final userIdString =
      prefs.getString("user_id");

      if (userIdString == null ||
          userIdString.isEmpty) {

        liveKitError.value =
        "User ID not found";

        return;
      }


      final userId =
      int.tryParse(userIdString);

      if (userId == null) {

        liveKitError.value =
        "Invalid user ID";

        return;
      }


      // ========================================================
      // API
      // ========================================================

      final response =
      await repository.generateToken(
        userId: userId,
        roomName: roomName,
      );


      if (response.success &&
          response.data != null) {

        liveKitToken.value =
            response.data;


        /* diagnostic logging removed for security */

        /* diagnostic logging removed for security */

        /* diagnostic logging removed for security */

        /* diagnostic logging removed for security */

        /* diagnostic logging removed for security */

        /* diagnostic logging removed for security */

      } else {

        liveKitError.value =
        response.message.isNotEmpty
            ? response.message
            : "Unable to generate LiveKit token";
      }

    } catch (e) {

      /* diagnostic logging removed for security */

      liveKitError.value =
      "Something went wrong";

    } finally {

      isLiveKitLoading.value =
      false;
    }
  }


  // ============================================================
  // START RECORDING
  // ============================================================

  Future<bool> startRecording({
    required String roomName,
    required int userId,
    required int courseId,
    required int sectionId,
    required int lectureId,
    required String title,
  }) async {

    try {

      isRecordingLoading.value = true;

      egressError.value = "";

      // ========================================================
      // GET USER ID
      // ========================================================

      final prefs = await SharedPreferences.getInstance();

      final userIdString = prefs.getString("user_id");


      if (userIdString == null ||
          userIdString.isEmpty) {

        egressError.value =
        "User ID not found";

        return false;
      }


      final userId =
      int.tryParse(userIdString);


      if (userId == null) {

        egressError.value =
        "Invalid user ID";

        return false;
      }


      // ========================================================
      // START EGRESS API
      // ========================================================

      /* diagnostic logging removed for security */

      /* diagnostic logging removed for security */

      /* diagnostic logging removed for security */

      /* diagnostic logging removed for security */

      /* diagnostic logging removed for security */


      final response =
      await repository.startEgress(
        userId: userId,
        roomName: roomName,
        course_id: courseId.toString(),
        section_id: sectionId.toString(),
        lecture_id: lectureId.toString(),
        title: title,

      );




      // ========================================================
      // SUCCESS
      // ========================================================

      if (response.success &&
          response.data != null) {

        egressResponse.value =
            response.data;

        egressId =
            response.data!.egressId;

        isRecording.value =
        true;


        /* diagnostic logging removed for security */

        /* diagnostic logging removed for security */

        /* diagnostic logging removed for security */

        /* diagnostic logging removed for security */

        /* diagnostic logging removed for security */

        /* diagnostic logging removed for security */

        /* diagnostic logging removed for security */


        return true;
      }


      // ========================================================
      // API ERROR
      // ========================================================

      egressError.value =
      response.message.isNotEmpty
          ? response.message
          : "Unable to start recording";

      /* diagnostic logging removed for security */

      return false;

    } catch (e) {

      /* diagnostic logging removed for security */

      egressError.value =
          e.toString();

      return false;

    } finally {

      isRecordingLoading.value =
      false;
    }
  }


  // ============================================================
  // RESET RECORDING STATE
  // ============================================================

  void resetRecordingState() {

    egressResponse.value =
    null;

    egressId =
    null;

    isRecording.value =
    false;

    isRecordingLoading.value =
    false;

    egressError.value =
    "";
  }

// ============================================================
// STOP RECORDING
// ============================================================

  Future<bool> stopRecording() async {

    try {

      if (egressId == null || egressId!.isEmpty) {

        egressError.value = "Egress ID not found";

        return false;
      }

      isRecordingLoading.value = true;

      egressError.value = "";

      /* diagnostic logging removed for security */
      /* diagnostic logging removed for security */
      /* diagnostic logging removed for security */
      /* diagnostic logging removed for security */

      final response = await repository.stopEgress(
        egressId: egressId!,
      );

      if (response.success) {

        /* diagnostic logging removed for security */
        /* diagnostic logging removed for security */
        /* diagnostic logging removed for security */

        isRecording.value = false;

        egressId = null;

        egressResponse.value = null;

        return true;

      } else {

        egressError.value = response.message.isNotEmpty
            ? response.message
            : "Unable to stop recording";

        /* diagnostic logging removed for security */

        return false;
      }

    } catch (e) {

      egressError.value = e.toString();

      /* diagnostic logging removed for security */

      return false;

    } finally {

      isRecordingLoading.value = false;

    }
  }

}