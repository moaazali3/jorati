# Jor'ati (جرعتي) brand assets

Colors: teal #0F766E, amber #F59E0B, mint track #A7F3D0, background #ECFDF5, ink #0B2B2A
Font in the artwork: Cairo (outlined, so nothing to install).

## Android (copy into the Flutter project)
android/res/*  ->  <project>/android/app/src/main/res/
  - mipmap-*/ic_launcher_foreground.png, ic_launcher_monochrome.png
  - mipmap-anydpi-v26/ic_launcher.xml (+ _round) : adaptive icon (background, foreground, themed monochrome)
  - values/ic_launcher_background.xml
  - drawable-*/ic_stat_pill.png : notification small icon (white silhouette)
Keep AndroidManifest `android:icon="@mipmap/ic_launcher"` and use `ic_stat_pill` as the notification icon.
Note: the xml references @mipmap/ic_launcher_foreground, so do not rename the PNGs.
If the project already has legacy mipmap-*/ic_launcher.png files, delete them (minSdk 26 uses the adaptive icon).

## Store / GitHub
store/play_icon_512.png            Google Play app icon (512x512)
store/feature_graphic_1024x500.png Google Play feature graphic
docs/social_preview_1280x640.png   GitHub: Settings > General > Social preview
docs/logo_lockup.png               README header
svg/*                              editable sources
