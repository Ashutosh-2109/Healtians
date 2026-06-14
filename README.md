# Healthians - Healthcare Management Platform

**Healthians** is a comprehensive, modern, and professional Healthcare Management Platform built with Flutter and Supabase. It provides a unified ecosystem for patients, doctors, and administrators to seamlessly manage medical needs, track health metrics, and streamline healthcare delivery.

## 🏥 Features

The platform is divided into three role-based portals:

### 1. User Portal (Patient)
- **Nearby Hospitals & Navigation**: Locate nearby hospitals and clinics on an interactive map.
- **Doctor Consultation & Booking**: Search for specialized doctors, view profiles, and book appointments (Video/Chat support).
- **Emergency Ambulance Tracker**: One-tap SOS ambulance booking with real-time tracking and estimated arrival times.
- **Diagnostic & Lab Tests**: Book blood tests, MRI scans, and organ tests with home collection options.
- **My Health Tracker**: Daily logging for steps, blood sugar, heart rate, sleep, and weight with graphical trend analysis.
- **Medical Records Management**: Securely store and access past prescriptions, diagnostic reports, and medical history.

### 2. Doctor Portal
- **Patient Queue Management**: View daily appointment schedules and manage the patient queue in real-time.
- **Patient Profile Access**: Review complete medical histories, past prescriptions, and allergy information before consultation.
- **Diagnostic Results Manager**: Upload, review, and manage diagnostic test results for assigned patients.
- **Doctor Community Feed**: A professional social network exclusively for verified doctors to share case studies and medical updates.

### 3. Admin Portal
- **Command Center Dashboard**: Enterprise-grade overview of active users, verified doctors, and active ambulance requests.
- **Verification Pipeline**: Secure verification system to review medical degrees and licenses before approving doctor accounts.

## 🛠️ Technology Stack

- **Frontend**: Flutter (Cross-platform support for iOS, Android, and Web/Desktop)
- **Backend & Auth**: Supabase
- **State Management**: Riverpod
- **Routing**: GoRouter
- **Authentication**: Email/Password and Google Sign-in (OAuth support for Mobile and Desktop)
- **UI System**: Custom "VitalCheck" Design System (Clean Medical Aesthetic)

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (v3.12.2 or higher)
- Supabase Project (with Authentication enabled)

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/Ashutosh-2109/Healtians.git
   cd Healtians
   ```

2. **Install Dependencies:**
   ```bash
   flutter pub get
   ```

3. **Configure Environment Variables:**
   Update the `lib/core/constants/api_constants.dart` with your Supabase URL and Anon Key.

4. **Run the Application:**
   ```bash
   flutter run
   ```

## 🔐 Authentication Flow

The app features a robust authentication pipeline built with Supabase:
- Supports standard Email/Password registration with role selection (User vs Doctor).
- Supports Google Sign-In across platforms (including Windows desktop via native OAuth flow).
- **Profile Completion Interceptor**: New users are automatically routed to a profile completion screen to capture essential demographic data (Age, Gender, Name) before accessing the platform.
- **Role-Based Routing**: Users are strictly routed and restricted to their respective portals (User, Doctor, Admin).

## 🎨 Design System

Healthians uses a custom **VitalCheck** design system characterized by:
- A "Clinical yet Compassionate" aesthetic.
- Deep Midnight Blue primary colors to signify trust and medical authority.
- Extensive use of tonal layering and soft radiuses to maintain a modern, friendly interface.

## 📄 License
This project is proprietary.
