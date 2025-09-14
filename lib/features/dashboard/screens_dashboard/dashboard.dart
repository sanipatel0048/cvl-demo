import 'package:cvl/features/dashboard/screens_dashboard/responsive_screens/dashboard_desktop.dart';
import 'package:flutter/material.dart';

import '../../../common/widgets/layouts/templates/site_template.dart';
import '../../../utils/constants/text_strings.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return const SiteTemplate(
      desktop: DashboardDesktop(),
      title: Texts.dashboard,
    );
  }
}
