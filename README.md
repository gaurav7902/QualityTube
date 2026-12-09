# QualityTube

![QualityTube banner](assets/promo-tile.svg)

QualityTube automatically selects the highest eligible quality for YouTube videos.

[![Chrome](https://img.shields.io/badge/Chrome-Install-4285F4?logo=google-chrome&logoColor=white)](https://chromewebstore.google.com/detail/qualitytube/gklikjaomeoncnhepdhbpojdjmofgbge)
[![Edge](https://img.shields.io/badge/Edge-Install-0078D7?logo=microsoft-edge&logoColor=white)](https://microsoftedge.microsoft.com/addons/detail/qualitytube/cckeonfnmginclhnellobafdmfooflgn)
[![Firefox](https://img.shields.io/badge/Firefox-Install-FF7139?logo=firefox&logoColor=white)](https://addons.mozilla.org/en-US/firefox/addon/qualitytube/)

## Features

- Automatically selects the highest eligible video quality, up to 8K when available.
- Skips YouTube's Auto option.
- Waits for ads to end before opening the quality menu.
- Can give Super Resolution priority over higher native resolutions.
- Can include Premium tiers such as Enhanced bitrate.
- Can restart the video after YouTube accepts the quality selection.
- Applies once per video visit in the current page session, with a fresh check on reload or when relevant settings change.
- Collects no data.

## How it works

QualityTube waits for the YouTube player and its settings menu to be ready. It opens the visible menu, finds the Quality row using its resolution value or label, clicks an eligible tier, and checks the player's response. Using the same menu as viewers keeps it independent of YouTube's private quality APIs.

## Settings

- **Enable automatic quality** is on by default. Turn it off to stop automatic selection.
- **YouTube Premium** is off by default. Turn it on if your account can use Premium tiers such as Enhanced bitrate.
- **Prefer Super Resolution** is off by default. Turn it on to give Super Resolution entries priority over higher numeric resolutions.
- **Restart after applying quality** is off by default. Turn it on to seek back to 0:00 after a confirmed selection.

## Firefox permissions

If Firefox hasn't granted YouTube access, open the extensions panel, select QualityTube, and allow YouTube access under **Permissions**. Reload any open YouTube tabs after granting access.

## Quality selection algorithm

1. Exclude Auto, disabled entries, previously rejected tiers for the current video, and Premium tiers when the Premium setting is off.
2. Rank eligible entries by numeric resolution, with native quality winning ties. When **Prefer Super Resolution** is on, rank Super Resolution entries first and use numeric resolution within each group.
3. Click the top entry. Record the selection when the player accepts it. If the player rejects it, try the next eligible tier.

## Packaging

Run either build script from the repository root. Both scripts use `extension/src/` and the browser-specific manifest, which is placed at the archive root.

```bash
./build-chrome.sh    # qualitytube-chrome-<version>.zip
./build-firefox.sh   # qualitytube-firefox-<version>.zip
```

The release workflow checks that both manifest versions match. A push to `main` that changes the extension, build scripts, or workflow can publish a new version. An existing version tag causes the push-triggered run to fail. A manual run can rebuild an existing release. [Release workflow](.github/workflows/release-extension.yml)

## Privacy

QualityTube stores four preferences via `chrome.storage` (`enabled`, `hasPremium`, `restartAfterQuality`, and `preferSuperResolution`). It uses browser sync storage when available and falls back to local storage. The extension makes no network requests of its own and collects no personal or viewing data.

## Known limitations

- YouTube UI changes can break quality selection.
- Embedded YouTube iframes are outside the content script's scope because `all_frames` defaults to `false`.
- The player's settings menu may briefly open during selection.

## Contributing

Build and extract the archive for the browser you want to test. In Chrome, go to `chrome://extensions`, enable **Developer mode**, choose **Load unpacked**, and select the extracted directory. In Firefox, go to `about:debugging#/runtime/this-firefox`, choose **Load Temporary Add-on**, and select `manifest.json` in the extracted directory.

Use the reference videos in the [development notes](docs/dev.md) and follow the [manual test checklist](CONTRIBUTING.md#manual-test-checklist).

## License

[MIT License](LICENSE)
