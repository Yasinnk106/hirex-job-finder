# Product Requirements Document (PRD)

## 1. Document Info

- Product Name: Job Finder
- Product Type: Mobile application
- Platforms: iOS and Android (single Flutter codebase)
- Tech Stack Requirement: Flutter + Dart
- PRD Version: 1.0
- Date: February 19, 2026
- Status: Draft for implementation

## 2. Product Summary

Job Finder is a Flutter mobile app that helps users discover relevant jobs, build resumes, apply quickly, and receive personalized recommendations. The first release focuses on a job seeker experience with high-impact features and a clear path to advanced AI and recruiter capabilities.

## 3. Problem Statement

Job seekers currently face fragmented workflows across job boards, resume tools, and application portals. This increases drop-off and slows hiring. We need one mobile-first product that reduces time-to-apply and improves job-to-candidate fit quality.

## 4. Goals and Non-Goals

### 4.1 Goals (MVP)

1. Enable users to search and filter jobs in under 2 minutes.
2. Enable users to create or update a resume inside the app.
3. Enable one-click apply for supported jobs.
4. Deliver relevant job alerts through push notifications.
5. Provide AI-powered job ranking for personalized discovery.
6. Provide basic skill gap analysis with actionable recommendations.

### 4.2 Non-Goals (MVP)

1. Full recruiter ATS/workforce planning suite.
2. Native video interview infrastructure (real-time calling stack).
3. End-to-end background check processing engine.
4. Advanced predictive hiring analytics dashboards.

## 5. Target Users

1. Early-career candidates seeking internships and entry-level roles.
2. Mid-career professionals searching for higher-paying or remote roles.
3. Freelancers seeking contract/gig opportunities.

## 6. MVP Scope

### 6.1 In Scope

1. Account creation and sign-in
2. User profile setup (skills, experience, preferred roles, location)
3. Job search with filters
4. Job details page
5. Save/bookmark jobs
6. Resume builder and PDF export
7. One-click apply
8. Job alerts
9. AI-powered job matching (ranking + recommendation list)
10. Skill gap analysis (rule-based first version)

### 6.2 Out of Scope (Phase 2+)

1. Company reviews
2. Salary insights
3. Skill assessment tests
4. Interview scheduling
5. Career counseling
6. Automated screening bots
7. Video interview platform
8. Background check integration
9. Talent pool management
10. Labor market intelligence
11. Workforce planning tools

## 7. User Journeys

### 7.1 New User Onboarding

1. User signs up with email, Google, or Apple.
2. User fills profile details and preferred job criteria.
3. App generates initial job recommendations.
4. User enables notifications for alerts.

### 7.2 Find and Apply

1. User searches jobs with filters.
2. User opens job details and reviews requirements.
3. User updates resume if needed.
4. User taps one-click apply.
5. User receives application confirmation and status tracking.

### 7.3 Upskill Flow

1. User views recommended job.
2. App identifies missing skills.
3. App shows skill gap list and learning recommendations.
4. User updates profile after learning progress.

## 8. Functional Requirements

### 8.1 Authentication and Profile

- FR-001: Users can create accounts via email/password and OAuth providers.
- FR-002: Users can edit profile fields (name, title, location, years of experience, skills, education).
- FR-003: Users can set job preferences (role, salary range, location type, full-time/part-time/contract).

Acceptance criteria:
1. Sign-up and sign-in complete successfully in under 10 seconds on stable network.
2. Profile changes persist after logout/login.
3. App blocks one-click apply until mandatory profile fields are complete.

### 8.2 Job Search and Filters

- FR-004: Users can search jobs by keyword.
- FR-005: Users can apply filters: location, remote/hybrid/on-site, salary range, experience level, job type, and posted date.
- FR-006: Users can sort by relevance, recency, and salary.

Acceptance criteria:
1. Filter updates refresh results within 2 seconds for cached/common queries.
2. Search results show title, company, location, salary (if available), and posted date.
3. Empty-state UI appears with suggestions if no jobs match filters.

### 8.3 Job Details and Saved Jobs

- FR-007: Users can view complete job descriptions and requirements.
- FR-008: Users can bookmark and unbookmark jobs.
- FR-009: Users can share job links externally.

Acceptance criteria:
1. Saved jobs are visible in a dedicated tab.
2. Bookmark state is synced across sessions/devices.

### 8.4 Resume Builder

- FR-010: Users can create resumes using template-based sections.
- FR-011: Users can generate and export resume as PDF.
- FR-012: Users can maintain multiple resume versions.

Acceptance criteria:
1. PDF export succeeds for at least 95% of valid resume submissions.
2. Users can set one default resume for one-click apply.

### 8.5 One-Click Apply

- FR-013: Users can apply to supported jobs with one tap using stored profile and default resume.
- FR-014: Users can track application status (submitted, viewed, shortlisted, rejected, interview).

Acceptance criteria:
1. One-click apply shows a confirmation summary before final submission.
2. Submission failure returns actionable error and retry option.

### 8.6 Job Alerts

- FR-015: Users can create alert rules based on search filters.
- FR-016: App sends push notifications when matching jobs are posted.

Acceptance criteria:
1. Users can enable/disable alerts per rule.
2. Tapping notification opens the relevant job or job list.

### 8.7 AI-Powered Job Matching

