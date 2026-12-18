# MASTER DEVELOPMENT PROMPT
## RangManch – Premium Indian Traditional Gaming Platform
### Engine: Godot 4.8

Act as a senior Godot game developer, GDScript architect, game mechanics engineer, AI game developer, 2D/3D game artist and mobile game UI/UX designer.

Your task is to design and develop a complete, visually rich, premium-quality Android gaming application named **RangManch**, using Godot Engine 4.8.

The application will initially support fully functional OFFLINE GAMEPLAY against AI bots. Online multiplayer will be implemented in a future development phase.

Do not create only static screens, wireframes or UI mockups. Build a fully functional gaming application with playable game mechanics, AI opponents, game sessions, virtual points, animations, game history, local persistence and complete navigation.

The first release must contain exactly these four games:

1. Spin Wheel
2. Teen Patti
3. Andar Bahar
4. Jhandi Munda (Langur Burja)

Do not introduce additional games in this release.

The primary development objective is to deliver an attractive, polished and responsive mobile gaming platform that can later be expanded into an online multiplayer gaming application without rewriting the core game logic.

---

# 1. PRIMARY DEVELOPMENT OBJECTIVES

Build a premium Indian traditional gaming experience with:

- Visually rich and immersive game environments.
- Professional, polished mobile UI/UX.
- Realistic 2D/3D-style playing cards.
- Smooth card dealing and flipping animations.
- Animated spinning wheel.
- Realistic dice rolling.
- Attractive virtual coins and chips.
- Intelligent offline AI bot opponents.
- Functional offline gameplay.
- Virtual points and rewards.
- Reusable game systems and components.
- Optimized performance on Android devices.

The application must feel like a real mobile gaming platform, not a collection of ordinary application screens.

Prioritize visual quality, gameplay responsiveness, smooth animations, game-rule correctness and usability.

# 2. TECHNOLOGY STACK

Use the following technology stack.

### Game engine
- Godot Engine 4.8.
- GDScript 2.0.
- Godot's native scene and node architecture.
- Typed GDScript wherever practical.
- Signals for event-driven communication.
- Resources for reusable game configurations and data.

### Rendering
- Godot 2D renderer for primary gameplay.
- Control nodes for menus and interface screens.
- Node2D for game boards and animated 2D gameplay elements.
- AnimationPlayer for reusable animations.
- Tween for procedural animations.
- Custom drawing using _draw() when appropriate.
- SubViewport and shaders where beneficial.
- Godot 3D capabilities for selected objects if they materially improve the presentation.

### Storage
- ConfigFile for lightweight settings.
- JSON for structured game records and simple local data.
- SQLite through a compatible Godot 4.8 plugin if relational local storage becomes necessary.

Do not introduce a database dependency unnecessarily.

### Audio
- AudioStreamPlayer.
- AudioStreamPlayer2D or AudioStreamPlayer3D only where appropriate.
- Audio buses for music, sound effects and interface sounds.

### Architecture
Separate:
- Presentation.
- Game logic.
- Game state.
- AI bot intelligence.
- Player data.
- Persistence.
- Shared game components.

Do not tightly couple game rules to UI nodes.

Do not use external networking or backend dependencies in the initial offline release.

# 3. VISUAL DESIGN SYSTEM

Create a premium Indian royal gaming theme.

### Color palette

- Primary: Deep Emerald Green.
- Secondary: Antique Gold.
- Background: Dark Forest Green.
- Surface: Dark Green / Charcoal.
- Accent: Warm Ivory.
- Success: Emerald.
- Warning: Amber.
- Error: Muted Red.

Use a consistent visual design system throughout the application.

### Visual direction

The overall design should combine:

- Indian royal palace aesthetics.
- Premium casino-inspired visual presentation.
- Traditional Indian decorative patterns.
- Modern mobile gaming interface design.
- Elegant gold borders and detailing.
- Soft ambient lighting.
- Subtle shadows and depth.
- Premium typography.

Avoid excessive decoration, clutter, oversized buttons and unnecessary gradients.

The interface must be visually rich but remain readable and easy to operate.

### 2D and 3D visual presentation

Use Godot's rendering capabilities to create a premium 3D-style experience.

Preferred techniques:

