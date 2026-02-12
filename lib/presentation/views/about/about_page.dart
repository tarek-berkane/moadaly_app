import 'package:flutter/material.dart';
import 'package:moadaly/presentation/views/about/similar_project.dart';
import 'package:moadaly/presentation/views/about/useful_links.dart';
import 'package:moadaly/presentation/views/home_page.dart';
import 'package:moadaly/presentation/widgets/on_pop_redirect_widget.dart';
import 'package:moadaly/utils/conf.dart';
import 'package:moadaly/utils/extensions.dart';
import 'package:moadaly/utils/navigation.dart';
import 'package:moadaly/presentation/views/navigation_layout.dart';
import 'package:moadaly/presentation/views/about/about_moadaly.dart';
import 'package:moadaly/presentation/views/about/contributors_page.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  static const BTN_HEIGHT = 50.0;

  @override
  Widget build(BuildContext context) {
    return OnPopRedirectWidget(
      nextPage: (context) => HomePage(),
      child: NavigationLayout(
        selectedIndex: NavigationLayout.ABOUT_PAGE_INDEX,
        child: Scaffold(
          appBar: AppBar(
            title: Text("À propos"),
            elevation: 0.5,
            shadowColor: Colors.grey,
          ),
          body: ListView(
            physics: BouncingScrollPhysics(),
            children: [
              ListTile(
                minTileHeight: 30,
                tileColor: context.cs.surfaceContainer,
                title: Text("Moadaly", style: context.tt.titleMedium),
              ),

              ListTile(
                minTileHeight: BTN_HEIGHT,
                leading: Icon(Icons.calculate_outlined),
                title: Text("À propos de Moadaly"),
                onTap: () => navigatePushTo(context, (_) => AboutMoadaly()),
              ),
              ListTile(
                minTileHeight: BTN_HEIGHT,
                leading: Icon(Icons.web),
                title: Text("Version Web"),
                onTap: () => goToWebLink(context, LINK_VERSION_WEB),
              ),
              ListTile(
                minTileHeight: BTN_HEIGHT,
                leading: Icon(Icons.groups_outlined),
                title: Text("Contributeurs"),
                onTap: () => navigatePushTo(context, (_) => ContributorsPage()),
              ),
              ListTile(
                minTileHeight: BTN_HEIGHT,

                leading: Icon(Icons.terminal_rounded),
                title: Text("Contribuer au proje"),
                onTap: () => goToWebLink(context, LINK_GITHUB_REPO),
              ),

              Divider(height: 1),
              ListTile(
                minTileHeight: 30,
                tileColor: context.cs.surfaceContainer,
                title: Text("Ressources", style: context.tt.titleMedium),
              ),
              ListTile(
                minTileHeight: BTN_HEIGHT,
                leading: Icon(Icons.apps),
                title: Text("Projets similaires"),
                onTap: () => navigatePushTo(context, (_) => SimilarProject()),
              ),
              ListTile(
                minTileHeight: BTN_HEIGHT,
                leading: Icon(Icons.link),
                title: Text("Liens utiles"),
                onTap: () => navigatePushTo(context, (_) => UsefulLinks()),
              ),
              Divider(height: 1),
            ],
          ),
        ),
      ),
    );
  }
}
