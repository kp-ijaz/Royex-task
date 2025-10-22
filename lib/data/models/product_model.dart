enum ProductButtonType { auction, regular }

class ProductModel {
  final int? id;
  final String? title;
  final String? imageUrl;
  final double? currentPrice;
  final double? estimatePrice;
  final double? buyNowPrice;
  final int? bidsCount;
  final String? timeLeft;
  final bool? isFavorite;
  final ProductButtonType? buttonType;

  ProductModel({
    this.id,
    this.title,
    this.imageUrl,
    this.currentPrice,
    this.estimatePrice,
    this.buyNowPrice,
    this.bidsCount,
    this.timeLeft,
    this.isFavorite,
    this.buttonType,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title']?.toString(),
      imageUrl: json['imageUrl']?.toString(),
      currentPrice: json['currentPrice']?.toDouble(),
      estimatePrice: json['estimatePrice']?.toDouble(),
      buyNowPrice: json['buyNowPrice']?.toDouble(),
      bidsCount: json['bidsCount']?.toInt(),
      timeLeft: json['timeLeft']?.toString(),
      isFavorite: json['isFavorite'] ?? false,

      buttonType: (json['bidsCount'] != null || json['timeLeft'] != null)
          ? ProductButtonType.auction
          : ProductButtonType.regular,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'imageUrl': imageUrl,
      'currentPrice': currentPrice,
      'estimatePrice': estimatePrice,
      'buyNowPrice': buyNowPrice,
      'bidsCount': bidsCount,
      'timeLeft': timeLeft,
      'isFavorite': isFavorite,
    };
  }
}
