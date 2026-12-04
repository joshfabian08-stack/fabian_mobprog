
# Facebook Replication Application

## Project Description

This project is a simple Facebook replication application developed using Flutter. It allows users to view posts, check notifications, interact with posts, and manage their profiles.

## Features

- Login and registration
- Facebook-style newsfeed
- Clickable notification cards
- Post detail screen
- Profile and post images
- Interactive Like button
- Automatic like count increment
- All and Unread notification filters
- Editable user profile
- Local profile data storage
- Bottom navigation bar

## Laboratory Discussion

I managed the posts and notifications by creating separate screens and reusable widgets to make the application more organized. I used Navigator to connect the notification cards to the detail screen.

## Enhancements

I enhanced the application by making the notifications clickable, adding profile pictures, and displaying post details. I also used setState to increase or decrease the number of likes whenever the Like button is clicked.

I improved the user interface by adding a visible back button, notification filters, and an editable profile.

## Challenges and Solutions

One of the challenges I encountered was displaying images because of incorrect file paths. I solved this by correcting the image paths and configuring the assets in pubspec.yaml.

I also encountered problems with screen navigation and state management. I addressed these by using Navigator and setState. I added SharedPreferences to save profile information locally.

## Technologies Used

- Flutter
- Dart
- Visual Studio Code
- SharedPreferences
- GitHub

## How to Run

1. Open the project in Visual Studio Code.
2. Run `flutter pub get`.
3. Run `flutter run -d chrome`.

## Conclusion

This laboratory activity helped me improve my understanding of Flutter, screen navigation, state management, and user interface design.
