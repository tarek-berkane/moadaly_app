import 'package:flutter/material.dart';
import 'package:moadaly/constants/page_data.dart';
import 'package:moadaly/models/resource_model.dart';
import 'package:moadaly/utils/extensions.dart';
import 'package:moadaly/utils/navigation.dart';

class SimilarProject extends StatelessWidget {
  const SimilarProject({super.key});

  @override
  Widget build(BuildContext context) {
    var projectList = getResources();

    return Scaffold(
      appBar: AppBar(
        title: Text("Projets similaires"),
        elevation: 0.5,
        shadowColor: Colors.grey,
      ),
      body: ListView.builder(
        itemCount: projectList.length,
        itemBuilder: (context, index) {
          var project = projectList[index];

          return Container(
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.grey, width: 0.5),
              ),
            ),
            child: ListTile(
              visualDensity: .compact,
              title: Text(
                project.title,
                style: context.tt.titleMedium,
              ),
              subtitle: Text(
                project.description,
                style: context.tt.labelMedium,
              ),
              trailing: Icon(Icons.chevron_right_sharp),
              onTap: () => goToWebLink(context, project.url),
            ),
          );
        },
      ),
    );
  }

  List<ResourceModel> getResources() {
    return ResourceModel.fromJsonList(PROJECTS_DATA);
  }
}
