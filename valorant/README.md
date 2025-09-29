# SportsMatch Manager

A comprehensive Flutter mobile application for managing sports matches with Firebase integration. This app provides real-time match tracking, content management, and role-based access control for sports organizations.

## 🏆 Features

### Core Features
- **Home Feed**: Display admin-posted content (text, images, videos)
- **Matches Management**: 
  - Live Matches: Real-time score updates with color-coded results
  - Upcoming Matches: Schedule viewing (date, time, teams, venue)
  - Completed Matches: Historical results with final scores
- **Authentication**: Firebase Email/Password login with role-based access
- **Admin Dashboard**: Full match and content management capabilities

### User Roles
- **Users**: Read-only access to matches and feed content
- **Admins**: Full CRUD operations on matches and posts

### Technical Features
- Real-time data synchronization with Firestore
- Media upload to Firebase Storage
- Responsive design for Android and iOS
- Dark mode support
- Lazy loading and media optimization

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Firebase project setup
- Android Studio / VS Code
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd sports_match_manager
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   - Create a new Firebase project at [Firebase Console](https://console.firebase.google.com/)
   - Enable Authentication, Firestore, and Storage
   - Download and configure Firebase config files:
     - `android/app/google-services.json` (Android)
     - `ios/Runner/GoogleService-Info.plist` (iOS)
   - Update `lib/firebase_options.dart` with your project credentials

4. **Configure Firestore Security Rules**
   - Copy the rules from `FIRESTORE_SECURITY_RULES.md`
   - Apply them in Firebase Console > Firestore Database > Rules

5. **Run the application**
   ```bash
   flutter run
   ```

## 📱 Usage

### For Users
1. **Registration/Login**: Create an account or sign in with email/password
2. **View Matches**: Browse upcoming, live, and completed matches
3. **Follow Feed**: View latest updates and announcements from admins
4. **Profile Management**: Update profile information and app preferences

### For Admins
1. **Match Management**:
   - Create new matches with team details, venue, and schedule
   - Update match status (upcoming → live → completed)
   - Update scores in real-time during live matches
   
2. **Content Management**:
   - Create text, image, or video posts for the home feed
   - Upload media content to Firebase Storage
   - Manage existing posts

3. **Dashboard**: Access all administrative functions from a centralized dashboard

## 🏗️ Architecture

### Project Structure
```
lib/
├── models/           # Data models (User, Match, FeedPost)
├── services/         # Firebase services (Auth, Firestore, Storage)
├── screens/          # UI screens
│   ├── auth/         # Authentication screens
│   ├── matches/      # Match-related screens
│   └── admin/        # Admin-only screens
├── widgets/          # Reusable UI components
├── utils/            # Utilities (theme, routing)
└── main.dart         # App entry point
```

### Data Models

#### User Model
```dart
{
  uid: String,
  name: String,
  email: String,
  role: String,        // 'user' or 'admin'
  createdAt: Timestamp,
  updatedAt: Timestamp
}
```

#### Match Model
```dart
{
  id: String,
  teamA: String,
  teamB: String,
  teamAScore: int,
  teamBScore: int,
  status: String,      // 'upcoming', 'live', 'completed'
  datetime: Timestamp,
  venue: String,
  description: String?,
  createdAt: Timestamp,
  updatedAt: Timestamp
}
```

#### FeedPost Model
```dart
{
  id: String,
  type: String,        // 'text', 'image', 'video'
  contentUrl: String?, // Firebase Storage URL
  caption: String,
  authorId: String,
  authorName: String,
  timestamp: Timestamp,
  updatedAt: Timestamp
}
```

## 🛡️ Security

The app implements comprehensive security through:

- **Firebase Authentication**: Secure email/password authentication
- **Firestore Security Rules**: Role-based access control
- **Client-side Validation**: Input validation and error handling
- **Media Security**: Secure file upload to Firebase Storage

Detailed security rules can be found in `FIRESTORE_SECURITY_RULES.md`.

## 📦 Dependencies

### Core Dependencies
- `firebase_core`: Firebase initialization
- `firebase_auth`: Authentication services
- `cloud_firestore`: Database operations
- `firebase_storage`: File storage
- `provider`: State management

### UI Dependencies
- `google_fonts`: Typography
- `cached_network_image`: Optimized image loading
- `image_picker`: Media selection
- `intl`: Date/time formatting

### Utilities
- `shared_preferences`: Local storage
- `file_picker`: File selection
- `image`: Image processing

## 🚀 Deployment

### Android
1. **Build APK**:
   ```bash
   flutter build apk --release
   ```

2. **Build App Bundle** (recommended for Play Store):
   ```bash
   flutter build appbundle --release
   ```

### iOS
1. **Build for iOS**:
   ```bash
   flutter build ios --release
   ```

2. **Archive and upload** using Xcode

### Firebase Hosting (Web)
```bash
flutter build web
firebase deploy --only hosting
```

## 🔧 Configuration

### Firebase Configuration
1. Update `lib/firebase_options.dart` with your project credentials
2. Configure authentication providers in Firebase Console
3. Set up Firestore database with security rules
4. Configure Firebase Storage rules

### App Configuration
- Theme customization in `lib/utils/theme.dart`
- Navigation setup in `lib/utils/app_router.dart`
- Service configurations in `lib/services/`

## 🧪 Testing

### Run Tests
```bash
flutter test
```

### Integration Testing
```bash
flutter drive --target=test_driver/app.dart
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

For support and questions:
- Create an issue in the repository
- Check the documentation in the `/docs` folder
- Review Firebase documentation for backend-related issues

## 🔄 Version History

- **v1.0.0**: Initial release with core features
  - Authentication system
  - Match management
  - Feed system
  - Admin dashboard
  - Real-time updates

## 🎯 Future Enhancements

- Push notifications for match updates
- Advanced analytics dashboard
- Multi-sport support
- Team management features
- Live chat during matches
- Social sharing capabilities
- Offline mode support
