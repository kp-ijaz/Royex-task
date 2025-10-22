class FilterModel {
  final String? keyword;
  final List<int>? categoryIds;
  final int? memberId;
  final List<String>? productSize;
  final int? priceFrom;
  final int? priceTo;
  final String? lang;
  final int? pageSize;
  final int? pageCount;
  final String? sort;

  FilterModel({
    this.keyword,
    this.categoryIds,
    this.memberId,
    this.productSize,
    this.priceFrom,
    this.priceTo,
    this.lang,
    this.pageSize,
    this.pageCount,
    this.sort,
  });

  Map<String, dynamic> toJson() => {
    "keyword": keyword ?? "",
    "CategoryIds": categoryIds ?? [0],
    "memberId": memberId ?? 0,
    "productSize": productSize ?? ["string"],
    "priceFrom": priceFrom ?? 0,
    "priceTo": priceTo ?? 0,
    "lang": lang ?? "string",
    "pageSize": pageSize ?? 0,
    "pageCount": pageCount ?? 0,
    "sort": sort ?? "",
  };
}
