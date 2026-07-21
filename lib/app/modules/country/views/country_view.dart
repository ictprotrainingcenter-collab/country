import 'package:country/app/data/model/country_model.dart';
import 'package:country/app/modules/country/controllers/country_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CountryView extends StatelessWidget {
   CountryView({super.key});
   final CountryController _controller = Get.put(CountryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Obx(() {
            if(_controller.isLoading.value){
              return Center(child: CircularProgressIndicator(),);
            }
            
            return ListView.builder(
              itemCount: _controller.contries.length,
              itemBuilder: (context, index){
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
                            Text(country.population?.toString()??"_" )
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text("Area : "),
                            Text(country.kilometer?.toString() ?? "_")
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
