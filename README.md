# Polyglot Keyboard

A starter iOS app and custom keyboard extension.

## Current implementation

- SwiftUI container app
- UIKit keyboard extension
- English QWERTY typing
- Basic symbol row
- Shift, delete, space, return
- Switch to the next iOS keyboard
- Blue-accented modern key styling
- GitHub Actions workflow that builds an unsigned IPA artifact

## Build with GitHub Actions

1. Create a GitHub repository.
2. Upload the contents of this folder to the repository root.
3. Open **Actions**.
4. Run **Build Polyglot iOS IPA** using **Run workflow**.
5. Download `Polyglot-unsigned-IPA` from the completed workflow's Artifacts section.

The workflow uses XcodeGen to generate the Xcode project from `project.yml`.

## Important signing note

The workflow creates an unsigned IPA for build testing. An unsigned IPA cannot be installed directly on a normal iPhone. Installation requires signing with a valid certificate and provisioning profile, or another legitimate signing workflow.

## Enable the keyboard

After installing a properly signed app:

Settings → General → Keyboard → Keyboards → Add New Keyboard → Polyglot.

The keyboard does not currently request Full Access. Network translation will be added later, with an explicit permission and privacy explanation.

## Next development milestones

1. Add Arabic keyboard layout and RTL behavior.
2. Add a real language picker backed by a language registry.
3. Add translation backend and provider routing.
4. Add predictions and autocorrection.
5. Add signed IPA workflow.
