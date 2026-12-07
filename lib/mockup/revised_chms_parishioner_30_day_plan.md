# ChMS Parishioner / User App — Revised 30-Day Frontend & Testing Plan

**Project:** Church Management Software (ChMS) — Parishioner / User Mobile App  
**Duration:** 30 days (frontend development, API integration, QA, bug fixing and handover)  
**Platform:** Flutter (Android-first; responsive architecture where practical)  
**Planning inputs:**  
1. The supplied **screen-wise Church Connect HTML gallery** — visual reference for the mobile UI, screen layouts, navigation patterns and reusable components.  
2. The supplied **ChMS Parishioner / User App — 30-Day Frontend & Testing Plan** — functional scope, technical structure, API strategy, testing requirements and delivery expectations.  
**Owner:** Mobile / Frontend Developer

---

## 1. Project Goal

Deliver a functional and tested parishioner-facing Flutter application within 30 days. The HTML gallery is the UI reference; it is not the implementation itself. Flutter screens should follow the agreed visual direction while using the exact feature scope in this plan.

The delivery includes:
- All agreed parishioner-facing screens and navigation.
- Reusable theme, typography, spacing, form fields, buttons, cards and feedback components.
- Form validation and loading, empty, success and error states.
- State management and repository-based API integration where endpoints are available.
- Mock data/services for features whose backend endpoints are not ready.
- Unit, widget, integration and manual testing.
- Android release build, smoke test and handover documentation.

### Definition of Done

- [ ] Every in-scope screen in the screen inventory is implemented and reachable.
- [ ] UI follows the HTML gallery's visual direction, adapted properly to Flutter and different device sizes.
- [ ] Navigation, back behavior and bottom navigation are tested.
- [ ] Forms include validation and submission feedback.
- [ ] API integration is completed for confirmed and available endpoints.
- [ ] API gaps and backend dependencies are documented; mock services are used where needed.
- [ ] Critical screens and logic have unit/widget test coverage.
- [ ] Key user journeys have been tested on an Android emulator and at least one physical Android device.
- [ ] Critical/high-severity bugs are fixed; remaining issues are documented.
- [ ] Release APK is generated, installed and smoke-tested.

---

## 2. Scope and Screen-Gallery Alignment

### 2.1 In-scope parishioner features

The following features define the 30-day mobile sprint:

1. Splash / welcome and parish entry.
2. Login, OTP verification and registration.
3. Parishioner dashboard.
4. Mass and service schedule.
5. Parish events list, event details and RSVP / registration.
6. Digital Parishioner ID, including QR display when supported by backend data.
7. Family profile and linked family-member view.
8. Personal member profile and edit-profile request.
9. Sacrament history.
10. Donations / Give flow, donation history and receipt.
11. Prayer intention submission and request status.
12. Announcements and notifications.
13. Sunday School view for student / parent information, where relevant data is available.
14. Certificate request and request status.
15. Hall / facility booking inquiry.
16. Live Mass / stream entry screen.
17. Settings, language/preferences, help and contact parish.

### 2.2 Screen inventory for implementation

The following is the implementation checklist. Related gallery views may be combined into a single Flutter page with tabs, sections or detail routes where that is the best user experience; each listed user journey must still be accessible.