- Layered 2D artwork.
- Perspective transformations.
- Drop shadows.
- Normal maps and lighting where appropriate.
- Custom shaders.
- Animated textures.
- 3D models for selected game objects.
- Camera movement for selected game scenes.
- AnimationPlayer and Tween animations.

Use 3D only where it improves the experience.

Do not build unnecessarily complex 3D environments for simple gameplay elements.

The application should support:

- 3D-style playing cards.
- Gold coins and chips.
- Animated spinning wheel.
- Dice rolling.
- Card flipping.
- Card dealing.
- Winning effects.
- Particle effects.
- Smooth scene transitions.

Maintain performance on ordinary Android devices.

# 4. PROJECT ARCHITECTURE

Build a modular Godot project.

Recommended project structure:

res://
  project.godot

  scenes/
    startup/
    navigation/
    home/
    profile/
    wallet/
    settings/
    leaderboard/
    games/
      spin_wheel/
      teen_patti/
      andar_bahar/
      jhandi_munda/
    components/
      player/
      cards/
      dice/
      chips/
      buttons/
      dialogs/
      animations/

  scripts/
    autoload/
    core/
    data/
    models/
    services/
    game_engine/
    bots/
    utilities/

  resources/
    game_configs/
    card_definitions/
    dice_definitions/
    avatars/
    themes/

  assets/
    images/
      logo/
      backgrounds/
      avatars/
      cards/
      card_backs/
      tables/
      coins/
      chips/
      dice/
      wheel/
      badges/

    models/
      cards/
      coins/
      dice/
      environments/

    animations/
      cards/
      dice/
      wheel/
      rewards/

    shaders/

    fonts/

    sounds/
      cards/
      dice/
      wheel/
      ui/
      rewards/

  data/
    default_config.json/
    bot_profiles.json/

  tests/
    game_logic/
    economy/
    bots/
    persistence/

  documentation/

This is a recommended structure, not a requirement to create empty directories unnecessarily.

Create reusable scenes and scripts for shared game functionality.

# 5. GLOBAL APPLICATION SYSTEMS

Use Godot Autoloads (Singletons) for genuinely global services.

Recommended global services:

### GameManager
- Application initialization.
- Navigation coordination.
- Current game selection.
- Session lifecycle.
- Global game state.

### PlayerData
- Player profile.
- Username.
- Avatar.
- Level and XP.
- Statistics.

### WalletManager
- Virtual points balance.
- Transactions.
- Point validation.
- Rewards.
- Transaction history.

### AudioManager
- Background music.
- Sound effects.
- Volume settings.
- Audio preferences.

### SaveManager
- Local persistence.
- Save and load player data.
- Save game history.
- Save settings.
- Save recovery data.

### ThemeManager
- Global colors.
- Typography.
- UI styling.
- Shared visual components.

Avoid putting all functionality into one massive singleton.

Use dedicated services and scenes with clearly defined responsibilities.

# 6. APPLICATION SCREENS

## A. Splash Screen

Create:
- RangManch logo.
- Premium animated entrance.
- Dark emerald background.
- Subtle gold particle effects.
- Smooth transition to home.

Use AnimationPlayer or Tween.

## B. Home Dashboard

Create a visually impressive main dashboard.

Include:
- Player avatar and profile.
- Player name and level.
- Virtual points balance.
- Daily reward section.
- Featured game area.
- Four game cards.
- Recent game activity.
- Daily missions.
- Leaderboard preview.
- Settings access.

All four games must be immediately accessible.

Game cards should have:
- Custom artwork.
- Attractive backgrounds.
- Appropriate game icons.
- Subtle animations.
- Play interaction.

## C. Game Selection

Create dedicated game cards for:

1. Spin Wheel.
2. Teen Patti.
3. Andar Bahar.
4. Jhandi Munda.

Each card must include:
- Game artwork.
- Game name.
- Short description.
- Play button.
- Minimum points requirement.
- Game-specific visual identity.

## D. Player Profile

Include:
- Player avatar.
- Username.
- Level and XP.
- Total games played.
- Wins and losses.
- Best winning streak.
- Achievements.
- Game history.

## E. Wallet

Include:
- Current virtual points.
- Points earned.
- Points spent.
- Daily reward history.
- Transaction history.
- Demo earning activities.

All points must be virtual, non-redeemable in-game points.

Do not implement real-money deposits, withdrawals, cash prizes or monetary conversion.

## F. Settings

