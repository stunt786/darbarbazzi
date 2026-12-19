# RangManch Prototype

A portrait mobile-first Godot prototype for a premium Indian traditional gaming platform.

## Run

Open `project.godot` in Godot 4.6 or newer and press F6 or Play.

## UI scenes and editing

- `scenes/main.tscn` composes the app shell and dynamic gameplay area.
- `scenes/ui/header.tscn` and `scenes/ui/bottom_nav.tscn` are independently editable shell components.
- `scenes/ui/home.tscn` composes the home screen from component scenes in `scenes/ui/home/` (brand, daily reward, streak, games, profile, missions, leaderboard, and reward banner).
- `scenes/ui/game_card.tscn` is the reusable card template; its four configured instances are in `scenes/ui/home/games_section.tscn`.
- `assets/ui/home/home_theme.tres` contains the shared panel and label styling.

Open a component scene directly to adjust its spacing, minimum sizes, anchors, and content. `scripts/main.gd` binds sprites and live wallet data, connects buttons, and builds gameplay pages at runtime; game rules and interactions remain in code.

## Included prototype gameplay

- **Spin Wheel:** wager selection, weighted outcomes, animated wheel, and balance updates.
- **Teen Patti:** one human player versus three clearly labeled AI profiles, three-card dealing, hand ranking, boot, fold, chaal, and show actions.
- **Andar Bahar:** rank match from a shuffled 52-card deck, alternate dealing, side prediction, and configured 1.9x payout.
- **Jhandi Munda:** six dice, six traditional symbols, multi-symbol predictions, match counting, and payout.

All balances are virtual and non-redeemable. Progress is stored under the operating system's user data directory in `rangmanch_save.json`.

## Rules

- Spin wheel: `net = (wager x multiplier) - wager`. The 0.5x segment returns half the wager.
- Teen Patti: boot and chaal bets go into the pot; the winning Show hand keeps the pot. If an AI wins, the player loses the wager recorded for the round.
- Andar Bahar: the middle card is dealt first, then cards alternate between Andar and Bahar until a matching rank appears. Opening side and payout are consistent across rounds.
- Jhandi Munda: each matching prediction earns one wager payout; for one wager and `n` matching dice, `net = (wager x n) - wager`.
