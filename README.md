# Contact App (Route Flutter lab)

The Contact App design built as a runnable Flutter project: splash, contacts
list with an empty state, and the add-contact bottom sheet.

## Run it

```bash
flutter pub get
flutter run -d chrome     # or: flutter run -d <your device>
```

## What is inside

```
lib/
  main.dart                     app entry
  theme/app_theme.dart          colours + the 402 px design scale
  models/contact.dart           one contact
  screens/splash_screen.dart    frame "Splash Screen"
  screens/home_screen.dart      frames "Home Screen" / "Home Screen Count Full"
  widgets/empty_state.dart      frame "Home Screen" empty state
  widgets/contact_card.dart     one contact card
  widgets/add_contact_sheet.dart  frames "Bottom Nav Bar Screen",
                                  "Bottom Nav bar Keyboard Open",
                                  "Bottom Nav bar Data Entered"
assets/
  animations/empty_list.json    empty state animation (supplied file)
  animations/image_picker.json  avatar / image picker animation (supplied file)
  animations/list_animation.json  extra supplied animation, kept for the list
  images/logo.png               Route wordmark taken from the design
  fonts/                        Roboto 400 / 500 / 700 bundled (no network fetch)
demo/contact_app_demo.mp4       screen recording of this build at 402 x 874
```

## Layout numbers (design pixels, frame 402 x 874)

Every measurement is scaled from the real screen width (`context.k`), so the
layout keeps its proportions on any phone.

| Element | Design value |
| --- | --- |
| Screen background | `#29384D` |
| Wordmark, home header | 119 x 41 at (25, 23) |
| Wordmark, splash | 182 x 62, centred |
| Grid top | 90 |
| Card | 177 wide, 16 gutters and margins, 285 tall |
| Card picture | 177 x 177, radius 16 |
| Name chip | 84 x 35, radius 8, 7 from the left, 8 from the bottom |
| Card info panel | cream `#FFF1D4`, 109 tall |
| Delete button | 31 tall, radius 8, `#F93E3E` |
| Round buttons | 56 x 56, radius 16, 16 from the right and bottom |
| Sheet | radius 24 top, top edge at 407, 16 side padding |
| Avatar box | 144 x 144, radius 24, 1 px cream border, at x 20 |
| Input field | 370 x 59, radius 12, 1 px cream border, 9 apart |
| "Enter user" button | 370 x 59, radius 12, cream fill |

## Notes

- Contacts live in memory for the session; there is no database in this lab.
- The avatar opens the gallery (`image_picker`), so it works on Android, iOS
  and the web.
- The 3D-free build: nothing here needs a plugin that is missing on the web.

## Push it to GitHub

```bash
git add -A
git commit -m "Contact App: layout matched to the design"
git push
```

If the folder is not a repository yet: **Publish to GitHub** from VS Code
first, then run the three commands above.
