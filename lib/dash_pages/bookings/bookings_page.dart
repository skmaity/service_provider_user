import 'package:flutter/material.dart';
// import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:urbanclap/dash_pages/bookings/pending_bookings_page.dart';
import 'package:urbanclap/dash_pages/chat/chat_page.dart';
import 'package:urbanclap/models/booking_model.dart';
import 'package:urbanclap/services/booking_services.dart';
import 'package:urbanclap/theme.dart';

class BookingsPage extends StatefulWidget {
  const BookingsPage({super.key});

  @override
  State<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends State<BookingsPage> {
  final TextEditingController _searchController = TextEditingController();
  late Future<List<BookingModel>> _bookingsFuture;
  List<BookingModel> _allBookings = [];
  List<BookingModel> _filteredBookings = [];

  @override
  void initState() {
    super.initState();
    _bookingsFuture = BookingServices().getAllBookings();
  }

  void _performSearch(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredBookings = _allBookings;
      } else {
        _filteredBookings = _allBookings.where((booking) {
          return booking.serviceman.toLowerCase().contains(query.toLowerCase()) ||
                 booking.address.toLowerCase().contains(query.toLowerCase()) ||
                 booking.status.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Header Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Bookings', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(20),
                    child: CircleAvatar(
                      backgroundColor: MyTheme.logoColorTheme.withAlpha(40),
                      child: Icon(Icons.notifications_none_rounded, color: Colors.grey.shade600),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              // Search Bar
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Search...',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey.shade400),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey.shade700),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        prefixIcon: Icon(Icons.search),
                      ),
                      onChanged: _performSearch, 
                    ),
                  ),
                  if (_searchController.text.isNotEmpty)
                    IconButton(
                      icon: Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        _performSearch('');
                      },
                    ),
                ],
              ),
              SizedBox(height: 20),

              // Bookings List
              Expanded(
                child: FutureBuilder<List<BookingModel>>(
                  future: _bookingsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text('Error fetching bookings'));
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(child: Text('No bookings available'));
                    } else {
                      _allBookings = snapshot.data!;
                      _filteredBookings = _filteredBookings.isEmpty && _searchController.text.isEmpty
                          ? _allBookings
                          : _filteredBookings;

                      return ListView.builder(
                        padding: EdgeInsets.all(8),
                        itemCount: _filteredBookings.length,
                        itemBuilder: (context, index) {
                          final booking = _filteredBookings[index];
                          return BookingCard(booking: booking);
                        },
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BookingCard extends StatelessWidget {
  final BookingModel booking;

  const BookingCard({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Service Name and Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(booking.service, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Chip(
                  label: Text(booking.status, style: TextStyle(color: Colors.white)),
                  backgroundColor: _getStatusColor(booking.status),
                ),
              ],
            ),
            SizedBox(height: 8),

            // Serviceman Name
            Row(
              children: [
                Icon(Icons.person, color: Colors.teal),
                SizedBox(width: 8),
                Text(booking.serviceman, style: TextStyle(fontSize: 16)),
              ],
            ),
            SizedBox(height: 4),

            // Date and Time
            Row(
              children: [
                Icon(Icons.calendar_today, color: Colors.teal),
                SizedBox(width: 8),
                Text(DateFormat('yMMMd').add_jm().format(booking.date)),
              ],
            ),
            SizedBox(height: 4),

            // Address
            Row(
              children: [
                Icon(Icons.location_on, color: Colors.teal),
                SizedBox(width: 8),
                Expanded(child: Text(booking.address)),
              ],
            ),
            SizedBox(height: 4),

            // Price
            Row(
              children: [
                Icon(Icons.payment, color: Colors.teal),
                SizedBox(width: 8),
                Text('Price: ₹ ${booking.price.toStringAsFixed(2)}'),
              ],
            ),
            SizedBox(height: 8),

            // Details Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                      style: ButtonStyle().copyWith(
                        backgroundColor: WidgetStatePropertyAll(MyTheme.logoColorTheme),
                      ),
                      onPressed: (){
                        Get.to(()=> ChatPage(reciverUserId: booking.serviceManId,bookingId: booking.bookingId ,)); 
                      }, child: Text('Chat with provider')),
                ElevatedButton(
                  onPressed: () {
                    Get.to(() => PendingBookingsPage(booking: booking));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text('Details'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
