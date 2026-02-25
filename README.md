# SwiftUI Lab Assignment
# Roll: 2107104

Two SwiftUI applications demonstrating **Firebase integration** and **REST API consumption** with MVVM architecture.

| Task | App | Key Tech |
|------|-----|----------|
| Task 1 | Firebase Notes App | Firebase Auth, Cloud Firestore |
| Task 2 | Country Flag Explorer | REST Countries API, AsyncImage |

---

---

# Task 1 — Firebase Notes App

A SwiftUI-based Notes application integrated with **Firebase Authentication** and **Cloud Firestore**, demonstrating full CRUD operations with user-specific data isolation.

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

![Authentication Screen](task-1-firebase/Screenshots/fire-1.png)

### 3. Main Notes List (Empty State)

After signing up and logging in, the user lands on the **Notes** screen. On first login, the list is empty. The toolbar provides a **"+"** button to add notes and a **"Load Samples"** button to seed demo data.

![Empty Notes List](task-1-firebase/Screenshots/fire2.png)

### 4. Adding New Notes

Tapping **"+"** opens the **Add Note** sheet. Two new notes are added with title and content. On save, each note is written to Firestore with the current user's ID attached, and the list updates in real-time.

![New Notes Added](task-1-firebase/Screenshots/fire3.png)

### 5. Logging In to Another Account

The user signs out and logs in with a different account to demonstrate user-level data isolation. The second user sees an empty notes list since notes are scoped per user.

![Second Account Login](task-1-firebase/Screenshots/fire5.png)

### 6. Adding Notes on the Second Account

The second user adds their own notes. These notes are stored in Firestore with the second user's `userId`, completely separate from the first account's data.

![Second Account Notes](task-1-firebase/Screenshots/fire7.png)

### 7. User-Specific Data Isolation

Notes are stored with a `userId` field, so each user can only see their own notes. Below are the notes lists from both accounts side by side, demonstrating that users cannot see each other's data.

| User 1 | User 2 |
|--------|--------|
| ![User 1 Notes](task-1-firebase/Screenshots/fire7.png) | ![User 2 Notes](task-1-firebase/Screenshots/fire8.png) |

### 8. Firebase Firestore Database View

The Firestore console shows the `notes` collection with documents containing `title`, `content`, and `userId` fields — confirming successful cloud persistence and user-level data isolation.

![Firestore Console](task-1-firebase/Screenshots/fire9.png)

### 9. Sign Out

The **Sign Out** button at the bottom of the notes screen logs the user out and returns to the authentication screen.

---

## Screen Recording

> See [Firebase-Recording.mov](Firebase-Recording.mov) for a complete demo of the authentication flow, note creation, deletion, and sign-out process.

---

## Key Features

- **User-Specific Notes** — Each note stores a `userId`; queries filter by the authenticated user so users only see their own data.
- **Real-Time Updates** — Firestore snapshot listeners keep the UI in sync with the database automatically.
- **MVVM Pattern** — `AuthViewModel` and `FirestoreManager` encapsulate all Firebase logic away from the views.
- **Swipe Actions** — Notes support swipe-to-delete and swipe-to-edit gestures.
- **Roll Number Badge** — A styled capsule badge displays the student roll number (2107104) on the main screen.

---

## How to Run

1. Open `task-1-firebase/firebase-task.xcodeproj` in Xcode.
2. Ensure the `GoogleService-Info.plist` is present in the project.
3. Resolve Swift Package Manager dependencies (Firebase SDK).
4. Build and run on a simulator or device.

---

---

# Task 2 — Country Flag Explorer

A SwiftUI application that fetches country data from the **REST Countries API** and displays flags, names, and details with search, sort, and favorites functionality.

## Tech Stack

- **SwiftUI** — Declarative UI framework
- **REST Countries API** — `https://restcountries.com/v3.1` for country data
- **AsyncImage** — Native SwiftUI async image loading for flags
- **MVVM Architecture** — Clean separation with `ObservableObject` ViewModel
- **UserDefaults** — Local persistence for favorite countries

