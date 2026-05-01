class TripResponse {
  int? pageNumber;
  List<TripData> data = []; // Initialized to empty list
  bool? hasNextPage;
  int? totalPages;
  bool? hasPreviousPage;
  int? pageSize;
  String? message;
  int? totalCount;
  int? status;

  TripResponse({
    this.pageNumber,
    this.data = const [],
    this.hasNextPage,
    this.totalPages,
    this.hasPreviousPage,
    this.pageSize,
    this.message,
    this.totalCount,
    this.status,
  });

  TripResponse.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    if (json['data'] != null) {
      data = <TripData>[];
      json['data'].forEach((v) {
        data.add(TripData.fromJson(v));
      });
    }
    hasNextPage = json['hasNextPage'];
    totalPages = json['totalPages'];
    hasPreviousPage = json['hasPreviousPage'];
    pageSize = json['pageSize'];
    message = json['message'];
    totalCount = json['totalCount'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['pageNumber'] = pageNumber;
    json['data'] = data.map((v) => v.toJson()).toList();
    json['hasNextPage'] = hasNextPage;
    json['totalPages'] = totalPages;
    json['hasPreviousPage'] = hasPreviousPage;
    json['pageSize'] = pageSize;
    json['message'] = message;
    json['totalCount'] = totalCount;
    json['status'] = status;
    return json;
  }
}

class TripData {
  String? uuid;
  String? name;
  Mall? mall;
  int? scheduledStartDate;
  int? scheduledEndDate;
  bool? active;
  String? cancellationReason;
  String? tripStatus;
  String? tripType;
  bool? canStartTrip;
  bool? canModifyTrip;
  List<String>? nextTripStatus;
  List<AgentTripParticipantDTOs>? agentTripParticipantDTOs;
  bool? canAddExpense;
  List<dynamic>? expenseList;

  TripData({
    this.uuid,
    this.name,
    this.mall,
    this.scheduledStartDate,
    this.scheduledEndDate,
    this.active,
    this.cancellationReason,
    this.tripStatus,
    this.tripType,
    this.canStartTrip,
    this.canModifyTrip,
    this.nextTripStatus,
    this.agentTripParticipantDTOs,
    this.canAddExpense,
    this.expenseList,
  });

