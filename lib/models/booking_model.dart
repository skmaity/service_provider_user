class BookingModel {
  final String service; // Unique ID for each booking
  final String bookingId; // Unique ID for each booking
  final DateTime date; // Date and time of the booking
  final String time; // Time of the service (e.g., "2:00 PM")
  final String address; // Service location
  final String serviceman; // Name or ID of the serviceman
  final String customMsg; // Any custom message from the user
  final String status; // Status: "Pending", "Confirmed", "Completed", "Cancelled"
  final double price; // Price of the service
  final String userId;
  final String serviceManId; // ID of the user who made the booking
  final String longitude;
  final String latitude;
  final String isPaid;
  
  BookingModel({
    required this.service,
    required this.bookingId,
    required this.date,
    required this.time,
    required this.address,
    required this.serviceman,
    required this.customMsg,
    required this.status,
    required this.price,
    required this.userId,
    required this.serviceManId,
    required this.latitude,
    required this.longitude,
    required this.isPaid
  });
}
