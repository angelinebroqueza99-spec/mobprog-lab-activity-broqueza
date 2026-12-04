# Lab Activity 2: Discussion

## Managing Posts and Notifications

In `newsfeed_screen.dart`, I stored 10 posts in a `const` list (with username, content, date, likes, `hasImage`, avatar path, and optional image path) and rendered them via `ListView.builder` using a reusable `NewsFeedCard` widget. In `notification_screen.dart`, I stored 20 notification records (`name`, `post`, `description`) in a `const` list rendered with `ListView.separated` (`Divider`) and a reusable `Notification` widget from `widgets/notification.dart`. All text uses a `CustomText` widget to keep font styling centralized.

## Enhancements

* **General Enhancement:** Added 10 posts and 20 notifications driven by lists so items can be added or removed without changing layout code.
* **Dynamic Post (`NewsFeedCard`):** Passed `userName`, `postContent`, `date`, `numOfLikes`, `hasImage`, `imageUrl`, and `avatarUrl` through the constructor. Hidden/empty images show a small space or `Placeholder` when missing, paths starting with `assets/` use `Image.asset` while others use `Image.network`, and the action buttons update likes or trigger a `SnackBar` for comments and shares.
* **Dynamic AppBar Title:** Mapped `_appBarTitles[_selectedIndex]` in `home_screen.dart` to update with the active tab.
* **Bottom Navigation (`BConnect`):** Added Home, Friends, Notifications, and Profile tabs in a `PageView` with `BottomNavigationBarType.fixed`. `ProfileScreen` has its own screen, while Friends uses a `_SimplePage` placeholder. Set the app name to **BConnect** in `main.dart` and `_appBarTitles`.
* **Color Palette:** Defined `appPrimary`, `appSecondary`, `appDarkPrimary`, `appLightPrimary`, and `appTextWhite` in `constants.dart`, applying them across widgets and `main.dart`'s theme and `ColorScheme` seed.

## Challenges and Solutions

* **Nav & Page Sync:** Used one `_selectedIndex` shared by `_onTappedBar` (`jumpToPage`), `onPageChanged`, and `_appBarTitles`.
* **4+ Nav Items:** Set `type: BottomNavigationBarType.fixed`.
* **Missing/Broken Images:** Checked `hasImage` and path emptiness with fallbacks, plus `errorBuilder` for network images.
* **Naming Conflict:** Imported `widgets/notification.dart` as `notif` (`notif.Notification`) to avoid colliding with Flutter's `Notification`.
* **Responsive Layout:** Used `flutter_screenutil` (`ScreenUtilInit`, `.sp`, `.w`, `.h`, `.r`) and `Expanded` in notification rows to prevent overflow.