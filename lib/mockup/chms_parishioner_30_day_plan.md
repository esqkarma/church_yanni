# ChMS Parishioner / User App — 30-Day Frontend & Testing Plan

**Project:** Church Management Software (ChMS) — Parishioner/User Section  
**Duration:** 30 days (development + QA + bug fixing)  
**Platform:** Flutter (Android-first; responsive architecture where practical)  
**Planning baseline:** UI mockup showcase and the ChMS Developer Task Matrix  
**Owner:** Mobile/Frontend Developer

---

## 1. Goal

Deliver a functional, tested parishioner-facing Flutter app in 30 days. The delivery is not just static screens: navigation, reusable UI, form validation, API integration (where endpoints are available), loading/empty/error states, and a test pass are included.

### Definition of Done

- [ ] All in-scope screens implemented and reachable through app navigation.
- [ ] Responsive layout and consistent theme/components.
- [ ] API integration completed for endpoints available from backend.
- [ ] API gaps are documented and tested using mock data/mock services.
- [ ] Forms have validation and error states.
- [ ] Unit/widget tests cover critical logic and major screen widgets.
- [ ] Integration/manual flows have been tested on at least one Android device and emulator.
- [ ] Bugs found during QA are triaged and fixed or documented.
- [ ] Release build generated and smoke-tested.

---

## 2. Scope

### In scope for this 30-day user-section sprint

1. Splash, onboarding/entry, login, OTP verification and registration UI.
2. Parishioner dashboard.
3. Mass/service schedule.
4. Parish events list, detail and RSVP/registration UI.
5. Digital Parishioner ID (including QR display, if API/data support is available).
6. Family profile and family-member view.
7. Personal member profile and edit profile.
8. Sacrament history view.
9. Donations: give flow, history and receipt view.
10. Prayer intention submission and request status.
11. Announcements and notifications.
12. Sunday School view (student/parent data, where relevant and available).
13. Certificate request.
14. Hall/facility booking inquiry.
15. Live Mass / stream entry screen (actual streaming depends on provider/backend).
16. Settings, language/preferences and help/contact screens.

### Matrix references to coordinate with backend

The task matrix assigns or describes these mobile/user-facing items:

- **CHMS-108:** Cross-platform mobile framework and authentication setup (JWT, biometric login, splash).
- **CHMS-109:** Digital Parishioner ID and dynamic QR.
- **CHMS-110:** In-app donations and contribution history.
- **CHMS-111:** Push notifications and parish announcement feed.
- **CHMS-112:** Family profile and dependent member directory.
- **CHMS-113:** Prayer request submission and Mass booking/intention flow.
- **CHMS-101:** Online certificate request/verification workflow.
- **CHMS-103–107:** Public portal items may overlap with user flows; confirm which APIs/UI are shared.
- **CHMS-129:** Malayalam and English UI/input support (consider in sprint; full translation may require separate content review).

The UI also includes broader member-facing screens based on the parishioner flow agreed in the mockup. Confirm actual backend scope before implementing features that require new endpoints.

### Out of scope unless specifically assigned / endpoints ready

- Admin, accountant, priest, ward-leader and council-management interfaces.
- Backend schema/API development.
- Full streaming infrastructure.
- Payment gateway certification/production merchant setup.
- Complex offline sync.
- Full parish GIS mapping.
- Advanced analytics/reporting.
- Backend workflows not exposed to parishioner users.

---

## 3. Screen Inventory

