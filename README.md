# MatchMyRide
### Match. Ride. Repeat.

MatchMyRide is a Flutter-based carpooling and commute-matching application designed to make shared transportation easier to organise. By connecting people travelling along similar routes and helping commuters identify more suitable shared rides, the platform aims to reduce unnecessary vehicle usage, save travel time, and make everyday transportation more efficient.

Rather than expecting people to find carpool partners themselves, MatchMyRide brings route discovery and ride matching into one platform.

---

## The Problem

Urban transportation is heavily dependent on personal vehicles, contributing to traffic congestion, fuel consumption, and pollution. Although carpooling is a relatively simple solution, finding compatible travel partners often requires considerable manual effort.

A similar problem exists in school transportation. Students frequently join available school vans without necessarily considering whether the vehicle's existing route is the most efficient option for their commute. This can result in unnecessary detours, wasted fuel, and additional travel time.

The underlying problem is not necessarily a lack of shared transportation options, but the difficulty of finding the right match.

## The Solution

MatchMyRide aims to bridge this gap through route-based matching and commute discovery.

The application supports two related use cases:

### 1. Carpool Matching

Users can publish their rides or search for existing rides by providing their starting location, destination, and travel details.

The platform helps connect individuals with compatible journeys, considering factors such as:

- **Route similarity:** Identifying people travelling along similar routes.
- **Gender preferences:** Incorporating gender-based matching preferences.
- **Vehicle compatibility:** Considering the type of vehicle being used.
- **Ride details:** Allowing users to explore available rides and relevant journey information.

By reducing the effort involved in finding travel partners, MatchMyRide makes organising shared journeys more accessible.

### 2. School Commute Optimisation

MatchMyRide also explores the optimisation of school transportation.

Using predefined school van route information, students can identify suitable vans based on their commuting requirements.

The objective is to:
- Reduce unnecessary route detours.
- Minimise fuel consumption.
- Save commuting time for students and drivers.
- Make better use of existing school transportation infrastructure.

---

## Features

The application brings together several components of the commuting experience:

- **User authentication:** Account registration and sign-in workflows.
- **Location-based discovery:** Search for locations and explore routes using map integration.
- **Ride publishing:** Share ride details and make journeys discoverable to other users.
- **Ride search:** Explore available rides based on journey information.
- **Ride management:** View and manage published and booked rides.
- **In-app communication:** Chat functionality for communication between users.
- **Route visualisation:** Map-based location and route interfaces.
- **User profiles:** Profile management and account settings.
- **Notifications:** Notification-related interfaces and infrastructure.
- **School transportation:** Interfaces for exploring predefined school van routes.
- **Additional functionality:** Donation-related interfaces and supporting application features.

---

### Recognition

- **Intel AI Impact Festival 2025:** Recognised as the top 3 submissions representing India at the global festival. 
- **Youth Climate & Conservation fellowship Programme 2025:** Received a a **₹50,000 seed grant** from IUCN CEC and Wildroots India.

---

## Screenshots

A look at the MatchMyRide application.
<img width="1920" height="1080" alt="Screenshot 2026-12-21 021053" src="https://github.com/user-attachments/assets/623b73b3-5c6b-41be-9975-4fd4e986f084" />
<img width="1920" height="1080" alt="Screenshot 2026-12-21 021043" src="https://github.com/user-attachments/assets/e05b4cd5-c15a-4483-80bb-ad4ea4d3495d" />


---

## Technology Stack

MatchMyRide is built using Flutter and Dart, with Firebase services supporting its backend infrastructure.

| Technology | Purpose |
|---|---|
| **Flutter** | Cross-platform mobile application development |
| **Dart** | Application programming language |
| **Firebase Authentication** | User authentication |
| **Cloud Firestore** | Cloud-based application data storage |
| **Firebase Storage** | File and image storage |
| **Firebase Cloud Messaging** | Push notification infrastructure |
| **Google Maps SDK** | Map integration and route visualisation |
| **Google Places API** | Location search and autocomplete |
| **Geolocator & Geocoding** | Location services and address conversion |
| **Provider** | Application state management |
| **SharedPreferences** | Local data persistence |
| **Flutter Polyline Points** | Route polyline handling |

Additional packages are used for UI components, animations, image handling, and other application functionality.

---

## Project Structure

The project follows a modular Flutter structure, separating screens, application logic, data models, and reusable UI components.

```text
lib/
├── main.dart
├── constant.dart
├── firebase_options.dart
│
├── models/
│   ├── user_model.dart
│   ├── publish_model.dart
│   ├── bus_routes_model.dart
│   ├── school_model.dart
│   └── notification_model.dart
│
├── providers/
│   ├── ride_provider.dart
│   ├── validation_provider.dart
│   ├── friend_chat_provider.dart
│   └── notification_provider.dart
│
├── screens/
│   ├── auth screen/
│   ├── carpooling/
│   ├── student/
│   └── splash screen/
│
└── widgets/
    ├── reusable UI components
    ├── navigation components
    └── shared interface elements

assets/
├── images/
└── lottie/
```

---

## Getting Started

### Prerequisites

Before running the project, ensure you have:

- Flutter SDK installed.
- Dart SDK (included with Flutter).
- Android Studio or Xcode for mobile development.
- A configured Firebase project.
- Google Maps and Places API credentials.

### Installation

**1. Clone the repository**

```bash
git clone https://github.com/MyraArora/MatchMyRide.git
cd MatchMyRide
```

**2. Install dependencies**

```bash
flutter pub get
```

**3. Configure Firebase**

Set up a Firebase project and configure the required Android and iOS applications using the FlutterFire CLI.

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

Ensure that the necessary Firebase services, including Authentication, Cloud Firestore, and Storage, are configured.

**4. Configure Google Maps and Places**

Set up the required Google Maps and Places API credentials for the respective platforms.

Do not commit API keys, private credentials, or service-account files to the repository.

**5. Run the application**

```bash
flutter run
```


