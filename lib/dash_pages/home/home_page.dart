import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:urbanclap/dash_pages/home/new_booking_page.dart';
import 'package:urbanclap/global_functions/global_functions.dart';
import 'package:urbanclap/theme.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // final TextEditingController _searchController = TextEditingController();

  // void _performSearch(String query) {
  //   setState(() {

  //   });
  // }

  List<Map<String, String>> services = [
    {'icon': 'assets/service_icons/acrepair.png', 'name': 'AC Repair'},
    {'icon': 'assets/service_icons/clealing.png', 'name': 'Cleaning'},
    {'icon': 'assets/service_icons/makeup-brushes.png', 'name': 'Beauty'},
    {'icon': 'assets/service_icons/plumbing.png', 'name': 'Plumbing'},
    {'icon': 'assets/service_icons/cooking.png', 'name': 'Cooking'},
    {'icon': 'assets/service_icons/sawing.png', 'name': 'Carpentry'},
    {'icon': 'assets/service_icons/tools.png', 'name': 'Handyman'},
    {'icon': 'assets/service_icons/varnish.png', 'name': 'Painting'},
  ];

  final List<Color> colors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.yellow,
    Colors.purple,
    Colors.orange,
  ];
  late final GlobalFunctions _globalFunctions = Get.put(GlobalFunctions());
  late User? user;
  @override
  void initState() {
    user = FirebaseAuth.instance.currentUser;
    _globalFunctions.requestLocation(context);
    super.initState();
  }

  // int _currentIndex = 0;
  //  final CarouselSliderController _controller = CarouselSliderController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.grey.shade200,
      body: SafeArea(
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        InkWell(
                          onTap: () {},
                          borderRadius: BorderRadius.circular(20),
                          child: CircleAvatar(
                            backgroundColor:
                                MyTheme.logoColorTheme.withAlpha(40),
                            child: Icon(
                              Icons.location_on,
                              color: MyTheme.logoColorTheme,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Obx(
                          () => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Home'),
                              SizedBox(
                                  width: 150,
                                  child: Text(
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    _globalFunctions.address.value,
                                    style: TextStyle(color: Colors.grey),
                                  ))
                            ],
                          ),
                        )
                      ],
                    ),
                    InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(20),
                      child: CircleAvatar(
                        backgroundColor: MyTheme.logoColorTheme.withAlpha(40),
                        child: Icon(
                          Icons.notifications_none_rounded,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    )
                  ],
                ),
                // SizedBox(height: 20,),
                //       Row(
                //   children: [
                //     Expanded(
                //       child: TextField(
                //         controller: _searchController,
                //         decoration: InputDecoration(
                //           hintText: 'Search...',
                //           border: OutlineInputBorder(
                //             borderRadius: BorderRadius.circular(12.0),
                //           ),
                //           enabledBorder: OutlineInputBorder(
                //             borderSide: BorderSide(color: Colors.grey.shade400),
                //             borderRadius: BorderRadius.circular(12.0),

                //           ),
                //           focusedBorder: OutlineInputBorder(
                //             borderSide: BorderSide(color: Colors.grey.shade700),
                //             borderRadius: BorderRadius.circular(12.0),
                //           ),
                //           prefixIcon: Icon(Icons.search),
                //         ),
                //         onChanged: (value) {
                //           _performSearch(value);
                //         },
                //       ),
                //     ),
                //     SizedBox(width: 10),
                //    _searchController.text != "" ? IconButton(
                //       icon: Icon(Icons.clear),
                //       onPressed: () {
                //         _searchController.clear();
                //         _performSearch("");
                //       },
                //     ) : SizedBox()
                //   ],
                // ),
                SizedBox(height: 40),

                Expanded(
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: services.length,
                    itemBuilder: (context, index) {
                      return InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: () {
                          Get.to(() => NewBookingPage(
                              userId: user!.uid,
                              bookingName: services[index]['name']!));
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Colors.white,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(13),
                                  child: Image.asset(
                                    services[index]['icon']!,
                                    width: 40, // Adjust size as needed
                                    height: 40,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                services[index]['name']!,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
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
