import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:urbanclap/dash_pages/bookings/widgets/cancel_booking_snackbar.dart';
import 'package:urbanclap/models/booking_model.dart';
import 'package:urbanclap/theme.dart';

class PendingBookingsPage extends StatefulWidget {
  final BookingModel booking;

  const PendingBookingsPage({super.key, required this.booking});

  @override
  State<PendingBookingsPage> createState() => _PendingBookingsPageState();
}

class _PendingBookingsPageState extends State<PendingBookingsPage> {
  @override
  Widget build(BuildContext context) {
    final booking = widget.booking;

    return Scaffold(
      appBar: AppBar(
        title: Text('Pending Booking', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: MyTheme.logoColorTheme,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 4,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  booking.service,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                // SizedBox(height: 8),
                // RatingBarIndicator(
                //   rating: booking.rating,
                //   itemBuilder: (context, _) => Icon(Icons.star, color: Colors.amber),
                //   itemCount: 5,
                //   itemSize: 20,
                // ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.calendar_today, color: Colors.teal),
                    SizedBox(width: 8),
                    Text(DateFormat('yMMMd').add_jm().format(booking.date)),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.teal),
                    SizedBox(width: 8),
                    Expanded(child: Text(booking.address)),
                  ],
                ),
                // SizedBox(height: 8),
                // Row(
                //   children: [
                //     Icon(Icons.business, color: Colors.teal),
                //     SizedBox(width: 8),
                //     Expanded(child: Text('Provider: ${booking.serviceman}')),
                //   ],
                // ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.person, color: Colors.teal),
                    SizedBox(width: 8),
                    Expanded(child: Text('Serviceman: ${booking.serviceman}')),
                  ],
                ),
                SizedBox(height: 8),
                Divider(),
                SizedBox(height: 8),
                Text(
                  'Bill Summary',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total Cost', style: TextStyle(fontSize: 16)),
                    Text('\$${booking.price.toStringAsFixed(2)}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ],
                ),
                SizedBox(height: 16),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: ElevatedButton(
  onPressed: () {
   showCancelBookingBottomSheet(booking.bookingId);
  },
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.red,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
  ),
  child: Text('Cancel Booking', style: TextStyle(fontSize: 16, color: Colors.white)),
),

                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
