# My Travaly Hotel Search

A Flutter mobile application for searching and discovering hotels worldwide. This app lets users sign up, log in, and search for hotels by location with real-time autocomplete suggestions. Built with modern Flutter architecture patterns and Firebase authentication.

## What This App Does

Think of it like a hotel booking app. Users can:
- Create an account or log in with email and password
- Search for hotels by typing location names (city, state, country, or hotel name)
- See popular hotels listed on the home screen
- View detailed search results for selected locations
- Stay logged in between app sessions

The app connects to the My Travaly API backend to fetch real hotel data, and uses Firebase to handle user accounts securely.

## Tech Stack & Packages

Here's what powers this app:

**State Management & Architecture:**
- `flutter_bloc` (^9.1.1) - Manages app state using the BLoC pattern (Business Logic Component). Every screen has a "cubit" that handles its logic.
- `go_router` (^16.2.4) - Handles navigation between screens. Much better than the default Navigator.

**Authentication & Backend:**
- `firebase_core` (^4.0.0) & `firebase_auth` (^6.0.1) - Handles user login and signup securely
- `shared_preferences` (^2.5.3) - Saves user login state locally so they stay logged in
- `device_info_plus` (^11.5.0) - Gets device details needed for backend registration

**UI & Utilities:**
- `flutter_svg` (^2.2.1) - For displaying SVG images
- `fluttertoast` (^9.0.0) - Shows toast notifications (those little popup messages)
- `flutter_typeahead` (^5.2.0) - Powers the autocomplete search bar
- `dev_essentials` - Custom local package in `plugins/dev_essentials` that provides network client, form handling, and other utilities

**Code Generation:**
- `freezed` (^3.2.3) & `freezed_annotation` (^3.1.0) - Creates immutable model classes (prevents bugs from accidentally changing data)
- `json_serializable` (^6.11.1) & `json_annotation` (^4.9.0) - Automatically converts JSON API responses to Dart objects
- `build_runner` (^2.8.0) - Runs the code generation tools

**Custom Font:**
- Uses DM Sans font family (Bold, Medium, Regular, SemiBold, Thin) located in `assets/fonts/`
 

## How It Works

### 1. App Startup (`main.dart`)
When the app starts:
- Firebase gets initialized
- `AuthCubit` checks if a user is already logged in (by reading saved data from SharedPreferences)
- Based on auth status, user is taken to either login screen or home screen
- The app uses `MultiBlocProvider` to make the `AuthCubit` available everywhere

### 2. Authentication Flow
**Login/Signup Screens:**
- Users enter email and password
- `LoginCubit` or `SignUpCubit` validates the form
- They call `AuthCubit.signUpOrSignInWithEmailAndPassword()` which uses Firebase Auth
- After successful auth, device details are sent to the backend API
- Backend returns a `visitorToken` which is saved for future API calls
- User gets redirected to home screen

**Auth State Management:**
- `AuthCubit` holds the current authentication state
- It stores: auth status (Authenticated/UnAuthorized), visitorToken, and Firebase user object
- This state is persisted in SharedPreferences so users stay logged in

### 3. Home Screen
Shows popular hotels for a default location.

**What happens:**
- `HomeCubit.onInit()` fetches popular hotels when screen loads
- The search bar uses `flutter_typeahead` with `ApiPropertySearchService`
- As you type, it calls `HotelsRepo.getSearchList()` which hits the autocomplete API
- When you select a location and click "Search", it navigates to property search screen
- You can pull to refresh to reload hotels

### 4. Property Search Screen
Shows search results for the selected location.

**Search Logic:**
- `PropertySearchCubit.onInit()` receives the selected autocomplete item
- It builds search criteria with default dates
- Sends request to API endpoint
- Results are displayed in a scrollable list

### 5. API Communication
**Repositories:**
- `HotelsRepo` - Handles all hotel-related API calls (property list, search, autocomplete)
- `AuthRepo` - Handles device registration with backend

**API Configuration:**
- Base URL is set in `EnvConfig.baseUrl`
- Auth token is in `EnvConfig.authToken`
- Visitor token is added to headers after successful login


### 6. State Management Pattern
Each screen uses a Cubit (simpler version of BLoC) that:
- Extends `Cubit<State>`
- Has a state class (usually generated with Freezed for immutability)
- Emits new states using `emit()`
- The UI listens to state changes using `BlocBuilder` or `BlocListener`


### 7. Navigation
Uses GoRouter for declarative routing:
- Routes are defined in `app_router.dart`
- Each route can create its own BLoC provider
- Navigation happens via `context.go()` or `context.push()`
- Route paths are constants in `app_routes.dart`

## Data Models

Models use Freezed for immutability and JSON serialization:

**PropertyModel** - Represents a hotel/property with:
- Basic info (name, code, type, star rating)
- Images (with custom converter handling both string URLs and objects)
- Address (street, city, state, country, zipcode)
- Pricing (static price, max price with currency)

**AutoCompleteItem** - Represents a search suggestion with:
- Display text
- Property name
- Address details
- Search array (type and query for API)

**AuthState** - Global auth state with:
- Auth status enum (Authenticated/UnAuthorized)
- Visitor token
- Firebase user object

## Running the App

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```

2. **Generate code** (for Freezed and JSON serialization):
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

3. **Set up Firebase:**
   - Make sure `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) are properly configured
   - The `firebase_options.dart` file should already be generated

4. **Run the app:**
   ```bash
   flutter run
   ```

## Dependencies Explained

**Why BLoC?** - Separates business logic from UI, makes code testable, and provides reactive state updates.

**Why GoRouter?** - Better than Navigator for declarative routing, deep linking, and nested navigation.

**Why Freezed?** - Prevents bugs by making models immutable, provides copyWith for updates, and generates equality/toString automatically.

This architecture makes the codebase maintainable, testable, and easy to extend with new features.