| # | Screen / Feature | Main implementation tasks |
|---|---|---|
| 01 | Welcome / Login | Entry UI, mobile/email login form, validation, route to OTP/auth |
| 02 | OTP Verification | OTP input, resend timer UX, verification state |
| 03 | Registration | Form sections, validation, profile data submission |
| 04 | Dashboard | Welcome panel, quick actions, events, notices, summaries |
| 05 | Mass Schedule | Schedule list, service details, date/category filters if API supports |
| 06 | Events List | Cards, categories, search/filter, event navigation |
| 07 | Event Details | Event info, RSVP/register, status handling |
| 08 | Digital Parish ID | Member identity details, QR, share/download if supported |
| 09 | Family Profile | Family summary, linked members |
| 10 | Member Profile | Member information, edit route, profile completion |
| 11 | Sacraments | Sacrament timeline/history |
| 12 | Donations / Give | Fund/category, amount, payment handoff |
| 13 | Donation History | List, status, filtering/pagination as available |
| 14 | Donation Receipt | Receipt details, share/download if supported |
| 15 | Prayer Requests | Submission form, privacy option, validation |
| 16 | Announcements | Feed, details, unread/read handling |
| 17 | Notifications | Notification list, navigation and unread state |
| 18 | Sunday School | Student/parent information, attendance/lesson display |
| 19 | Certificate Request | Request form, request tracking |
| 20 | Hall Booking | Booking inquiry form, availability request |
| 21 | Live Mass | Stream entry/schedule/empty or unavailable state |
| 22 | Settings / Help | Language, preferences, support links |
| 23 | Contact Parish | Contact details, call/email/maps actions where supported |

---

## 4. Proposed Flutter Folder Structure

Use feature-first organization with separation between presentation, state, domain/repository contracts, and data implementation. Avoid creating unnecessary layers for simple features, but keep API and UI concerns separated.

```text
lib/
├── main.dart
│
├── core/
│   ├── constants/
│   │   ├── api_endpoints.dart
│   │   └── app_constants.dart
│   ├── network/
│   │   ├── dio_client.dart
│   │   ├── api_interceptors.dart
│   │   └── network_info.dart
│   ├── services/
│   │   └── secure_storage_service.dart
│   ├── theme/
│   │   ├── app_theme.dart
│   │   ├── app_colors.dart
│   │   ├── app_fonts.dart
│   │   └── app_dimensions.dart
│   └── utils/
│         ├── validators.dart
│         ├── date_formatters.dart
│         └── currency_formatter.dart
│
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   ├── auth_datasource.dart
│   │   │   └── auth_repository_impl.dart
│   │   ├── domain/
│   │   │   └── auth_repository.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       ├── pages/
│   │       │   ├── welcome_page.dart
│   │       │   ├── login_page.dart
│   │       │   ├── otp_page.dart
│   │       │   └── registration_page.dart
│   │       └── widgets/
│   │
│   ├── dashboard/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │       ├── bloc/
│   │       ├── pages/dashboard_page.dart
│   │       └── widgets/
│   │
│   ├── mass_schedule/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── events/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── parish_id/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── family/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── profile/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── sacraments/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── donations/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── prayer_requests/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── announcements/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── notifications/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── sunday_school/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── certificate_requests/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── hall_booking/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── live_mass/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── settings/
│   │   └── presentation/
│   │
│   └── contact_parish/
│       └── presentation/
│
└── shared/
    ├── models/
    ├── enums/
    └── widgets/
```

### Feature structure convention

Within a feature, adapt as it grows:

```text
feature_name/
├── data/
│   ├── models/
│   ├── datasources/
│   └── repositories/
├── domain/
│   ├── entities/
│   └── repositories/
└── presentation/
    ├── bloc/ or cubit/
    ├── pages/
    └── widgets/
```

### Suggested packages

Confirm package versions with `flutter pub outdated` and compatibility before adding them.

- `flutter_bloc` — state management
- `dio` — HTTP client
- `go_router` — routing (or the project’s existing router)
- `flutter_secure_storage` — secure token storage
- `intl` — date/currency formatting
- `qr_flutter` — QR display, if needed
- `image_picker` — profile photo upload, if API requires it
- `cached_network_image` — remote images, if useful
- `url_launcher` — call, email, web/map links
- `firebase_messaging` — push notifications, only if Firebase/backend setup is available
- `flutter_localizations` — localization support

Do not add packages merely because they are listed here. Verify requirements and compatibility.

