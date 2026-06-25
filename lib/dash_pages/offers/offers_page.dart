import 'package:flutter/material.dart';
import 'package:urbanclap/services/offer_services.dart';
import 'package:urbanclap/models/offers_model.dart';
import 'package:urbanclap/theme.dart';

class OffersPage extends StatelessWidget {
  const OffersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final OfferServices offerServices = OfferServices();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Exclusive Offers'),
        backgroundColor: MyTheme.logoColorTheme
      ),
      body: FutureBuilder<List<OffersModel>>(
        future: offerServices.getAllOffers(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No offers available at the moment.'));
          } else {
            final offers = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: offers.length,
              itemBuilder: (context, index) {
                final offer = offers[index];
                return Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    title: Text(
                      offer.title,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        Text(offer.description),
                        const SizedBox(height: 8),
                        Text(
                          offer.endDate.toString(),
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                    trailing: offer.discountPercentage > 0
                        ? Chip(
                            label: Text('${offer.discountPercentage}% OFF'),
                            backgroundColor: Colors.green,
                            labelStyle: const TextStyle(color: Colors.white),
                          )
                        : const Chip(
                            label: Text('Free'),
                            backgroundColor: Colors.orange,
                            labelStyle: TextStyle(color: Colors.white),
                          ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
