# Firestore Security Rules for SportsMatch Manager

This document outlines the security rules configuration for the SportsMatch Manager application.

## Security Rules Overview

The security rules implement role-based access control with two main roles:
- **Users**: Read-only access to matches and feed posts
- **Admins**: Full CRUD access to all collections

## Firestore Security Rules

Copy and paste the following rules into your Firebase Console > Firestore Database > Rules:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Helper function to check if user is authenticated
    function isAuthenticated() {
      return request.auth != null;
    }
    
    // Helper function to check if user is admin
    function isAdmin() {
      return isAuthenticated() && 
             get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin';
    }
    
    // Helper function to check if user is the owner of a document
    function isOwner(userId) {
      return isAuthenticated() && request.auth.uid == userId;
    }
    
    // Users collection - users can read their own data, admins can read/write all
    match /users/{userId} {
      allow read: if isAuthenticated() && (isOwner(userId) || isAdmin());
      allow write: if isAuthenticated() && (isOwner(userId) || isAdmin());
    }
    
    // Matches collection
    match /matches/{matchId} {
      // Anyone can read matches (for public viewing)
      allow read: if true;
      
      // Only admins can create, update, and delete matches
      allow create, update, delete: if isAdmin();
    }
    
    // Feed posts collection
    match /feedPosts/{postId} {
      // Anyone can read feed posts (for public viewing)
      allow read: if true;
      
      // Only admins can create, update, and delete posts
      allow create, update, delete: if isAdmin();
    }
  }
}
```

## Rules Explanation

### Authentication Check
- `isAuthenticated()`: Verifies that the user is signed in with Firebase Auth

### Admin Role Check
- `isAdmin()`: Checks if the authenticated user has the 'admin' role in their user document

### Collection-Specific Rules

#### Users Collection (`/users/{userId}`)
- **Read**: Users can read their own profile, admins can read any profile
- **Write**: Users can update their own profile, admins can update any profile

#### Matches Collection (`/matches/{matchId}`)
- **Read**: Public access (anyone can view matches)
- **Write**: Admin-only access for creating, updating, and deleting matches

#### Feed Posts Collection (`/feedPosts/{postId}`)
- **Read**: Public access (anyone can view posts)
- **Write**: Admin-only access for creating, updating, and deleting posts

## Setting Up Admin Users

To create admin users:

1. Register a user through the app
2. Go to Firebase Console > Firestore Database
3. Find the user document in the `users` collection
4. Edit the document and change the `role` field from "user" to "admin"

## Security Considerations

1. **Public Read Access**: Matches and feed posts are publicly readable to allow users to view content without authentication
2. **Admin-Only Write**: All content creation and modification requires admin privileges
3. **User Privacy**: Users can only access their own profile data unless they're admins
4. **Role Validation**: Admin status is validated against the Firestore database, not client claims

## Testing Security Rules

You can test these rules using the Firebase Console's Rules Playground:

1. Go to Firebase Console > Firestore Database > Rules
2. Click on "Rules Playground"
3. Test different scenarios with different user roles and operations

## Production Deployment

Before deploying to production:

1. Test all rules thoroughly in the Firebase Console
2. Ensure admin users are properly configured
3. Consider adding additional validation rules for data integrity
4. Monitor Firebase usage and security reports regularly

## Additional Security Measures

For enhanced security, consider implementing:

1. **Rate Limiting**: Use Firebase App Check to prevent abuse
2. **Data Validation**: Add field-level validation in security rules
3. **Audit Logging**: Monitor Firebase logs for suspicious activity
4. **Regular Reviews**: Periodically review and update security rules