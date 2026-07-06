# Amalgorhythm iOS

A [Hotwire Native](https://native.hotwired.dev) wrapper around
[amalgorhythm.studio](https://amalgorhythm.studio). The Rails app provides
every screen; this project is the native shell — think of the web app as the
record and this as the jewel case.

## Setup (one-time, ~10 minutes)

1. Install [Xcode 15+](https://developer.apple.com/xcode/) from the App Store.

2. Create the project: open Xcode → File → New → Project… → iOS → **App**.
   - Product Name: `Amalgorhythm`
   - Language: **Swift**, Interface: **Storyboard** (not SwiftUI — Hotwire
     Native's getting-started path uses the scene delegate)
   - Save it **into this directory** (`amalgorhythm-ios`), so the project
     lives at `amalgorhythm-ios/Amalgorhythm/`.

3. Add the Hotwire Native package: File → Add Package Dependencies… and
   paste `https://github.com/hotwired/hotwire-native-ios` into the search
   field. Add it to the Amalgorhythm target.

4. Replace the contents of the generated
   `Amalgorhythm/Amalgorhythm/SceneDelegate.swift` with the
   `SceneDelegate.swift` at the root of this repo.

5. Product → Run (⌘R). The app boots straight into the live site.

## Developing against local Rails

In `SceneDelegate.swift`, the DEBUG build points at
`http://localhost:3000` — run `docker compose up` in the main repo and the
simulator will talk to your local server (the iOS simulator shares your
Mac's localhost). Release builds always use the production URL.

For the simulator to allow plain-http localhost, add this to the target's
Info tab (or Info.plist) — App Transport Security Settings →
Allow Local Networking → YES:

```xml
<key>NSAppTransportSecurity</key>
<dict>
  <key>NSAllowsLocalNetworking</key>
  <true/>
</dict>
```

## Roadmap

- Path configuration (modals for forms, native tab bar)
- Bridge components (native share sheet for invite codes, push notifications)
- App Store assets & TestFlight

## Git

The generated Xcode project files belong in git; `.gitignore` here already
covers user state, build products, and DerivedData.
