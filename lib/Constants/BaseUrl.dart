class BaseUrl {
  // static String url = "https://hubcare-node.codemeg.com/api/";
  // static String imageUrl = "https://hubcare-node.codemeg.com";
  // static String url = "http://192.168.1.15:3017/api/";
  // static String imageUrl = "http://192.168.1.15:3017";
  static String url = "http://192.168.100.32:3000/api/";
  static String imageUrl = "http://192.168.100.32:3000";

  static String googleUrl =
      "https://maps.googleapis.com/maps/api/place/nearbysearch/json?";

  /// --------------------------- Post -------------------------- ///

  static var signUp = "${url}signin";
  static var login = "${url}login";
  static var socialLogin = "${url}social-login";
  static var verifyOtp = "${url}verify-otp";
  static var sendOtp = "${url}send-otp";
  static var resendOtp = "${url}reset-password";
  static var updateProfile = "${url}update-provider-profile";
  static var forgotPassword = "${url}forgot-password";
  static var resetPassword = "${url}reset-password";
  static var changePassword = "${url}change-password";

  static var addStaff = "${url}worker/add-worker";
  static var updateStaff = "${url}worker/update-worker";
  static var createService = "${url}subCategory_service/create/";

  static String helpSupport = "${url}help_support/create";
  static var messagesSend = "${url}chat";
  static var cancelBooking = "${url}booking_service/cancel-booking";
  static var assignWorker = "${url}booking_service/assignWorker-multi-bookings";
  static var promoCodeOnOff = "${url}subCategory_service/toggle-promo/";

  /// --------------------------- Delete -------------------------- ///

  static var deleteStaff = "${url}worker/delete-worker";
  static var serviceDelete = "${url}subCategory_service/delete";

  /// --------------------------- PUT -------------------------- ///
  static String putApproveBookings = "${url}booking_service/approve-bookings";
  static String updateService = "${url}subCategory_service/update/";

  /// --------------------------- Get -------------------------- ///

  static String getProfile = "${url}get-user-profile?";
  static String getCategories = "${url}category/list?";
  static String getSubCategories = "${url}sub_category/category";
  static String getSelectedCategories = "${url}user-selected-category?";
  static String getProviderServices =
      "${url}subCategory_service/services/provider";
  static String getServiceDetail = "${url}subCategory_service/service";

  static String getAllStaff = "${url}worker/all-workers?";
  static String getStaffDetail = "${url}worker/worker-detail";

  static String getMessagesUserList = "${url}chat?";
  static String getMessages = "${url}chat/messages";
  static String getNotification = "${url}notification/all-notifications?";
  static String getProviderBookings =
      "${url}booking_service/provider-bookings?";
  static String getBookingsDetails =
      "${url}booking_service/user-booking-details/";
  static String getAllWorkers = "${url}worker/all-workers";
  static String getPrivacyPolicy = "${url}privacy_policy/policy";
}
