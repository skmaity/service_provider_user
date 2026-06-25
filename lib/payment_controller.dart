import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:urbanclap/dash_board/dashboard_page.dart';
import 'package:urbanclap/models/booking_model.dart';
import 'package:urbanclap/services/booking_services.dart';

class PaymentController extends GetxController {
  BookingModel? booking;
  late Razorpay _razorpay;

  @override
  void onInit() {
    super.onInit();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  Future openCheckout(BookingModel booking) async {
    var options = {
      'key': 'rzp_test_Fypen5raNpdX43', // Replace with your Razorpay API key
      'amount': 100, // Amount in paise (e.g., 100 paise = ₹1)
      'name': 'Acme Corp.',
      'description': 'Fine T-Shirt',
      'prefill': {
        'contact': '8888888888',
        'email': 'test@razorpay.com',
      },
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      log('Error: $e');
    }
    await Future.delayed(Duration(seconds: 1));
    return true;
  }

 void _handlePaymentSuccess(PaymentSuccessResponse response) async {
 BookingServices _bookingServices = BookingServices();


 
                                  bool success = await _bookingServices.addNewBooking(booking!); 
                                  success ? 
Get.offAll(()=> DashboardPage()) : Get.snackbar('Something went wrong', 'Please try again');
                                    _bookingServices.markBookingAsPaid(booking!.bookingId);
                                  success ? Get.snackbar('payment successfully done',"") : null;


  
    // Log payment success
    print('Payment successful: ${response.paymentId}');

    // Create a reference to the 'payments' collection
    CollectionReference payments = FirebaseFirestore.instance.collection('payments');

    // Prepare the data to be uploaded
    Map<String, dynamic> paymentData = {
      'paymentId': response.paymentId,
      'orderId': response.orderId,
      'signature': response.signature,
      'status': 'success',
      'timestamp': FieldValue.serverTimestamp(),
      'bookingId': booking!.bookingId,
      'serviceMenId':booking!.serviceManId,
      'userId': booking!.userId
      // Add other relevant fields if available
    };

    try {
      // Upload the data to Firestore
      await payments.add(paymentData);
      print('Payment data uploaded successfully');
    } catch (e) {
      print('Failed to upload payment data: $e');
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    // Handle payment error
    print('Payment failed: ${response.code} - ${response.message}');
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    // Handle external wallet selection
    print('External wallet selected: ${response.walletName}');
  }

  @override
  void onClose() {
    _razorpay.clear(); // Clear all event listeners
    super.onClose();
  }
}