| # | Screen / flow | UI reference / implementation notes |
|---:|---|---|
| 01 | Splash / Welcome | Use the gallery's welcome visual direction; app entry and parish identity |
| 02 | Parish selection / entry | Diocese and parish selection, if required by the confirmed onboarding flow |
| 03 | Login | Mobile/email or Member ID login according to backend authentication contract |
| 04 | OTP verification | OTP input, resend timer, invalid/expired/loading/success states |
| 05 | Registration | Parishioner/family registration form and validation |
| 06 | Dashboard | Welcome panel, quick actions, Mass summary, events and announcements |
| 07 | Mass schedule | Mass/service list, details and date/category filtering if supported |
| 08 | Events list | Event cards, search/category filter if supported |
| 09 | Event details & RSVP | Event information, member selection/registration and status |
| 10 | Digital Parishioner ID | Member details and QR; share/download only if supported |
| 11 | Family profile | Family summary and linked dependents |
| 12 | Member profile | Personal information, profile completion and edit request |
| 13 | Edit profile request | Editable fields and submission/approval feedback |
| 14 | Sacrament history | Read-only sacramental timeline/history |
| 15 | Donations / Give | Fund/category selection, amount and payment handoff |
| 16 | Donation history | Contribution list, status and filtering/pagination if available |
| 17 | Donation receipt | Receipt details and download/share if supported |
| 18 | Prayer requests | Intention form, category/privacy option and validation |
| 19 | Prayer request status | Submitted request list and status tracking if API supports it |
| 20 | Announcements | Parish announcement feed and detail/read state |
| 21 | Notifications | Notification list, unread state and destination navigation |
| 22 | Sunday School | Student/parent information, attendance or lesson data where relevant and available |
| 23 | Certificate request & status | Application form and request tracking |
| 24 | Hall / facility booking inquiry | Inquiry form and availability/request status where supported |
| 25 | Live Mass | Stream entry, schedule, unavailable and error states |
| 26 | Settings & preferences | Language and app preferences |
| 27 | Help & contact parish | Support information and call/email/map actions where supported |

**Inventory note:** The original planning document's screen inventory lists 23 numbered feature groups, with several groups containing more than one page or state. The expanded list above separates those flows into 27 practical Flutter screen/page destinations so implementation and testing can be tracked clearly. This is not a commitment to create 27 unrelated top-level routes; related screens can share a feature module.

### 2.3 How to use the supplied HTML gallery

Use the HTML file as the visual baseline for:
- Color palette, typography hierarchy, card treatments, spacing and icon style.
- Dashboard and feature entry points.
- Mobile screen composition and form layouts.
- Navigation concepts and screen grouping.

Before implementing each feature:
1. Locate its corresponding screen(s) in the HTML gallery.
2. Confirm that the screen belongs to the parishioner scope above.
3. Adapt the visual design to the actual Flutter app architecture and device sizes.
4. Add states not shown in the static/demo gallery: loading, empty, validation error, API failure, success and permission/availability states.
5. Do not implement demo-only data or actions as real functionality without a matching backend contract.

### 2.4 Items in the HTML gallery that are not part of this 30-day commitment by default

The gallery contains additional concepts beyond the parishioner plan. Do not include these in the sprint unless the project owner/backend task matrix explicitly confirms them:
- Ward Leader dashboard and ward-management tools.
- Ward family directory, prayer-meeting attendance, family-visit log, ward announcements and offline collection log.
- Blood donor directory.
- Cemetery / family vault.
- Parish survey and election.
- Visitor registration.
- Expanded rental catalog, rental inventory and booking administration beyond the parishioner hall-booking inquiry.
- Other administrative, accountant, priest, council or Web Admin Portal workflows.

These can remain as future-scope references in the HTML gallery, but they are excluded from the 30-day parishioner delivery.

### 2.5 Backend task-matrix references

Coordinate with backend using the supplied references:
- **CHMS-108:** Cross-platform mobile framework and authentication setup (JWT, biometric login, splash).
- **CHMS-109:** Digital Parishioner ID and dynamic QR.
- **CHMS-110:** In-app donations and contribution history.
- **CHMS-111:** Push notifications and parish announcement feed.
- **CHMS-112:** Family profile and dependent member directory.
- **CHMS-113:** Prayer request submission and Mass booking/intention flow.
- **CHMS-101:** Online certificate request/verification workflow.
- **CHMS-103–107:** Public portal items may overlap with user flows; confirm shared APIs and ownership.
- **CHMS-129:** Malayalam and English UI/input support; confirm translation content and acceptance criteria.

The gallery includes some concepts not explicitly included in this 30-day user-section scope. Confirm API and ownership before adding them.

### 2.6 Out of scope unless separately assigned

