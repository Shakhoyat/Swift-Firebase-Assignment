# Firebase Notes App — SwiftUI Lab Assignment
# Roll : 2107104

A SwiftUI-based Notes application integrated with **Firebase Authentication** and **Cloud Firestore**, demonstrating full CRUD operations with user-specific data isolation.


---

## Tech Stack

- **SwiftUI** — Declarative UI framework
- **Firebase Authentication** — Email/password sign-up & sign-in
- **Cloud Firestore** — Real-time NoSQL database for notes storage
- **MVVM Architecture** — Clean separation of concerns using `ObservableObject` ViewModels

---

## Project Structure

| File | Purpose |
|------|---------|
| `firebase_taskApp.swift` | App entry point; configures Firebase, handles auth routing |
| `AuthViewModel.swift` | Manages sign-up, sign-in, and sign-out via Firebase Auth |
| `NoteViewModel.swift` | `FirestoreManager` — CRUD operations on Firestore `notes` collection |
| `ContentView.swift` | Main notes list with add, delete, and sample-seeding functionality |
| `AddNoteView.swift` | Sheet view for creating a new note |

---

## App Workflow

### 1. Firebase Configuration & App Launch

On launch, `FirebaseApp.configure()` initializes the Firebase SDK using the bundled `GoogleService-Info.plist`. The app checks the current authentication state and routes accordingly.

### 2. Authentication (Sign Up / Sign In)

If no user is signed in, the app presents email and password fields with **Sign In** and **Sign Up** buttons. Firebase Authentication handles credential validation and account creation.

![Authentication Screen](Screenshots/fire-1.png)

### 3. Main Notes List (Empty State)

After signing up and logging in, the user lands on the **Notes** screen. On first login, the list is empty. The toolbar provides a **"+"** button to add notes and a **"Load Samples"** button to seed demo data.

![Empty Notes List](Screenshots/fire2.png)

### 4. Adding New Notes

Tapping **"+"** opens the **Add Note** sheet. Two new notes are added with title and content. On save, each note is written to Firestore with the current user's ID attached, and the list updates in real-time.

![New Notes Added](Screenshots/fire3.png)

### 5. Logging In to Another Account

The user signs out and logs in with a different account to demonstrate user-level data isolation. The second user sees an empty notes list since notes are scoped per user.

![Second Account Login](Screenshots/fire5.png)

### 6. Adding Notes on the Second Account

The second user adds their own notes. These notes are stored in Firestore with the second user's `userId`, completely separate from the first account's data.

![Second Account Notes](Screenshots/fire7.png)


### 7. User-Specific Data Isolation

Notes are stored with a `userId` field, so each user can only see their own notes. Below are the notes lists from both accounts side by side, demonstrating that users cannot see each other's data.

| User 1 | User 2 |
|--------|--------|
| ![User 1 Notes](Screenshots/fire7.png) | ![User 2 Notes](Screenshots/fire8.png) |

### 8. Firebase Firestore Database View

The Firestore console shows the `notes` collection with documents containing `title`, `content`, and `userId` fields — confirming successful cloud persistence and user-level data isolation.

![Firestore Console](Screenshots/fire9.png)

### 9. Sign Out

The **Sign Out** button at the bottom of the notes screen logs the user out and returns to the authentication screen.

---

## Screen Recording

A full walkthrough of the app is available here:

https://github.com/user-attachments/assets/ScreenRecording.mov

>  See [ScreenRecording.mov](ScreenRecording.mov) for a complete demo of the authentication flow, note creation, deletion, and sign-out process.

---

## Key Features

- **User-Specific Notes** — Each note stores a `userId`; queries filter by the authenticated user so users only see their own data.
- **Real-Time Updates** — Firestore snapshot listeners keep the UI in sync with the database automatically.
- **MVVM Pattern** — `AuthViewModel` and `FirestoreManager` encapsulate all Firebase logic away from the views.
- **Swipe Actions** — Notes support swipe-to-delete and swipe-to-edit gestures.
- **Roll Number Badge** — A styled capsule badge displays the student roll number (2107104) on the main screen.

---

## How to Run

1. Open `firebase-task.xcodeproj` in Xcode.
2. Ensure the `GoogleService-Info.plist` is present in the project.
3. Resolve Swift Package Manager dependencies (Firebase SDK).
4. Build and run on a simulator or device.