---

## 5. 30-Day Schedule

> Reserve time every day for review and committing code. This schedule assumes backend APIs/documentation are available progressively. If an endpoint is delayed, complete the UI and service contract using mock data, then integrate when ready.

### Week 1 — Setup, design system and authentication

| Day | Tasks | Deliverable |
|---|---|---|
| **Day 1** | Review task matrix, mockup, endpoint docs; confirm scope, dependencies and API gaps; create task checklist | Scope and dependency list |
| **Day 2** | Create Flutter project structure; setup Git branches; dependencies; app bootstrap and environments | Clean project skeleton |
| **Day 3** | Theme, colors, typography, spacing, reusable buttons, fields, cards, loader/error/empty states | Design system |
| **Day 4** | Routing, app shell, bottom navigation, page transitions and route guards | Navigation foundation |
| **Day 5** | Welcome/login UI, validation, auth datasource/repository and API integration | Login flow |
| **Day 6** | OTP UI, resend/verify states, token persistence, logout/session handling | OTP/session flow |
| **Day 7** | Registration UI, form validation, API/mock integration; Week 1 review and tests | Auth/registration MVP |

### Week 2 — Core parishioner screens

| Day | Tasks | Deliverable |
|---|---|---|
| **Day 8** | Dashboard UI, reusable summary/quick-action components, API integration | Dashboard |
| **Day 9** | Mass schedule, date/category grouping, loading/error/empty states | Mass schedule |
| **Day 10** | Events list, filters/search if supported, event cards and API | Events list |
| **Day 11** | Event detail and RSVP/register flow; validation and response states | Event details/RSVP |
| **Day 12** | Parish ID card, member data, QR display and download/share feasibility | Digital ID |
| **Day 13** | Family profile and family-member list/details | Family screens |
| **Day 14** | Profile view/edit, photo upload if supported, sacraments history; Week 2 review | Profile + sacrament views |

### Week 3 — Transactions, requests and communications

| Day | Tasks | Deliverable |
|---|---|---|
| **Day 15** | Donation flow UI, amount/fund selection and payment handoff integration | Donation flow |
| **Day 16** | Donation history, status display, receipt details/download/share | Contribution history |
| **Day 17** | Prayer request form, category, privacy handling and validation | Prayer request submission |
| **Day 18** | Prayer request list/status (if API supports); handle request states | Request tracking |
| **Day 19** | Announcement feed, details, read/unread states | Announcements |
| **Day 20** | Notification screen, routing from notification, push setup if dependencies are ready | Notification flow |
| **Day 21** | Sunday School view, certificate request form and submission/tracking UI | Sunday School + certificate request |

### Week 4 — Remaining features, integration and testing

| Day | Tasks | Deliverable |
|---|---|---|
| **Day 22** | Hall booking inquiry UI, validation and availability/API flow | Hall booking |
| **Day 23** | Live Mass screen, external stream handling and unavailable/error states; settings/help/contact | Remaining screens |
| **Day 24** | API integration sweep: replace temporary mock data where APIs are ready; review DTOs and error handling | Integration pass |
| **Day 25** | Unit tests: validators, formatting, Cubit/Bloc logic, repositories with mocks | Unit-test pass |
| **Day 26** | Widget tests for auth, dashboard, core lists, forms and error states | Widget-test pass |
| **Day 27** | Integration/manual flow testing on emulator/device; auth to key flows | Integration QA |
| **Day 28** | Regression, UI responsiveness, accessibility basics, offline/network failure handling | Regression pass |
| **Day 29** | Bug fixing, retest fixes, APK build and smoke test | Candidate build |
| **Day 30** | Final QA checklist, documentation, known issues, handover and release build | Final delivery |

---

## 6. Daily Workflow

Use a consistent loop each day:

1. **Plan:** Pick the day's tasks and acceptance criteria.
2. **Build:** UI → state management → repository/API connection.
3. **Verify:** Test success, loading, empty, error and validation states.
4. **Commit:** Small, descriptive Git commit.
5. **Update:** Mark task progress and note blockers/API gaps.

