import 'package:e_commerce_with_odoo/core/model/model.dart';

class Pagination with Model {
  int? _currentPage;
  int? _pageSize;
  int? _totalPages;
  int? _totalItems;

  Pagination({
    int? currentPage,
    int? pageSize,
    int? totalPages,
    int? totalItems,
  }) {
    _currentPage = currentPage;
    _pageSize = pageSize;
    _totalPages = totalPages;
    _totalItems = totalItems;
  }

  Pagination.fromJson(dynamic json) {
    _currentPage = intFromJson(json, 'current_page');
    _pageSize = intFromJson(json, 'page_size');
    _totalPages = intFromJson(json, 'total_pages');
    _totalItems = intFromJson(json, 'total_items');
  }

  int get currentPage => _currentPage ?? 0;

  int get pageSize => _pageSize ?? 0;

  int get totalPages => _totalPages ?? 0;

  int get totalItems => _totalItems ?? 0;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['current_page'] = _currentPage;
    map['page_size'] = _pageSize;
    map['total_pages'] = _totalPages;
    map['total_items'] = _totalItems;
    return map;
  }
}