- Admin, accountant, priest, ward-leader and council-management interfaces.
- Backend schema or API development.
- Full streaming infrastructure.
- Payment gateway certification and production merchant setup.
- Complex offline synchronization.
- Full parish GIS mapping.
- Advanced analytics/reporting.
- Backend workflows not exposed to parishioner users.

---

## 3. Flutter Architecture and Folder Structure

Use feature-first organization with separation between presentation, state management, domain/repository contracts and data implementation. Avoid unnecessary layers for simple features, but keep UI and API concerns separate.

```text
lib/
├── main.dart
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
│       ├── validators.dart
│       ├── date_formatters.dart
│       └── currency_formatter.dart
├── features/
│   ├── auth/
│   ├── dashboard/
│   ├── mass_schedule/
│   ├── events/
│   ├── parish_id/
│   ├── family/
│   ├── profile/
│   ├── sacraments/
│   ├── donations/
│   ├── prayer_requests/
│   ├── announcements/
│   ├── notifications/
│   ├── sunday_school/
│   ├── certificate_requests/
│   ├── hall_booking/
│   ├── live_mass/
│   ├── settings/
│   └── contact_parish/
└── shared/
    ├── models/
    ├── enums/
    └── widgets/
```

### Feature structure convention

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

Confirm package versions using `flutter pub outdated` and compatibility checks before adding packages.

- `flutter_bloc` — state management.
- `dio` — HTTP client.
- `go_router` — routing, or the project's existing router.
- `flutter_secure_storage` — secure token storage.
- `intl` — date and currency formatting.
- `qr_flutter` — QR display, if needed.
- `image_picker` — profile photo upload, if required by API.
- `cached_network_image` — remote images, if useful.
- `url_launcher` — call, email, web and map links.
- `firebase_messaging` — push notifications, only if Firebase/backend setup is available.
- `flutter_localizations` — localization support.

Do not add packages merely because they are listed. Verify the actual requirement and package compatibility.

---

## 4. Revised 30-Day Schedule

The schedule uses the supplied HTML gallery for visual guidance and the supplied feature list for scope. Backend APIs are assumed to become available progressively. If an endpoint is delayed, finish the UI and repository contract with mock data, record the blocker and integrate when the endpoint is ready.

### Week 1 — Project foundation, design system and authentication

| Day | Tasks | Deliverable |
|---:|---|---|
| **1** | Review the HTML gallery and this plan; compare every gallery screen with the in-scope inventory; confirm P0/P1 scope, task-matrix ownership, endpoint availability and API gaps | Screen-to-feature mapping, frozen scope and dependency list |
| **2** | Set up Flutter project structure, Git branches, environments and approved dependencies; create feature folders | Clean project skeleton |
| **3** | Implement theme from the HTML reference: colors, typography, spacing, reusable buttons, fields, cards, app bars, bottom navigation and loading/empty/error widgets | Reusable design system |
| **4** | Implement app shell, GoRouter/current routing setup, route guards, navigation and responsive phone layouts | Navigation foundation |
| **5** | Implement splash/welcome, parish entry if required, login UI, form validation, auth datasource/repository contract and API/mock integration | Login flow |
| **6** | Implement OTP verification, resend/verify/loading/error states, token persistence and session/logout handling | OTP and session flow |
| **7** | Implement registration form, validation and API/mock submission; review and test the complete authentication journey | Authentication and registration MVP |

### Week 2 — Core parishioner experience

| Day | Tasks | Deliverable |
|---:|---|---|
| **8** | Implement dashboard based on the HTML gallery; build reusable quick-action, summary, event and announcement components; integrate available dashboard APIs | Parishioner dashboard |
| **9** | Implement Mass/service schedule, schedule details and date/category grouping or filters if supported; include loading/empty/error states | Mass schedule |
| **10** | Implement events list, event cards, search/category filters if supported and event navigation | Events list |
| **11** | Implement event details and RSVP/registration flow; validate member selection and handle response states | Event details and RSVP |
| **12** | Implement Digital Parishioner ID, member data and QR display; assess share/download feasibility against backend support | Digital Parishioner ID |
| **13** | Implement family profile and linked family-member list/details | Family screens |
| **14** | Implement member profile, edit-profile request and sacrament history; review and test core screens | Profile and sacrament views |

