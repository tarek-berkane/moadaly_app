import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:moadaly/constants/page_data.dart';
import 'package:moadaly/models/contributors_model.dart';
import 'package:moadaly/utils/conf.dart';
import 'package:moadaly/utils/extensions.dart';
import 'package:moadaly/utils/logger.dart';
import 'package:moadaly/utils/navigation.dart';

class ContributorsPage extends StatelessWidget {
  const ContributorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    var contributorsList = getContributors();
    return Scaffold(
      appBar: AppBar(
        title: Text("Contributeurs"),
        elevation: 0.5,
        shadowColor: Colors.grey,
      ),
      body: ListView.builder(
        itemCount: contributorsList.length,
        padding: .zero,
        itemBuilder: (context, index) {
          var contributor = contributorsList[index];
          return Card(
            margin: .only(bottom: 5),
            shape: ContinuousRectangleBorder(),
            child: SizedBox(
              height: 130,
              child: Row(
                crossAxisAlignment: .stretch,
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: .cover,
                          image: AssetImage(contributor.imagePath ?? DEFAULT_CONTRIBUTORS_IMAGE),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
                      child: Column(
                        crossAxisAlignment: .stretch,
                        children: [
                          Text(
                            contributor.fullName,
                            style: context.tt.titleMedium,
                          ),
                          Expanded(
                            flex: 3,
                            child: Text(
                              contributor.biography,
                              style: context.tt.bodySmall,
                            ),
                          ),
                          Row(
                            children: [
                              if (contributor.websiteLink != null)
                                TextButton.icon(
                                  onPressed: () => goToWebLink(context, contributor.websiteLink!),
                                  icon: Icon(Icons.public_rounded),
                                  label: Text("Site Web"),
                                  style: IconButton.styleFrom(
                                    shape: ContinuousRectangleBorder(),
                                    visualDensity: .compact,
                                    tapTargetSize: .shrinkWrap,
                                  ),
                                ),
                              if (contributor.githubLink != null)
                                TextButton.icon(
                                  onPressed: () => goToWebLink(context, contributor.githubLink!),
                                  icon: Icon(Icons.code),
                                  label: Text("Github"),
                                  style: IconButton.styleFrom(
                                    shape: ContinuousRectangleBorder(),
                                    visualDensity: .compact,
                                    tapTargetSize: .shrinkWrap,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  List<ContributorsModel> getContributors() {
    try {
      return ContributorsModel.fromJsonList(CONTRIBUTORS_DATA);
    } catch (error, stackTrace) {
      logger.e(error, stackTrace: stackTrace);
      return [];
    }
  }
}
