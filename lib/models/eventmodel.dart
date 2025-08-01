class EventModel {
    String? id;
    String? eventName;
    String? category;
    String? description;
    String? location;
    String? eventDate;
    String? eventTime;
    String? totalSeats;
    String? availableSeats;
    String? ticketPrice;
    String? status;

    EventModel({
         this.id,
         this.eventName,
         this.category,
         this.description,
         this.location,
         this.eventDate,
         this.eventTime,
         this.totalSeats,
         this.availableSeats,
         this.ticketPrice,
         this.status,
    });

    factory EventModel.fromJson(Map<String, dynamic> json) => EventModel(
        id: json["id"],
        eventName: json["event_name"],
        category: json["category"],
        description: json["description"],
        location: json["location"],
        eventDate: json["event_date"],
        eventTime: json["event_time"],
        totalSeats: json["total_seats"],
        availableSeats: json["available|_seats"],
        ticketPrice: json["ticket_price"],
        status: json["status"],
    );
}