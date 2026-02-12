import 'package:flutter/material.dart';
import 'package:moadaly/constants/page_data.dart';
import 'package:moadaly/models/resource_model.dart';
import 'package:moadaly/utils/extensions.dart';
import 'package:moadaly/utils/navigation.dart';

class UsefulLinks extends StatelessWidget {
  const UsefulLinks({super.key});

  @override
  Widget build(BuildContext context) {
    var resourcesList = getResources();

    return Scaffold(
      appBar: AppBar(
        title: Text("Liens utiles"),
        elevation: 0.5,
        shadowColor: Colors.grey,
      ),
      body: ListView.builder(
        itemCount: resourcesList.length,
        itemBuilder: (context, index) {
          var resource = resourcesList[index];

          return Container(
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.grey, width: 0.5),
              ),
            ),
            child: ListTile(
              visualDensity: .compact,
              title: Text(
                resource.title,
                style: context.tt.titleMedium,
              ),
              subtitle: Text(
                resource.description,
                textAlign: .start,
                style: context.tt.labelMedium,
              ),
              onTap: () => goToWebLink(context, resource.url),
              trailing: Icon(Icons.chevron_right_sharp),
            ),
          );
        },
      ),
    );
  }

  List<ResourceModel> getResources() {
    return ResourceModel.fromJsonList(RESOURCES_DATA);
  }
}
