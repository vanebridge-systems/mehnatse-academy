/// Runtime configuration is supplied at build time.
///
/// Example:
/// flutter run --dart-define=API_BASE_URL=https://api.example.com
/// Never commit production credentials, storage bucket secrets, or signing keys.
class ApiConfig {
  static const String baseUrl = String.fromEnvironment('API_BASE_URL');

  static const String register = '/auth/register.php';
  static const String login = '/auth/userlogin.php';
  static const String getcourse = '/getlistcourse.php';
  static const String paymnt_status = '/course/payment_status.php';
  static const String createOrderUrl = '$baseUrl/create_order.php';
  static const String coursedetailsUrl = '/course/course_details.php';
  static const String mycourselistUrl = '/course/my_courselist.php';
  static const String livekitUrl = '/livekit/token.php';
  static const String startEgressUrl = '/livekit/start_egress.php';
  static const String stopEgressUrl = '/livekit/stop_egress.php';

  static bool get isConfigured => baseUrl.startsWith('https://');
}
