# Tamagotchi iPhone App

A classic Tamagotchi virtual pet clone built with Swift and SwiftUI for iOS.

## Features

- **Virtual Pet Care**: Feed, play with, clean, and give medicine to your virtual pet
- **Multiple Pet Types**: Choose from 6 different pet types (cat, dog, bird, fish, bunny, dragon)
- **Dynamic Mood System**: Pet mood changes based on their stats and time of day
- **Time-Based Mechanics**: Pet stats decay over time, requiring regular care
- **Persistent Data**: Your pet's progress is automatically saved
- **Age Tracking**: Watch your pet grow older day by day
- **Health System**: Monitor hunger, happiness, health, and cleanliness
- **Visual Feedback**: Color-coded backgrounds and animations reflect your pet's mood

## Requirements

- iOS 15.0 or later
- Xcode 14.0 or later
- iPhone or iPad device (or iOS Simulator)

## How to Build and Run

### Option 1: Using Xcode (Recommended)

1. Open the project:
   ```bash
   open Tamagotchi/Tamagotchi.xcodeproj
   ```

2. In Xcode:
   - Select your target device or simulator from the toolbar
   - Press `Cmd + R` or click the "Run" button to build and run the app

### Option 2: Command Line Build

```bash
cd Tamagotchi
xcodebuild -project Tamagotchi.xcodeproj -scheme Tamagotchi -configuration Debug -destination 'platform=iOS Simulator,name=iPhone 15'
```

## How to Play

1. **Create Your Pet**: When you first launch the app, create your pet by giving it a name and choosing a type
2. **Monitor Stats**: Keep an eye on four key stats:
   - **Hunger** 🍕: Feed your pet regularly
   - **Happiness** 🎮: Play with your pet to keep them happy
   - **Health** 💊: Give medicine when health is low
   - **Cleanliness** 🛁: Clean your pet to maintain hygiene

3. **Interact with Actions**:
   - **Feed**: Increases hunger, slightly increases happiness
   - **Play**: Significantly increases happiness, decreases hunger
   - **Clean**: Increases cleanliness and happiness
   - **Medicine**: Increases health, slightly decreases happiness

4. **Keep Your Pet Alive**: If hunger or health reaches 0, your pet will die
5. **Action Cooldown**: There's a 5-second cooldown between actions to prevent spamming

## Pet Moods

Your pet's mood is displayed as an emoji and changes based on their overall wellbeing:

- 😊 **Happy**: All stats are doing well (70%+ average)
- 😐 **Neutral**: Stats are okay (40-70% average)
- 😢 **Sad**: Stats are low (below 40% average)
- 🤢 **Sick**: Health is critically low (below 20%)
- 😴 **Sleeping**: Between 10 PM and 6 AM
- 💀 **Dead**: Pet has died from neglect

## Game Mechanics

### Stat Decay
Stats automatically decay over time:
- Hunger: 5 points per 30 minutes
- Happiness: 3 points per 30 minutes
- Health: 1 point per 30 minutes
- Cleanliness: 4 points per 30 minutes

### Age System
Your pet ages one day for each real-world day that passes.

### Death
Your pet can die if:
- Hunger reaches 0%
- Health reaches 0%

You can create a new pet after your current one dies.

## Project Structure

```
Tamagotchi/
├── Tamagotchi.xcodeproj/
│   └── project.pbxproj
└── Tamagotchi/
    ├── TamagotchiApp.swift          # App entry point
    ├── ContentView.swift             # Main view with controls
    ├── Models/
    │   └── Pet.swift                 # Pet data model
    ├── ViewModels/
    │   └── GameManager.swift         # Game state management
    ├── Views/
    │   ├── PetView.swift             # Pet display with animations
    │   └── StatsView.swift           # Stats bars display
    └── Assets.xcassets/              # App assets
```

## Technical Details

- **Language**: Swift 5.0
- **Framework**: SwiftUI
- **Persistence**: UserDefaults
- **Architecture**: MVVM pattern
- **Minimum iOS**: 15.0
- **Supported Devices**: iPhone and iPad (portrait orientation)

## Future Enhancements

Potential features for future versions:
- Custom pet skins and accessories
- Mini-games for earning points
- Multiple pets at once
- Social features (visit friends' pets)
- Achievements and milestones
- Evolution system (pet changes as it ages)
- Sound effects and music
- Push notifications for pet care reminders

## License

This is a demonstration project created for educational purposes.

## Credits

Built with Swift and SwiftUI. Emoji graphics provided by the Unicode Consortium.