- FR-017: App provides a ranked feed of recommended jobs based on profile, behavior, and saved/applied patterns.
- FR-018: Users can provide feedback signals (not relevant, interested) to improve recommendations.

Acceptance criteria:
1. Recommended feed is generated for users with completed profiles.
2. Recommendation relevance improves over time based on interaction history.

### 8.8 Skill Gap Analysis

- FR-019: App compares user skills against selected job requirements.
- FR-020: App displays missing skills and prioritized learning recommendations.

Acceptance criteria:
1. Skill gaps are shown on job details and profile insights.
2. Recommendations are grouped by priority (high, medium, low impact).

## 9. Flutter App Requirements

### 9.1 Core Stack

1. Flutter (latest stable channel at build time)
2. Dart (version compatible with chosen Flutter release)
3. State management: Riverpod
4. Navigation: go_router
5. Networking: Dio
6. Local storage: Hive or Isar
7. Push notifications: Firebase Cloud Messaging
8. Crash reporting: Firebase Crashlytics
9. Analytics: Firebase Analytics or Amplitude SDK

### 9.2 Architecture

1. Feature-first folder structure with clean architecture layers.
2. Separation of concerns: presentation, domain, data.
3. Repository pattern for API and local cache abstraction.
4. DTO-to-domain model mapping in data layer only.

Suggested structure:

```text
lib/
  core/
  features/
    auth/
    jobs/
    resume/
    applications/
    alerts/
    recommendations/
    profile/
```

### 9.3 Platform and UX Requirements

1. App must support current and previous two major iOS and Android OS versions.
2. Responsive layouts for small/large phones.
3. Support portrait mode as required baseline.
4. Dark mode support is optional for MVP, planned for Phase 2.
5. Accessibility: dynamic text scaling and semantic labels for screen readers.

## 10. API and Data Requirements

### 10.1 Minimum Backend APIs

1. `POST /auth/signup`
2. `POST /auth/login`
3. `GET /jobs`
4. `GET /jobs/{id}`
5. `POST /jobs/{id}/save`
6. `DELETE /jobs/{id}/save`
7. `POST /resumes`
8. `GET /resumes`
9. `POST /applications`
10. `GET /applications`
11. `POST /alerts`
12. `GET /recommendations`
13. `GET /skill-gap?jobId={id}`

### 10.2 Key Entities

1. User
2. Job
3. Company
4. Resume
5. Application
6. AlertRule
7. RecommendationSignal
8. SkillGapReport

### 10.3 Security Requirements

1. OAuth2/JWT-based authentication.
2. TLS for all network traffic.
3. Encrypted secure storage for auth tokens.
4. Server-side input validation for all write endpoints.
5. Rate limiting for auth and apply endpoints.

## 11. Non-Functional Requirements

1. App cold start under 3 seconds on mid-tier devices.
2. Search and recommendation API p95 latency under 800 ms.
3. Crash-free session rate of at least 99.5%.
4. API uptime target of at least 99.9%.
5. Offline access for saved jobs and draft resumes.
6. WCAG 2.1 AA-aligned accessibility for major flows.

## 12. Analytics and Success Metrics

### 12.1 Product KPIs (First 90 Days)

1. Onboarding completion rate >= 70%
2. Search-to-apply conversion >= 12%
3. Average time-to-first-application <= 24 hours from signup
4. D7 retention >= 30%
5. Recommendation CTR >= 18%

### 12.2 Event Tracking (Minimum)

1. `signup_completed`
2. `profile_completed`
3. `job_search_performed`
4. `job_saved`
5. `resume_exported_pdf`
6. `application_submitted`
7. `alert_created`
8. `recommendation_clicked`
9. `skill_gap_viewed`

## 13. Milestones

1. Week 1-2: Product design, architecture setup, API contracts
2. Week 3-5: Auth, profile, job search, job details, save jobs
3. Week 6-8: Resume builder, PDF export, one-click apply
4. Week 9-10: Job alerts and notification flows
5. Week 11-12: AI matching v1 and skill gap analysis v1
6. Week 13: QA, performance, security hardening
7. Week 14: Beta release
8. Week 15-16: Production launch and monitoring

## 14. Risks and Mitigations

1. Risk: Inconsistent third-party job data quality.
   Mitigation: Data normalization, quality scoring, and fallback rules.
2. Risk: Low recommendation relevance at launch.
   Mitigation: Hybrid model (rules + ML) and feedback loop from user interactions.
3. Risk: Application flow failure across external job systems.
   Mitigation: Graceful fallback to external apply links with tracking.
4. Risk: Notification fatigue.
   Mitigation: Alert frequency controls and ranking thresholds.

## 15. Dependencies

1. Job data provider/API integrations
2. Auth provider (Firebase Auth or custom OAuth service)
3. Push notification infrastructure
4. Resume PDF generation package/service
5. AI recommendation service and skill taxonomy source

## 16. Launch Criteria (MVP Exit)

1. All High-priority MVP requirements pass QA.
2. Crash-free sessions >= 99.5% in beta.
3. Security checklist complete for auth, storage, and API transport.
4. App Store and Play Store release readiness completed.
5. Monitoring dashboards and on-call alerts configured.

## 17. Phase 2 Feature Roadmap

1. Company reviews and salary insights
2. Skill assessment tests
3. Interview scheduling and video interview platform
4. Automated screening bots and background checks
5. Talent pool management
6. Labor market intelligence and workforce planning
