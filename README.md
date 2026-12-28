# Megane Radio Widget (iOS 26 / CarPlay)

A starter SwiftUI + WidgetKit project for a small glanceable CarPlay widget that displays a manually configured FM station.

## Important limitations
- This widget displays the station text you set in the app. It does **not** read the Renault R-Link 2 tuner frequency over USB; Apple CarPlay does not expose that radio data to third-party apps.
- CarPlay widgets require iOS 26 and a vehicle/head unit that supports CarPlay widgets.
- You must build/sign/install this project from Xcode on a Mac. ChatGPT cannot install it on your iPhone or publish it to the App Store.
- This ZIP contains source files, not a ready-to-install IPA.

## Setup in Xcode
1. On a Mac, create a new iOS App project named `MeganeRadioWidget`, SwiftUI, Swift.
2. Add a Widget Extension named `MeganeRadioWidgetExtension`.
3. Replace/add the source files in this ZIP to the matching targets.
4. Set the app and extension deployment target to iOS 26 or later.
5. Ensure the widget extension supports `.systemSmall`.
6. Build and run on your iPhone, then open Settings > General > CarPlay > your Renault > Widgets and add the widget.

The widget uses an App Group to share the station name/frequency between the app and extension. Create an App Group in Signing & Capabilities and replace `group.com.example.MeganeRadioWidget` in both files with your own group identifier.
