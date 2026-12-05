# Contributing

Thanks for helping with Skills Buddy. Bug reports, fixes and small features are all welcome. For anything bigger — a new screen, a new kind of skill source, a change to how skills are found — open an issue first, so we can agree on the shape before you build it.

## Reporting a bug

Open an [issue](https://github.com/portseif/skills-buddy/issues) with:

- your macOS version, and whether the Mac is Apple silicon or Intel
- the Skills Buddy version (**Skills Buddy › About Skills Buddy**)
- the agents the skill is installed for, and where it came from — the Skills CLI, a git clone, a plugin or a local folder
- what you expected and what happened, with a screenshot for anything on screen

When a skill shows up wrong or not at all, the output of `npx skills list -g --json` and the skill's folder path usually explain it. Both come from your own Mac, so check them for anything private before you paste them.

## Building

The [README](README.md#building) has the requirements and the build and test commands. Two things to know before you change files:

- The Xcode project is generated from `project.yml` with [XcodeGen](https://github.com/yonaskolb/XcodeGen). Run `xcodegen generate` after adding or removing a file, and commit the regenerated `project.pbxproj` with your change.
- The UI is built on [BlissUI](https://github.com/portseif/bliss-ui). A fix that belongs in a BlissUI component goes to that repo as its own pull request — add your checkout with **File › Add Package Dependencies › Add Local…** to try it here first.

## Code

- Swift 5 mode, with `MainActor` as the default isolation and approachable concurrency — the same settings as BlissUI.
- Services are `nonisolated struct`s. Work that shouldn't block the main thread is `@concurrent`, calls `warnIfOnMainThread`, and goes through `runOffMain` or `concurrentMap` in `Services/OffMainThread.swift`.
- Views use BlissUI's components and tokens, not hard-coded colors, fonts and spacing. Its [CLAUDE.md](https://github.com/portseif/bliss-ui/blob/main/CLAUDE.md) has the component, token and accessibility rules.
- Every view gets a `#Preview`, inside `#if DEBUG` like the existing ones.
- Descriptive names, and comments that say why rather than what.

## Tests

Tests use Swift Testing (`import Testing`, `@testable import Skills_Buddy`) and live in `SkillsBuddyTests`. A fix should come with a test that fails without it, where one is practical.

- Tests don't touch your real skills or the network. `SkillScanner` runs end to end against a fake home folder, with a `SkillsCLI` whose `PATH` is empty — see `DisabledSkillStoreTests` for the pattern.
- Resolve temporary folders first (`FileManager.default.temporaryDirectory.resolvingSymlinksInPath()`): `/var` is a link to `/private/var`, and paths built both ways won't compare.

## Pull requests

- Fork the repo and branch from `main`, one change per pull request.
- Run the tests and make sure they pass.
- Say what changed, why, and how you checked it. For anything on screen, add screenshots in light and dark mode.
- Leave unrelated cleanups and formatting for another pull request.
- Don't bump the version. Releases are signed and notarized with my Developer ID, so I cut them.

## License

By contributing, you agree that your work is released under the [MIT License](LICENSE).
