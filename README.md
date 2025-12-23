# Smart Travel Alarm App (Flutter)

# App Workflow

1. App Start & Initialization
The app initializes Flutter bindings in main.dart.
Then OnBoardingApp sets up the global theme, system UI, and GetX routing.

2. Onboarding Flow
The app starts with onboarding screens built using PageView.
OnboardingController tracks the current page using reactive state.
Users can navigate using Next or skip onboarding.
After completion, the app moves to the Location Access screen.

3. Location Access
LocationController handles location permission, GPS fetching, and reverse geocoding.
A loading indicator is shown while fetching data.
If permission fails, users can retry or use a default location.
The selected location is passed to the Home screen via GetX navigation.

4. Home & Alarm System
The Home screen displays the selected location and alarm list.
AlarmController manages alarm creation, toggling, and persistence using SharedPreferences.
Users can add alarms via time picker and enable/disable them.
Turning off an alarm triggers a local notification.

5. Responsive UI & Reusability
A custom Responsive helper adapts UI elements for different screen sizes.
Reusable widgets and centralized colors/strings.

# Screenshots
<p align="center">
  <img src="https://github.com/user-attachments/assets/10d4c0cf-27b1-41c8-b9f6-bcef9823b2ff" width="200" height="4000" />
  <img src="https://github.com/user-attachments/assets/7cfc2d5c-a013-4241-b4c5-26c1c4c6d8e9" width="200" height="400" />
  <img src="https://github.com/user-attachments/assets/23ab1c92-b5d5-4380-8815-e8aa90a3ffc8" width="200" height="400" />
  <img src="https://github.com/user-attachments/assets/28e2493c-71f0-4d24-9dae-02393b768ad8" width="200" height="400" />
</p>

<p align="center">
  <img src="https://github.com/user-attachments/assets/01b93ec6-f3b3-4cd2-8bd0-2cc6d7dfb852" width="200" height="400" />
  <img src="https://github.com/user-attachments/assets/cf1997c7-880e-42b9-9f3c-39a4a896d7c4" width="200" height="400" />
  <img src="https://github.com/user-attachments/assets/c045e750-dde4-434d-99a6-310138578d05" width="200" height="400" />

</p>


# Project Structure
lib/
│
├── common_widgets/
│ ├── custom_title_subtitle.dart
│ ├── primary_button.dart
│ └── secondary_button.dart
│
├── constants/
│ ├── app_colors.dart
│ └── app_strings.dart
│
├── features/
│ ├── onboarding/
│ │ ├── controller/
│ │ │ └── on_boarding_controller.dart
│ │ ├── model/
│ │ │ └── onboarding_model.dart
│ │ ├── screens/
│ │ │ └── onboarding_page.dart
│ │ └── widgets/
│ │    ├── onboarding_item_view.dart
│ │    └── page_indicator.dart
│ │
│ ├── location/
│ │ ├── controller/
│ │ │ └── location_controller.dart
│ │ └── screens/
│ │   └── location_access_page.dart
│ │
│ └── home/
│ ├── controllers/
│ │ └── alarm_controller.dart
│ └── screens/
│   └── home.dart
│
├── helpers/
│ ├── responsive.dart
│ └── sharedpreferences_helper/
│   └── alarm_storage.dart
│
├── network/
│ └── routes.dart
│
├── onboarding_app.dart
└── main.dart


---

## Tools & Packages Used

| Package | Purpose |
|------|--------|
| `get` | State management & routing |
| `geolocator` | Fetch device GPS location |
| `geocoding` | Reverse geocoding |
| `flutter_local_notifications` | Local notifications |
| `permission_handler` | Runtime permission handling |
| `shared_preferences` | Local data persistence |
| `intl` | Date formatting |
| `device_preview` | Responsive UI testing |

---



