# DotSuggest

A World of Warcraft Classic addon that helps Warlocks manage their DoT (Damage over Time) rotation by suggesting which spell to cast next.

## Features

- **Smart DoT Tracking**: Monitors Corruption, Curse of Agony, Immolate, and Siphon Life on your current target
- **Priority-Based Suggestions**: Suggests spells in optimal rotation order (Immolate → Curse of Agony → Corruption)
- **Refresh Timing**: Shows suggestions when DoTs are about to expire (< 3 seconds remaining) or are missing
- **Visual Interface**: Clean, movable spell icon display
- **Lightweight**: Efficient event-based updates only when needed

## Installation

1. Download the addon files
2. Extract the `DotSuggest` folder to your WoW AddOns directory:
   - `World of Warcraft\_classic_\Interface\AddOns\`
3. Restart World of Warcraft or reload your UI (`/reload`)

## Usage

The addon works automatically once loaded:

- **Automatic Detection**: The addon monitors your target's debuffs in real-time
- **Visual Suggestions**: A spell icon appears when you need to refresh or apply a DoT
- **Draggable Interface**: Click and drag the suggestion icon to position it anywhere on screen

### Commands

- `/dotsuggest` or `/ds` - Toggle the suggestion frame on/off
- `/dotsuggest reset` or `/ds reset` - Reset frame position to center

## Tracked Spells

| Spell | Duration | Priority |
|-------|----------|----------|
| Immolate | 15s | Highest |
| Curse of Agony | 24s | Medium |
| Corruption | 18s | Lowest |
| Siphon Life | 30s | (Future) |

*Note: Siphon Life is included in the code but not currently in the suggestion rotation*

## How It Works

1. **Event Monitoring**: Listens for `UNIT_AURA` and `PLAYER_TARGET_CHANGED` events
2. **DoT Status Check**: Scans target's debuffs for your DoTs
3. **Expiration Calculation**: Determines remaining time on each DoT
4. **Priority Suggestion**: Shows the highest priority DoT that needs attention
5. **Auto-Hide**: Hides when all DoTs are properly maintained

## Configuration

Currently uses default settings. Future versions may include:
- Customizable refresh timers
- Adjustable priority orders  
- Different class support
- UI positioning saves

## Compatibility

- **Game Version**: World of Warcraft Classic (Interface: 11501)
- **Class**: Warlock
- **Dependencies**: None

## Development

This addon is written in Lua using the World of Warcraft API. Key files:

- `main.lua` - Core addon logic and UI
- `config.lua` - Configuration settings (placeholder)
- `DotSuggest.toc` - Addon metadata

## Contributing

Feel free to submit issues and enhancement requests!

## License

Open source - feel free to modify and distribute.

## Author

Created by **perclft**

---

*Perfect your DoT game and maximize your DPS!*