---

## Project Structure

| File | Purpose |
|------|---------|
| `country_flag_taskApp.swift` | App entry point; launches `ContentView` |
| `Country.swift` | Data model — `Country`, `CountryName`, `CountryFlags` (Codable) |
| `CountryService.swift` | Singleton API service — fetches all countries from REST Countries API |
| `CountryViewModel.swift` | ViewModel — search, sort, favorites, loading/error state management |
| `ContentView.swift` | Main list view with search bar, sort menu, favorites filter, and stat badges |
| `CountryRowView.swift` | Row component — flag thumbnail, country name, favorite toggle |
| `CountryDetailView.swift` | Detail view — large flag, official name, description, share & favorite actions |

---

## App Workflow

### 1. App Launch & Country List

On launch, the app fetches all countries from the REST Countries API. A loading spinner is shown while data is being fetched. Once loaded, countries are displayed in a scrollable list with flag thumbnails, common names, and official names. Stat badges at the top show **Total**, **Showing**, and **Favorites** counts.

![Country List](task-2-flag-api/ScreenShots/1.png)

### 2. Adding Favorites

Each country row has a heart button to toggle favorites. Tapping it marks the country as a favorite (persisted via `UserDefaults`). The favorites count badge updates in real-time. The toolbar heart icon filters the list to show only favorited countries.

![Adding Favorites](task-2-flag-api/ScreenShots/addinglike-2.png)

### 3. Favorites Filter & Stats

After liking countries, the stat badges reflect the updated counts. The **Showing** count changes when filters or search are active, giving a clear overview of the current view state.

![Favorites & Stats](task-2-flag-api/ScreenShots/2liked-3%20showing-6.png)

### 4. Viewing Country Details — Flag & Info

Tapping a country navigates to the detail view, showing a large flag image, common name, official name, and flag description (if available). Tapping the flag opens a full-screen view. Action buttons allow adding/removing favorites and sharing country info.

| Detail View 1 | Detail View 2 |
|---------------|---------------|
| ![Detail 1](task-2-flag-api/ScreenShots/viewing-flag-3.png) | ![Detail 2](task-2-flag-api/ScreenShots/viewing-flag-4.png) |

### 5. Search Functionality

The search bar filters countries in real-time by common or official name. Searching for "BD" or any partial text instantly narrows the list. If no results match, an empty state with a magnifying glass icon is displayed.

![Search](task-2-flag-api/ScreenShots/searching-BD-5.png)

### 6. Sorting

The toolbar sort menu offers **A → Z** and **Z → A** ordering. The selected sort option is applied to the filtered list in real-time.

---

## Screen Recording

> See [flag-api-recording.mov](flag-api-recording.mov) for a full walkthrough of country browsing, searching, favoriting, and detail views.

---

## Key Features

- **REST API Integration** — Fetches live country data (names & flags) from REST Countries API v3.1.
- **Async Image Loading** — Uses SwiftUI `AsyncImage` with loading, success, and failure states for flag display.
- **Search & Filter** — Real-time search by common or official country name; favorites-only filter toggle.
- **Sort Options** — Alphabetical sorting (A→Z / Z→A) via a toolbar menu.
- **Favorites with Persistence** — Heart toggle on each country; favorites stored locally in `UserDefaults`.
- **Detail View** — Full country info card with large flag, official name, flag description, share button, and full-screen flag viewer.
- **Pull-to-Refresh** — Swipe down on the list to re-fetch data from the API.
- **Error Handling** — Dedicated error state with retry button for network failures.
- **MVVM Pattern** — `CountryViewModel` and `CountryService` encapsulate all business and networking logic.

---

## How to Run

1. Open `task-2-flag-api/country-flag task.xcodeproj` in Xcode.
2. No API key required — the REST Countries API is free and open.
3. Build and run on a simulator or device (requires internet connection).
