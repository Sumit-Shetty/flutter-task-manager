# 📋 Flutter Task Manager App

A full-featured Task Manager application built with **Flutter** and **Firebase**, featuring user authentication, real-time task management, and motivational quotes.

---

## ✨ Features

- 🔐 **User Authentication** — Sign up, login, and logout with Firebase Auth (Email/Password)
- ✅ **Task CRUD** — Create, read, update, and delete tasks in real-time
- 🔄 **Real-time Sync** — Tasks sync instantly across devices via Cloud Firestore
- 📊 **Task Status** — Toggle tasks between "Pending" and "Completed"
- 💬 **Motivational Quotes** — Random quotes fetched from a REST API on the home screen
- 👤 **Profile Page** — View email, task stats (total/completed/pending), and logout
- 🎨 **Material 3 Design** — Clean UI with deep purple theme
- 📱 **Cross-platform** — Runs on Android, iOS, and Web

---

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform UI framework |
| Firebase Auth | User authentication (Email/Password) |
| Cloud Firestore | NoSQL database for task storage |
| REST API | Motivational quotes (`api.quotable.io` + `dummyjson.com` backup) |
| Material 3 | Design system |

---

## 📁 Project Structure

```
lib/
├── main.dart                         # App entry point & Firebase init
├── firebase_options.dart             # Firebase config (not in repo — see setup)
├── firebase_options_template.dart    # Template with placeholder values
├── models/
│   └── task_model.dart               # Task data model
├── screens/
│   ├── login_screen.dart             # Login page
│   ├── signup_screen.dart            # Registration page
│   ├── home_screen.dart              # Main screen with task list & quotes
│   ├── add_task_screen.dart          # Add new task form
│   ├── edit_task_screen.dart         # Edit existing task form
│   └── profile_screen.dart           # User profile & stats
├── services/
│   ├── auth_service.dart             # Firebase Auth wrapper
│   ├── firestore_service.dart        # Firestore CRUD operations
│   └── quote_service.dart            # REST API quote fetcher
└── widgets/
    ├── task_card.dart                # Task list item widget
    └── quote_widget.dart             # Motivational quote display
```

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.10+)
- [Firebase account](https://console.firebase.google.com)
- Android Studio / VS Code
- Chrome (for web) or Android device/emulator

### Step 1: Clone the Repository

```bash
git clone https://github.com/Sumit-Shetty/flutter-task-manager.git
cd flutter-task-manager
```

### Step 2: Install Dependencies

```bash
flutter pub get
```

### Step 3: Set Up Firebase

1. Go to [Firebase Console](https://console.firebase.google.com) and create a new project
2. **Enable Authentication:**
   - Firebase Console → Authentication → Sign-in method → Enable **Email/Password**
3. **Create Firestore Database:**
   - Firebase Console → Firestore Database → Create database → Select **Test mode**
4. **Register your apps:**
   - **Web:** Click `</>` icon → Register → Copy config values
   - **Android:** Click Android icon → Package name: `com.example.task_manager_app` → Download `google-services.json` → Place in `android/app/`
   - **iOS:** Click Apple icon → Bundle ID: `com.example.taskManagerApp` → Download `GoogleService-Info.plist` → Place in `ios/Runner/`

### Step 4: Configure Firebase in the Project

1. Copy the template file:
   ```bash
   cp lib/firebase_options_template.dart lib/firebase_options.dart
   ```
2. Open `lib/firebase_options.dart` and replace all `YOUR_...` placeholders with your actual Firebase config values from the Firebase Console

### Step 5: Run the App

```bash
# On Chrome (Web)
flutter run -d chrome

# On Android
flutter run -d android

# On iOS (Mac only)
flutter run -d ios
```

---

## 🔒 Security Notes

- `firebase_options.dart`, `google-services.json`, and `GoogleService-Info.plist` are excluded from version control via `.gitignore`
- A template file (`firebase_options_template.dart`) is provided for reference
- Firebase Auth handles password hashing and session management
- Firestore security rules should be configured for production use

---

## 📝 API Details

The app fetches motivational quotes using:
- **Primary:** `https://api.quotable.io/random` (fields: `content`, `author`)
- **Backup:** `https://dummyjson.com/quotes/random` (fields: `quote`, `author`)
- **Fallback:** Hardcoded quote displayed if both APIs are unavailable

---

## 🧰 Dependencies

| Package | Version | Purpose |
|---|---|---|
| `firebase_core` | ^4.8.0 | Firebase initialization |
| `firebase_auth` | ^6.5.0 | User authentication |
| `cloud_firestore` | ^6.4.0 | Real-time database |
| `http` | ^1.6.0 | REST API calls |
| `intl` | ^0.20.2 | Date formatting |
| `provider` | ^6.1.5 | State management |

---

## 👨‍💻 Author

**Sumit Shetty**

---

## 📄 License

This project is for educational and internship purposes.