### Week 3 — Donations, requests and parish communication

| Day | Tasks | Deliverable |
|---:|---|---|
| **15** | Implement donation/Give UI, category/fund selection, amount validation and payment handoff contract | Donation flow |
| **16** | Implement donation history, payment status and receipt details; add download/share only if supported | Donation history and receipt |
| **17** | Implement prayer request form, category, privacy handling and validation | Prayer request submission |
| **18** | Implement prayer request list/status tracking where supported; handle submitted, pending, completed and failure states according to API contract | Prayer request tracking |
| **19** | Implement announcement feed and announcement detail/read state | Announcements |
| **20** | Implement notification list, unread state and navigation from notification; configure push only if Firebase/backend dependencies are ready | Notification flow |
| **21** | Implement Sunday School parent/student view using confirmed available data; implement certificate request and request-status UI | Sunday School and certificate request |

### Week 4 — Remaining features, integration and QA

| Day | Tasks | Deliverable |
|---:|---|---|
| **22** | Implement hall/facility booking inquiry form, validation and availability/request flow where supported | Hall booking inquiry |
| **23** | Implement Live Mass entry, stream unavailable/error states, Settings, language/preferences, Help and Contact Parish | Remaining in-scope screens |
| **24** | Perform API integration sweep; replace mock data where endpoints are ready; review DTOs, null handling, authentication and error handling | Integration pass and API gap report |
| **25** | Unit tests for validators, formatting, Cubit/Bloc logic and repository behavior using mocks | Unit-test pass |
| **26** | Widget tests for authentication, dashboard, lists, forms, Digital ID and loading/empty/error states | Widget-test pass |
| **27** | Integration/manual testing on emulator and physical device; execute critical user journeys | Integration QA report |
| **28** | Regression, responsive layout, accessibility basics, network failure handling and bug triage | Regression pass and prioritized bug log |
| **29** | Fix critical/high bugs, retest fixes, generate Android release candidate and smoke-test installation | Release candidate |
| **30** | Final QA checklist, known-issues/API-gap documentation, README/setup instructions and handover | Final build and handover |

---

## 5. Daily Development Workflow

Use the same loop every day:

1. **Plan:** Select the day's tasks and acceptance criteria.
2. **Reference:** Review the corresponding screen in the HTML gallery.
3. **Build UI:** Implement the Flutter layout and reusable widgets.
4. **Add behavior:** Implement Cubit/Bloc, validation and navigation.
5. **Integrate:** Connect repository/API when the endpoint contract is confirmed; otherwise use mock data behind the repository.
6. **Verify:** Test success, loading, empty, error and validation states.
7. **Commit:** Make a small, descriptive Git commit.
8. **Update:** Record progress, API gaps and blockers.

Suggested Git commits:

```text
feat(auth): implement login and otp screens
feat(dashboard): add parishioner dashboard
feat(events): add event listing and detail flow
feat(donations): implement contribution history
test(auth): add login validation widget tests
fix(profile): handle missing member photo
```

---

## 6. API Integration Strategy

### Before integrating a feature

Confirm:
- Endpoint URL and HTTP method.
- Request body and response schema.
- Authentication requirements and token refresh behavior.
- Pagination and filter parameters.
- Success and failure response formats.
- Empty-data behavior.
- Ownership and privacy restrictions.
- Endpoint availability in the test environment.

### Feature implementation flow

```text
Flutter Screen / Widget
        ↓
     Cubit / Bloc
        ↓
 Repository Interface
        ↓
 Repository Implementation
        ↓
 Datasource / Dio Client
        ↓
    Backend API
```

Keep API calls out of widgets. State should expose clear states:
- Initial.
- Loading.
- Success (including empty result).
- Failure.

### API dependency tracker

