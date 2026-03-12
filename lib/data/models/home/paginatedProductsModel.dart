import 'package:e_commerce/core/api/AppEndpoint.dart';

class PaginatedProductsModel {
  final bool status;
  final ProductsData data;
  final List<dynamic> messages;
  final int code;

  PaginatedProductsModel({
    required this.status,
    required this.data,
    required this.messages,
    required this.code,
  });

  factory PaginatedProductsModel.fromJson(Map<String, dynamic> json) {
    return PaginatedProductsModel(
      status: json[ApiKey.status],
      data: ProductsData.fromJson(json[ApiKey.data]),
      messages: json[ApiKey.messages] ?? [],
      code: json[ApiKey.code],
    );
  }
}

class ProductsData {
  final int currentPage;
  final List<Product> products;
  final String firstPageUrl;
  final int from;
  final int lastPage;
  final String lastPageUrl;
  final List<PageLink> links;
  final String? nextPageUrl;
  final String path;
  final int perPage;
  final String? prevPageUrl;
  final int to;
  final int total;

  ProductsData({
    required this.currentPage,
    required this.products,
    required this.firstPageUrl,
    required this.from,
    required this.lastPage,
    required this.lastPageUrl,
    required this.links,
    this.nextPageUrl,
    required this.path,
    required this.perPage,
    this.prevPageUrl,
    required this.to,
    required this.total,
  });

  factory ProductsData.fromJson(Map<String, dynamic> json) {
    return ProductsData(
      currentPage: json['current_page'],
      products: List<Product>.from(
        json['data'].map((x) => Product.fromJson(x)),
      ),
      firstPageUrl: json['first_page_url'],
      from: json['from'],
      lastPage: json['last_page'],
      lastPageUrl: json['last_page_url'],
      links: List<PageLink>.from(
        json['links'].map((x) => PageLink.fromJson(x)),
      ),
      nextPageUrl: json['next_page_url'],
      path: json['path'],
      perPage: json['per_page'],
      prevPageUrl: json['prev_page_url'],
      to: json['to'],
      total: json['total'],
    );
  }
}

class Product {
  final int productId;
  final String? tags;
  final String title;
  final String desc;
  final String originPrice;
  final int hasOffer;
  final String finalPrice;
  final int soldCount;
  final double rate;
  final String mediaPath;
  final int brandId;
  final int categoryId;
  final int storeId;
  final int featured;
  final int? offerId;
  final int quantity;
  final String classification;
  final int isReturnable;
  final int isReplaceable;
  final bool intoCart;
  final bool isFavorite;

  Product({
    required this.productId,
    this.tags,
    required this.title,
    required this.desc,
    required this.originPrice,
    required this.hasOffer,
    required this.finalPrice,
    required this.soldCount,
    required this.rate,
    required this.mediaPath,
    required this.brandId,
    required this.categoryId,
    required this.storeId,
    required this.featured,
    this.offerId,
    required this.quantity,
    required this.classification,
    required this.isReturnable,
    required this.isReplaceable,
    required this.intoCart,
    required this.isFavorite,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      productId: json['product_id'],
      tags: json['tags'],
      title: json['title'],
      desc: json['desc'],
      originPrice: json['origin_price'],
      hasOffer: json['has_offer'],
      finalPrice: json['final_price'],
      soldCount: json['sold_count'],
      rate: (json['rate'] as num).toDouble(),
      mediaPath: json['media_path'],
      brandId: json['brand_id'],
      categoryId: json['category_id'],
      storeId: json['store_id'],
      featured: json['featured'],
      offerId: json['offer_id'],
      quantity: json['quantity'],
      classification: json['classification'],
      isReturnable: json['is_returnable'],
      isReplaceable: json['is_replaceable'],
      intoCart: json['into_cart'],
      isFavorite: json['is_favorite'],
    );
  }
}

class PageLink {
  final String? url;
  final String label;
  final bool active;

  PageLink({this.url, required this.label, required this.active});

  factory PageLink.fromJson(Map<String, dynamic> json) {
    return PageLink(
      url: json['url'],
      label: json['label'],
      active: json['active'],
    );
  }
}
