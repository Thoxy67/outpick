<p align="center">
  <img src="assets/app-icon/outpick.svg" alt="Outpick" width="128">
</p>

<h1 align="center">Outpick</h1>

<p align="center">A fast, native input picker for rooted LG webOS TVs, built with Rust and egui.</p>

<p align="center">
  <a href="https://git.thoxy.xyz/thoxy/outpick">Repository</a> ·
  <a href="https://git.thoxy.xyz/thoxy/outpick/releases">Releases</a> ·
  <a href="https://git.thoxy.xyz/thoxy/outpick/issues">Issues</a> ·
  <a href="https://git.thoxy.xyz/thoxy/outpick/actions">CI</a>
</p>

<p align="center"><b>Latest release: <a href="https://git.thoxy.xyz/thoxy/outpick/releases/tag/v0.2.4">v0.2.4</a></b>
(2026-11-30), installable from the Homebrew Channel: the inputs follow the TV while the picker is
open, the Home Hub key can open it on remotes without an Input key, and the Home tile names Luma
and Glasshouse's own Home where they are the Home.</p>

<p align="center">
  <img src="docs/picker.png" alt="The picker over the TV picture" width="49%">
  <img src="docs/sidebar.png" alt="The docked sidebar layout" width="49%">
</p>

## Highlights

- **A real overlay**: it floats over the picture or the app in front instead of replacing it,
  and wakes the TV from the screen saver. It starts on the inputs it saw last time, then
  refreshes them.
- **Inputs that say what they are**: HDMI inputs named after the device plugged in (HDMI-CEC
  name and maker, e.g. *Denon AVC-S670H*), with **live previews** of the source being watched and
  the last picture of the others. Each device gets its own icon, from HDMI-CEC first: PlayStation,
  Xbox, Nintendo Switch, Android TV boxes, PCs, sound systems, streaming boxes.
- **CEC options per input**: power the device on or off, open its home screen, menu or info
  (only on inputs whose device answers HDMI-CEC).