| Feature | Endpoint confirmed? | API ready? | Mock fallback? | Blocker / owner |
|---|---|---|---|---|
| Authentication / OTP | | | | |
| Registration | | | | |
| Dashboard | | | | |
| Mass schedule | | | | |
| Events / RSVP | | | | |
| Digital Parishioner ID | | | | |
| Family | | | | |
| Profile / profile update | | | | |
| Sacraments | | | | |
| Donations / history / receipt | | | | |
| Prayer requests / tracking | | | | |
| Announcements | | | | |
| Notifications / push | | | | |
| Sunday School | | | | |
| Certificate request / status | | | | |
| Hall booking inquiry | | | | |
| Live Mass | | | | |
| Settings / Help / Contact | | | | |

---

## 7. Testing Plan

### A. Unit tests

Test logic without rendering UI:
- Required-field, phone, email, password and OTP validators.
- Date and currency formatting.
- State-management loading/success/empty/error behavior.
- Repository behavior with mocked datasource.
- Pagination and filters, if implemented.
- Request-state transitions where applicable.

### B. Widget tests

Cover:
- Login, OTP and registration validation.
- Dashboard sections and navigation actions.
- Mass schedule loading, empty and populated states.
- Events list and RSVP controls.
- Digital ID member details and QR rendering.
- Family and profile information.
- Sacrament history.
- Donation amount selection, history and receipt.
- Prayer request form and status.
- Announcement and notification lists.
- Sunday School view.
- Certificate and hall-booking validation.
- Settings/help/contact controls.
- Shared loading, empty and error components.
- Bottom navigation and routing.

### C. Integration tests

Test end-to-end flows where the test environment supports them:

1. Launch app → welcome/login → OTP → dashboard.
2. Registration → submission confirmation.
3. Dashboard → Mass schedule.
4. Dashboard → events → event details → RSVP.
5. Dashboard → Digital Parishioner ID.
6. Dashboard → family → member/profile.
7. Dashboard → sacrament history.
8. Donation selection → payment handoff → history/receipt (sandbox only).
9. Prayer request → submission confirmation → tracking.
10. Announcement → notification/navigation.
11. Sunday School view.
12. Certificate request → submission/status.
13. Hall booking inquiry → submission/status.
14. Live Mass entry → stream or unavailable state.
15. Settings/help/contact navigation.
16. Logout → return to login.

### D. Manual test matrix

| Area | Test cases |
|---|---|
| Authentication | Valid/invalid inputs, OTP failure, resend, expired OTP, network loss, expired session |
| Navigation | Back behavior, bottom navigation, route guards and deep links if supported |
| Forms | Required fields, invalid formats, long inputs, keyboard behavior and submission feedback |
| API | Success, empty response, 4xx, 5xx, timeout and offline |
| Data | Missing optional values, long names, null images and large lists |
| Payments | Cancelled, failed, pending and successful sandbox flows |
| Privacy | Only show data belonging to logged-in member; protect confidential prayer requests |
| UI | Small/large screen, overflow, scrolling and orientation if supported |
| Accessibility | Contrast, labels, touch targets and text scaling where feasible |
| Regression | Re-test critical flows after fixes |

### E. Device targets

Minimum:
- Android emulator — one recent Android version.
- Physical Android device — at least one.
- Additional device/version if time permits.

Record device, Android version, build, tester and result.

---

## 8. QA Bug Log

| ID | Screen | Issue | Severity | Steps to reproduce | Expected | Actual | Status |
|---|---|---|---|---|---|---|---|
| BUG-001 | | | | | | | |

Severity:
- **Critical:** App crashes, security/privacy failure, blocking authentication or major transaction failure.
- **High:** Major feature unusable.
- **Medium:** Feature works with significant defect or workaround.
- **Low:** Cosmetic, spacing or minor behavior issue.

---

## 9. Risks and Contingency Plan

