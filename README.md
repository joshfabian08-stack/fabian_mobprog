<<<<<<< HEAD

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
=======
Facebook Replication – Profile Enhancement

Name: Joshua Fabian
Program: BS Information Technology – Mobile and Web Applications

Project Description

This project is a Facebook-inspired application developed using Flutter. It includes a newsfeed, notifications, login, registration, and a customized profile page. The interface uses a dark-mode design similar to Facebook.

Enhancements

Enhancement 1 – Profile Customization

I customized the profile using my own name and personal information. I also created a reusable image widget that supports asset images, network images, and a fallback image when the picture is unavailable.

Enhancement 2 – Followers and Following

I customized the number of followers and following. I also added a Follow button that updates the follower count when clicked.

Enhancement 3 – Profile Posts

I reused the NewsfeedCard widget to display posts on my profile. This helped reduce repetitive code and maintain a consistent design.

Enhancement 4 – About Tab

I created an About tab containing my personal information, educational background, location, and hobbies using the CustomInfo widget.

Enhancement 5 – Photos Tab

I used GridView to display photos in an organized and responsive layout.

Laboratory Discussion

I managed the posts and notifications by organizing the application into separate screens and reusable widgets. This made the code easier to understand, maintain, and modify.

I accomplished the profile enhancements by customizing the interface, adding personal information, and creating reusable components such as CustomButton, CustomInfo, and CustomImage.

Challenges Encountered

During the development, I encountered problems with image paths, missing assets, dependency versions, and widget imports. I addressed these problems by checking the folder structure, correcting the pubspec.yaml configuration, and updating the dependencies.
>>>>>>> 0463fffca696fc94aa6de288bdc19500485f7545
