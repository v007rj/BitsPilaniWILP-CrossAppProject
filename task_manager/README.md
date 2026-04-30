# Task Manager App

A Flutter-based CRUD application using **Back4App** (Backend-as-a-Service) for cloud-based task management with user authentication.

![Login Screen](screenshots/01_login_screen.png)

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Setup & Installation](#setup--installation)
- [Back4App Configuration](#back4app-configuration)
- [Running the App](#running-the-app)
- [Usage Guide](#usage-guide)
- [Screenshots](#screenshots)
- [Troubleshooting](#troubleshooting)

---

## Overview

Task Manager is a cross-platform application that enables users to register, log in, and manage their daily tasks through a cloud-connected interface. All data is stored in Back4App's cloud database — no custom backend code required.

The app supports **Web**, **Android**, and **iOS** from a single Flutter codebase.

---

## Features

### User Authentication
- **Register** with student email and password (minimum 6 characters)
- **Login** with registered credentials
- **Auto-login** — app checks for valid session on startup and skips login if already authenticated
- **Secure logout** — invalidates session token on the server

### Task Management (CRUD)
- **Create** — Add new tasks with a title and optional description
- **Read** — View all tasks in a scrollable list, sorted newest first
- **Update** — Edit task title and description; toggle completion status
- **Delete** — Remove tasks with a confirmation dialog

### Cloud Integration
- Real-time sync with Back4App cloud database
- All operations (create, edit, delete, complete) are reflected instantly
- Tasks are user-scoped — each user only sees their own tasks

### UI/UX
- Material Design 3 with Indigo color scheme
- Responsive layout for mobile, tablet, and web
- Visual completion indicator (strikethrough for done tasks)
- Pull-to-refresh on task list
- Empty state guidance for new users
- Password visibility toggle on auth forms

---

## Technology Stack

| Component        | Technology                          |
|------------------|-------------------------------------|
| Frontend         | Flutter 3.41.8 (Dart 3.11.5)       |
| Backend          | Back4App (Parse Server 7.5.2)      |
| Database         | Back4App Cloud Database (MongoDB)  |
| SDK              | parse_server_sdk_flutter 10.7.0    |
| Version Control  | Git & GitHub                       |
| IDE              | VS Code with Flutter Extension     |

---

## Project Structure

```
task_manager/
├── lib/
│   ├── main.dart                      # App entry point, Parse SDK initialization
│   └── screens/
│       ├── login_screen.dart          # Email/password login form
│       ├── register_screen.dart       # New user registration form
│       ├── task_list_screen.dart      # Main task list with CRUD actions
│       └── add_edit_task_screen.dart  # Create/Edit task form
├── pubspec.yaml                       # Dependencies
├── test/
│   └── widget_test.dart               # Basic widget test
├── screenshots/                       # App screenshots
├── web/                               # Web platform files
├── android/                           # Android platform files
└── ios/                               # iOS platform files
```

### Key Files

| File | Description |
|------|-------------|
| `main.dart` | Initializes Parse SDK with Back4App credentials, checks user session, routes to Login or Task List |
| `login_screen.dart` | Email/password form with validation, calls `ParseUser.login()` |
| `register_screen.dart` | Registration form with password confirmation, calls `ParseUser.signUp()` |
| `task_list_screen.dart` | Displays tasks in ListView with toggle done, edit, delete, refresh, and logout |
| `add_edit_task_screen.dart` | Form for creating and editing tasks with title and description |

---

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.x or later)
- [Git](https://git-scm.com/)
- A [Back4App](https://www.back4app.com/) account (free tier works)
- Chrome browser (for web testing)

---

## Setup & Installation

### 1. Clone the Repository

```bash
git clone <repository-url>
cd task_manager
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure Back4App Keys

Open `lib/main.dart` and replace the credentials with your own:

```dart
const keyApplicationId = 'YOUR_APPLICATION_ID';
const keyJavaScriptKey = 'YOUR_JAVASCRIPT_KEY';
```

> **Important:** For web apps, you must use the **JavaScript Key** (not the Client Key). See [Back4App Configuration](#back4app-configuration) below.

---

## Back4App Configuration

### 1. Create a Back4App App

1. Go to [back4app.com](https://www.back4app.com/) and sign in
2. Click **"Build new app"** → **"Parse Platform"**
3. Name your app and click **"Create"**

### 2. Get API Keys

1. Go to **App Settings** → **Security & Keys**
2. Copy:
   - **Application ID**
   - **JavaScript Key** (for web apps)

### 3. Create the Task Class

1. Go to **Database** → **Browser**
2. Click **"Create a class"** → **"Custom"**
3. Name it **`Task`** (capital T)
4. Add the following columns:

| Column Name   | Type              | Required |
|---------------|-------------------|----------|
| `title`       | String            | Yes      |
| `description` | String            | No       |
| `isDone`      | Boolean           | No       |
| `user`        | Pointer → _User   | No       |

### 4. Set Permissions

In the Task class, click the **shield icon** → enable Find, Get, Create, Update, Delete for Public access.

---

## Running the App

### Web (Chrome)

```bash
flutter run -d chrome
```

### Web Server (headless)

```bash
flutter run -d web-server --web-port 8080
```

Then open `http://localhost:8080` in your browser.

### Android

```bash
flutter run -d android
```

### Build for Production

```bash
flutter build web --release
```

The output is in `build/web/`.

---

## Usage Guide

### 1. Register a New Account

- Open the app → Click **"Don't have an account? Register"**
- Enter your student email (e.g., `student@university.edu`)
- Enter a password (minimum 6 characters)
- Confirm the password
- Click **"Register"**

### 2. Login

- Enter your registered email and password
- Click **"Sign In"**
- The app remembers your session — next time it opens directly to the task list

### 3. Create a Task

- Tap the **+** floating action button
- Enter a task title (required) and description (optional)
- Tap **"Create Task"**

### 4. View Tasks

- All your tasks appear on the main screen, sorted by newest first
- Pull down to refresh the list

### 5. Edit a Task

- Tap the **edit icon** (pencil) on any task card
- Modify the title or description
- Tap **"Update Task"**

### 6. Complete a Task

- Tap the **checkbox** on the left of any task
- Completed tasks show a strikethrough effect
- Tap again to unmark

### 7. Delete a Task

- Tap the **delete icon** (trash) on any task card
- Confirm deletion in the dialog

### 8. Logout

- Tap the **logout icon** in the top-right corner
- Your session is invalidated and you're redirected to the login screen

---

## Screenshots

### Login Screen
The app opens with a clean login form featuring email and password fields, a Sign In button, and a link to the registration page.

![Login Screen](screenshots/01_login_screen.png)

---

## Troubleshooting

### "unauthorized" Error on Registration/Login

**Cause:** Wrong API key type.

**Solution:** For web apps, use the **JavaScript Key** from Back4App (not the Client Key). The app sends it via the `X-Parse-JavaScript-Key` header using a custom `clientCreator`.

### OneDrive File Locking During Build

**Cause:** OneDrive sync locks build files.

**Solution:** Copy the project to a local path outside OneDrive (e.g., `C:\task_manager`) before running build commands.

### Port Already in Use

**Cause:** A previous Flutter process is still running.

**Solution:** Use a different port:
```bash
flutter run -d chrome --web-port 8282
```

### Flutter Not Found in PATH

**Solution:** Add Flutter's `bin` directory to your system PATH:
```powershell
$env:Path = "C:\flutter\bin;" + $env:Path
```

---

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  parse_server_sdk_flutter: ^10.0.0
```

---

## License

This project is for educational purposes as part of a Cross-Platform Application Development course.
