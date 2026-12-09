# Contributing to QualityTube

Keep changes small and test the shared extension in Chrome and Firefox. Build and load each package using the [README instructions](README.md#contributing). The [development notes](docs/dev.md) list the reference videos below. Available qualities can vary by account and player.

## Manual test checklist

- [ ] **4K.** Open Ref-1 or Ref-2 and verify that the highest enabled native tier is selected with **Prefer Super Resolution** off. Expect 2160p on a device that offers it.
- [ ] **1080p60.** Open Ref-4 and verify that the player selects 1080p60 when it is the highest available tier. Check the selected item in the Quality menu.
- [ ] **Super Resolution.** Use Ref-5 when its Super Resolution row is available. Toggle **Prefer Super Resolution** on, off, and on again during the same visit. Verify that each change reapplies the ranking. If the menu also offers a higher native tier or an equal-resolution native tier, verify that native wins with the toggle off.
- [ ] **Pre-roll ad.** Open a video that starts with an ad. Verify that the menu stays closed during the ad and quality applies after playback of the video starts.
- [ ] **YouTube navigation.** Click through to a second video without reloading and verify that it gets its own quality selection. Check that repeated player updates leave the selection alone, then reload and verify that quality applies again.
- [ ] **Enable automatic quality.** Turn it off before opening a video and watch for normal YouTube behavior. Turn it back on while the video is open and verify that QualityTube applies a quality.
- [ ] **YouTube Premium.** On a video offering Enhanced bitrate, verify that the off state skips that tier. Turn the setting on during playback and verify that the tier becomes eligible on a Premium account. In a fresh video visit that starts with the setting on, toggle it off and verify that the next selection skips Premium tiers.
- [ ] **Restart after applying quality.** Seek forward, turn the setting on, then change **Prefer Super Resolution** to trigger another apply. Verify that playback seeks to 0:00 after acceptance and a paused video stays paused. Repeat with restart off and verify that the playback position is preserved.
- [ ] **Firefox host access.** In a fresh profile where the YouTube grant is withheld, verify that the extension leaves the player alone. Grant YouTube access in the add-on's **Permissions** tab, reload the video, and verify that quality applies.
