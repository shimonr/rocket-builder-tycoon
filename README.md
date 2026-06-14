# Rocket Builder Tycoon

A Roblox tycoon game where players build and launch rockets to earn money and upgrade their parts.

## Features

- Build rockets from interchangeable parts
- Launch rockets with visual effects
- Earn money based on rocket quality
- Purchase better parts from the shop
- Progress through increasingly valuable rockets

## Rocket Parts

- **Nose Cones** (5 variants) - Aerodynamic tips
- **Bodies** (5 variants) - Main rocket structure
- **Fuel Tanks** (5 variants) - Fuel storage
- **Engines** (5 variants) - Thrust generation
- **Wings/Fins** (5 variants) - Stability (optional)

## Getting Started

### Prerequisites

- [Rojo](https://rojo.space/) 7.0+
- [Roblox Studio](https://www.roblox.com/create)

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/rocket-builder-tycoon.git
   cd rocket-builder-tycoon
   ```

2. Build the place file:
   ```bash
   rojo build -o RocketBuilderTycoon.rbxlx
   ```

3. Open `RocketBuilderTycoon.rbxlx` in Roblox Studio

### Development

To sync changes with Roblox Studio:

1. Start the Rojo server:
   ```bash
   rojo serve
   ```

2. In Roblox Studio, use the Rojo plugin to connect to `localhost:34872`

## Project Structure

```
src/
├── client/           # Client-side scripts
│   ├── init.client.luau
│   ├── UIManager.luau
│   └── RocketVisualizer.luau
├── server/           # Server-side scripts
│   ├── init.server.luau
│   ├── DataManager.luau
│   ├── ShopManager.luau
│   ├── LaunchManager.luau
│   └── LaunchPad.luau
├── shared/           # Shared modules
│   └── RocketParts.luau
└── tests/            # Test suite
    ├── TestRunner.luau
    ├── RocketParts.spec.luau
    ├── DataManager.spec.luau
    ├── ShopManager.spec.luau
    └── LaunchManager.spec.luau
```

## Testing

Tests can be run in Roblox Studio by executing the TestRunner script in the Command Bar:

```lua
require(game:GetService("ServerScriptService"):WaitForChild("Tests"):WaitForChild("TestRunner"))()
```

## Version

- **0.1** - Initial MVP with core gameplay loop

## License

MIT