Suggested Git commit examples:

```text
feat(auth): implement login and otp screens
feat(events): add event listing and detail flow
feat(donations): implement contribution history
test(auth): add login validation widget tests
fix(profile): handle missing member photo
```

---

## 7. API Integration Strategy

### Before integrating a feature

- Confirm endpoint, method, request body and response schema.
- Confirm authentication requirements.
- Confirm pagination/filter parameters.
- Confirm success and failure response formats.
- Confirm expected empty-data behavior.
- Confirm ownership/privacy restrictions.
- Confirm endpoint availability in the test environment.

### Feature implementation order

```text
Screen / Widget
      ↓
Cubit / Bloc
      ↓
Repository interface
      ↓
Repository implementation
      ↓
Datasource / Dio
      ↓
Backend API
```

Keep API calls out of widgets. State should expose clear states, for example:

- Initial
- Loading
- Success (including empty result)
- Failure

### Backend dependency tracking

Maintain a small API dependency table:

| Feature | Endpoint confirmed? | API ready? | Mock fallback? | Blocker / owner |
|---|---|---|---|---|
| Auth | | | | |
| Dashboard | | | | |
| Mass schedule | | | | |
| Events | | | | |
| Digital ID | | | | |
| Family | | | | |
| Profile | | | | |
| Sacraments | | | | |
| Donations | | | | |
| Prayer requests | | | | |
| Announcements | | | | |
| Notifications | | | | |
| Sunday School | | | | |
| Certificate request | | | | |
| Hall booking | | | | |
| Live Mass | | | | |

---

## 8. Testing Plan

### A. Unit tests

Test logic without rendering UI:

- Form validators (required fields, phone, email, password/OTP constraints).
- Date and currency formatting.
- State-management logic for success/error/loading.
- Repository behavior with mocked datasource.
- Pagination and filters, if implemented.
- Request-state transitions where applicable.

### B. Widget tests

Cover the key screens and reusable components:

- Login and OTP form validation.
- Registration validation.
- Dashboard renders expected sections.
- Events list renders empty, loading and populated states.
- Event RSVP controls and response states.
- Digital ID renders member details and QR.
- Family/profile information.
- Donation amount selection and history.
- Prayer request form.
- Certificate and hall-booking validation.
- Error/empty/loading components.
- Bottom navigation and routing.

### C. Integration tests

Test end-to-end flows where the test environment supports them:

1. Launch app → login → OTP → dashboard.
2. Dashboard → Mass schedule.
3. Dashboard → events → event detail → RSVP.
4. Dashboard → digital ID.
5. Dashboard → family → member/profile.
6. Dashboard → sacrament history.
7. Donation selection → payment handoff → history/receipt (sandbox only).
8. Prayer request → submission confirmation → tracking.
9. Announcement → notification/navigation.
10. Certificate request → submission.
11. Hall inquiry → submission.
12. Logout → return to login.

### D. Manual test matrix

| Area | Test cases |
|---|---|
| Authentication | Valid/invalid inputs, OTP failure, resend, network loss, expired session |
| Navigation | Back behavior, bottom navigation, deep links if supported |
| Forms | Required fields, invalid formats, long inputs, keyboard behavior |
| API | 200/success, empty response, 4xx, 5xx, timeout, offline |
| Data | Missing optional values, long names, null images, large lists |
| Payments | Cancelled, failed, pending and successful sandbox flows |
| Privacy | Only show data belonging to logged-in member; confidential requests |
| UI | Small/large screen, overflow, scrolling, orientation if supported |
| Accessibility | Contrast, labels, touch targets, text scaling where feasible |
| Regression | Re-test critical flows after fixes |

### E. Devices

Minimum testing targets:

- Android emulator — one recent Android version.
- Physical Android device — at least one.
- Additional device/version if time permits.

