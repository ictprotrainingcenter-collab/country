import 'package:country/app/data/model/country_model.dart';
import 'package:country/app/modules/country/controllers/country_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CountryView extends StatefulWidget {
  CountryView({super.key});

  @override
  State<CountryView> createState() => _CountryViewState();
}

class _CountryViewState extends State<CountryView> {
  final CountryController _controller = Get.put(CountryController());
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    // TODO: implement initState
    _scrollController.addListener(_scroll);
    super.initState();
  }

  void _scroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _controller.loadingMore();
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _scrollController.removeListener(_scroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Obx(() {
            if (_controller.isLoading.value) {
              return Center(child: CircularProgressIndicator());
            }
            return RefreshIndicator(
              onRefresh: () => _controller.refreshUI(isRefresh: true),
              child: ListView.builder(
                controller: _scrollController,
                itemCount:
                    _controller.contries.length +
                    (_controller.hasMore.value ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == _controller.contries.length) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  final CountryModel country = _controller.contries[index];
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(country.flageUrlPng!),
                      ),
                      title: Text(country.commonName ?? "_"),
                      subtitle: Text(country.official ?? "_"),
                      trailing: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("Population : "),
                              Text(country.population?.toString() ?? "_"),
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("Area : "),
                              Text(country.kilometer?.toString() ?? "_"),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );

            // return ListView.builder(
            //   itemCount: _controller.contries.length,
            //   itemBuilder: (context, index){
            //     final CountryModel country = _controller.contries[index];
            //     return Card(
            //       child: ListTile(
            //         leading: CircleAvatar(
            //           backgroundImage: NetworkImage(country.flageUrlPng!),
            //         ),
            //         title: Text(country.commonName ?? "_"),
            //         subtitle: Text(country.official ?? "_"),
            //         trailing: Column(
            //           mainAxisSize: MainAxisSize.min,
            //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //           children: [
            //             Row(
            //               mainAxisSize: MainAxisSize.min,
            //               children: [
            //                 Text("Population : "),
            //                 Text(country.population?.toString()??"_" )
            //               ],
            //             ),
            //             Row(
            //               mainAxisSize: MainAxisSize.min,
            //               children: [
            //                 Text("Area : "),
            //                 Text(country.kilometer?.toString() ?? "_")
            //               ],
            //             )
            //           ],
            //         ),
            //       ),
            //     );
            //   },
            // );
          }),
        ),
      ),
    );
  }
}
