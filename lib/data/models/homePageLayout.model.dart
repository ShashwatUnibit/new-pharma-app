import 'package:flutter/material.dart';

class HomePageLayoutModel {
  HomePageLayoutModel({String? status, String? message, List<HomePageLayoutData>? data}) {
    _status = status;
    _message = message;
    _data = data;
  }

  HomePageLayoutModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(HomePageLayoutData.fromJson(v));
      });
    }
  }
  String? _status;
  String? _message;
  List<HomePageLayoutData>? _data;

  String? get status => _status;
  String? get message => _message;
  List<HomePageLayoutData>? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class HomePageLayoutData {
  HomePageLayoutData({String? id, String? type, String? title, num? order, String? apiEndpoint, bool? viewAllButton, bool? status, ViewAllPageData? viewAllPageData, Future<Widget?>? cardFuture}) {
    _id = id;
    _type = type;
    _title = title;
    _order = order;
    _apiEndpoint = apiEndpoint;
    _viewAllButton = viewAllButton;
    _status = status;
    _viewAllPageData = viewAllPageData;
    _cardFuture = cardFuture;
  }

  HomePageLayoutData.fromJson(dynamic json) {
    _id = json['_id'];
    _type = json['type'];
    _title = json['title'];
    _order = json['order'];
    _apiEndpoint = json['apiEndpoint'];
    _viewAllButton = json['viewAllButton'];
    _status = json['status'];
    _viewAllPageData = json['viewAllPageData'] != null ? ViewAllPageData.fromJson(json['viewAllPageData']) : null;
  }
  String? _id;
  String? _type;
  String? _title;
  num? _order;
  String? _apiEndpoint;
  bool? _viewAllButton;
  bool? _status;
  ViewAllPageData? _viewAllPageData;
  Future<Widget?>? _cardFuture;

  String? get id => _id;
  String? get type => _type;
  String? get title => _title;
  num? get order => _order;
  String? get apiEndpoint => _apiEndpoint;
  bool? get viewAllButton => _viewAllButton;
  bool? get status => _status;
  ViewAllPageData? get viewAllPageData => _viewAllPageData;
  Future<Widget?>? get cardFuture => _cardFuture;

  set setCardFuture(Future<Widget?> future) => _cardFuture = future;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['type'] = _type;
    map['title'] = _title;
    map['order'] = _order;
    map['apiEndpoint'] = _apiEndpoint;
    map['viewAllButton'] = _viewAllButton;
    map['status'] = _status;
    if (_viewAllPageData != null) {
      map['viewAllPageData'] = _viewAllPageData?.toJson();
    }
    return map;
  }
}

class ViewAllPageData {
  String? cardType;
  String? value;

  ViewAllPageData({this.cardType, this.value});

  factory ViewAllPageData.fromJson(Map<String, dynamic> json) {
    return ViewAllPageData(cardType: json['cardType'], value: json['value']);
  }

  Map<String, dynamic> toJson() {
    return {'cardType': cardType, 'value': value};
  }
}