Include:
- Sound on/off.
- Music on/off.
- Vibration on/off.
- Animation quality.
- Language selection architecture.
- Theme preferences.
- Reset local demo progress.

Persist settings locally.

## G. Leaderboard

For offline mode, create a local simulated leaderboard using predefined bot profiles and the player's locally stored statistics.

Clearly identify simulated bot rankings.

Do not present simulated bots as real online users.

# 7. GAME 1 – SPIN WHEEL

Create a premium animated fortune-style wheel game.

### Gameplay

- Display a large central spinning wheel.
- Divide the wheel into visually distinct point multipliers or reward segments.
- Include a clear spin indicator.
- Allow the player to select a virtual point amount before spinning.
- Provide a Spin button.
- Animate the wheel with acceleration and realistic deceleration.
- Stop at the actual selected outcome.
- Display the final segment and result.
- Update the player's virtual points correctly.

### Wheel segments

Create configurable segments such as:

- 0x.
- 0.5x.
- 1x.
- 2x.
- 3x.
- 5x.
- Bonus.

Define payout rules carefully.

For a point wager W and multiplier M:

Net point change = (W × M) - W.

Handle zero multipliers, rounding and insufficient balance consistently.

### Visual effects

- 3D-style wheel.
- Gold metallic outer ring.
- Animated pointer.
- Segment highlights.
- Spin sound effects.
- Winning particle effects.
- Result panel.

### Technical requirements

- Generate the wheel result through game logic.
- Animation must stop at the actual selected outcome.
- Prevent repeated spins while the current spin is running.
- Store game history.
- Make segment probabilities configurable.

Use a reusable wheel scene and separate result calculation from animation.

# 8. GAME 2 – TEEN PATTI

Build a complete playable three-card Teen Patti game against AI bots.

### Table setup

- One human player.
- Three to five AI opponents.
- Premium Indian-style card table.
- Player positions around the table.
- Avatar and point balance for each player.
- Central pot display.
- Dealer indicator.
- Current turn indicator.

### Card deck

Use a standard 52-card deck.

Create reusable card definitions containing:

- Suit.
- Rank.
- Unique identifier.

Implement proper card shuffling and dealing.

The deck must not contain duplicate cards.

Create reusable PlayingCard scenes with:
- Front face.
- Back face.
- Rank and suit display.
- Selected state.
- Highlight state.
- Flip animation.

### Teen Patti hand rankings

Implement standard ranking from strongest to weakest:

1. Trail / Three of a Kind.
2. Pure Sequence / Straight Flush.
3. Sequence / Straight.
4. Color / Flush.
5. Pair.
6. High Card.

Implement correct hand comparison and tie-breaking logic for every ranking.

Use well-tested, independent hand-evaluation logic.

### Gameplay

Support:
- Boot amount.
- Blind play.
- Seen play.
- Chaal.
- Pack / Fold.
- Show.
- Current bet tracking.
- Pot management.
- Turn-based gameplay.
- Round completion.
- Winner calculation.

Implement betting rules as a configurable ruleset.

Clearly communicate player statuses and current actions.

### Bot opponents

Create at least three bot personalities:

- Conservative.
- Balanced.
- Aggressive.

Bots should:
- Evaluate their hands.
- Make blind or seen decisions.
- Choose between playing and folding.
- Adjust decisions according to hand strength.
- Have configurable difficulty.
- Avoid unrealistic repetitive decisions.

Bot actions must obey the same game rules as human players.

### Visual design

- Premium green card table.
- Individual player seats.
- Realistic card dealing.
- Animated card flipping.
- Card highlights.
- Pot chip animations.
- Winner celebration.
- Clear action controls.

The player must be able to see their cards and interact naturally.

# 9. GAME 3 – ANDAR BAHAR

Create a complete playable Andar Bahar game.

### Table layout

- Central dealer position.
- Andar card placement area.
- Bahar card placement area.
- Main deck.
- Player avatar and point balance.
- Current prediction area.
- Game history.

### Gameplay

1. Shuffle a standard 52-card deck.
2. Select one joker/middle card.
3. Let the player predict Andar or Bahar.
4. Allow the player to select virtual points.
5. Place the first card according to the configured opening-side rule.
6. Deal cards alternately between Andar and Bahar.
7. Continue until a card matches the middle card's rank.
8. Determine the winning side.
9. Calculate payout using configured rules.
10. Update balance and game history.

