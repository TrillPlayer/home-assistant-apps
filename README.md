# Trill Player for Home Assistant OS

Turn the audio outputs on a Home Assistant machine into independent
Trill players. One app supports amd64 and arm64 (aarch64).
Your existing Trill server supplies the music.

[![Add this app repository to Home Assistant](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2FTrillPlayer%2Fhome-assistant-apps)

## First listen

1. Use the button above, or open **Settings → Apps → Install app → ⋮ →
   Repositories** and add `https://github.com/TrillPlayer/home-assistant-apps`.
2. Find **Trill Player** under **Trill**. Choose **Install**.
3. Name the room, choose the audio output and start the app.
   Leave the server empty for discovery. For a fixed server, enter a
   hostname or IP and optional SlimProto port, usually 3483.
4. In Trill, pick your room and play a track.

[Configure additional outputs and troubleshoot](trill_player/DOCS.md)
or [add the Songboard lyric display](https://github.com/TrillPlayer/ha-songboard).
Home Assistant's existing [Squeezebox integration](https://www.home-assistant.io/integrations/squeezebox/)
supplies playback controls.

## How it runs

This experimental app ships two precompiled players. Home Assistant builds
the runtime for its architecture using Debian packages during installation.
It needs access to Docker Hub and the Debian mirrors. Trill handles AAC on
the server. The app plays PCM, FLAC, MP3 and Ogg Vorbis without FFmpeg.

The app uses host networking for LAN discovery and Home Assistant's shared
PulseAudio service. Both permissions remain enabled when you choose a fixed
server and grant broader access than audio playback alone. Use on a trusted
LAN. No library share, raw sound device, Supervisor API or Docker socket
access is requested. The launcher prepares ID storage as root, then drops
to UID 65530 with an empty capability set before processing options or audio.

## Releases

[Releases](https://github.com/TrillPlayer/home-assistant-apps/releases)
include a local-install archive and checksum. The store follows the version
in `trill_player/config.yaml` on the default branch. CI tests the configuration,
checks player and source hashes, builds each native runtime and starts
two rooms. A matching version tag publishes the tested archive. The Rust
binaries are built separately from the Trill player checkout.

See the [player licence](trill_player/LICENSE) and
[dependency notices and decoder source](trill_player/THIRD-PARTY.md).
