# Miriani-Next

# Table of Contents

- [About This Project](#about-this-project)
- [Installation](#installation)
  - [Online vs Offline Installers](#online-vs-offline-installers)
- [Getting Started](#getting-started)
  - [Post-Installation Steps](#post-installation-steps)
  - [Reviewing Output](#reviewing-output)
    - [Accessible Output Window](#accessible-output-window)
    - [History Buffers](#history-buffers)
    - [Output Navigation Functions](#output-navigation-functions)
  - [Errors](#errors)
  - [Auto Login](#auto-login)
  - [Automatic Logging](#automatic-logging)
- [Updates](#updates)
  - [Checking for Updates](#checking-for-updates)
  - [Automatic Updates](#automatic-updates)
  - [Update Channels](#update-channels)
  - [Switching Channels](#switching-channels)
  - [Troubleshooting](#troubleshooting)
- [Configuration](#configuration)
  - [Configuration Options Reference](#configuration-options-reference)
  - [Alternate Sounds](#alternate-sounds)
  - [Sound Themes](#sound-themes)
    - [Creating a Theme](#creating-a-theme)
- [Commands Reference](#commands-reference)
- [Keyboard Shortcuts](#keyboard-shortcuts)
- [What's New in Miriani-Next](#whats-new-in-miriani-next)
- [Why Move Away from VIP Mud?](#why-move-away-from-vip-mud)
- [Design Philosophy](#design-philosophy)
- [AI-Generated Content (AIGC)](#ai-generated-content-aigc)
- [Contributions](#contributions)
- [Sound Attribution](#sound-attribution)
- [Support](#support)
- [License](#license)

Miriani-Next is a MUSHclient client package specifically designed for [Miriani](https://toastsoft.net/). It provides audio feedback and modern conveniences for Miriani gameplay. Miriani-Next runs on Windows and is easy to set up.

## About This Project

Miriani-Next is a successor to the excellent work done by Erick Rosso on [Toastush](https://github.com/PsudoDeSudo/Toastush). With the advent of agentic coding tools, work is currently underway to migrate popular features from the VIP Mud soundpack to MUSHclient, making them more performant and maintainable.

Remember that this client package is rapidly evolving and problems may occur. We'll do our best to address these as quickly as possible. Please have patience as we grow! (And do consider contributing if you have relevant skills.)

If you're confused about anything, join metafrequency channel 7.07 in-game and someone will help you out.

## Installation

1. Download the Next Launcher from the [releases page](https://github.com/distantorigin/next-launcher/releases)
2. Run `miriani.exe`
3. The launcher will guide you through initial installation and updates

The launcher handles everything automatically - installation, updates, channel selection (stable/dev), and migration from older versions. It will install Miriani-Next to your Documents folder by default. Connections use SSL/TLS on port 1443 by default.

MUSHclient and the bundled DLLs are 32-bit (x86). Use the x86 Visual C++ runtime on Windows x86, x64, and ARM64; Windows runs the x86 application through its compatibility support on x64 and emulation on ARM64.

**Proxiani Users**: The launcher automatically detects Proxiani and updates world files accordingly. If you're using Proxiani, make sure it's running before launching Miriani-Next -- the proxy already handles TLS on its end. See the [Proxiani GitHub page](https://github.com/PsudoDeSudo/proxiani) for Proxiani setup.

### Online vs Offline Installers

There are two versions of the installer available:

- **miriani.exe** (Online Installer): A small download that fetches the latest files from the internet during installation. This is the recommended choice for most users, and is housed in a separate repository.
- **miriani-x.y.z.exe** (Offline Installer): A larger download that contains everything needed to install without an internet connection. Use this if you have unreliable internet or need to install on a computer without network access. You can find these on the [miriani-Next releases page](https://github.com/distantorigin/miriani-next/releases).

Both installers work the same way - the only difference is whether files are downloaded during installation or already included.

## Getting Started

If you're transitioning from the original Toastush client package, you should use the latest installer. The installer contains a migration tool, which will prompt you to move Toastush settings and state files. Ensure you have MUSHclient closed first before doing this.

Miriani-Next contains numerous configuration options that Toastush doesn't. In addition, the configuration system has been completely redesigned from the ground up. As a result, all settings from old Toastush installations may not fully transfer. Optimistically, you should expect at least some loss of configuration fidelity when migrating. Realistically it may not work at all. Very little time has been dedicated to testing this extensively, since reconfiguring the client package is a relatively painless process.

### Post-Installation Steps

A setup wizard runs automatically on first launch, walking you through auto-login, socials, themes, volume, ambiance, screen reader settings, keybindings, and updates. Run it again anytime with `setup` or `next:wizard`.

Beyond that, no configuration is needed -- just change what you want via `conf`. We assume safe defaults for everyone.

**Required: Type `INFO` after your first login.** Miriani-Next needs to detect your organization and courier company to play the correct sounds for those channels. Just type `INFO` once after connecting - it reads your organization from the output and saves it automatically. If you skip this, organization and courier channel sounds won't work.

### Reviewing Output

There are multiple ways to review game output:

#### Accessible Output Window

A read-only text field containing up to 500,000 lines of complete game output. Use this when you need to review everything that happened - all messages in chronological order.

- **Press Tab** to switch to the output window, Tab again to return to input
- First time you press Tab, you'll be prompted to enable this behavior (or enable via `conf general tab`)
- When Tab switching is enabled, autocomplete moves to **Ctrl+Space**
- **Ctrl+F** to search within the output
- Start typing to automatically return to input

You can set the output window to launch automatically under **World Preferences > Output**. The line limit is also adjustable there.

#### History Buffers

Categorized message buffers that let you review specific types of messages without leaving the input area. Messages are automatically sorted by type (communication, combat, private messages, flight control, etc.).

- **Alt+Left/Right** - Switch between buffers (e.g., from "Communication" to "Combat")
- **Alt+Up/Down** - Navigate through messages in the current buffer
- **Alt+1-0** - Jump to the 1st-10th most recent message
- **Alt+Q / Alt+Shift+Q** - Cycle forward/backward through your "quick buffers" (favorites)

Configure which buffers are enabled under `conf buffers`. By default, useful buffers like Communication, Combat, and Private comms are enabled.

#### Output Navigation Functions

Keyboard shortcuts for quickly reading recent output without leaving input or switching windows:

- **Ctrl+1-0** - Read the last 1-10 lines (double-press to copy, triple-press to paste)
- **Ctrl+Shift+U/O** - Move to previous/next line
- **Ctrl+Shift+Y/N** - Jump to top/bottom of output
- **Ctrl+Shift+H** - Read the currently focused line
- **Ctrl+Shift+Space** - Begin selecting lines (press again to copy)

These are useful for quick checks ("what just happened?") without fully switching context.

**When to use which:** The output window gives you everything in one place - useful for reading back many pages or searching. History buffers let you quickly check specific channels (e.g., "what did flight control say?") without wading through combat spam. Output functions are for quick glances at recent lines. Use all three as needed.

### Errors

There's no separate error window in MUSHclient. Errors initially appear as a dialog, but are also logged to the accessible output window. A checkbox in the error dialog lets you suppress future popups. Debug messages for developers also appear in the output window.

### Auto Login

Typically, the Miriani Soundpack for VIP Mud will use your VIP Mud character name and password for its auto login system.

Unfortunately, while MUSHclient has an auto login system, it's impossible to retrieve your provided credentials. For the client package to work properly upon logging in, we need to tell Miriani that Miriani-Next is in use, and this must occur before we send your username and password. This ensures Miriani will send environmental information when you first connect.

To navigate this complexity, Miriani-Next has its own login system, which you can configure under `conf auto_login` (or `conf auto` for short).

### Automatic Logging

Miriani-Next includes an automatic logging system that handles everything for you. Logs are automatically rotated daily at midnight and organized in a structured directory:

```
logs/<world>/<year>/<month>/<day> <Month> <year>.txt
```

**Log Management Commands** (use the `lg` command):
- `lg view` - Opens today's log in your default text editor
- `lg view <days>` - Opens the log from N days ago (e.g., `lg view 3` for 3 days ago)
- `lg find <text>` - Searches all logs for specific text with paginated, interactive results
- `lg stats` - Shows statistics (total files, size, lines, date range)
- `lg toggle` - Enables or disables logging
- `lg help` - Shows available commands

The search feature (`lg find`) scans all logs and presents results in an interactive menu where you can select a match to open that log file at the relevant line.

## Updates

Miriani-Next includes a built-in update system that keeps your client package current with the latest features and fixes.

### Checking for Updates

There are several ways to check for and install updates:

- **Press Ctrl+U** while in MUSHclient to check for and install updates. This is a shortcut for the `update` command.
- **Type `update check`** to see if updates are available without installing them

When updates are found, you'll be prompted to install them. Some updates may require MUSHclient to restart - you'll be notified if this is needed.

### Automatic Updates

Miriani-Next can update automatically based on your preferences in `conf updates`:

- **Automatically apply updates quietly at login**: Updates install silently when you connect to the game
- **Automatically apply updates while idle**: Updates install when you're idle
- **Play a sound for pending updates**: Get an audio alert when updates are ready (only for stable releases)

### Update Channels

Updates come from one of two channels:

- **Stable**: Tested releases that have been verified by alpha testers. This is the default and recommended for most players.
- **Dev**: The latest development code with new features and fixes. Updates come more frequently but may occasionally have issues.

Additionally, more channels may be made available as needed--these take the form of new branches in this repository.

You can switch channels at any time without losing your settings. You will not, however, be able to switch to another channel if that would downgrade your version.

### Switching Channels

The easiest way to switch channels is using the batch files in your Miriani-Next folder:

- **Switch to Stable.bat** - Switch to the stable channel for tested releases
- **Switch to Dev.bat** - Switch to the dev channel for the latest features
- **Switch to Any Channel.bat** - Opens an interactive menu to choose your channel

You can also switch channels from within the client by typing `update switch` for an interactive menu, or `update switch stable` or `update switch dev` to switch directly.

### Troubleshooting

If you encounter problems updating from within MUSHclient, you can run the updater directly:

1. Close MUSHclient completely
2. Navigate to your Miriani-Next folder (usually in Documents\Miriani-Next)
3. Double-click **update.exe** to run the updater outside of MUSHclient

This is particularly helpful for users running MUSHclient in a virtual machine that shares folders with the host computer, as permission issues can sometimes prevent inline updates from completing properly. For a full list of update commands, see the [Commands Reference](#commands-reference) section.

If MUSHclient won't start at all and you're getting errors like 0xc000007b, 0xc0000135, 0xc0000142, a missing MSVCP140.dll or VCRUNTIME140.dll, or a side-by-side configuration error, you're probably missing the Visual C++ Redistributable. Install the [x86 Visual C++ Redistributable](https://aka.ms/vc14/vc_redist.x86.exe) -- it needs to be x86 even on x64 or ARM64 Windows since MUSHclient is 32-bit. If you've installed the runtime and still get 0xc000007b, update Miriani-Next to replace any bundled runtime DLL built for the wrong architecture.

## Configuration

Miriani-Next uses an interactive, menu-based configuration system. Access it by typing `conf` or pressing **F1**.

**Configuration Command Syntax**:
- `conf` - Opens the main configuration menu showing all categories
- `conf <category>` - Jumps directly to a category (e.g., `conf ship`, `conf buffers`)
- `conf <category> <option>` - Directly edits a specific option (e.g., `conf ship secondary` for secondary lock sounds)

**Main Configuration Categories**:
- **general** - General Options (roundtime, escape behavior, DND mode, wake on red, foreground sounds)
- **auto login** - Auto Login credentials and settings (shortcut: `conf auto`)
- **updates** - Update Options (automatic updates, changelog, idle updates, sound, restart behavior)
- **ship** - Starship Options (scan formatting, drive frequency, artifact hunting mode, repair notifications)
- **room** - Room and Environment (ambiance, digsite detector, praelor counter)
- **helpers** - Helpers and Extras (archaeology helper, counters, point calculations)
- **gags** - Gags and Substitutions (spam reduction, communication shortening, camera feeds)
- **socials** - Social Sounds (master toggle and subcategories for different social types)
- **scan formats** - Configure Scan Templates (customizable output for different object types)
- **buffers** - Output Buffers (25+ toggle options for communication channels)
- **audio groups** - Toggle Sound Categories (dynamic list of discovered sound groups)
- **sound variants** - Sound Variants (select alternate versions of specific sounds)
- **themes** - Sound Themes (browse and toggle installed themes)
- **text tones** - Text Tones (choose distinct private communicator and say sounds for individual players)
- **mutes** - Muted Sounds (mute individual sounds by browsing the sound directory)
- **colors** - Color Customization (14 color picker options for UI elements)
- **screen reader** - Screen Reader Integration (interrupt settings for different events)
- **developer** - Developer Options (debug mode, sound buffer, hooks buffer)

**Config Storage**:

All configuration is stored in MUSHclient plugin state, saved automatically under `worlds\plugins\state\` and bound to the world file.

**Security Note**: Auto login credentials are included in the saved config if enabled. Keep your Miriani-Next folder secure on shared machines.

**Client Configuration**:

Miriani-Next is not responsible for MUSHclient configuration (connection info, fonts, window settings). These are managed by MUSHclient and exist in:
* Global prefs: `mushclient_prefs.sqlite`, `mushclient.ini`
* World file: `worlds\Miriani.MCL`

### Configuration Options Reference

**General Options** (`conf general`)
- **Play beep sound on keep-alive messages**: Plays a beep when the server sends keepalive messages (the periodic "pings" to keep your connection alive). Most users leave this off.
- **Play theme music at startup**: Plays a random theme song when MUSHclient starts.
- **Play a sound when roundtime is up**: Plays a sound when your roundtime expires (after actions that prevent immediate movement/combat). Know when you can act again without checking prompts.
- **Use Escape key to send @abort command**: Pressing Escape sends the `@abort` command to cancel ongoing actions. If disabled, Escape only clears your command input or closes dialogs.
- **Remove trailing spaces from commands before sending**: "sc art " becomes "sc art" before it hits the game.
- **Commands to bypass Proxiani (comma-separated, e.g. 'atsm,pc')**: These commands get sent with a "px pass" prefix automatically when Proxiani is detected, so they go straight to the game server.
- **Text editor for local editing (MCP)**: Editor used for MCP local edit (building, programming). Defaults to notepad.exe.
- **Use Tab to activate output window instead of tab completion**: Changes Tab key behavior - when enabled, Tab switches to the output window instead of doing tab completion. Screen reader users benefit from frequent scrollback access.
- **Alt+Space shows exits instead of current history item**: When enabled, Alt+Space displays room exits. When disabled, it reads the current history buffer message instead.
- **Do Not Disturb mode (stops all sounds and TTS)**: Do Not Disturb mode silences all sounds and TTS output. Stay quiet while remaining connected.
- **Disable DND mode on red, blue, purple, or orange alerts**: Automatically turns off DND when your ship goes to alert. Combat sounds break through even in quiet mode.
- **Restrict sounds to only when window has focus**: Sounds only play when MUSHclient has focus. Prevents sounds from playing while you're working in other applications.
- **Link Recipients (Auction Service, combat mission notification service, etc) bypass foreground sounds**: Link recipient messages (Auction Service, combat mission notifications, etc.) ignore the foreground sounds setting and always play. Never miss important announcements.
- **Play direction sounds when following or being dragged**: Plays directional audio cues when you're following someone or being dragged. Track movement direction without reading every line.
- **Sync random sounds using time-based seed (everyone hears the same sounds)**: Everyone hears the same random variant at the same time. A novelty -- you probably don't want this on.

**Auto Login** (`conf auto_login`)
- **Enable automatic login when connecting to the game**: Automatically sends your username and password when connecting to the game. The client package's login system ensures Miriani receives proper initialization before credentials are sent.
- **Username for auto login (use underscores for spaces)**: Your character name. Use underscores (_) instead of spaces (e.g., `John_Smith` for "John Smith").
- **Password for auto login**: Your password. Stored in per-world config - keep your Miriani-Next folder secure on shared machines.

**Update Options** (`conf updates`)
- **Automatically open changelog after updates**: Opens the changelog in a notepad window automatically after updates are applied. Know what changed without manually checking.
- **Automatically apply updates quietly at login**: The launcher will check for and install updates silently when you log in, without prompting. If disabled, you'll be notified but need to manually confirm updates.
- **Automatically apply updates while idle**: Allows the launcher to apply updates while you're idle in-game. Updates won't interrupt active gameplay.
- **Play a sound for pending updates**: Plays an alert sound when updates are available. Alerts you to pending updates without watching console output.
- **For quiet updates that need a client restart: notify you on return, or restart automatically**: When a quiet update needs a restart, choose between "notify" (tell you next time you focus the window) or "auto" (restart the client automatically).

**Starship Options** (`conf ship`)
- **Print formatted single-line scan output instead of raw multi-line output**: Reformats scan output into single lines using customizable templates (see Scan Templates below). Makes scans much easier to read and parse, especially with screen readers. Compare raw multi-line output vs. formatted: "The Artemis (Interceptor) is 523 units away, at 12, 15, 7."
- **Format coordinates as space-separated (3 3 3 instead of 3, 3, 3)**: Spaces instead of commas in coordinates. On by default.
- **Relativity drive frequency**: Audio frequency for the relativity drive sound effect (default: 44100 Hz). Adjust if the sound is too high/low pitched for your preference.
- **Play a different sound for unfocus locks**: Plays a different sound for secondary (unfocused) weapons locks versus primary locks. Distinguish which weapons system is targeting.
- **Vary hit sound volume based on Praelor ship class**: Smaller ships = quieter hits. Off by default.
- **Notify when repairs complete while outside engineering**: Get notified when repairs finish even if you're not in engineering. Press Ctrl+E to check the timer.
- **Artifact Hunting Mode (gag engine sounds when not actively piloting or gunning)**: Gags engine sounds (acceleration, deceleration, subwarp, slip, wavewarp, bias drive) after a period of inactivity. Moving, targeting, firing, or going to red alert resets the timer. Type `hush` to silence engines immediately without waiting.
- **Autosilence engines when window loses focus in Artifact Hunting Mode**: Silences engines when you tab away from MUSHclient while artifact hunting.
- **Print a message when the airlock chime sound plays**: Show or hide the airlock chime text (the sound still plays either way).
- **Print hull debris impact messages**: Show or hide "You feel a mighty shaking as something seemingly large impacts the hull." Enabled by default; the impact sound still plays either way.
- **Print 'unchanged' before coordinates if the target has not moved since its last scan**: Adds "unchanged" before coordinates if the target hasn't moved since last scan. Track whether targets are stationary or moving.

**Room and Environment** (`conf room`)
- **Play background ambiances**: Ambient sounds based on your location (space station hum, planet atmosphere, etc.). Three modes: "Off", "Focused" (default -- plays only when MUSHclient has focus), or "Always" (keeps playing when the window is in the background).
- **Print the number of insectoids detected in a room**: Displays the total number of insectoids (praelor) detected in the current room. Quickly assess threat level.
- **Play a sound when detecting a digsite**: Plays an alert sound when you enter a room with an archaeology digsite. Locate dig sites while exploring.
- **Play a sound when detecting stores**: Plays an alert sound when entering rooms with stores. Find shops while exploring unfamiliar stations.

**Helpers and Extras** (`conf helpers`)
- **Buried artifact depth tracker**: Tracks the depth of buried artifacts during archaeology digs. Displays depth automatically as you dig so you know when you're close.
- **Calculate direction from scanner instead of showing coordinates**: Converts directional scanner coordinates into compass directions (north, southwest, etc.) instead of showing raw X/Y/Z values. Easier to navigate with.
- **Display counter values when activities are completed**: Announces counter values when activities complete (e.g., "5 artifacts found today"). Shows your progress at a glance.
- **Reset activity counters at startup**: Resets all activity counters (artifacts, missions, debris, etc.) when the client package loads. Leave disabled if you want cumulative long-term tracking.
- **Show sector numbers instead of names in flight control messages**: Flight control messages show sector numbers (Sector 15) instead of sector names (Sol Sector). Better if you memorize sectors by number.
- **Show point difference calculations when using your portable point unit**: When checking your portable point unit, displays the difference in points since last check ("+5 combat points"). Tracks point gains easily.
- **Print remaining cannon shots (use WEAPON command in weapon room to initialize)**: Displays remaining cannon ammunition after each shot. Use the WEAPON command in a weapon room first to initialize the counter.

**Screen Reader Integration** (`conf screen reader`)
- **Interrupt speech for public address (PA) messages**: Public address announcements interrupt screen reader speech immediately. Never miss important station-wide announcements.
- **Interrupt speech when detecting insectoid activity**: Insectoid detection messages interrupt speech immediately. Critical for combat awareness - you'll hear praelor warnings right away.
- **Interrupt speech for scan coordinates**: Controls speech interruption for scan results. Options: "starships" (interrupt only for ship scans), "everything" (interrupt for all scans), "off" (never interrupt).
- **Interrupt speech when following**: Movement messages interrupt speech when following someone or being dragged. Know immediately when you're moving.

**Gags and Substitutions** (`conf gags`)
- **Reduce spam by gagging flavored text**: Gags repetitive "flavor text" messages that don't affect gameplay. Reduces clutter without hiding important information.
- **Shorten repetitive computer announcements**: "Scans reveal the debris to be X." becomes "Salvaged X.", repair estimates get simplified, locking onto empty space becomes "Nothing targeted." That kind of thing.
- **Shorten communication by removing verbs (e.g. 'Player says' becomes 'Player:')**: Strips verbs from communication. Also applies to buffer history.
- **Gag holographic avatar names in computer announcements**: Hides custom holographic avatar names from computer messages. Off by default, so you'll see them unless you turn this on.
- **Gag external camera output**: Hides external camera feed output. Reduce spam if you don't use cameras.
- **Gag internal camera output**: Hides internal camera (turret/droid) feed output.
- **Gag friendly (non-praelor) sector combat messages**: Gags combat messages for non-praelor enemies in space. Reduces spam during sector combat while keeping praelor alerts visible.
- **Gag messages when others pilot in the room**: Hides "Person inputs a series of commands into a navigation console" and similar. Separate from Artifact Hunting Mode.

**Social Sounds** (`conf socials`)
- **Enable all social sounds (master toggle)**: Master toggle for all social sounds. When disabled, no social sounds will play regardless of category settings. Disable if you find social sounds distracting.
- **Laughter (laugh, giggle, chuckle, etc)**: Sounds for laugh, giggle, chuckle, snicker, cackle, etc. The most common social category.
- **Distress (cry, sob, moan, etc)**: Sounds for cry, sob, moan, whimper, sigh, etc. Emotional distress socials.
- **Reflex (cough, sneeze, yawn, etc)**: Sounds for cough, sneeze, yawn, hiccup, gasp, etc. Involuntary bodily reactions.
- **Bodily (fart, burp, belch, etc)**: Sounds for fart, burp, belch, etc. Crude humor socials (toggle if you prefer less silly sounds).
- **Physical (punch, kick, clap, etc)**: Sounds for punch, kick, clap, snap, stomp, etc. Physical action socials.
- **Reaction (approvals, disapprovals, confusion)**: Applaud, boggle, boo, clap, cower, golfclap, headdesk, headshake, hi5, mock, oic, oicic, ponder, twitch, worship, etc.
- **Novelty (animals, musical, memes, etc)**: Sounds for animals (meow, bark, moo), musical (hum, sing), and memes (insane television references, mostly). Fun but potentially annoying - disable if you prefer serious gameplay.
- **Songs (bears, cake, fire, horses, pirate)**: Song-based social sounds. Disabled by default.
- **Uncategorized**: Miscellaneous social sounds that don't fit other categories. Each individual social can be toggled within these categories.

**Scan Templates** (`conf scan_formats`)
Customize the output format for different scan object types (starships, planets, stations, etc.). Each template uses variables like `{name}`, `{distance}`, `{coordinates}`, etc. to build the output string. For example, the starship template might be: `{name} ({ship_type}) is {distance} units away at {coordinates}`. Modify these to show only the information you care about or reorder elements. Variables available for each object type vary - check the code comments in options.lua for the full list.

**Output Buffers** (`conf buffers`)
Channel history separates different message types into dedicated buffers that you can browse independently using Alt+Left/Right. Toggle which buffers you want:
- **Communication (all channels)**: All channels combined (usually want this on)
- **Private communication**: Private messages, pages, tells
- **Short-range communication**: Short-range communication messages
- **Combat**: Combat messages and alerts
- **General communication**: General communication channel
- **URLs (http, mailto, gofer, etc)**: All URLs (http, mailto, gofer links, etc.) in one place
- **Camera feeds (droids, internal turrets, external camera)**: External camera, turret feeds, droid vision
- **Tradesman market**: Market announcements and trades
- **Metafrequency**: All metafrequency channels (or use separate buffers below)
- **Flight control**: Flight control messages and docking requests
- **Say communication**: In-room say messages
- **Whispers**: Whispered messages
- **OOC communication (ROOC, SOOC, OOC channel)**: Out-of-character channels (ROOC, SOOC, OOC)
- **Ship-to-ship communication**: Ship communication
- **Public address speaker (PA)**: PA announcements
- **Alliance communication**: Alliance channel
- **Message boards**: Board posts and notifications
- **Chatter communication**: Chatter channel
- **Starship computer messages**: Starship computer messages
- **Architectural design channel**: Architectural design channel
- **Credit contributions**: Credit contribution messages
- **Auctions**: Auction service
- **Organization channel**: Organization channel
- **Courier company channel**: Courier company channel
- **Newbie Channel**: Newbie help channel
- **Starship Scans**: Starship scans (separate from other output)
- **Roleplay**: Roleplay channel
- **Direct say messages**: Things said directly to you ("Player says to you").
- **Keep channel history indefinitely (persists across restarts)**: Saves history to a database so it survives restarts. Up to 10,000 messages per buffer are loaded at startup; disable for memory-only mode.
- **Separate metafrequency buffers by frequency/label**: Creates individual buffers for each metafrequency channel/label instead of one combined buffer. Monitor multiple frequencies separately (e.g., buffer for 7.07, buffer for 10.5, etc.).

**Color Customization** (`conf colors`)
Opens a color picker to customize text colors for different message types (combat, communication, flight control, etc.) and UI elements (info bar, hyperlinks). Visually distinguish message categories at a glance.

**Sound Categories** (`conf audio groups`)
Miriani-Next discovers audio categories dynamically as sounds play (Starship, Vehicle, Activity, Combat, Environment, etc.). Toggle entire categories on/off. For example, disable "Environment" to silence all ambient sounds without affecting starship or combat sounds. Categories are discovered during gameplay - new categories appear as you encounter new sound types.

**Sound Variants** (`conf sound variants`)
Some sounds have multiple versions you can choose from:
- **Ship Accelerate / Ship Decelerate**: Different engine sound variants
- **Weapons Locked**: Weapon lock-on sound variants
- **Vehicle Accelerate / Vehicle Decelerate**: Ground vehicle (salvagers and ACVs) engine variants
- **Archaeology Artifact Detected**: Different "discovery" sound effects
- **Jingle Bells**: Holiday sound variants
- **Airlock Chime**: Airlock chime sound variants
- **Radio Receiver Transmission Detected**: Radio detection sound variants
Select your preferred version for each.

**Text Tones** (`conf text tones`)
Add a player by name, then use the sound browser to choose separate sounds for their private communicator messages and standard or directed in-room says. The communicator tone also applies to metafrequencies, OOC, SOOC, and ROOC, where it plays on top of the normal channel sound instead of replacing it. Other public channels, organization/courier traffic, PA/intercom speech, shouts, and whispers keep their dedicated sounds. Player names match exactly without regard to capitalization. A configured tone replaces the normal private communicator or say sound; messages from other players continue using the usual sounds. Each tone can be cleared independently, or the player can be removed from the list entirely. If a selected sound file can no longer be found, that tone is automatically cleared, a critical notification explains what was turned off, and the normal sound resumes.

**Sound Themes** (`conf theme`)
Browse and toggle sound themes. Selecting a theme opens a detail panel with author, description, mode, file count and size, and last updated date. From there you can toggle it or view its changelog (if it has one). See [Sound Themes](#sound-themes) for more.

**Muted Sounds** (`conf mutes`)
Mute individual sounds. "Mute a sound..." opens a file browser to navigate and pick a sound; muting it silences all its numbered variants. Select a muted sound to unmute it.

**Developer Options** (`conf developer`)
- **Debug notifications (missing audio files, etc)**: Shows debug notifications for missing audio files, trigger errors, and other development issues. Enable if you're developing scripts or troubleshooting problems. Creates extra noise for normal users.
- **Sound Playback History**: Creates a buffer showing all recently played sounds with their file names and playback details. Identify which sound file corresponds to which action.
- **Hooks buffer**: Shows hook executions (when triggers fire special events). For developers creating extensions or debugging trigger interactions.

### Alternate Sounds

You can override any sound with your own version by placing files in the `sounds/alternate/` directory. The client checks this directory first before falling back to the default sounds in `sounds/miriani/`.

To replace a sound, mirror the path structure from `sounds/miriani/` in `sounds/alternate/`. For example, to replace the ship acceleration sound at `sounds/miriani/ship/move/accelerate.ogg`, create `sounds/alternate/ship/move/accelerate.ogg`.

Sound files must be OGG Vorbis format using the`.ogg` extension.

Tip for finding sound paths: Enable "Sound Playback History" in `conf developer` to see which sound file plays for each game event. This buffer shows the file paths, making it easy to identify which sound to override.

### Sound Themes

Themes are drop-in sound packs that replace or add to the default sounds. Where alternate sounds give you a single override layer, themes are standalone packages you can mix, match, and toggle independently.

Each theme is a folder under `sounds/themes/` that mirrors the directory layout of `sounds/miriani/`, with an optional `theme.json` for metadata.

**Managing Themes**:
- `conf theme` - Browse installed themes and toggle them on/off
- `conf theme <number>` - Jump to a theme by its menu number
- `conf theme <name>` - Jump to a theme by partial name match

Selecting a theme shows its details (author, description, mode, file count and size) and lets you toggle it.

**Modes**:

Each theme runs in one of two modes (set in `theme.json`):

- **Additive** - Theme sounds get pooled with the defaults. The client picks randomly from both sets, so you get more variety without losing anything.
- **Replace** - Theme sounds override matching defaults entirely. Anything the theme doesn't cover still falls back to the default sounds.

If you enable multiple themes, they stack. Replace-mode themes resolve last-enabled-wins per sound. Additive themes all feed into the pool.

**Toggle Sounds**:

A theme can include `enable.ogg` and/or `disable.ogg` in its root folder. These play when you toggle the theme on or off.

#### Creating a Theme

1. Create a folder under `sounds/themes/` (e.g., `sounds/themes/my-theme/`)
2. Optionally add a `theme.json`:

```json
{
  "name": "My Theme",
  "author": "Your Name",
  "description": "What this theme does.",
  "mode": "additive"
}
```

3. Add `.ogg` files mirroring the `sounds/miriani/` structure. For example, to theme the combat hit sound, place it at `sounds/themes/my-theme/combat/hit1.ogg`. You can also add `enable.ogg` and `disable.ogg` to the theme root — these play when the theme is toggled.

4. Enable it in-game with `conf theme`

**theme.json fields**:

| Field | Required | Description |
|-------|----------|-------------|
| `name` | No | Display name (defaults to folder name) |
| `author` | No | Theme author |
| `description` | No | What the theme does |
| `mode` | No | `"additive"` (default) or `"replace"` |
| `hidden` | No | `true` to hide from the menu |

Without a `theme.json`, the folder name is used as the display name and the mode defaults to additive.

## Commands Reference

This section documents all major commands available in Miriani-Next.

**Configuration**
- `conf` - Open main configuration menu
- `conf <category>` - Jump to specific category (e.g., `conf ship`, `conf buffers`)
- `conf <category> <option>` - Directly edit an option (e.g., `conf general roundtime`)
- `conf theme` - Browse and toggle sound themes
- `conf theme <number/name>` - Jump to a specific theme
- `conf mutes` - Browse and mute/unmute individual sounds

**Log Management**
- `lg view` - Open today's log
- `lg view <days>` - Open log from N days ago (e.g., `lg view 3`)
- `lg find <text>` - Search all logs for text
- `lg import` - Import and rename log files from other clients to match the Miriani-Next naming convention
- `lg stats` - Show log statistics
- `lg toggle` - Enable/disable logging
- `lg help` - Show log command help

**Activity Tracking**
- `counters` - Display all activity counters
- `counters reset` - Reset all counters
- `counters reset <name>` - Reset specific counter
- `contribs` - View starship contribution history
- `contribs clear` - Clear contribution history

**Scan Commands**
- `sc<letter>` - Filter by attribute (e.g., `sca` for average component damage, `scc` for coordinates, `scp` for identifiable power sources, `scs` for cargo, `scn` for natural resources)
- `scu` - Force single-line scan output
- `smd` - Show starships with relative direction (e.g., 3E 2S 1D)
- `smc <class>` - Show closest ship of specified class (e.g., `smc interceptor`)
- `sm <word> [name]` - Filter by category using a word (e.g., `sm debris`, `sm deb`). Optional trailing name narrows to entries containing that substring (e.g., `sm ships praelor` shows only starships with "praelor" in the name). See `sm.help` for the full list of supported words.
- `sm.count` - Show starmap object count
- `sc.help` - View scan filter options
- `sc.reset` - Reset scan state
- `sm.help` - View starmap filter options

**Updates**
- `update` - Check and install updates
- `update switch <channel>` - Switch update channel (dev/stable)
- `update check` - Check for updates without installing
- `update help` - Show update command help

**Sound Control**
- `dnd` - Toggle Do Not Disturb mode (blocks all sounds and speech)
- `dnd on` / `dnd off` - Explicitly enable/disable DND mode
- `fsounds` - Toggle foreground sounds (sounds only when window has focus)
- `hush` - Immediately enter engine silence mode while in Artifact Hunting Mode
- `vol next` / `vol prev` - Cycle forward/backward through volume categories (master, sounds, environment, socials)
- `next:minimal` or `next:min` - Toggle minimal mode (disables most triggers)

**Setup & Information**
- `setup` or `next:wizard` - Run the getting started wizard (auto-login, socials, themes, volume, ambiance, screen reader, keybindings, updates)
- `whatsnew` or `next:changes` - View changelog
- `next:help` - Display help information
- `next:info` - Show version and information

**Text-to-Speech (Screen Readers)**
- `tts` - Toggle TTS on/off (also F8)
- `ftts` - Toggle focus-based TTS (Ctrl+F8) - controls whether speech stops when you switch windows
- `subst add <text>==<replacement>` - Replace text with something else when spoken (e.g., `subst add HP==health points`)
- `subst remove <text>` - Remove a substitution
- `subst list` - List all substitutions
- `subst clear` - Clear all substitutions
- `subst on` / `subst off` - Enable/disable substitutions
- `subst save` - Save substitutions to disk

**Developer & Troubleshooting**
- `spreload` - Reload all plugins

## Keyboard Shortcuts

This is a mostly complete reference of keyboard shortcuts. For the most up-to-date list, type `next:help` in-game.

**Audio**
| Shortcut | Action |
|----------|--------|
| F9 | Toggle global mute |
| Ctrl+F9 | Toggle foreground sounds |
| F10 / Shift+F10 | Cycle volume categories forward/backward (master, sounds, environment, socials) |
| F11 / F12 | Decrease/increase current group volume |
| Ctrl+L | Reinitialize audio (useful when switching soundcards) |
| Ctrl+Shift+D | Toggle Do Not Disturb mode |

**Configuration & Help**
| Shortcut | Action |
|----------|--------|
| F1 | Open configuration menu (`conf`) |
| F2 | View changelog |

**Screen Reader (TTS)**
| Shortcut | Action |
|----------|--------|
| F8 | Toggle TTS on/off |
| Ctrl+F8 | Toggle focus-based TTS |

**Channel History (Buffers)**
| Shortcut | Action |
|----------|--------|
| Alt+1–0 | Read 1st–10th latest message (double press = copy, triple = paste) |
| Alt+Up/Down | Read next/previous message |
| Alt+Left/Right | Switch between buffers |
| Alt+Shift+Left/Right | Reorder current buffer |
| Alt+PageUp/PageDown | Jump ±10 messages |
| Alt+Home/End | Jump to top/bottom of buffer |
| Alt+Space | Repeat current message |
| Alt+Shift+Space | Copy current message |
| Alt+Enter | Open URL in message (or world config if no URL) |
| Alt+Shift+1–0 | Jump to 1st–10th buffer |
| Alt+` | Jump to buffer by typed text (or flip between last two) |
| Alt+Backslash | Search buffer for typed text (Shift = search from top) |
| Alt+Shift+Enter | Copy current buffer to notepad |
| Alt+Shift+T | Toggle timestamp announcements |
| Alt+Q | Cycle forward through quick buffers |
| Alt+Shift+Q | Cycle backward through quick buffers |
| Ctrl+Alt+Q | Add/remove buffer from quick list |

**Output Window**
| Shortcut | Action |
|----------|--------|
| Ctrl+1–0 | Read last 1–10 lines (double = copy, triple = paste) |
| Ctrl+Tab | Switch between output and input windows |
| Ctrl+Shift+U/O | Move to previous/next line |
| Ctrl+Shift+Y/N | Move to top/bottom |
| Ctrl+Shift+H | Read currently focused line |
| Ctrl+Alt+Enter | Toggle interrupt speech on Enter |
| Ctrl+Alt+O | Toggle output notepad |
| Ctrl+Shift+Space | Begin selecting lines (press again to copy) |
| Ctrl+Shift+Alt+Space | Select with spaces between lines |
| Ctrl+Shift+Alt+S | Snapshot current output |

**Starship & Scan**
| Shortcut | Action |
|----------|--------|
| Ctrl+H | Repeat last scanned hull damage via TTS |
| Ctrl+D | Repeat last scanned component damage via TTS |
| Ctrl+E | Check repair timer |

**General**
| Shortcut | Action |
|----------|--------|
| Alt+Shift+U | Open last URL |
| Alt+Shift+I | Read info bar |
| Ctrl+Shift+V | Paste clipboard contents with linebreaks converted to spaces |
| Escape | Close dialog / clear command text / send @abort (configurable) |
| Shift+Escape | Reset sounds and trigger groups |
| Tab/Shift+Tab | Activate accessible output (when enabled) |
| Ctrl+Space | Tab completion (when Tab activates output) |

## What's New in Miriani-Next

See the [changelog](/docs/changelog.md) for a comprehensive list of changes since Toastush 3.0.

**Major Features**
- Terminal-based configuration system (`conf`) - navigate menus with number or text selection
- Automatic daily log rotation with full-text search (`lg find`)
- Enhanced scan system with filters, single-line formatting, and scan history
- Channel history with infinite scrollback, quick buffer cycling (Alt+Q/Alt+Shift+Q), and search
- Automatic login with character selection
- Do Not Disturb mode with wake-on-red-alert option

**Audio**
- Rewritten audio engine with foreground-only mode (Ctrl+F9) and dynamic categories
- 40+ new sound effects from Miriani 6, Miriani 7, and various sound libraries
- Sound variant system for selecting alternate versions of specific sounds

**Gameplay Tools**
- Activity counters (artifacts, missions, asteroids, debris types)
- Starship contributions tracker (`contribs`)
- Point tracking (license, combat, organization)
- Archaeology helper with depth tracking

**Quality of Life**
- Automatic ASCII character translation (smart quotes, em dashes, etc.)
- Info bar shows focus, scan results, and destination coordinates
- Separate metafrequency buffers option
- Per-world configuration stored in MUSHclient world variables

**MUSHclient Platform**
- Upgraded to MUSHclient 5.07
- **TLS/SSL encryption**: OpenSSL 3.x integration for secure connections on port 1443 (enabled by default)
- Accessible output window for screen readers
- MCCP4 (Zstandard) compression support
- Modern SQLite3 and Zlib libraries

## Why Move Away from VIP Mud?

VIP Mud has been the traditional choice for Miriani players for good reason - the **Miriani Soundpack for VIP Mud** (previously known as the Offline Cloud Soundpack) provides comprehensive audio feedback for game events, navigation, and combat. For years, it's been the gold standard for Miriani gameplay.

However, VIP Mud itself comes with significant limitations that make it increasingly problematic:

- **Dead Technology**: VIP Mud is written in VB6 (Visual Basic 6), which reached end-of-life in 2008. The runtime dependencies are legacy components that Windows may stop supporting at any time. Even if the current maintainer were to continue doing so, there are no modern development tools, debuggers, or libraries that work with VB6

- **Storage Requirements**: VB6 doesn't natively support modern audio formats like OGG Vorbis. While VB6 applications can use ActiveX controls or COM components to add this functionality, VIP Mud's closed architecture doesn't expose these capabilities to soundpack developers. The result is a forced reliance on WAV and MP3 files, neither of which is lean and still retains reasonable quality. VIP Mud's lack of extensibility means you're stuck with what the client provides out of the box. The practical impact: the Miriani Soundpack for VIP Mud weighs in at approximately 850 MB compared to 200 MB for equivalent OGG versions, over 4 times larger for audio that sounds effectively identical during gameplay

 - **Performance Problems**: VIP Mud suffers from poor performance that impacts gameplay. The performance issues were so severe that they led to the creation of tools like [Proxiani](https://github.com/tms88/proxiani), which acts as a local proxy to work around VIP Mud's performance limitations.
- **Commercial Software for a Niche Market**: VIP Mud is commercial software. Who pays for MUD clients these days? Most MUD clients are free and open source, making this an increasingly hard sell. In fact, every other single popular client that's still maintained is completely free.

- **Abandoned Development**: VIP Mud is no longer actively maintained. The original owner transferred it to someone else, but no meaningful updates have been made, which should concern anyone continuing to use the software. There have been only 3 major version releases since 2008 (1.0, 1.1, and 2.0). Nearly two decades of stagnation while still charging the same price does not bode well for the future

- **No Modern Scripting**: VIP Mud lacks support for modern scripting languages like Lua, Python, or JavaScript. This makes it difficult for players to customize their experience or add new features without diving into the outdated, proprietary scripting language.

MUSHclient, in contrast, is free, open source, [semi-actively maintained](https://github.com/nickgammon/mushclient/commits), and supports Lua scripting. This makes it a more sustainable platform for Miriani players. Our goal is to bring the comprehensive feature set from the VIP Mud soundpack to MUSHclient. MUSHclient has a rich catalog of plugins and doesn't require knowledge of a proprietary scripting language.

## Design Philosophy

These principles guide how we build and maintain this client package:

- **Sounds are information, not decoration.** Audio cues should convey useful game state. We avoid loud, jarring, or overly long sounds. Channel/communication sounds should be brief (under half a second).

- **Preserve the character of the game.** We believe gags should reduce redundancy, not strip personality. Gagging "The computer announces," before every message is fine - it's repetitive. Gagging atmospheric station descriptions removes immersion. If flavor text must go, replace it with a sound that captures the mood.

- **Respect the game's words by default.** Out of the box, we don't shorten or paraphrase output - we believe the game's writing is part of its identity. However, for users who prefer brevity, there are opt-in options under conf gag that transform verbose messages that are seen frequently and have little variation to them. For example, "Shorten communication" turns "Player says" into "Player:", and "Shorten repetitive computer announcements" transforms repair messages like "I am beginning the repair of X. Estimated time: Y." into "Y for X to be repaired."

- **Everything is configurable.** If a feature might annoy someone, we make it toggleable. Baby sounds, social sounds, specific gags - users decide. Our preferences aren't everyone's preferences.

- **Performance is priority.** Feedback should feel instant. Anything that might lag gets extra attention - slow operations shouldn't block gameplay or make the client feel sluggish.

- **Convention guides, but doesn't rule.** We follow patterns from established client packages where they make sense - new users shouldn't have to relearn everything. But we don't copy bad ideas just because they're familiar. Innovate over stagnate.

## AI-Generated Content (AIGC)

This project leverages modern agentic AI coding tools to accelerate development and feature migration. However, we take code quality seriously:

- **All AI-generated code is reviewed**: Every piece of AI-generated content goes through human review before being committed to the repository.
- **Testing and validation**: AIGC is tested to ensure it works correctly and integrates properly with existing systems. Updates are carefully tested in a small group of alpha testers prior to being pushed to the public.
- **Quality over speed**: While AI helps us move faster, we prioritize code quality, maintainability, and the user experience.

We believe in transparency about our development process. The combination of AI assistance and human oversight allows us to rapidly migrate features from the VIP Mud soundpack while maintaining high standards.

These scripts are **not** [vibe-coded](https://en.wikipedia.org/wiki/Vibe_coding); while ~70% of the codebase is AI-generated, commits are not blindly accepted and the process remains collaborative. Outside of the development process, the codebase is routinely reviewed for cruft or AI "slop". We prioritize security and performance over feature bloat.

**Disclaimer**: I don't actively play the game anymore, so things may break and I may be slow to fix them. If you're interested in helping maintain the client package, please let me know! This is a community project.

## Contributions

We welcome contributions to Miriani-Next! To contribute:

1. **Adding Custom Scripts**:
   - Create a new file in the project directory titled `extras-<user>.lua`, replacing `<user>` with your username or handle.
   - Include your custom scripts in this file.

2. **Fixes and Enhancements**:
   - Before submitting a Pull Request (PR), please open an issue describing the problem or enhancement you plan to address. This helps us discuss potential changes and reduces the likelihood of merge conflicts.

## Sound Attribution

We stand on the shoulders of giants. This project utilizes sounds from the following sources:

- [Zapsplat](https://www.zapsplat.com)
- [Pixabay](https://pixabay.com/)
- Miriani6 (Liam Erven, Chris Nestrud, and others)
- Miriani 7
- MTMiriani
- Miriani Soundpack for VIP Mud
- [Myinstants](https://www.myinstants.com/)
- Star Wars ULTIMATE SFX COLLECTION
- Some sounds provided by Jason Harkness in his home studio

We extend our gratitude to these projects for providing high-quality audio resources.

Additionally, immense thanks goes to my initial testers that put up with numerous questions and many hours of bug-hunting: Gage Vieraah, Ryan Salvatore, Mark Sainsbury, Jason Harkness, Hannah Holloway, Buck Hadford, and Alan Nez.

## Support

For any issues, questions, or feedback, feel free to open an issue on this repository. If you'd like to talk to other Miriani-Next users, tune a metafrequency communicator to channel 7.07 in-game.

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for more details.
