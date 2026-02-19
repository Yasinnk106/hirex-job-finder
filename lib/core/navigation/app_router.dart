import 'package:flutter/material.dart';

import '../../screens/modules/module_placeholder_screen.dart';
import '../../screens/navigation/main_navigation_screen.dart';
import 'app_routes.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute<void>(builder: (_) => const MainNavigationScreen());
      case AppRoutes.resumeBuilder:
        return _moduleRoute('Resume Builder', 'Build, optimize, and export your resume as PDF.');
      case AppRoutes.oneClickApply:
        return _moduleRoute('One-Click Apply', 'Track streamlined applications from a single view.');
      case AppRoutes.companyReviews:
        return _moduleRoute('Company Reviews', 'Explore ratings and employee reviews by company.');
      case AppRoutes.salaryInsights:
        return _moduleRoute('Salary Insights', 'Analyze salary benchmarks by role and location.');
      case AppRoutes.skillAssessment:
        return _moduleRoute('Skill Assessment Tests', 'Measure readiness with curated technical tests.');
      case AppRoutes.interviewScheduling:
        return _moduleRoute('Interview Scheduling', 'Coordinate interview slots and reminders.');
      case AppRoutes.careerCounseling:
        return _moduleRoute('Career Counseling', 'Book personalized guidance from mentors.');
      case AppRoutes.freelanceGigs:
        return _moduleRoute('Freelance Gigs', 'Find short-term freelance opportunities.');
      case AppRoutes.aiMatching:
        return _moduleRoute('AI Job Matching', 'AI-ranked opportunities tailored to profile signals.');
      case AppRoutes.predictiveAnalytics:
        return _moduleRoute('Predictive Hiring Analytics', 'Forecast hiring outcomes and application success.');
      case AppRoutes.skillGap:
        return _moduleRoute('Skill Gap Analysis', 'Discover missing skills and suggested learning paths.');
      case AppRoutes.screeningBot:
        return _moduleRoute('Automated Screening Bot', 'Pre-screen resumes with AI and rule logic.');
      case AppRoutes.videoInterview:
        return _moduleRoute('Video Interview', 'Run live and asynchronous interview workflows.');
      case AppRoutes.backgroundCheck:
        return _moduleRoute('Background Check Integration', 'Initiate and monitor verification flow.');
      case AppRoutes.remoteTools:
        return _moduleRoute('Remote Collaboration Tools', 'Coordinate distributed hiring and onboarding.');
      case AppRoutes.talentPool:
        return _moduleRoute('Talent Pool Management', 'Manage candidate pipelines by hiring stream.');
      case AppRoutes.laborMarket:
        return _moduleRoute('Labor Market Intelligence', 'Track market demand and role competitiveness.');
      case AppRoutes.workforcePlanning:
        return _moduleRoute('Workforce Planning Tools', 'Plan team growth and role demand trends.');
      default:
        return _moduleRoute('Route Not Found', 'The requested screen is not registered.');
    }
  }

  static MaterialPageRoute<void> _moduleRoute(String title, String subtitle) {
    return MaterialPageRoute<void>(
      builder: (_) => ModulePlaceholderScreen(title: title, subtitle: subtitle),
    );
  }
}