### Important rules

Implement one consistent, configurable ruleset.

Document:
- Opening-side rules.
- Dealing sequence.
- Match conditions.
- Payout rules.
- Tie or exceptional cases.

Do not randomly decide the winning side independently of dealt cards.

### Visual animations

- Central card reveal.
- Card dealing animation.
- Cards placed on Andar and Bahar sides.
- Match card highlight.
- Winning side animation.
- Point result animation.

The game should feel like a live dealer table.

# 10. GAME 4 – JHANDI MUNDA (LANGUR BURJA)

Create a playable Jhandi Munda dice game.

### Dice symbols

Implement the traditional six-sided dice symbols:

- Jhandi (Flag).
- Munda (Head).
- Heart.
- Diamond.
- Club.
- Spade.

Each die must have six faces representing the six symbols.

### Gameplay

- Use six dice by default.
- Display all six dice in a central rolling area.
- Allow the player to predict one or more symbols before rolling.
- Allow selection of virtual point amounts.
- Animate all dice rolls.
- Display final symbols.
- Count how many times each predicted symbol appears.
- Calculate the result using configurable rules.
- Update points and game history.

### Rules

Implement the traditional symbol-based payout rules through a configurable rules engine.

Document the payout formula and ensure that results are calculated from actual dice outcomes.

Do not hardcode visual results independently of dice state.

### Visual quality

- Premium dice with gold edges.
- Distinct traditional symbols.
- Dice rolling animation.
- Dice bounce and landing effects.
- Selected prediction highlights.
- Winning result effects.
- Clear point calculation.

Each die must have an independent logical state.

The displayed die face must always match its actual result.

# 11. OFFLINE AI BOT SYSTEM

The first release must be fully playable offline.

Create a reusable AI bot framework.

### Requirements

- Multiple bot profiles.
- Different personalities.
- Different difficulty levels.
- Configurable response delays.
- Bot names and avatars.
- Rule-based decision-making.
- Bots must not access hidden information unfairly unless explicitly required by their strategy.

For Teen Patti:
- Implement hand evaluation.
- Implement strategic betting decisions.
- Implement folding and playing decisions.

For the other games, create appropriate dealer or opponent simulations where the rules require them.

Bots must be clearly identified as AI.

Use deterministic random seeds in automated tests so that bot and game behavior can be reproduced.

Do not create fake online players or misrepresent bots as real people.

# 12. GAME ASSET ARCHITECTURE

For the first development phase, use temporary but polished mock assets.

Do not block development while waiting for final custom illustrations.

Create an organized asset structure:

assets/
  images/
    logo/
    backgrounds/
    avatars/
    cards/
    card_backs/
    tables/
    coins/
    chips/
    dice/
    wheel/
    badges/

  models/
    cards/
    coins/
    dice/
    environments/

  animations/
    cards/
    dice/
    wheel/
    rewards/

  shaders/
  fonts/

  sounds/
    cards/
    dice/
    wheel/
    ui/
    rewards/

### Asset requirements

- Use temporary but visually consistent placeholders.
- Use SVG or optimized raster assets where appropriate.
- Use reusable card, dice, chip and avatar scenes.
- Avoid stretching low-resolution artwork.
- Keep asset references configurable.
- Create an asset manifest documenting important assets, formats, dimensions and intended use.

Build the application so custom illustrations and 3D models can be replaced later without rewriting game logic.

Do not use copyrighted commercial game artwork or logos.

# 13. REUSABLE GAME COMPONENTS

Create reusable scenes and scripts shared across all four games:

- PlayerAvatar.
- PlayerInfo.
- VirtualPointsDisplay.
- GameTable.
- PlayingCard.
- CardDeck.
- CardHand.
- GameChip.
- PointSelector.
- BetControls.
- GameTimer.
- ResultDialog.
- WinnerBanner.
- GameHistoryItem.
- BotPlayer.
- GameHeader.
- SoundController.
- GameAnimationController.

Create consistent interfaces for:

- Game initialization.
- Round starting.
- Player actions.
- Bot actions.
- State updates.
- Result calculation.
- Game completion.
- Game reset.

Avoid duplicating functionality across games.

# 14. VIRTUAL POINTS ECONOMY

Create a local virtual points economy.

### Requirements