| Risk | Impact | Mitigation |
|---|---|---|
| Backend endpoint delayed | Feature integration blocked | Build UI with typed mock data and repository contract; track blocker |
| API schema changes | Rework | Isolate DTOs and datasources; confirm contracts early |
| Scope expansion from gallery concepts | 30-day deadline slips | Use the in-scope inventory; keep extra gallery screens in backlog |
| Payment setup delayed | Payment flow cannot be production-tested | Use sandbox/handoff placeholder; test UI and response states |
| Push setup delayed | Notification delivery unavailable | Complete notification feed/UI and local test states; document dependency |
| Sunday School data/API unavailable | Feature cannot show live data | Confirm relevance and data contract early; use documented mock state if permitted |
| QA time squeezed | Bugs remain | Protect Days 25–30; do not consume QA time with late scope additions |
| Package incompatibility | Build delays | Verify Flutter/package compatibility early and lock tested versions |

---

## 10. Priority Order if Time Is Tight

### P0 — Must deliver

- Authentication, OTP and registration.
- Dashboard and core navigation.
- Mass schedule.
- Events list/details and RSVP.
- Member profile and family view.
- Digital Parishioner ID.
- Announcements.
- Critical testing.

### P1 — Deliver if dependencies permit

- Sacrament history.
- Donation history and receipts.
- Prayer request submission/tracking.
- Certificate request.
- Notifications.
- Sunday School.

### P2 — Dependency-heavy / polish

- Payment gateway production integration.
- Live stream integration.
- Hall availability integration.
- Advanced localization and additional UI refinements.
- Optional sharing/download features.

Prioritization is a contingency, not permission to silently remove an agreed feature. Communicate any scope change.

---

## 11. Milestone Checkpoints

| Checkpoint | Target | Demonstrable result |
|---|---:|---|
| Scope and gallery mapping | Day 1 | In-scope screen map and API dependency list |
| Foundation | Day 4 | Project, theme, routing and reusable components |
| Authentication | Day 7 | Login, OTP and registration |
| Core parishioner screens | Day 14 | Dashboard, Mass, events, ID, family, profile and sacraments |
| User services | Day 21 | Donations, prayer, announcements, notifications, Sunday School and certificate request |
| Feature complete | Day 23 | Hall booking inquiry, Live Mass, settings/help/contact |
| Integration review | Day 24 | APIs connected or gaps documented |
| QA complete | Day 28 | Unit/widget/integration/manual tests and regression |
| Release candidate | Day 29 | Android build and smoke test |
| Delivery | Day 30 | Final build, known-issues list and handover |

---

## 12. Final Day-30 Checklist

- [ ] All agreed parishioner screens implemented.
- [ ] HTML gallery references checked against the delivered Flutter UI.
- [ ] Out-of-scope gallery concepts excluded or explicitly approved.
- [ ] Navigation and route behavior reviewed.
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

## 13. README / Handover Contents

- Project overview and parishioner scope.
- Flutter/Dart versions.
- Installation and setup.
- Environment configuration.
- API base URL configuration.
- Authentication/session flow.
- Feature and screen list.
- Folder structure.
- How to run tests.
- Build commands.
- Known issues and backend dependencies.

---

## 14. Planning Notes and Assumptions

1. The supplied HTML gallery is a **visual reference**, not a definitive backend specification.
2. The supplied 30-day plan is the source of truth for the parishioner sprint scope and delivery requirements.
3. The gallery contains additional Ward Leader and other concepts. These are not included in this sprint unless separately assigned.
4. The original document calls out Sunday School, settings/preferences, help and contact-parish work; these must be represented in the Flutter implementation even if the gallery needs corresponding screens added or refined.
5. The original document's scope includes a Mass schedule and event list/detail/RSVP journey. These should be treated as distinct implementation and testable flows.
6. Confirm whether Mass intention booking is included in the parishioner API/task assignment. The backend matrix mentions Mass booking/intention flow under CHMS-113, while the detailed 30-day screen inventory focuses on Mass schedule. Do not assume the two are identical.
7. Confirm which public-portal items (CHMS-103–107) share mobile APIs.
8. Freeze scope and acceptance criteria at the end of Day 1. Review backend dependencies daily.
9. Protect Days 25–30 primarily for testing, regression, bug fixing and delivery rather than new feature work.

**Planning baseline:** This is a time-boxed 30-day plan. The final deliverable is a working, tested parishioner-facing Flutter app—not merely a set of static UI screens.
