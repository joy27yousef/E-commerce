class AppEndpoint {
  static String baseUrl =
      'https://store-staging.alreemsmartkids.com/api/v1/app';
  static String storage = 'https://store-staging.alreemsmartkids.com';
  //auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  //homepage
  //category
  static const String category = '/home/categories';
  static const String adSlider = '/home/ads';
  //brands
  static const String brands = '/home/brands';
  //Paginated Products
  static const String products = '/home/products';
}

class ApiKey {
  // Response
  static String accessToken = 'access_token';
  static String status = 'status';
  static String messages = 'messages';
  static String code = 'code';
  static String data = 'data';
  static String id = 'id';
  //auth
  static String email = 'email';
  static String userName = 'user_name';
  static String userId = 'user_id';
  static String name = 'name';
  static String identifier = 'identifier';
  static String password = 'password';
  static String expiresAt = 'expires_at';
  //category
  static String categoryId = 'category_id';
  static String title = 'title';
  static String logo = 'logo';
  static String viewStatus = 'view_status';
  static String level = 'level';
  static String childs = 'childs';

  //home ad slider
  static String mediaPath = 'media_path';
  static String mimeType = 'mime_type';
  static String originalExtension = 'original_extension';
  static String mediaSize = 'media_size';
  static String desc = 'desc';
  static String adId = 'ad_id';
  static String url = 'url';
}

class GeneralKey {
  static String token = 'token';
  static String userId = 'userId';
}
