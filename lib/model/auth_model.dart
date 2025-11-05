class AuthModel {
  final bool encrypted;
  final AuthData data;

  AuthModel({
    required this.encrypted,
    required this.data,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      encrypted: json['encrypted'] ?? false,
      data: AuthData.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() => {
        'encrypted': encrypted,
        'data': data.toJson(),
      };
}

class AuthData {
  final String token;
  final User user;

  AuthData({
    required this.token,
    required this.user,
  });

  factory AuthData.fromJson(Map<String, dynamic> json) {
    return AuthData(
      token: json['token'] ?? '',
      user: User.fromJson(json['user']),
    );
  }

  Map<String, dynamic> toJson() => {
        'token': token,
        'user': user.toJson(),
      };
}

class User {
  final String id;
  final String name;
  final String email;
  final String gender;
  final String phone;
  final String addressLane1;
  final String addressLane2;
  final String city;
  final String state;
  final String postalCode;
  final String country;
  final bool isOnline;
  final List<dynamic> blockedUsers;
  final String role;
  final bool isVerified;
  final bool isDeleted;
  final String deletedMessage;
  final bool isDisabled;
  final String createdAt;
  final String updatedAt;
  final int v;
  final String lastSeen;
  final String profile;
  final String deletedTime;
  final String plan;
  final String previousPlan;
  final String createdForTTL;
  final List<PaymentHistory> paymentHistory;
  final String referralCode;
  final String planEndDate;
  final List<String> fcmTokens;
  final Location location;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.gender,
    required this.phone,
    required this.addressLane1,
    required this.addressLane2,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
    required this.isOnline,
    required this.blockedUsers,
    required this.role,
    required this.isVerified,
    required this.isDeleted,
    required this.deletedMessage,
    required this.isDisabled,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.lastSeen,
    required this.profile,
    required this.deletedTime,
    required this.plan,
    required this.previousPlan,
    required this.createdForTTL,
    required this.paymentHistory,
    required this.referralCode,
    required this.planEndDate,
    required this.fcmTokens,
    required this.location,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      gender: json['gender'] ?? '',
      phone: json['phone'] ?? '',
      addressLane1: json['addressLane1'] ?? '',
      addressLane2: json['addressLane2'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      postalCode: json['postalCode'] ?? '',
      country: json['country'] ?? '',
      isOnline: json['isOnline'] ?? false,
      blockedUsers: List<dynamic>.from(json['blockedUsers'] ?? []),
      role: json['role'] ?? '',
      isVerified: json['isVerified'] ?? false,
      isDeleted: json['isDeleted'] ?? false,
      deletedMessage: json['deletedMessage'] ?? '',
      isDisabled: json['isDisabled'] ?? false,
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      v: json['__v'] ?? 0,
      lastSeen: json['lastSeen'] ?? '',
      profile: json['profile'] ?? '',
      deletedTime: json['deletedTime'] ?? '',
      plan: json['plan'] ?? '',
      previousPlan: json['previousPlan'] ?? '',
      createdForTTL: json['createdForTTL'] ?? '',
      paymentHistory: (json['paymentHistory'] as List<dynamic>?)
              ?.map((e) => PaymentHistory.fromJson(e))
              .toList() ??
          [],
      referralCode: json['referralCode'] ?? '',
      planEndDate: json['planEndDate'] ?? '',
      fcmTokens: List<String>.from(json['fcmTokens'] ?? []),
      location: Location.fromJson(json['location'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'name': name,
        'email': email,
        'gender': gender,
        'phone': phone,
        'addressLane1': addressLane1,
        'addressLane2': addressLane2,
        'city': city,
        'state': state,
        'postalCode': postalCode,
        'country': country,
        'isOnline': isOnline,
        'blockedUsers': blockedUsers,
        'role': role,
        'isVerified': isVerified,
        'isDeleted': isDeleted,
        'deletedMessage': deletedMessage,
        'isDisabled': isDisabled,
        'createdAt': createdAt,
        'updatedAt': updatedAt,
        '__v': v,
        'lastSeen': lastSeen,
        'profile': profile,
        'deletedTime': deletedTime,
        'plan': plan,
        'previousPlan': previousPlan,
        'createdForTTL': createdForTTL,
        'paymentHistory': paymentHistory.map((e) => e.toJson()).toList(),
        'referralCode': referralCode,
        'planEndDate': planEndDate,
        'fcmTokens': fcmTokens,
        'location': location.toJson(),
      };
}

class Location {
  final double latitude;
  final double longitude;

  Location({
    required this.latitude,
    required this.longitude,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'latitude': latitude,
        'longitude': longitude,
      };
}

class PaymentHistory {
  final String orderId;
  final int amount;
  final String currency;
  final String status;
  final PaymentMethod method;
  final String paidAt;
  final String id;

  PaymentHistory({
    required this.orderId,
    required this.amount,
    required this.currency,
    required this.status,
    required this.method,
    required this.paidAt,
    required this.id,
  });

  factory PaymentHistory.fromJson(Map<String, dynamic> json) {
    return PaymentHistory(
      orderId: json['orderId'] ?? '',
      amount: json['amount'] ?? 0,
      currency: json['currency'] ?? '',
      status: json['status'] ?? '',
      method: PaymentMethod.fromJson(json['method'] ?? {}),
      paidAt: json['paidAt'] ?? '',
      id: json['_id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'orderId': orderId,
        'amount': amount,
        'currency': currency,
        'status': status,
        'method': method.toJson(),
        'paidAt': paidAt,
        '_id': id,
      };
}

class PaymentMethod {
  final Upi? upi;

  PaymentMethod({this.upi});

  factory PaymentMethod.fromJson(Map<String, dynamic> json) {
    return PaymentMethod(
      upi: json['upi'] != null ? Upi.fromJson(json['upi']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'upi': upi?.toJson(),
      };
}

class Upi {
  final String channel;
  final String upiId;

  Upi({
    required this.channel,
    required this.upiId,
  });

  factory Upi.fromJson(Map<String, dynamic> json) {
    return Upi(
      channel: json['channel'] ?? '',
      upiId: json['upi_id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'channel': channel,
        'upi_id': upiId,
      };
}
