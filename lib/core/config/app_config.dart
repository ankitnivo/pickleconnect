class AppConfig {
  static const String appName = 'VERSYON PICKLECONNECT';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Professional pickleball community app';
  
  // API Configuration
  static const String baseUrl = 'https://api.pickleconnect.com/v1';
  static const String utprApiUrl = 'https://api.usapickleball.org';
  static const String duprApiUrl = 'https://api.dupr.com';
  
  // Feature Flags
  static const bool enableBiometric = true;
  static const bool enableSocialLogin = true;
  static const bool enablePushNotifications = true;
  static const bool enableOfflineMode = true;
  
  // Timeouts
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;
  static const int sendTimeout = 30000;
  
  // Security
  static const String jwtSecretKey = 'versyon_pickleball_jwt_secret';
  static const int tokenExpiryHours = 24;
  static const int refreshTokenExpiryDays = 30;
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Validation
  static const int minPasswordLength = 8;
  static const int maxMessageLength = 500;
  static const int maxGroupSize = 50;
  
  // Maps
  static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY';
  static const double defaultMapZoom = 14.0;
  static const double courtSearchRadius = 10.0; // km
  
  // Rating System
  static const double minRating = 1.0;
  static const double maxRating = 5.0;
  static const int ratingDecimalPlaces = 2;
}