  TripData.fromJson(Map<String, dynamic> json) {
    uuid = json['uuid'];
    name = json['name'];
    mall = json['mall'] != null ? Mall.fromJson(json['mall']) : null;
    scheduledStartDate = json['scheduledStartDate'];
    scheduledEndDate = json['scheduledEndDate'];
    active = json['active'];
    cancellationReason = json['cancellationReason'];
    tripStatus = json['tripStatus'];
    tripType = json['tripType'];
    canStartTrip = json['canStartTrip'];
    canModifyTrip = json['canModifyTrip'];
    nextTripStatus = json['nextTripStatus']?.cast<String>();
    if (json['agentTripParticipantDTOs'] != null) {
      agentTripParticipantDTOs = <AgentTripParticipantDTOs>[];
      json['agentTripParticipantDTOs'].forEach((v) {
        agentTripParticipantDTOs!.add(AgentTripParticipantDTOs.fromJson(v));
      });
    }
    canAddExpense = json['canAddExpense'];
    if (json['expenseList'] != null) {
      expenseList = <dynamic>[];
      json['expenseList'].forEach((v) {
        expenseList!.add(v);
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['uuid'] = uuid;
    data['name'] = name;
    if (mall != null) {
      data['mall'] = mall!.toJson();
    }
    data['scheduledStartDate'] = scheduledStartDate;
    data['scheduledEndDate'] = scheduledEndDate;
    data['active'] = active;
    data['cancellationReason'] = cancellationReason;
    data['tripStatus'] = tripStatus;
    data['tripType'] = tripType;
    data['canStartTrip'] = canStartTrip;
    data['canModifyTrip'] = canModifyTrip;
    data['nextTripStatus'] = nextTripStatus;
    if (agentTripParticipantDTOs != null) {
      data['agentTripParticipantDTOs'] =
          agentTripParticipantDTOs!.map((v) => v.toJson()).toList();
    }
    data['canAddExpense'] = canAddExpense;
    if (expenseList != null) {
      data['expenseList'] = expenseList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Mall {
  String? uuid;
  String? name;
  String? cityUuid;
  String? cityName;
  String? stateUuid;
  String? stateName;
  String? countryUuid;
  String? countryName;
  double? longitude;
  double? latitude;
  String? address;
  String? imageUrl;
  bool? active;

  Mall({
    this.uuid,
    this.name,
    this.cityUuid,
    this.cityName,
    this.stateUuid,
    this.stateName,
    this.countryUuid,
    this.countryName,
    this.longitude,
    this.latitude,
    this.address,
    this.imageUrl,
    this.active,
  });

  Mall.fromJson(Map<String, dynamic> json) {
    uuid = json['uuid'];
    name = json['name'];
    cityUuid = json['cityUuid'];
    cityName = json['cityName'];
    stateUuid = json['stateUuid'];
    stateName = json['stateName'];
    countryUuid = json['countryUuid'];
    countryName = json['countryName'];
    longitude = json['longitude']?.toDouble();
    latitude = json['latitude']?.toDouble();
    address = json['address'];
    imageUrl = json['imageUrl'];
    active = json['active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['uuid'] = uuid;
    data['name'] = name;
    data['cityUuid'] = cityUuid;
    data['cityName'] = cityName;
    data['stateUuid'] = stateUuid;
    data['stateName'] = stateName;
    data['countryUuid'] = countryUuid;
    data['countryName'] = countryName;
    data['longitude'] = longitude;
    data['latitude'] = latitude;
    data['address'] = address;
    data['imageUrl'] = imageUrl;
    data['active'] = active;
    return data;
  }
}

class AgentTripParticipantDTOs {
  String? uuid;
  List<AgentParticipantHistoryDTOs>? agentParticipantHistoryDTOs;
  String? agentProfileUuid;
  String? agentProfileName;
  String? agentProfileImageUrl;
  String? agentProfileEmail;
  String? agentProfileContactNumber;

  AgentTripParticipantDTOs({
    this.uuid,
    this.agentParticipantHistoryDTOs,
    this.agentProfileUuid,
    this.agentProfileName,
    this.agentProfileImageUrl,
    this.agentProfileEmail,
    this.agentProfileContactNumber,
  });

  AgentTripParticipantDTOs.fromJson(Map<String, dynamic> json) {
    uuid = json['uuid'];
    if (json['agentParticipantHistoryDTOs'] != null) {
      agentParticipantHistoryDTOs = <AgentParticipantHistoryDTOs>[];
      json['agentParticipantHistoryDTOs'].forEach((v) {
        agentParticipantHistoryDTOs!
            .add(AgentParticipantHistoryDTOs.fromJson(v));
      });
    }
    agentProfileUuid = json['agentProfileUuid'];
    agentProfileName = json['agentProfileName'];
    agentProfileImageUrl = json['agentProfileImageUrl'];
    agentProfileEmail = json['agentProfileEmail'];
    agentProfileContactNumber = json['agentProfileContactNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['uuid'] = uuid;
    if (agentParticipantHistoryDTOs != null) {
      data['agentParticipantHistoryDTOs'] =
          agentParticipantHistoryDTOs!.map((v) => v.toJson()).toList();
    }
    data['agentProfileUuid'] = agentProfileUuid;
    data['agentProfileName'] = agentProfileName;
    data['agentProfileImageUrl'] = agentProfileImageUrl;
    data['agentProfileEmail'] = agentProfileEmail;
    data['agentProfileContactNumber'] = agentProfileContactNumber;
    return data;
  }
}

class AgentParticipantHistoryDTOs {
  int? actualStartTime;
  int? actualEndTime;

  AgentParticipantHistoryDTOs({this.actualStartTime, this.actualEndTime});

  AgentParticipantHistoryDTOs.fromJson(Map<String, dynamic> json) {
    actualStartTime = json['actualStartTime'];
    actualEndTime = json['actualEndTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['actualStartTime'] = actualStartTime;
    data['actualEndTime'] = actualEndTime;
    return data;
  }
}
