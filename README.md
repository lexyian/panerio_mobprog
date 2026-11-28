# Panerio Mobile Programming - Dynamic Newsfeed

## Project Description

This project is a Facebook-inspired newsfeed application developed using Flutter. It displays different types of posts, including image posts, video posts, and shared posts.

The application uses reusable widgets to organize the newsfeed and make the interface easier to maintain.

## Laboratory Discussion

### How do you integrate the image into `newsfeed_card.dart` and make it dynamic, whether it has an image or not?

The image is integrated into the `newsfeed_card.dart` file using Flutter's `Image.asset()` widget. The image path is passed to the `NewsfeedCard` through the `postImage` property.

To make the image dynamic, the `postImage` property is declared as a nullable String (`String?`) instead of a required String. This allows the application to determine whether a post has an image or not.

A conditional statement checks whether `postImage` is not null and not empty. If an image path is provided, the application displays the image using `Image.asset()`. If no image is provided, the image section is not displayed.

The `errorBuilder` property is also used to display a message if the image cannot be loaded.

This approach allows the same newsfeed card widget to display both image posts and text-only posts. It also makes the code reusable, flexible, and easier to maintain.

### Code Implementation

```dart
final String? postImage;
```

The image is displayed conditionally:

```dart
if (widget.postImage != null && widget.postImage!.isNotEmpty)
  Image.asset(
    widget.postImage!,
    width: double.infinity,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Text('Image could not be loaded.'),
      );
    },
  ),
```

## Screenshots

### Before Enhancement

Insert your screenshot showing the original newsfeed card before implementing the dynamic image feature.

### After Enhancement

Insert your screenshot showing the enhanced newsfeed card with an image and a text-only post.

## Technologies Used

- Flutter
- Dart
- Visual Studio Code

## Repository

GitHub Repository: [Insert your GitHub repository link here]
