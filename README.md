# QualityTube

![Tile](assets/promo-tile.svg)

## Installation

### Chrome / Edge / Brave / Chromium-based browsers

Available on Chrome Web Store

Click Here 👉
[![Chrome](https://img.shields.io/badge/Chrome-Install-4285F4?logo=google-chrome&logoColor=white)](https://chromewebstore.google.com/detail/qualitytube/gklikjaomeoncnhepdhbpojdjmofgbge)

### Firefox

Available on addon store :)

Click Here 👉
[![Firefox](https://img.shields.io/badge/Firefox-Install-FF7139?logo=firefox&logoColor=white)](https://addons.mozilla.org/en-US/firefox/addon/qualitytube/)

### Microsoft Edge

Available on Microsoft Edge Add-ons Store :)

Click Here 👉
[![Edge](https://img.shields.io/badge/Edge-Install-0078D7?logo=microsoft-edge&logoColor=white)](https://microsoftedge.microsoft.com/addons/detail/qualitytube/cckeonfnmginclhnellobafdmfooflgn)

## Features

[![Visit QualityTube](https://img.shields.io/badge/Website-Visit_QualityTube-D7FF48?style=for-the-badge&labelColor=17211F)](https://gaurav7902.github.io/QualityTube/)

- **Selects Quality Automatically**: Applies the highest available quality on youtube video automatically.

## How it works

The content script waits for YouTube's `#movie_player` to exist, then rechecks on navigation and player updates. It deliberately does nothing while an ad is active, and only after the ad ends does it open the visible settings menu, find the Quality row from its resolution value rather than the translated label, and click the highest enabled item. It verifies that YouTube accepted the selection before marking the video handled; a rejected tier is skipped on the next attempt.

## Note

> Firefox's `host_permissions` are opt-in. If quality isn't applied after install, open the extensions panel → this extension → _Permissions_ tab → allow `youtube.com`.

## Quality Selection Algorithm

The extension does not rely on YouTube's `Auto` option. It ranks the available enabled entries by resolution and chooses the highest one.

Selection works like this:

- If a quality item is labeled `Super Resolution`, it is always preferred over any numeric resolution.
- Disabled entries are automatically skipped.
- A choice is recorded only after YouTube marks it selected. A rejected tier is skipped and the next enabled choice is tried.
- `Auto` is never treated as a valid target and is always skipped.
- After filtering, the extension prefers `Super Resolution` first, then the greatest numeric resolution (8K → 4K → 1440p → 1080p → etc.).

This means the extension selects the best eligible quality. Enable the YouTube Premium option when the account can use entries marked Premium or Enhanced bitrate.

**Super Resolution Support**: The extension detects and prioritizes YouTube's Super Resolution option when available, which provides AI-enhanced quality beyond the source resolution.

## Settings

The popup provides two controls:

- **Super Resolution** and **YouTube Premium**. Leave it off for non-Premium accounts so those entries are skipped before any click.

- **Restart after applying quality** is off by default. When enabled, it seeks to 0:00 after YouTube confirms the new quality; it does not start a paused video.

- **YouTube Premium** allows entries marked by YouTube as Premium, including Enhanced bitrate. Leave it off for non-Premium accounts so those entries are skipped before any click.
- **Restart after applying quality** is off by default. When enabled, it seeks to 0:00 after YouTube confirms the new quality; it does not start a paused video.
  The extension remembers the handled current video during the page session. A full page reload starts a fresh session and applies quality again.

## Packaging

Both build scripts package the shared files in `extension/src/` with the corresponding browser manifest at the root of the archive. The Chrome manifest lives in `extension/chromium-based/` and the Firefox manifest lives in `extension/firefox/`.

```bash
./build-chrome.sh    # creates qualitytube-chrome-<version>.zip in the repo root
./build-firefox.sh   # creates qualitytube-firefox-<version>.zip in the repo root
```

Pushing a change to the shared source, either manifest, either build script, or the [release workflow](.github/workflows/release-extension.yml) on `main` automatically publishes both archives to a GitHub release whose tag matches the `version` field in each manifest.

## Privacy

QualityTube requests YouTube host access and `storage` permission for its enabled setting, has no background service worker, and does not collect, transmit, or sell any data. All extension files run locally; no network requests are made by the extension itself.

## Contributing

Contributions are welcome! Feel free to fork, improve, and submit pull requests or raise issues.

## Authors

<div align="center">
   <table><tr>
      <td><img src="https://github.com/gaurav7902.png" width="96" style="border-radius:50%; border:3px solid #000;" alt="gaurav7902"></td>
      <td style="padding-left:12px">
         <h3><a href="https://github.com/gaurav7902">gaurav7902</a></h3>
         <p>Maintainer • Open to contributions</p>
         <p><a href="https://github.com/gaurav7902"><img src="https://img.shields.io/badge/Follow-@gaurav7902-0366d6?style=flat-square&logo=github" alt="Follow" /></a></p>
      </td>
   </tr></table>
</div>

## License

[MIT License](LICENSE)