- **Denon / Marantz receivers over the network**: the receiver behind an HDMI input is found on
  the LAN (with several, the one whose model matches the input's HDMI-CEC name), and its options
  list its own inputs under the names set on it (TV Audio included), its volume and mute, its
  sound mode and its setup menu, driven from the TV remote. Its tile shows the input it is on.
- **Everything in one list**: Live TV, USB storage, DLNA media servers, and a Home entry that
  follows the home in use (LG, [Luma](https://github.com/ecklf/lg-luma), Glasshouse Home, or
  whichever launcher is chosen in [Home Chooser](https://github.com/webosbrew/home-chooser)).
- **An Applications tile, if you want one** (off by default): the TV's installed apps with their
  own icons, as a grid or a list, read from the TV each time it opens; OK launches one.
- **Yours to shape**: row, grid, list or docked sidebar; nine positions; nine themes (one of
  them translucent, Liquid Glass) and eleven accent colours; sizes, opacity, corners, icons;
  rename, hide and reorder sources; French and English. Every setting says what it does in a
  line under the list, and the Appearance and Layout pages show a miniature of the picker.
- **An on-screen clock** in seven styles, placed anywhere on the screen.
- **The remote's Source key opens it** (and, on remotes without one, the Home Hub key or a short press on Multikey,
  a long press staying LG's accessibility), reversible from its own settings.
- **Quick switch**: pressing Source again while the picker is open moves to the next connected
  input (unplugged ports, USB, media servers and Home are skipped). The tile shows a countdown and
  the TV switches when it ends (1 to 10 s, 3 by default); OK switches at once, an arrow cancels.
- **Updates from the picker**: once a day at most, on opening, it asks this repository's
  Homebrew Channel feed for a newer version (Customize → General turns that off). A version
  found is installed by itself when the picker closes, through the Homebrew Channel, which
  downloads the package and checks its sha256 (Customize → General → Update automatically,
  on by default). The Update screen shows the notes of every version since yours, and OK
  installs it at once.
- **Small**: a 2.3 MB binary and a 1.9 MB `.ipk` (Thumb-2, size-optimised standard library,
  fonts and icons trimmed).
- **Live**: a device plugged in, switched on or renamed while the picker is open shows up by
  itself.
- **Clean to remove**: a boot hook puts LG's keys back and deletes what the app left behind once
  it is uninstalled; your settings are kept for a reinstall.

## Tested TVs

| TV | Model | webOS | Firmware | Outpick | Notes |
|---|---|---|---|---|---|
| LG OLED C1 (2021) | `OLED55C16LA` | webOS 6 (6.5.3) | 03.53.45 | 0.2.3 | MR22N remote: the **Input** key opens Outpick. Previews need "Allow video capture" (Customize → Previews). Luma 3.13.5 as Home, chosen in Home Chooser 0.2.0 (the Home key and the Source key both kept after a cold boot), with Glasshouse 0.163.1 running. Denon AVC-S660H on HDMI 2 driven over the network (found automatically with a second Denon on the LAN). |
| LG QNED86 (2025) | `55QNED86A6A` | webOS 25 (10.3.2) | 33.31.75 | 0.2.3 | MR25GA remote, without an Input key: a short press on **Multikey (···)** opens Outpick, a long press keeps LG's accessibility menu. Live previews work without any option. Luma 3.13.5 as Home (manifest method), named on the Home tile; Glasshouse 0.163.1 running. |

Both are rooted with the [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel).
The binary is armv7 soft-float; the key takeover uses the compositor's JavaScript key filters, so
webOS 11 (native filters) is not supported yet.

## Install

1. In the Homebrew Channel, open **Settings → Repositories** and add:

   ```
   https://git.thoxy.xyz/thoxy/outpick/raw/branch/hbc/repo.json
   ```

2. Install **Outpick** from the list, then open it once from the TV's apps.
3. In **Customize → Remote**, turn on **Source key → this picker** (and **Home Hub key → this picker** or **Multikey (···) → this
   picker** on remotes without an Input key, such as the MR25GA and MR26GC). From then on the remote's key opens Outpick.
4. On webOS 6, turn on **Customize → Previews → Allow video capture** for the source previews.

Each new release then shows up as an update in the Homebrew Channel. The `.ipk` of every release
is also on the [releases page](https://git.thoxy.xyz/thoxy/outpick/releases) for a manual install
(`ares-install`, webOS Dev Manager, or `luna-send … appInstallService/dev/install` as root).

The picker itself runs without root. Root (a rooted TV with the Homebrew Channel) is needed for the
key takeover, the video capture access on webOS 6 and the settings-folder permissions; the feed
marks root as optional.

**Coming from "Inputs"** (`com.thoxy.sourcepicker`, the name before Outpick): install Outpick and
open it once. It takes over the Source key filter, the capture access and the settings
(`/media/developer/lg-c1-source/config.json` is read when Outpick has none yet); then uninstall
the old app.

**Before uninstalling**, give the keys back: turn them off in Customize → Remote, or run
`outpick --uninstall` as root. If the app is removed without that, a boot hook puts LG's
Source key back at the next start.

## Build

Needs the pinned nightly in `rust-toolchain.toml` and Node (for the SDK scripts):

```sh
cargo run                          # desktop preview with mock inputs
node tools/setup-webos-sdk.mjs     # once: the webOS NDK (~300 MB) and SDL-webOS into .build/
tools/build-webos.sh               # the TV binary
python3 tools/package.py           # dist/com.thoxy.outpick_<version>_arm.ipk
tools/deploy.sh 192.168.1.85       # build, install over ssh and launch on a TV
```

The preview can script itself, for checking the UI without a TV:

```sh
cargo run -- --screenshot shot.png --keys left,left,left,ok --size 1920x1080
```

## Use

- Press **Input** (or **Home Hub**, or **Multikey**), move with the arrows, **OK** to switch, **Back** to close.
- Press **Input** again to step through the connected inputs: the TV switches by itself when the
  countdown on the tile ends.
- **Hold OK** on any tile, in every layout, to open its options: rename, hide, and on an HDMI
  input its device's HDMI-CEC keys (power, home, menu, info) and the network receiver's inputs,
  volume, sound mode and setup menu. **Down** (**Right** in a list) opens them too on an HDMI input with
  such a device.
- In the receiver's setup menu the arrows, **OK** and **Back** go to the receiver; hold **Back**
  to close it.
- **Customize** is the last tile; if you hide it, the arrow that has nothing to do in the layout
  (Up in a row, Left in a list) opens it.
- A held arrow stops at the end of a list instead of going round, and never opens or leaves a
  screen. How long a long press takes, and how fast a repeating arrow counts as held, are set
  in Customize → Remote.
- The **Applications** tile (Customize → Inputs, off by default) opens the TV's apps as a grid
  or a list; **OK** launches one.
- Hold **Back** to close from any screen. Everywhere, **OK** confirms and **Back** cancels.

As root on the TV:

```sh
outpick --takeover on|off|status        # the Source key opens this picker, or LG's again
outpick --capture-access on|off|status  # webOS 6: allow the video previews
outpick --uninstall                     # undo both, remove the boot hook and the previews
```

Either option installs a small boot hook, `/var/lib/webosbrew/init.d/70-outpick` (a copy,
not a link into the app). At each boot it puts the takeover back if the TV lost it, and once the
app has been uninstalled it cleans up after it by itself: our key filter out of the compositor's
chain (LG's filters left as they are), the app off the capture whitelist (other entries kept),
`/var/lib/outpick` and the previews deleted, then the hook itself. Only the settings,
`config.json`, are kept for a reinstall. `--uninstall` does the same at once, before removing the app.

## Configure

Everything is in **Customize**: its first page lists eight sections (Appearance, Layout, Inputs,
Previews, Clock, Remote, Network receiver, General), each with a summary of its settings; OK opens
one, Back returns.
Options that cannot apply are hidden (panel opacity without the panel, the clock's details while it
is off). The Remote section has one switch per key (Source, Multikey, Home Hub) and the quick-switch delay;
"Reset settings" keeps the inputs and the remote keys. Inputs can be renamed, hidden, reordered and
given another icon (Customize → Inputs → Manage inputs).

**Network receiver** turns the Denon / Marantz control on or off, picks the receiver (Automatic,
one of those found, or an IP address typed in) and the protocol: Automatic (HTTP, else telnet),
HTTP or telnet. HTTP is the default because most receivers take a single telnet client, often
Home Assistant already; any number of HTTP clients can share it. The receiver must be on the
same network, with *Network Control* set to *Always On* to answer in standby. The last receiver
and its inputs are kept in `avr.json` next to the settings, so they show at once.

The settings are kept in `/media/developer/outpick/config.json`, which survives reinstalls. Every
field is optional; a value that does not fit is ignored alone (the rest of the file is kept), and a
file that is not JSON is set aside as `config.json.bad`.

## Known limitations

- The Home Hub key (Customize → Remote) follows LG's key table (`IR_KEY_INPUT_HUB`, there on both
  tested TVs) but has not been pressed on a real remote yet.
- webOS 11 uses native key filters, so the key takeover is not supported there (untested otherwise).
- The receiver's input list covers its HDMI inputs and TV Audio; tuner, HEOS, Bluetooth and
  phono are left out. Two receivers of the same model, both on, cannot be told apart: pick yours
  in Customize. Tested with a Denon AVC-S660H and AVC-S670H (2016+ HTTP API).
- Device icons for PlayStation, Xbox, Nintendo Switch and PCs follow their HDMI-CEC names and
  makers, but no such device was plugged into the tested TVs.

## Releases

`tools/release.sh X.Y.Z` sets the version, writes `CHANGELOG.md` from the commits since the last
tag, commits and tags; `git push && git push origin vX.Y.Z` then runs
[`.forgejo/workflows/release.yml`](.forgejo/workflows/release.yml). It builds, packages, writes the
release notes and the Homebrew Channel `repo.json` automatically, publishes the Forgejo release,
and commits the feed to the orphan branch `hbc` (the repository URL above; its links point at the
tagged release). [`.forgejo/workflows/ci.yml`](.forgejo/workflows/ci.yml) runs on every push to
`main` ([runs](https://git.thoxy.xyz/thoxy/outpick/actions)): `cargo check`, clippy with warnings
as errors, the tests (on captured payloads of both TVs), the TV build with a 2.3 MB size limit,
and packaging twice to check the `.ipk` is reproducible (timestamps from `SOURCE_DATE_EPOCH`, else
the last commit). The `.ipk` of each run is kept as an artifact.

Repository settings: variable `FORGEJO_RUNNER` (runner label, default `docker`); secret
`FORGEJO_TOKEN` (`write:repository`) only if the job's own token cannot publish releases. The
job's token pushes the `hbc` branch.

## License

MIT © 2026 Thoxy. See [LICENSE](LICENSE); third-party notices are in [NOTICE](NOTICE). The webOS
Luna bridge, key decoding and libc shim are ported from [Luma](https://github.com/ecklf/lg-luma)
(MIT). The theme tokens follow PhotoCraft's (MIT OR Apache-2.0). Inter is under the SIL Open Font
License 1.1, the Lucide icons under ISC and the Simple Icons brand glyphs under CC0 (the logos
are trademarks of their owners).
