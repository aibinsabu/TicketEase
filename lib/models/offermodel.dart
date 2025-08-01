class OfferModel {
    String? id;
    String? title;
    String? subtitle;
    String? discountPercentage;
    String? eventId;
    String? validUntil;
    String? status;

    OfferModel({
         this.id,
         this.title,
         this.subtitle,
         this.discountPercentage,
         this.eventId,
         this.validUntil,
         this.status,
    });

    factory OfferModel.fromJson(Map<String, dynamic> json) => OfferModel(
        id: json["id"] ??"",
        title: json["title"]??"",
        subtitle: json["subtitle"]??"",
        discountPercentage: json["discount_percentage"]??"",
        eventId: json["event_id"]??"",
        validUntil: json["valid_until"]??"",
        status: json["status"]??"",
    );
}