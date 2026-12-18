# Lobby UI assets

The original reference images are kept in `homeui_assets/`. PNG files at this level are individual crops used by the home lobby. The `extracted/` folder contains transparent icon and dice-face crops taken from the supplied JPG sheets.

`home_ui_atlas.png` is a packed atlas for the individual lobby crops. `home_ui_atlas.json` records each frame and its source rectangle in the reference image. The supplied JPG spritesheets remain available as separate source assets for game screens:

- `2D_game_UI_icons_spritesheet_b0a47814.jpg` for navigation and lobby icons
- `Game_UI_spritesheet_elements_6ba03088.jpg` for decorative panels and controls
- `Spin_wheel_game_asset_spritesheet_c36de867.jpg` for wheel artwork
- `Jhandi_Munda_dice_game_spritesheet_b93b8624.jpg` and `Game_asset_spritesheet_for_dice_7555cf47.jpg` for dice artwork
- The `*_playing_cards_spritesheet_*.jpg` files for card artwork
- `Clean_2D_game_asset_spritesheet_48515832.jpg` for additional card assets

`gameplay/spin_wheel_rim.png` and `gameplay/spin_wheel_hub.png` are transparent pieces isolated from the supplied wheel sheet. The game draws its seven animated prize sectors between those pieces so the pointer, multiplier labels, and payout result stay synchronized.

The seven sectors have equal odds and pay 0×, 0×, 0.5×, 0.5×, 1×, 1×, and 3×. Payout labels refer to the total return, including the returned stake; cancellation refunds the stake.