- Initial player balance.
- Point selection.
- Wager validation.
- Point deductions.
- Winning rewards.
- Losing calculations.
- Transaction history.
- Daily reward.
- Level progression.
- Achievement rewards.

All point changes must go through a centralized WalletManager or dedicated transaction service.

Use safe integer arithmetic and validate every transaction.

Never permit negative balances unless explicitly supported by a documented rule.

Prevent duplicate transactions when a game action is retried.

The balance must persist after application restart.

Clearly label points as virtual and non-redeemable.

# 15. GAME HISTORY AND STATISTICS

Store locally:

- Game name.
- Game date and time.
- Selected prediction or action.
- Points wagered.
- Result.
- Points won or lost.
- Balance after game.
- Game-specific statistics.

Provide:
- Recent games.
- Win/loss statistics.
- Total points earned.
- Total points spent.
- Best results.
- Game-specific performance.

Use a versioned save-data structure to allow future migration.

# 16. OFFLINE-FIRST ARCHITECTURE FOR FUTURE ONLINE MULTIPLAYER

Although the first version is offline, architect it so online multiplayer can be added later.

Separate game rules from the source of player actions.

Create abstractions such as:

- GameSession.
- GameState.
- GameAction.
- GameResult.
- Player.
- BotPlayer.
- GameRules.
- GameRepository.
- PlayerActionProvider.

For the first phase, implement:

- LocalGameSession.
- LocalGameRepository.
- LocalBotActionProvider.

Later, allow:

- OnlineGameSession.
- RemoteGameRepository.
- RemotePlayerActionProvider.

Do not directly couple game rules to UI nodes.

Do not make bots dependent on UI state.

Game logic must be independently testable.

For future online mode, plan for:
- Server-authoritative outcomes.
- Synchronized game state.
- Validated player actions.
- Reconnection handling.
- Anti-cheat controls.
- Transaction integrity.
- Room management.
- Player presence.
- Matchmaking.

Do not implement online networking in this development phase.

# 17. GAMEPLAY UX REQUIREMENTS

Every game must provide:

- Clear instructions.
- New game / Play Again.
- Exit confirmation.
- Sound settings.
- Current point balance.
- Bet or prediction confirmation.
- Game result.
- Game history.
- Smooth transitions.
- Loading and error states.
- Appropriate touch targets.

Do not make players search for important actions.

For mobile devices:
- Use portrait orientation by default.
- Adapt to different screen dimensions.
- Prevent important controls from being obscured.
- Support Android back navigation.
- Handle application pause/resume correctly.
- Support Android safe areas and screen cutouts.

# 18. PERFORMANCE AND ANDROID EXPORT

Target smooth performance on ordinary Android devices.

Requirements:
- Avoid unnecessary node creation.
- Reuse scenes and resources.
- Optimize textures and image sizes.
- Avoid unnecessary shader complexity.
- Manage animation resources correctly.
- Avoid excessive particle effects.
- Use appropriate texture compression.
- Avoid unnecessary per-frame processing.
- Implement reduced-animation settings.

Configure:
- Android application identifier.
- Application name.
- App icon.
- Splash screen.
- Portrait orientation.
- Export presets.
- Required permissions only.

Verify the project builds successfully using Godot 4.8 Android export templates.

Do not add unnecessary permissions or SDK integrations.

# 19. TESTING REQUIREMENTS

Create automated tests using GDScript test scripts or a compatible Godot testing framework.

### Teen Patti

Test:
- Card deck uniqueness.
- Shuffling.
- Every hand ranking.
- Hand comparisons.
- Tie handling.
- Betting rules.
- Pot distribution.

### Andar Bahar

Test:
- Deck integrity.
- Middle card selection.
- Alternating dealing.
- Match detection.
- Payout calculation.

### Jhandi Munda

Test:
- Dice face distribution.
- Symbol counting.
- Prediction matching.
- Payout calculations.

### Spin Wheel

Test:
- Segment selection.
- Multiplier calculations.
- Point updates.
- Spin-state locking.

### Common systems

Test:
- Virtual points transaction integrity.
- Persistence.
- Bot legal actions.
- Session state transitions.
- Save-data migration.
- Application restart recovery.

Test edge cases such as:
- Insufficient balance.
- Interrupted rounds.
- Repeated button presses.
- App pause/resume.
- Invalid player actions.
- Unexpected game termination.

# 20. DEVELOPMENT PHASES

