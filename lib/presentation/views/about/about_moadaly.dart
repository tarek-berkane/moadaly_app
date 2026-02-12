import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:moadaly/utils/navigation.dart';
import 'package:moadaly/constants/page_data.dart';

class AboutMoadaly extends StatelessWidget {
  const AboutMoadaly({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("À propos de Moadaly"),
        elevation: 0.5,
        shadowColor: Colors.grey,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: HtmlWidget(
              ABOUT_MOADALY_PAGE_DATA,
              onTapUrl: (url) async {
                goToWebLink(context, url);
                return true;
              },
            ),
          ),
        ),
      ),
    );
  }
}
