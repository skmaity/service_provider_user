import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urbanclap/dash_board/dashboard_page.dart';
import 'package:urbanclap/services/booking_services.dart';

class CancelBookingBottomSheet extends StatefulWidget {
  final String id;

  const CancelBookingBottomSheet({super.key, required this.id});

  @override
  State<CancelBookingBottomSheet> createState() =>
      _CancelBookingBottomSheetState();
}

class _CancelBookingBottomSheetState extends State<CancelBookingBottomSheet> {
  final TextEditingController reasonController = TextEditingController();

  final BookingServices _bookingServices = BookingServices();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Reason for Cancellation',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          TextField(
            controller: reasonController,
            decoration: InputDecoration(
              hintText: 'Enter your reason here...',
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),
          SizedBox(height: 10),
          Text(
            'Note: Extra charges may apply for cancellations.',
            style: TextStyle(color: Colors.red),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Get.back(); // Close the bottom sheet
                },
                child: Text('Cancel'),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  if (reasonController.text.isNotEmpty) {
                    _bookingServices.cancelBooking(widget.id).then((v) {
                      if (v) {
                        Get.back(); // Close the bottom sheet
                        cancelBookingSnackBar(reasonController.text);
                        Get.offAll(DashboardPage());
                      } else {
                        Get.snackbar(
                          'Error',
                          'Something went wrong...',
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                        );
                      }
                    });
                  } else {
                    Get.snackbar(
                      'Error',
                      'Please provide a reason for cancellation.',
                      backgroundColor: Colors.red,
                      colorText: Colors.white,
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                child: Text('Submit'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

void showCancelBookingBottomSheet(String id) {
  Get.bottomSheet(
    CancelBookingBottomSheet(
      id: id,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    backgroundColor: Colors.white,
    isScrollControlled: true,
  );
}

void cancelBookingSnackBar(String reason) {
  Get.snackbar(
    'Booking Cancelled',
    'Reason: $reason',
    backgroundColor: Colors.green,
    colorText: Colors.white,
    snackPosition: SnackPosition.BOTTOM,
    duration: Duration(seconds: 3),
  );
}