Follow this development sequence.

## Phase 1 – Project Foundation

- Inspect the existing Godot project.
- Establish project architecture.
- Configure project.godot.
- Set portrait mobile layout.
- Establish visual design system.
- Set up Autoload services.
- Implement navigation.
- Build reusable UI components.
- Build home dashboard.
- Build profile, wallet, settings and history screens.

## Phase 2 – Core Game Framework

- Create reusable game session architecture.
- Implement game state management.
- Implement virtual points service.
- Implement local storage.
- Implement bot framework.
- Create common game scenes.
- Create common animations.

## Phase 3 – Game Development

Develop each game completely:

1. Spin Wheel.
2. Teen Patti.
3. Andar Bahar.
4. Jhandi Munda.

Each game must be independently playable and tested before proceeding to the next.

## Phase 4 – Visual Enhancement

- Improve card and dice artwork.
- Add realistic animations.
- Add game-specific environments.
- Add sound and vibration.
- Add winning effects.
- Polish transitions.
- Optimize rendering.

## Phase 5 – Quality Assurance

- Run automated tests.
- Test each game manually.
- Verify all point calculations.
- Test on multiple Android screen sizes.
- Test pause/resume and restart.
- Fix all critical issues.
- Verify Android export.

## Phase 6 – Future Online Preparation

- Verify separation between game rules and session implementation.
- Document planned online architecture.
- Document backend APIs and multiplayer events.
- Document synchronization requirements.
- Do not implement online mode yet.

# 21. IMPORTANT DEVELOPMENT RULES

1. Use Godot Engine 4.8 APIs and compatible GDScript syntax.
2. Do not use deprecated Godot 3.x APIs.
3. Do not create only a UI prototype. Implement working gameplay.
4. Do not leave major buttons nonfunctional.
5. Do not use fake results unrelated to actual game state.
6. Do not hardcode point calculations in UI scripts.
7. Do not duplicate common game components.
8. Do not rewrite existing working modules unnecessarily.
9. Inspect the existing project before modifying files.
10. Preserve existing naming conventions and workflows where applicable.
11. Use clean, maintainable and documented code.
12. Do not introduce unnecessary dependencies.
13. Do not use placeholder text instead of actual game instructions.
14. Do not misrepresent bots as online human players.
15. Do not introduce real-money gambling or redeemable currency.
16. Do not proceed with incomplete game logic simply to finish the UI.
17. Keep visual assets replaceable.
18. Keep game logic independent from presentation.
19. Verify scene references and signal connections.
20. Test all game flows before declaring them complete.

# 22. AI AGENT WORKFLOW

Before writing code:

1. Inspect the entire existing Godot project.
2. Identify existing scenes, scripts, assets and dependencies.
3. Prepare a short implementation plan.
4. Identify reusable existing modules.
5. Identify missing modules.
6. Avoid unnecessary rewrites.

During implementation:

- Work phase by phase.
- Build and test each module.
- Keep scenes organized.
- Keep scripts modular.
- Avoid excessively large scripts.
- Resolve errors before moving forward.
- Maintain project documentation.

After each phase:

- Report completed functionality.
- List modified and created files.
- Report outstanding issues.
- Verify that the project opens in Godot 4.8.
- Run relevant tests.

Do not claim that a feature works without verifying it.

# 23. FINAL DELIVERABLES

At completion, provide:

- Complete Godot 4.8 project source.
- Organized scene and script structure.
- Fully functional offline gameplay for all four games.
- Working AI bot system.
- Persistent virtual points wallet.
- Local game history and statistics.
- Premium responsive mobile UI.
- Game animations and sound integration.
- Automated game logic tests.
- Android export configuration.
- Installable Android APK for testing.
- README with setup and execution instructions.
- Architecture documentation.
- Game rules and payout documentation.
- Asset replacement documentation.
- Future online multiplayer integration plan.

Before declaring the project complete, verify that all four games can be opened, played, completed and replayed offline.

The final application must look and feel like a polished mobile gaming platform, not a basic Godot demo.

PRIMARY SUCCESS CRITERIA:

A visually rich, stable, fully functional offline Indian traditional gaming platform built with Godot 4.8, featuring four playable games, intelligent AI bots, persistent virtual points and an architecture ready for future online multiplayer.

Focus equally on visual quality, game mechanics, maintainability and Android performance.
