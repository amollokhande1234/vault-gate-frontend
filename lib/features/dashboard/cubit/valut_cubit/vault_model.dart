class VaultModel {
  final String id;
  final String ownerId;
  final String title;
  final String? description;
  final List<VaultFile> files;
  final String vaultType;
  final String? unlockMethod;
  final String status;
  final bool isUnlocked;

  final DateTime unlockDate;
  final DateTime createdAt;
  final DateTime updatedAt;

  final AllowedLocation? allowedLocation;
  final Nominee? nominee;

  VaultModel({
    required this.id,
    required this.ownerId,
    required this.title,
    this.description,
    required this.files,
    required this.vaultType,
    this.unlockMethod,
    required this.status,
    required this.isUnlocked,
    required this.unlockDate,
    required this.createdAt,
    required this.updatedAt,
    this.allowedLocation,
    this.nominee,
  });

  bool get isLocked => status == 'locked';

  bool get isPublic => vaultType == 'public';

  Duration get timeUntilUnlock => unlockDate.difference(DateTime.now());

  factory VaultModel.fromJson(Map<String, dynamic>? json) {
    json ??= {};

    return VaultModel(
      id: json['_id']?.toString() ?? '',

      ownerId: json['ownerId']?.toString() ?? '',

      title: json['title']?.toString() ?? '',

      description: json['description']?.toString(),

      files: json['files'] is List
          ? (json['files'] as List)
                .where((e) => e != null)
                .map((e) => VaultFile.fromJson(Map<String, dynamic>.from(e)))
                .toList()
          : [],

      vaultType: json['vaultType']?.toString() ?? 'public',

      unlockMethod: json['unlockMethod']?.toString(),

      status: json['status']?.toString() ?? 'locked',

      isUnlocked: json['isUnlocked'] == true,

      unlockDate: _parseDate(json['unlockDate']),

      createdAt: _parseDate(json['createdAt']),

      updatedAt: _parseDate(json['updatedAt']),

      allowedLocation: json['allowedLocation'] != null
          ? AllowedLocation.fromJson(
              Map<String, dynamic>.from(json['allowedLocation']),
            )
          : null,

      nominee: json['nominee'] != null
          ? Nominee.fromJson(Map<String, dynamic>.from(json['nominee']))
          : null,
    );
  }

  static DateTime _parseDate(dynamic value) {
    if (value == null) {
      return DateTime.now();
    }

    return DateTime.tryParse(value.toString()) ?? DateTime.now();
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'ownerId': ownerId,
      'title': title,
      'description': description,
      'files': files.map((e) => e.toJson()).toList(),
      'vaultType': vaultType,
      'unlockMethod': unlockMethod,
      'status': status,
      'isUnlocked': isUnlocked,
      'unlockDate': unlockDate.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'allowedLocation': allowedLocation?.toJson(),
      'nominee': nominee?.toJson(),
    };
  }
}

class VaultFile {
  final String originalName;
  final String fileUrl;
  final String publicId;
  final String type;
  final int size;

  VaultFile({
    required this.originalName,
    required this.fileUrl,
    required this.publicId,
    required this.type,
    required this.size,
  });

  factory VaultFile.fromJson(Map<String, dynamic>? json) {
    json ??= {};

    return VaultFile(
      originalName: json['originalName']?.toString() ?? '',

      fileUrl: json['fileUrl']?.toString() ?? '',

      publicId: json['publicId']?.toString() ?? '',

      type: json['type']?.toString() ?? '',

      size: _toInt(json['size']),
    );
  }

  static int _toInt(dynamic value) {
    if (value == null) return 0;

    if (value is int) return value;

    return int.tryParse(value.toString()) ?? 0;
  }

  bool get isImage => type.startsWith('image/');

  Map<String, dynamic> toJson() {
    return {
      'originalName': originalName,
      'fileUrl': fileUrl,
      'publicId': publicId,
      'type': type,
      'size': size,
    };
  }
}

class AllowedLocation {
  final double latitude;
  final double longitude;
  final int radiusInMeters;

  AllowedLocation({
    required this.latitude,
    required this.longitude,
    required this.radiusInMeters,
  });

  factory AllowedLocation.fromJson(Map<String, dynamic>? json) {
    json ??= {};

    return AllowedLocation(
      latitude: _toDouble(json['latitude']),
      longitude: _toDouble(json['longitude']),
      radiusInMeters: _toInt(json['radiusInMeters']),
    );
  }

  static double _toDouble(dynamic value) {
    if (value == null) return 0.0;

    if (value is double) return value;

    if (value is int) return value.toDouble();

    return double.tryParse(value.toString()) ?? 0.0;
  }

  static int _toInt(dynamic value) {
    if (value == null) return 0;

    if (value is int) return value;

    return int.tryParse(value.toString()) ?? 0;
  }

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'radiusInMeters': radiusInMeters,
    };
  }
}

class Nominee {
  final String nomineeUserId;
  final DateTime? unlockDate;

  Nominee({required this.nomineeUserId, this.unlockDate});

  factory Nominee.fromJson(Map<String, dynamic>? json) {
    json ??= {};

    return Nominee(
      nomineeUserId: json['nomineeUserId']?.toString() ?? '',

      unlockDate: _parseDate(json['unlockDate']),
    );
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;

    return DateTime.tryParse(value.toString());
  }

  Map<String, dynamic> toJson() {
    return {
      'nomineeUserId': nomineeUserId,
      'unlockDate': unlockDate?.toIso8601String(),
    };
  }
}