Record device, Android version, build, tester and result.

---

## 9. QA Bug Log Template

| ID | Screen | Issue | Severity | Steps to reproduce | Expected | Actual | Status |
|---|---|---|---|---|---|---|---|
| BUG-001 | | | | | | | |

Severity guideline:

- **Critical:** App crashes, security/privacy failure, blocking auth or major transaction failure.
- **High:** Major feature unusable.
- **Medium:** Feature works with significant defect or workaround.
- **Low:** Cosmetic, spacing or minor behavior issue.

---

## 10. Risk & Contingency Plan

| Risk | Impact | Mitigation |
|---|---|---|
| Backend endpoint delayed | Feature integration blocked | Build UI with typed mock data and repository contract; track blocker |
| API schema changes | Rework | Keep DTOs and datasource isolated; confirm contracts early |
| Scope expansion | 30-day deadline slips | Prioritize must-have user flows; move extras to backlog |
| Payment setup delayed | Payment flow cannot be production-tested | Use sandbox/handoff placeholder; test UI and response states |
| Push setup delayed | Notification delivery unavailable | Complete feed/UI and local test states; document dependency |
| QA time squeezed | Bugs remain | Protect Days 25–30; do not consume QA time with late scope additions |
| Package incompatibility | Build delays | Verify Flutter/package compatibility early and lock tested versions |

---

## 11. Priority Order if Time Is Tight

### P0 — Must deliver

- Authentication / OTP / registration
- Dashboard
- Mass schedule
- Events list/details
- Member profile
- Family view
- Digital Parish ID
- Announcements
- Core navigation
- Critical testing

### P1 — Deliver if dependencies permit

- Sacrament history
- Donation history and receipts
- Prayer request submission/tracking
- Certificate request
- Notifications
- Sunday School

### P2 — Dependency-heavy / polish

- Payment gateway production integration
- Live stream integration
- Hall availability integration
- Advanced localization and extra UI refinements
- Optional sharing/download features

Prioritization is a contingency, not a reason to skip agreed features without communicating the change.

---

## 12. Milestone Checkpoints

| Checkpoint | Target | What must be demonstrable |
|---|---|---|
| Foundation | Day 4 | Project, theme, routing and reusable components |
| Auth milestone | Day 7 | Login, OTP and registration |
| Core screens | Day 14 | Dashboard, schedule, events, ID, family, profile and sacraments |
| User services | Day 21 | Donations, prayer, announcements, notifications and certificate-related work |
| Feature complete | Day 23 | Hall booking, live Mass, settings/contact |
| Integration complete | Day 24 | APIs connected or gaps documented |
| QA complete | Day 28 | Unit/widget/integration/manual tests completed; regression |
| Release candidate | Day 29 | Build and smoke test |
| Delivery | Day 30 | Final build, known-issues list and handover |

---

## 13. Final Day-30 Checklist

- [ ] All agreed screens implemented.
- [ ] Navigation reviewed.
- [ ] API integration reviewed.
- [ ] API blockers documented.
- [ ] Unit tests run.
- [ ] Widget tests run.
- [ ] Integration/manual tests run.
- [ ] Critical/high bugs resolved.
- [ ] Regression tests completed.
- [ ] Android build generated.
- [ ] Build installed and smoke-tested.
- [ ] README/setup instructions updated.
- [ ] Known limitations documented.
- [ ] Final handover completed.

---

## 14. Recommended README / Handover Contents

- Project overview and scope.
- Flutter/Dart versions.
- Installation and setup.
- Environment configuration.
- API base URL configuration.
- Authentication/session flow.
- Feature list.
- Folder structure.
- How to run tests.
- Build commands.
- Known issues and backend dependencies.

---

**Planning note:** This is a time-boxed 30-day plan. Feature scope and acceptance criteria should be frozen at the end of Day 1. Backend/API dependencies should be reviewed daily. Reserve the final six days primarily for testing, regression, bug fixing and delivery rather than new feature work.
