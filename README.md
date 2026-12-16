
# Lab Activity 3: Discussion

## Integrating the widgets into the Profile screen

For this activity I added a Profile screen to my BConnect app and reused the widgets I built in Lab 2 instead of writing new layouts. `PostCard` (renamed from `NewsFeedCard`) displays the posts in the Posts tab, and `CustomInformation` (renamed from `Notification`) displays the rows in the About tab. It is the same widget the Notifications screen uses. I also created a reusable `CustomButton` that can be elevated, outlined or text, and I used it for the Follow and Message buttons.

The Profile screen uses a `DefaultTabController` with a `TabBar` and `TabBarView` for Posts, About and Photos. Each tab is built by its own method (`_posts()`, `_about()`, `_photos()`), and the Photos tab uses `GridView.count`. I customized the name, the followers and following counts, and the About details, and the Profile screen is connected to the bottom navigation bar.

## Challenges and how I addressed them

1. **Renaming the files and classes.** After renaming `newsfeed_card.dart` and `notification.dart`, the imports and class names in the screens broke. I renamed the classes, updated the imports, and checked the Problems tab until there were no errors.
2. **Asset and network images.** `Image.asset` and `Image.network` are different widgets, so I check whether the path starts with `http`. I also added an `errorBuilder` and fallback icons so an empty or broken image does not crash the app.
3. **Reusing one widget for different content.** `CustomInformation` was made for notifications and showed "Posted:" before the text. I added optional parameters (`postPrefix`, `showMenu`, `icon`, `imageUrl`) so it also works for the About tab without breaking the Notifications screen.
4. **Scrolling inside tabs.** A `TabBarView` needs a fixed height inside a `SingleChildScrollView`, so I gave it a set height and used `primary: false` on the `GridView` to avoid scroll conflicts.
5. **Emulator install error.** The app built correctly, but the emulator failed to install it with an ADB "Broken pipe" error. I fixed it by restarting and cold booting the emulator. Running the app in Chrome also worked as a backup.