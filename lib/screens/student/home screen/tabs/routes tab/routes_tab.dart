import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:matchmyride/widgets/ride_status_card_bus.dart';
import 'package:provider/provider.dart';

import '../../../../../constant.dart';

class RoutesTab extends StatefulWidget {
  const RoutesTab({super.key});

  @override
  State<RoutesTab> createState() => _RoutesTabState();
}

class _RoutesTabState extends State<RoutesTab> {
  @override
  void initState() {
    Provider.of<ValidationProvider>(context, listen: false).mGetBusRoutes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ValidationProvider>(
      builder: (context, value, child) => Scrollbar(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(10, 15, 10, 15),
          physics: const BouncingScrollPhysics(),
          child: value.valueBus == false
              ? const SizedBox(
                  height: 200,
                  child: Center(
                    child: SpinKitFadingCircle(
                      color: primaryColor,
                      size: 50.0,
                    ),
                  ),
                )
              : value.valueBus == true && value.busRoutesModel.isEmpty
                  ? const SizedBox(
                      height: 200,
                      child: Center(
                        child: Text("No Bus Available"),
                      ),
                    )
                  : Column(
                      children:
                          List.generate(value.busRoutesModel.length, (index) {
                        return rideStatusCardBus(
                            context: context,
                            fromTime: value.busRoutesModel[index].timeFrom!,
                            toTime: value.busRoutesModel[index].timeTo!,
                            fromLocation: value.busRoutesModel[index].pickFrom!,
                            toLocation: value.busRoutesModel[index].schoolName!,
                            busNumber: value.busRoutesModel[index].busNumber!,
                            riderName: value.busRoutesModel[index].driverName!,
                            distance:
                                value.busRoutesModel[index].distance == null
                                    ? 0
                                    : value.busRoutesModel[index].distance!,
                            onTap: () {
                              // Navigator.push(
                              //     context,
                              //     MaterialPageRoute(
                              //         builder: (_) =>
                              //             const MapPolylineScreen()));
                            });
                      }),
                    ),
        ),
      ),
    );
  }
}
