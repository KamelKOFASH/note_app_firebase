# Firebase Notes Training App 📱

This is an **educational Flutter application** designed for students to learn and practice **Firebase Integration** (Authentication & Firestore). 

The project comes with a complete **User Interface (UI)** and **State Management (Cubit)** implementation using dummy data. Your goal is to replace the dummy data logic with real Firebase operations.

## 🏗️ Project Architecture

The project follows a clean **MVVM (Model-View-ViewModel)** architecture (refactored to use **Cubit**):

```
lib/
├── core/                   # Shared resources
│   ├── theme/             # App theme (Material 3)
│   └── widgets/           # Reusable widgets
├── features/               # Feature-based organization
│   ├── auth/              # Authentication Feature
│   │   ├── view/          # UI Screens (Login, Register)
│   │   └── view_model/    # Logic (AuthCubit, AuthState)
│   ├── notes/             # Notes Feature
│   │   ├── view/          # UI Screens (List, Add, Edit)
│   │   ├── view_model/    # Logic (NotesCubit, NotesState)
│   │   └── model/         # Data Models
│   ├── home/              # Home Screen
│   └── splash/            # Splash Screen
└── main.dart              # App Entry Point & Setup
```

## 🛠️ Tech Stack

- **Flutter** (UI Framework)
- **Material 3** (Design System)
- **flutter_bloc** (State Management using Cubit)
- **equatable** (Value equality for states)

## 🎓 Learning Goals & Assignments

This project is full of **TODO** comments guiding you through the implementation. Search for `TODO FOR STUDENTS` in the codebase to find your tasks.

### 1. Firebase Setup
- [ ] Create a Firebase project in the [Firebase Console](https://console.firebase.google.com/).
- [ ] Add Android/iOS apps to the Firebase project.
- [ ] Enable **Authentication** (Email/Password).
- [ ] Enable **Cloud Firestore** (Create database in test mode).
- [ ] Add `firebase_core`, `firebase_auth`, and `cloud_firestore` to `pubspec.yaml`.
- [ ] Initialize Firebase in `main.dart`.

### 2. Authentication (`AuthCubit`)
Located in `lib/features/auth/view_model/auth_cubit.dart`:
- [ ] Implement `login(email, password)` using `FirebaseAuth`.
- [ ] Implement `register(name, email, password)` using `FirebaseAuth`.
- [ ] Save new user data to Firestore in specific collection.
- [ ] Implement `logout()`.

### 3. Notes CRUD (`NotesCubit`)
Located in `lib/features/notes/view_model/notes_cubit.dart`:
- [ ] Implement `loadNotes()` to fetch data from Firestore.
- [ ] Implement `addNote()` to save new notes to Firestore.
- [ ] Implement `updateNote()` to modify existing notes.
- [ ] Implement `deleteNote()` to remove notes.
- [ ] **Bonus**: Use `StreamBuilder` or `snapshots()` for real-time updates.

## 🚀 Getting Started

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run the app**:
   ```bash
   flutter run
   ```

## 🧩 State Management Pattern (Cubit)

We use the **Cubit** pattern to manage state. Each feature has:
1.  **State Class** (`AuthState`, `NotesState`): Defines what the UI looks like at any moment (Loading, Loaded, Error).
2.  **Cubit Class** (`AuthCubit`, `NotesCubit`): Holds the logic and functions. It `emits` new states.
3.  **UI Class**: Uses `BlocBuilder` to listen to state changes and rebuild the UI.

***

Happy Coding! 🚀
