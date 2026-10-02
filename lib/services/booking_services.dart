import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:urbanclap/models/serviceman_model.dart';
import 'package:urbanclap/models/booking_model.dart';

class BookingServices {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Fetch Servicemen List
  Future<List<ServiceMan>> getServicemenList() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection('servicemens').get();

      List<ServiceMan> servicemenList = snapshot.docs.map((doc) {
        return ServiceMan(
          imageUrl: doc['profilePhotoUrl'],
          name: doc['name'],
          rating: 3.5,
          specialty: 'all',
          id: doc['uid'],
        );
      }).toList();

      return servicemenList;
    } catch (e) {
      // print("Error fetching servicemen: $e");
      return [];
    }
  }

  // Add New Booking to Firestore
  Future<bool> addNewBooking(BookingModel booking) async {
    try {
      await _firestore.collection('bookings').doc(booking.bookingId).set({
        'service': booking.service,
        'bookingId': booking.bookingId,
        'date': booking.date.toIso8601String(),
        'time': booking.time,
        'address': booking.address,
        'serviceman': booking.serviceman,
        'serviceManId': booking.serviceManId,
        'customMsg': booking.customMsg,
        'status': booking.status,
        'price': booking.price,
        'userId': booking.userId,
        'latitude': booking.latitude,
        'longitude': booking.longitude,
        'isPaid': 'false'
      });
      // print("Booking added successfully!");
      return true;
    } catch (e) {
      // print("Error adding booking: $e");
      return false;
    }
  }

  Future<bool> cancelBooking(String bookingId) async {
    try {
      await _firestore.collection('bookings').doc(bookingId).update({
        'status': 'canceled',
      });
      // print("Booking cancelled successfully!");
      return true;
    } catch (e) {
      // print("Error cancelling booking: $e");
      return false;
    }
  }

  Future<bool> markBookingAsPaid(String bookingId) async {
    try {
      // Reference to the 'bookings' collection
      CollectionReference bookings =
          FirebaseFirestore.instance.collection('bookings');

      // Update the 'isPaid' field to true for the specified booking
      await bookings.doc(bookingId).update({'isPaid': 'true'});

      // print("Booking marked as paid successfully!");
      return true;
    } catch (e) {
      // print("Error updating booking: $e");
      return false;
    }
  }

  // Fetch All Bookings from Firestore
  Future<List<BookingModel>> getAllBookings() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection('bookings').get();

      List<BookingModel> bookingsList = snapshot.docs.map((doc) {
        return BookingModel(
            service: doc['service'],
            bookingId: doc['bookingId'],
            date: DateTime.parse(doc['date']),
            time: doc['time'],
            address: doc['address'],
            serviceman: doc['serviceman'],
            customMsg: doc['customMsg'],
            status: doc['status'],
            price: double.parse(doc['price'].toString()),
            userId: doc['userId'],
            serviceManId: doc['serviceManId'],
            latitude: doc['latitude'],
            longitude: doc['longitude'],
            isPaid: doc['isPaid']);
      }).toList();

      return bookingsList;
    } catch (e) {
      // print("Error fetching bookings: $e");
      return [];
    }
  }
}
