import 'dart:convert';

FetchTicketResponseModel fetchTicketResponseModelFromJson(String str) =>
    FetchTicketResponseModel.fromJson(json.decode(str));

String fetchTicketResponseModelToJson(FetchTicketResponseModel data) =>
    json.encode(data.toJson());

class FetchTicketResponseModel {
  List<dynamic>? listStatuses;
  List<Ticket>? tickets;

  FetchTicketResponseModel({
    this.listStatuses,
    this.tickets,
  });

  factory FetchTicketResponseModel.fromJson(Map<String, dynamic> json) {
    return FetchTicketResponseModel(
      listStatuses: json["list_statuses"] ?? [],
      tickets: (json["tickets"] as List<dynamic>?)
          ?.map((x) => Ticket.fromJson(x))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
    "list_statuses": listStatuses ?? [],
    "tickets": tickets?.map((x) => x.toJson()).toList() ?? [],
  };
}

class Ticket {
  String? userid;
  String? priorityName;
  String? statusName;
  String? ticketid;
  dynamic lastreply;
  String? message;
  String? status;
  String? subject;
  String? priority;
  DateTime? date;

  Ticket({
    this.userid,
    this.priorityName,
    this.statusName,
    this.ticketid,
    this.lastreply,
    this.message,
    this.status,
    this.subject,
    this.priority,
    this.date,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      userid: json["userid"] ?? "",
      priorityName: json["priority_name"] ?? "",
      statusName: json["status_name"] ?? "",
      ticketid: json["ticketid"] ?? "",
      lastreply: json["lastreply"], // Can be `null` or any data type
      message: json["message"] ?? "",
      status: json["status"] ?? "",
      subject: json["subject"] ?? "",
      priority: json["priority"] ?? "",
      date: json["date"] != null ? DateTime.tryParse(json["date"]) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    "userid": userid ?? "",
    "priority_name": priorityName ?? "",
    "status_name": statusName ?? "",
    "ticketid": ticketid ?? "",
    "lastreply": lastreply,
    "message": message ?? "",
    "status": status ?? "",
    "subject": subject ?? "",
    "priority": priority ?? "",
    "date": date?.toIso8601String(),
  };
}
