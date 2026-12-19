extends Control

const EMERALD := Color("#12382D")
const EMERALD_DARK := Color("#09251E")
const GOLD := Color("#DDBB72")
const IVORY := Color("#FFF8E8")
const SURFACE := Color("#173F34")
const MUTED_RED := Color("#A84C45")
const UI_THEME := preload("res://assets/ui/home/home_theme.tres")
const BRAND_ART := preload("res://assets/ui/home/brand_plaque.png")
const REWARD_ART := preload("res://assets/ui/home/daily_reward_chest.png")
const PROFILE_ART := preload("res://assets/ui/home/player_portrait.png")
const SPIN_WHEEL_RIM := preload("res://assets/ui/home/gameplay/spin_wheel_rim.png")
const SPIN_WHEEL_HUB := preload("res://assets/ui/home/gameplay/spin_wheel_hub.png")
const COIN_ART := preload("res://assets/ui/home/extracted/icon_coin.png")
const ADD_ART := preload("res://assets/ui/home/extracted/icon_add.png")
const BELL_ART := preload("res://assets/ui/home/extracted/icon_bell.png")
const SETTINGS_ART := preload("res://assets/ui/home/extracted/icon_settings.png")
const FIRE_ART := preload("res://assets/ui/home/extracted/icon_fire.png")
const GIFT_ART := preload("res://assets/ui/home/extracted/icon_gift.png")
const TROPHY_ART := preload("res://assets/ui/home/extracted/icon_trophy.png")
const GAME_ART := {
	"Spin Wheel": preload("res://assets/ui/home/game_spin_wheel.png"),
	"Teen Patti": preload("res://assets/ui/home/game_teen_patti.png"),
	"Andar Bahar": preload("res://assets/ui/home/game_andar_bahar.png"),
	"Jhandi Munda": preload("res://assets/ui/home/game_jhandi_munda.png"),
}
const NAV_ART := [
	preload("res://assets/ui/home/nav_home.png"),
	preload("res://assets/ui/home/nav_games.png"),
	preload("res://assets/ui/home/nav_wallet.png"),
	preload("res://assets/ui/home/nav_rewards.png"),
	preload("res://assets/ui/home/nav_leaderboard.png"),
]

@onready var balance_label: Label = $Shell/Header/HeaderMargin/HeaderRow/WalletPill/WalletRow/BalanceLabel
@onready var home_page: Control = $Shell/GameContent/HomePage
@onready var game_content: Control = $Shell/GameContent/DynamicPage
@onready var game_row: HBoxContainer = $Shell/GameContent/HomePage/Scroll/Page/Outer/Content/GamesSection/GamesScroll/GameRow
var wager: int = 100
var selected_game := ""
var wheel_busy := false
var jhandi_selected: Array[String] = []

func _ready() -> void:
	_build_theme()
	Wallet.balance_changed.connect(_on_balance_changed)
	_bind_scene_ui()
	var backdrop := RoyalBackdrop.new()
	backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	backdrop.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(backdrop)
	move_child(backdrop, 0)
	show_home()

func _build_theme() -> void:
	theme = UI_THEME

func _bind_scene_ui() -> void:
	$Shell/Header/HeaderMargin/HeaderRow/Avatar.texture = PROFILE_ART
	$Shell/Header/HeaderMargin/HeaderRow/WalletPill/WalletRow/CoinIcon.texture = COIN_ART
	$Shell/Header/HeaderMargin/HeaderRow/WalletPill/WalletRow/AddButton.texture_normal = ADD_ART
	$Shell/Header/HeaderMargin/HeaderRow/BellButton.texture_normal = BELL_ART
	$Shell/Header/HeaderMargin/HeaderRow/SettingsButton.texture_normal = SETTINGS_ART
	$Shell/BottomNav/NavRow/NavHome.texture_normal = NAV_ART[0]
	$Shell/BottomNav/NavRow/NavGames.texture_normal = NAV_ART[1]
	$Shell/BottomNav/NavRow/NavWallet.texture_normal = NAV_ART[2]
	$Shell/BottomNav/NavRow/NavRewards.texture_normal = NAV_ART[3]
	$Shell/BottomNav/NavRow/NavMore.texture_normal = NAV_ART[4]

	var home_path := "Shell/GameContent/HomePage/Scroll/Page/Outer/Content/"
	get_node(home_path + "Brand").texture = BRAND_ART
	get_node(home_path + "DailyRow/RewardCard/RewardLayout/RewardIcon").texture = REWARD_ART
	get_node(home_path + "DailyRow/StreakCard/StreakLayout/FireIcon").texture = FIRE_ART
	get_node(home_path + "SummaryRow/ProfileCard/ProfileLayout/ProfileHeading/ProfileTrophy").texture = TROPHY_ART
	get_node(home_path + "SummaryRow/ProfileCard/ProfileLayout/ProfilePlayer/ProfilePortrait").texture = PROFILE_ART
	get_node(home_path + "SummaryRow/MissionCard/MissionLayout/MissionHeading/MissionGift").texture = GIFT_ART
	get_node(home_path + "SummaryRow/LeaderboardCard/LeaderboardLayout/LeaderboardHeading/LeaderboardTrophy").texture = TROPHY_ART
	get_node(home_path + "Promo/PromoLayout/PromoGift").texture = GIFT_ART

	var claim_button := get_node(home_path + "DailyRow/RewardCard/RewardLayout/ClaimButton") as Button
	_style_button(claim_button)
	claim_button.pressed.connect(_claim_reward)
	var view_all_button := get_node(home_path + "GamesSection/GamesHeader/ViewAllGames") as Button
	_style_button(view_all_button, false)
	view_all_button.pressed.connect(show_games)
	var profile_button := get_node(home_path + "SummaryRow/ProfileCard/ProfileLayout/ProfileButton") as Button
	_style_button(profile_button, false)
	profile_button.pressed.connect(show_profile)
	var mission_button := get_node(home_path + "SummaryRow/MissionCard/MissionLayout/MissionButton") as Button
	_style_button(mission_button, false)
	mission_button.pressed.connect(show_rewards)
	var leaderboard_button := get_node(home_path + "SummaryRow/LeaderboardCard/LeaderboardLayout/LeaderboardButton") as Button
	_style_button(leaderboard_button, false)
	leaderboard_button.pressed.connect(show_profile)
	var rewards_button := get_node(home_path + "Promo/PromoLayout/RewardsButton") as Button
	_style_button(rewards_button)
	rewards_button.pressed.connect(show_rewards)

	$Shell/Header/HeaderMargin/HeaderRow/WalletPill/WalletRow/AddButton.pressed.connect(func() -> void:
		_toast("Virtual points cannot be purchased")
	)
	$Shell/Header/HeaderMargin/HeaderRow/BellButton.pressed.connect(func() -> void:
		_toast("You are all caught up")
	)
	$Shell/Header/HeaderMargin/HeaderRow/SettingsButton.pressed.connect(show_profile)
	$Shell/BottomNav/NavRow/NavHome.pressed.connect(show_home)
	$Shell/BottomNav/NavRow/NavGames.pressed.connect(show_games)
	$Shell/BottomNav/NavRow/NavWallet.pressed.connect(show_wallet)
	$Shell/BottomNav/NavRow/NavRewards.pressed.connect(show_rewards)
	$Shell/BottomNav/NavRow/NavMore.pressed.connect(show_profile)

	for child in game_row.get_children():
		var card := child as GameCard
		if card == null:
			push_error("Home GameRow contains a node that is not a GameCard: %s" % child.name)
			continue
		card.set_artwork(GAME_ART[card.game_name])
		card.play_requested.connect(open_game)
		_style_button(card.play_button)

	_update_home_stats()

func _update_home_stats() -> void:
	var home_path := "Shell/GameContent/HomePage/Scroll/Page/Outer/Content/"
	var games_played: int = Wallet.stats["games_played"]
	var wins: int = Wallet.stats["wins"]
	var win_rate: int = roundi(100.0 * wins / games_played) if games_played > 0 else 0
	get_node(home_path + "SummaryRow/ProfileCard/ProfileLayout/ProfilePlayer/ProfileDetails").text = "Vikram\nLevel 12\n%d games" % games_played
	get_node(home_path + "SummaryRow/ProfileCard/ProfileLayout/ProfileStats").text = "Win rate  %d%%" % win_rate
	get_node(home_path + "SummaryRow/LeaderboardCard/LeaderboardLayout/LeaderYou").text = "4  You   %dk" % floori(float(Wallet.balance) / 1000.0)

func _on_balance_changed(_value: int) -> void:
	if is_instance_valid(balance_label):
		balance_label.text = str(Wallet.balance)
		_update_home_stats()

func _scaled_icon(source: Texture2D, max_size: int) -> Texture2D:
	var image := source.get_image()
	var scale_factor: float = float(max_size) / float(maxi(image.get_width(), image.get_height()))
	image.resize(
		maxi(1, roundi(image.get_width() * scale_factor)),
		maxi(1, roundi(image.get_height() * scale_factor)),
		Image.INTERPOLATE_LANCZOS
	)
	return ImageTexture.create_from_image(image)

func _clear_content() -> void:
	for child in game_content.get_children():
		child.queue_free()

func _show_dynamic_content() -> void:
	home_page.hide()
	game_content.show()
	_clear_content()

func _make_scroll() -> ScrollContainer:
	var scroll := ScrollContainer.new()
	scroll.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	game_content.add_child(scroll)
	return scroll

func _make_page(title: String) -> VBoxContainer:
	var scroll := _make_scroll()
	var page := VBoxContainer.new()
	page.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	page.add_theme_constant_override("separation", 14)
	scroll.add_child(page)
	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 18)
	margin.add_theme_constant_override("margin_right", 18)
	margin.add_theme_constant_override("margin_top", 18)
	margin.add_theme_constant_override("margin_bottom", 18)
	page.add_child(margin)
	var inner := VBoxContainer.new()
	inner.add_theme_constant_override("separation", 14)
	margin.add_child(inner)
	var heading := Label.new()
	heading.text = title
	heading.add_theme_font_size_override("font_size", 30)
	heading.add_theme_color_override("font_color", GOLD)
	inner.add_child(heading)
	return inner

func _panel() -> PanelContainer:
	var panel := PanelContainer.new()
	panel.add_theme_stylebox_override("panel", theme.get_stylebox("panel", "PanelContainer"))
	return panel

func _style_button(button: Button, primary: bool = true) -> void:
	var normal := StyleBoxFlat.new()
	normal.bg_color = GOLD if primary else EMERALD
	normal.border_width_left = 1
	normal.border_width_right = 1
	normal.border_width_top = 1
	normal.border_width_bottom = 1
	normal.border_color = GOLD
	normal.corner_radius_top_left = 10
	normal.corner_radius_top_right = 10
	normal.corner_radius_bottom_left = 10
	normal.corner_radius_bottom_right = 10
	button.add_theme_stylebox_override("normal", normal)
	var hover := normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("#F2D28A") if primary else Color("#1A5443")
	hover.border_color = Color("#FFF0C0")
	button.add_theme_stylebox_override("hover", hover)
	var pressed := normal.duplicate() as StyleBoxFlat
	pressed.bg_color = Color("#C89D4F") if primary else Color("#0A2A22")
	button.add_theme_stylebox_override("pressed", pressed)
	button.add_theme_color_override("font_color", EMERALD_DARK if primary else IVORY)
	if button.custom_minimum_size.y == 0:
		button.custom_minimum_size.y = 54

func show_home() -> void:
	selected_game = ""
	_clear_content()
	game_content.hide()
	home_page.show()

func _claim_reward() -> void:
	if Wallet.daily_reward():
		_toast("Reward claimed: +200")
	else:
		_toast("Today's reward is already claimed")

func _summary_heading(icon: Texture2D, text: String) -> HBoxContainer:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 4)
	var symbol := TextureRect.new()
	symbol.texture = icon
	symbol.custom_minimum_size = Vector2(25, 27)
	symbol.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	symbol.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	row.add_child(symbol)
	var title := Label.new()
	title.text = text
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.add_theme_font_size_override("font_size", 12)
	title.add_theme_color_override("font_color", GOLD)
	title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	row.add_child(title)
	return row

func _summary_button(text: String, action: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.pressed.connect(action)
	_style_button(button, false)
	button.custom_minimum_size.y = 32
	button.add_theme_font_size_override("font_size", 10)
	return button

func _mission_summary() -> PanelContainer:
	var panel := _panel()
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel.custom_minimum_size.y = 214
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 5)
	panel.add_child(box)
	box.add_child(_summary_heading(GIFT_ART, "MISSIONS"))
	for mission in ["Play Teen Patti", "Win Spin Wheel", "Play Andar Bahar"]:
		var line := Label.new()
		line.text = "%s\n0 / 1" % mission
		line.add_theme_font_size_override("font_size", 10)
		line.add_theme_color_override("font_color", IVORY)
		box.add_child(line)
	box.add_child(_summary_button("ALL MISSIONS  ›", show_rewards))
	return panel

func show_games() -> void:
	show_home()

func show_rewards() -> void:
	_show_dynamic_content()
	var page := _make_page("Daily Rewards")
	var reward := _panel()
	var reward_box := VBoxContainer.new()
	reward_box.add_theme_constant_override("separation", 12)
	reward.add_child(reward_box)
	var chest := TextureRect.new()
	chest.texture = REWARD_ART
	chest.custom_minimum_size = Vector2(0, 150)
	chest.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	chest.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	reward_box.add_child(chest)
	var reward_copy := Label.new()
	reward_copy.text = "Claim your daily chest\nEarn 200 virtual points"
	reward_copy.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	reward_copy.add_theme_font_size_override("font_size", 20)
	reward_copy.add_theme_color_override("font_color", IVORY)
	reward_box.add_child(reward_copy)
	var claim := Button.new()
	claim.text = "CLAIM DAILY REWARD"
	claim.pressed.connect(_claim_reward)
	_style_button(claim)
	reward_box.add_child(claim)
	page.add_child(reward)
	page.add_child(_mission_summary())

func show_wallet() -> void:
	_show_dynamic_content()
	var page := _make_page("Virtual Wallet")
	var balance := Label.new()
	balance.text = "◆ %d\nVirtual, non-redeemable points" % Wallet.balance
	balance.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	balance.add_theme_font_size_override("font_size", 26)
	balance.add_theme_color_override("font_color", IVORY)
	page.add_child(balance)
	var stats := Label.new()
	stats.text = "EARNED  %d    SPENT  %d\nGAMES  %d    WINS  %d" % [
		Wallet.stats["points_earned"], Wallet.stats["points_spent"],
		Wallet.stats["games_played"], Wallet.stats["wins"]
	]
	stats.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	stats.add_theme_color_override("font_color", GOLD)
	page.add_child(stats)
	var history_title := Label.new()
	history_title.text = "RECENT ACTIVITY"
	history_title.add_theme_color_override("font_color", GOLD)
	page.add_child(history_title)
	if Wallet.history.is_empty():
		var empty_label := Label.new()
		empty_label.text = "No rounds played yet"
		empty_label.add_theme_color_override("font_color", IVORY)
		page.add_child(empty_label)
	else:
		for entry in Wallet.history.slice(0, 12):
			var item := Label.new()
			var net: int = int(entry["net"])
			item.text = "%s  •  %s  •  %+d" % [entry["game"], entry["prediction"], net]
			item.add_theme_color_override("font_color", IVORY)
			page.add_child(item)

func show_profile() -> void:
	_show_dynamic_content()
	var page := _make_page("Player Profile")
	var panel := _panel()
	var box := VBoxContainer.new()
	panel.add_child(box)
	var name := Label.new()
	name.text = "Maharaja\nLevel %d • Offline Player" % maxi(1, 1 + Wallet.stats["games_played"] / 10)
	name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name.add_theme_font_size_override("font_size", 24)
	name.add_theme_color_override("font_color", IVORY)
	box.add_child(name)
	page.add_child(panel)
	var reset := Button.new()
	reset.text = "RESET LOCAL DEMO PROGRESS"
	reset.pressed.connect(func() -> void: Wallet.reset_progress(); show_profile())
	_style_button(reset, false)
	page.add_child(reset)

func open_game(name: String) -> void:
	selected_game = name
	_show_dynamic_content()
	var page := _make_page(name)
	var back := Button.new()
	back.text = "← LOBBY"
	back.pressed.connect(show_home)
	_style_button(back, false)
	back.custom_minimum_size = Vector2(140, 48)
	page.add_child(back)
	match name:
		"Spin Wheel":
			_build_spin(page)
		"Teen Patti":
			_build_patti(page)
		"Andar Bahar":
			_build_andar(page)
		"Jhandi Munda":
			_build_jhandi(page)

func _toast(text: String) -> void:
	var dialog := AcceptDialog.new()
	dialog.dialog_text = text
	add_child(dialog)
	dialog.popup_centered(Vector2(420, 180))
	dialog.confirmed.connect(dialog.queue_free)

func _wager_row(page: VBoxContainer) -> HBoxContainer:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	for amount in [50, 100, 250, 500]:
		var button := Button.new()
		button.text = str(amount)
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.pressed.connect(func() -> void:
			wager = amount
			for wager_button in row.get_children():
				_style_button(wager_button as Button, int((wager_button as Button).text) == wager)
		)
		_style_button(button, amount == wager)
		row.add_child(button)
	page.add_child(row)
	return row

func _build_patti(page: VBoxContainer) -> void:
	_wager_row(page)
	var bot_row := HBoxContainer.new()
	bot_row.add_theme_constant_override("separation", 8)
	for bot in [["Conservative", "C"], ["Balanced", "B"], ["Aggressive", "A"]]:
		var bot_card := _panel()
		var label := Label.new()
		label.text = "AI\n%s\n%s" % [bot[1], bot[0]]
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.custom_minimum_size = Vector2(130, 100)
		label.add_theme_color_override("font_color", IVORY)
		bot_card.add_child(label)
		bot_row.add_child(bot_card)
	page.add_child(bot_row)
	var pot_label := Label.new()
	pot_label.text = "POT  ◆ 0"
	pot_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	pot_label.add_theme_font_size_override("font_size", 24)
	pot_label.add_theme_color_override("font_color", GOLD)
	page.add_child(pot_label)
	var hand_label := Label.new()
	hand_label.text = "Your hand: —"
	hand_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hand_label.add_theme_font_size_override("font_size", 21)
	hand_label.add_theme_color_override("font_color", IVORY)
	page.add_child(hand_label)
	var cards_row := HBoxContainer.new()
	cards_row.alignment = BoxContainer.ALIGNMENT_CENTER
	cards_row.add_theme_constant_override("separation", 10)
	page.add_child(cards_row)
	var status := Label.new()
	status.text = "Place a boot and deal"
	status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	status.add_theme_color_override("font_color", GOLD)
	page.add_child(status)
	var actions := HBoxContainer.new()
	page.add_child(actions)
	var deal := Button.new()
	deal.text = "DEAL"
	var fold := Button.new()
	fold.text = "PACK"
	fold.disabled = true
	var chaal := Button.new()
	chaal.text = "CHAAL"
	chaal.disabled = true
	var show := Button.new()
	show.text = "SHOW"
	show.disabled = true
	for button in [deal, fold, chaal, show]:
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		_style_button(button)
		actions.add_child(button)
	var pot := wager
	var round_spent := wager
	var player_hand: Array[Dictionary] = []
	var bot_hands: Array[Array] = []
	deal.pressed.connect(func() -> void:
		if not Wallet.place_bet(wager, "Teen Patti boot"):
			_toast("Insufficient virtual points"); return
		pot = wager * 4
		round_spent = wager
		var deck: Array[Dictionary] = _full_deck()
		deck.shuffle()
		player_hand = _deal_cards_from(deck, 3)
		bot_hands = [_deal_cards_from(deck, 3), _deal_cards_from(deck, 3), _deal_cards_from(deck, 3)]
		pot_label.text = "POT  ◆ %d" % pot
		hand_label.text = "Your hand: " + _hand_text(player_hand)
		for child in cards_row.get_children():
			child.queue_free()
		for card in player_hand:
			var card_view := CardView.new()
			card_view.card = card
			card_view.custom_minimum_size = Vector2(130, 178)
			cards_row.add_child(card_view)
		status.text = "Blind round • Choose your action"
		deal.disabled = true
		fold.disabled = false
		chaal.disabled = false
		show.disabled = false
	)
	fold.pressed.connect(func() -> void:
		status.text = "You packed. Best remaining AI hand wins."
		Wallet.record_game("Teen Patti", "Pack", wager, -round_spent)
		_finish_patti(deal, fold, chaal, show)
	)
	chaal.pressed.connect(func() -> void:
		if not Wallet.place_bet(wager, "Teen Patti chaal"):
			_toast("Insufficient virtual points"); return
		pot += wager
		round_spent += wager
		pot_label.text = "POT  ◆ %d" % pot
		status.text = "Seen round • AI actions completed: Balanced sees, others play"
		show.disabled = false
	)
	show.pressed.connect(func() -> void:
		var player_score: Dictionary = _evaluate_patti(player_hand)
		var best_bot: Dictionary = player_score
		var won := true
		for bot_hand in bot_hands:
			var bot_score: Dictionary = _evaluate_patti(bot_hand)
			if _compare_patti(bot_score, best_bot) > 0:
				best_bot = bot_score
				won = false
		if won:
			Wallet.award(pot, "Teen Patti pot")
			status.text = "You win! %s" % player_score["name"]
			Wallet.record_game("Teen Patti", "Show win", wager, pot - round_spent)
		else:
			status.text = "AI wins • %s" % best_bot["name"]
			Wallet.record_game("Teen Patti", "Show loss", wager, -round_spent)
		_finish_patti(deal, fold, chaal, show)
	)

func _finish_patti(deal: Button, fold: Button, chaal: Button, show: Button) -> void:
	deal.disabled = false
	deal.text = "NEW ROUND"
	fold.disabled = true
	chaal.disabled = true
	show.disabled = true

func _deal_cards(count: int) -> Array[Dictionary]:
	var deck: Array[Dictionary] = []
	for suit in ["♠", "♥", "♦", "♣"]:
		for rank in range(2, 15):
			deck.append({"rank": rank, "suit": suit})
	deck.shuffle()
	return deck.slice(0, count)

func _deal_cards_from(deck: Array[Dictionary], count: int) -> Array[Dictionary]:
	var dealt: Array[Dictionary] = []
	for i in range(count):
		if deck.is_empty():
			break
		dealt.append(deck.pop_front())
	return dealt

func _hand_text(hand: Array[Dictionary]) -> String:
	var ranks := ["", "", "2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K", "A"]
	var parts: Array[String] = []
	for card in hand:
		parts.append("%s%s" % [ranks[int(card["rank"])], card["suit"]])
	return " ".join(parts)

func _evaluate_patti(hand: Array[Dictionary]) -> Dictionary:
	var ranks: Array[int] = []
	var suits: Array[String] = []
	for card in hand:
		ranks.append(int(card["rank"]))
		suits.append(str(card["suit"]))
	ranks.sort()
	var counts: Dictionary = {}
	for rank in ranks:
		counts[rank] = int(counts.get(rank, 0)) + 1
	var values: Array[int] = ranks.duplicate()
	values.reverse()
	var flush := suits[0] == suits[1] and suits[1] == suits[2]
	var is_ace_wheel := ranks == [2, 3, 14]
	var sequence := ranks[2] - ranks[0] == 2 and ranks[1] - ranks[0] == 1
	if is_ace_wheel:
		sequence = true
		values = [3, 2, 14]
	if counts.size() == 1:
		return {"rank": 6, "tiebreak": values, "name": "Trail"}
	if sequence and flush:
		return {"rank": 5, "tiebreak": values, "name": "Pure Sequence"}
	if sequence:
		return {"rank": 4, "tiebreak": values, "name": "Sequence"}
	if flush:
		return {"rank": 3, "tiebreak": values, "name": "Color"}
	if counts.size() == 2:
		var pair := 0
		var kicker := 0
		for rank in counts:
			if int(counts[rank]) == 2:
				pair = int(rank)
			else:
				kicker = int(rank)
		return {"rank": 2, "tiebreak": [pair, kicker], "name": "Pair"}
	return {"rank": 1, "tiebreak": values, "name": "High Card"}

func _compare_patti(a: Dictionary, b: Dictionary) -> int:
	if int(a["rank"]) != int(b["rank"]):
		return 1 if int(a["rank"]) > int(b["rank"]) else -1
	var av: Array = a["tiebreak"]
	var bv: Array = b["tiebreak"]
	for i in range(av.size()):
		if int(av[i]) != int(bv[i]):
			return 1 if int(av[i]) > int(bv[i]) else -1
	return 0

func _build_andar(page: VBoxContainer) -> void:
	_wager_row(page)
	var choice_row := HBoxContainer.new()
	page.add_child(choice_row)
	var prediction := "Andar"
	var andar := Button.new()
	andar.text = "ANDAR"
	var bahar := Button.new()
	bahar.text = "BAHAR"
	andar.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	bahar.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_style_button(andar)
	_style_button(bahar, false)
	choice_row.add_child(andar)
	choice_row.add_child(bahar)
	andar.pressed.connect(func() -> void: prediction = "Andar"; _style_button(andar); _style_button(bahar, false))
	bahar.pressed.connect(func() -> void: prediction = "Bahar"; _style_button(andar, false); _style_button(bahar))
	var middle_label := Label.new()
	middle_label.text = "Middle card: —"
	middle_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	middle_label.add_theme_font_size_override("font_size", 24)
	middle_label.add_theme_color_override("font_color", GOLD)
	page.add_child(middle_label)
	var middle_card := CardView.new()
	middle_card.custom_minimum_size = Vector2(130, 178)
	middle_card.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	page.add_child(middle_card)
	var deal_label := Label.new()
	deal_label.text = "Andar: —\nBahar: —"
	deal_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	deal_label.add_theme_color_override("font_color", IVORY)
	page.add_child(deal_label)
	var side_cards := HBoxContainer.new()
	side_cards.alignment = BoxContainer.ALIGNMENT_CENTER
	side_cards.add_theme_constant_override("separation", 12)
	page.add_child(side_cards)
	var status := Label.new()
	status.text = "Choose a side, then deal"
	status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	status.add_theme_color_override("font_color", GOLD)
	page.add_child(status)
	var deal := Button.new()
	deal.text = "DEAL CARD"
	_style_button(deal)
	page.add_child(deal)
	deal.pressed.connect(func() -> void:
		if not Wallet.place_bet(wager, "Andar Bahar"):
			_toast("Insufficient virtual points"); return
		deal.disabled = true
		var deck: Array[Dictionary] = _full_deck()
		deck.shuffle()
		var middle: Dictionary = deck.pop_front()
		middle_card.card = middle
		middle_card.queue_redraw()
		var sides: Dictionary = {"Andar": [], "Bahar": []}
		var winning_side := ""
		var turns := 0
		while turns < 60:
			var side := "Andar" if turns % 2 == 0 else "Bahar"
			var card: Dictionary = deck.pop_front()
			sides[side].append(card)
			deal_label.text = "Andar: " + _hand_text(sides["Andar"]) + "\nBahar: " + _hand_text(sides["Bahar"])
			middle_label.text = "Middle card: " + _card_text(middle)
			for child in side_cards.get_children():
				child.queue_free()
			for dealt_card in sides["Andar"].slice(maxi(0, sides["Andar"].size() - 4)):
				var view := CardView.new()
				view.card = dealt_card
				view.custom_minimum_size = Vector2(58, 82)
				side_cards.add_child(view)
			var divider := Label.new()
			divider.text = "•"
			divider.add_theme_font_size_override("font_size", 28)
			divider.add_theme_color_override("font_color", GOLD)
			side_cards.add_child(divider)
			for dealt_card in sides["Bahar"].slice(maxi(0, sides["Bahar"].size() - 4)):
				var view := CardView.new()
				view.card = dealt_card
				view.custom_minimum_size = Vector2(58, 82)
				side_cards.add_child(view)
			await get_tree().create_timer(0.16).timeout
			if int(card["rank"]) == int(middle["rank"]):
				winning_side = side
				break
			turns += 1
		if prediction == winning_side:
			var payout: int = int(wager * 1.9)
			Wallet.award(payout, "Andar Bahar win")
			status.text = "%s wins • Payout +%d" % [winning_side, payout - wager]
			Wallet.record_game("Andar Bahar", prediction, wager, payout - wager)
		else:
			status.text = "%s wins • Side: %s" % [winning_side, prediction]
			Wallet.record_game("Andar Bahar", prediction, wager, -wager)
		deal.disabled = false
	)

func _full_deck() -> Array[Dictionary]:
	var deck: Array[Dictionary] = []
	for suit in ["♠", "♥", "♦", "♣"]:
		for rank in range(2, 15):
			deck.append({"rank": rank, "suit": suit})
	return deck

func _card_text(card: Dictionary) -> String:
	var ranks := ["", "", "2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K", "A"]
	return "%s%s" % [ranks[int(card["rank"])], card["suit"]]

func _build_jhandi(page: VBoxContainer) -> void:
	_wager_row(page)
	var symbols: Array[String] = ["Jhandi", "Munda", "Heart", "Diamond", "Club", "Spade"]
	var icons: Dictionary = {"Jhandi": "◆", "Munda": "●", "Heart": "♥", "Diamond": "♦", "Club": "♣", "Spade": "♠"}
	var symbol_art: Dictionary = {
		"Jhandi": preload("res://assets/ui/home/extracted/die_flag.png"),
		"Munda": preload("res://assets/ui/home/extracted/die_crown.png"),
		"Heart": preload("res://assets/ui/home/extracted/die_heart.png"),
		"Diamond": preload("res://assets/ui/home/extracted/die_diamond.png"),
		"Club": preload("res://assets/ui/home/extracted/die_club.png"),
		"Spade": preload("res://assets/ui/home/extracted/die_spade.png"),
	}
	var grid := GridContainer.new()
	grid.columns = 3
	page.add_child(grid)
	jhandi_selected.clear()
	for symbol in symbols:
		var button := Button.new()
		button.text = "%s\n%s" % [icons[symbol], symbol]
		button.icon = _scaled_icon(symbol_art[symbol], 48)
		button.custom_minimum_size = Vector2(180, 88)
		button.pressed.connect(func() -> void:
			if jhandi_selected.has(symbol):
				jhandi_selected.erase(symbol)
				_style_button(button, false)
			else:
				jhandi_selected.append(symbol)
				_style_button(button)
		)
		_style_button(button, false)
		grid.add_child(button)
	var dice_label := Label.new()
	dice_label.text = "Choose one or more symbols"
	dice_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	dice_label.add_theme_font_size_override("font_size", 22)
	dice_label.add_theme_color_override("font_color", GOLD)
	page.add_child(dice_label)
	var dice_row := HBoxContainer.new()
	dice_row.alignment = BoxContainer.ALIGNMENT_CENTER
	dice_row.add_theme_constant_override("separation", 8)
	page.add_child(dice_row)
	for i in range(6):
		var die := Label.new()
		die.text = "?"
		die.custom_minimum_size = Vector2(78, 78)
		die.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		die.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		die.add_theme_font_size_override("font_size", 34)
		die.add_theme_color_override("font_color", EMERALD_DARK)
		var die_style := StyleBoxFlat.new()
		die_style.bg_color = GOLD
		die_style.border_width_left = 3
		die_style.border_width_top = 3
		die_style.border_width_right = 3
		die_style.border_width_bottom = 3
		die_style.border_color = IVORY
		die_style.corner_radius_top_left = 14
		die_style.corner_radius_top_right = 14
		die_style.corner_radius_bottom_left = 14
		die_style.corner_radius_bottom_right = 14
		die.add_theme_stylebox_override("normal", die_style)
		dice_row.add_child(die)
	var roll := Button.new()
	roll.text = "ROLL SIX DICE"
	_style_button(roll)
	page.add_child(roll)
	roll.pressed.connect(func() -> void:
		if jhandi_selected.is_empty():
			_toast("Select at least one symbol"); return
		if not Wallet.place_bet(wager, "Jhandi Munda"):
			_toast("Insufficient virtual points"); return
		roll.disabled = true
		var results: Array[String] = []
		for i in range(6):
			results.append(symbols[randi_range(0, 5)])
			dice_label.text = "Rolling  •  " + " ".join(results)
			for j in range(6):
				var die_label := dice_row.get_child(j) as Label
				die_label.text = str(icons[symbols[randi_range(0, 5)]])
			await get_tree().create_timer(0.12).timeout
		var dice_text: Array[String] = []
		var matches := 0
		var payout := 0
		for symbol in results:
			dice_text.append(icons[symbol])
			if jhandi_selected.has(symbol):
				matches += 1
		for i in range(results.size()):
			(dice_row.get_child(i) as Label).text = str(icons[results[i]])
		dice_label.text = "  ".join(dice_text)
		if matches > 0:
			payout = wager * matches
			Wallet.award(payout, "Jhandi Munda win")
			dice_label.text += "\nMatches %d • Net %+d" % [matches, payout - wager]
		else:
			dice_label.text += "\nNo matching symbol • Net -%d" % wager
		Wallet.record_game("Jhandi Munda", " + ".join(jhandi_selected), wager, payout - wager)
		roll.disabled = false
	)

class RoyalBackdrop:
	extends Control

	func _ready() -> void:
		queue_redraw()

	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), EMERALD_DARK)
		var center := size / 2.0
		draw_circle(center, min(size.x, size.y) * 0.38, Color(0.08, 0.22, 0.17, 0.18))
		draw_arc(center, min(size.x, size.y) * 0.32, 0, TAU, 64, Color(GOLD.r, GOLD.g, GOLD.b, 0.06), 1)

class CardView:
	extends Control
	var card: Dictionary = {}

	func _ready() -> void:
		queue_redraw()

	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), IVORY)
		draw_rect(Rect2(Vector2(3, 3), size - Vector2(6, 6)), IVORY, false, 3)
		if card.is_empty():
			return
		var ranks := ["", "", "2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K", "A"]
		var rank: String = ranks[int(card["rank"])]
		var suit: String = str(card["suit"])
		var suit_color := Color("#9F2F32") if suit == "♥" or suit == "♦" else Color("#152823")
		draw_string(ThemeDB.fallback_font, Vector2(12, 34), rank, HORIZONTAL_ALIGNMENT_LEFT, 40, 24, suit_color)
		draw_string(ThemeDB.fallback_font, size / 2.0 - Vector2(24, 24), suit, HORIZONTAL_ALIGNMENT_CENTER, 48, 48, suit_color)

func _build_spin(page: VBoxContainer) -> void:
	var instructions := Label.new()
	instructions.text = "Choose a stake · Each sector has an equal chance · Payouts return to your balance."
	instructions.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	instructions.add_theme_color_override("font_color", IVORY)
	page.add_child(instructions)
	var wager_title := Label.new()
	wager_title.text = "SELECT YOUR STAKE"
	wager_title.add_theme_font_size_override("font_size", 16)
	wager_title.add_theme_color_override("font_color", GOLD)
	page.add_child(wager_title)
	var wager_row := _wager_row(page)
	var wheel := SpinWheelView.new()
	wheel.name = "SpinWheel"
	wheel.custom_minimum_size = Vector2(448, 448)
	wheel.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	page.add_child(wheel)
	var prize_guide := Label.new()
	prize_guide.text = "0×  ·  0×  ·  ½×  ·  ½×  ·  1×  ·  1×  ·  3×"
	prize_guide.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	prize_guide.add_theme_font_size_override("font_size", 16)
	prize_guide.add_theme_color_override("font_color", GOLD)
	page.add_child(prize_guide)
	var status := Label.new()
	status.text = "Place your stake and test your fortune."
	status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	status.add_theme_color_override("font_color", IVORY)
	page.add_child(status)
	var spin := Button.new()
	spin.text = "SPIN FOR %d" % wager
	spin.custom_minimum_size = Vector2(0, 62)
	spin.add_theme_font_size_override("font_size", 20)
	spin.pressed.connect(func() -> void:
		if wheel_busy:
			return
		var round_wager: int = wager
		if not Wallet.place_bet(round_wager, "Spin Wheel"):
			_toast("Insufficient virtual points"); return
		wheel_busy = true
		spin.disabled = true
		for wager_button in wager_row.get_children():
			(wager_button as Button).disabled = true
		var outcome: Dictionary = wheel.pick_outcome()
		wheel.spin_to(outcome["index"])
		await wheel.finished
		if not is_instance_valid(wheel) or wheel.cancelled:
			Wallet.award(round_wager, "Spin Wheel cancelled refund")
			wheel_busy = false
			return
		var payout: int = roundi(round_wager * float(outcome["multiplier"]))
		var net: int = payout - round_wager
		if payout > 0:
			Wallet.award(payout, "Spin Wheel payout")
		status.text = "%s  ·  Paid %d  ·  Net %+d" % [outcome["label"], payout, net]
		status.add_theme_color_override("font_color", GOLD if net >= 0 else Color("#F0A29A"))
		Wallet.record_game("Spin Wheel", outcome["label"], round_wager, net)
		spin.disabled = false
		for wager_button in wager_row.get_children():
			(wager_button as Button).disabled = false
		wheel_busy = false
	)
	wheel.tree_exited.connect(func() -> void: wheel_busy = false)
	for wager_button in wager_row.get_children():
		(wager_button as Button).pressed.connect(func() -> void: spin.text = "SPIN FOR %d" % wager)
	_style_button(spin)
	page.add_child(spin)

class SpinWheelView:
	extends Control
	signal finished
	var spinning := false
	var cancelled := false
	const WHEEL_COLORS: Array[Color] = [
		Color("#9C1837"), Color("#52157C"), Color("#B6233D"),
		Color("#178B88"), Color("#D56E16"), Color("#B32030"),
		Color("#4C9B36"),
	]
	var segments: Array[Dictionary] = [
		{"label": "0x", "multiplier": 0.0},
		{"label": "0x", "multiplier": 0.0},
		{"label": "0.5x", "multiplier": 0.5},
		{"label": "0.5x", "multiplier": 0.5},
		{"label": "1x", "multiplier": 1.0},
		{"label": "1x", "multiplier": 1.0},
		{"label": "3x", "multiplier": 3.0},
	]
	var rotation_angle := 0.0

	func _ready() -> void:
		rotation_angle = PI / segments.size()
		queue_redraw()

	func _exit_tree() -> void:
		cancelled = true
		if spinning:
			finished.emit()

	func pick_outcome() -> Dictionary:
		var index := randi_range(0, segments.size() - 1)
		var result: Dictionary = segments[index].duplicate()
		result["index"] = index
		return result

	func spin_to(index: int) -> void:
		spinning = true
		var segment_angle := TAU / segments.size()
		var target := TAU * 5.0 - (float(index) + 0.5) * segment_angle - fposmod(rotation_angle, TAU)
		var tween := create_tween()
		tween.set_ease(Tween.EASE_OUT)
		tween.set_trans(Tween.TRANS_CUBIC)
		tween.tween_property(self, "rotation_angle", rotation_angle + target, 3.2)
		tween.tween_callback(queue_redraw)
		tween.finished.connect(func() -> void:
			spinning = false
			queue_redraw()
			finished.emit()
		)

	func _process(_delta: float) -> void:
		if spinning:
			queue_redraw()

	func _draw() -> void:
		var center: Vector2 = size / 2.0
		var diameter: float = min(size.x, size.y) * 0.94
		var radius: float = diameter * 0.39
		var segment_angle := TAU / segments.size()
		draw_set_transform(center, rotation_angle, Vector2.ONE)
		for i in range(segments.size()):
			var start_angle := -PI / 2.0 + float(i) * segment_angle
			var points := PackedVector2Array([Vector2.ZERO])
			for point_index in range(13):
				var angle := start_angle + segment_angle * point_index / 12.0
				points.append(Vector2(cos(angle), sin(angle)) * radius)
			draw_colored_polygon(points, WHEEL_COLORS[i])
			var divider_end := Vector2(cos(start_angle), sin(start_angle)) * radius
			draw_line(Vector2.ZERO, divider_end, Color("#E6B54F"), 2.0, true)
		draw_circle(Vector2.ZERO, radius * 0.25, Color("#3B2410"))
		draw_texture_rect(SPIN_WHEEL_RIM, Rect2(Vector2(-diameter * 0.5, -diameter * 0.5), Vector2(diameter, diameter)), false)
		draw_texture_rect(SPIN_WHEEL_HUB, Rect2(Vector2(-diameter * 0.15, -diameter * 0.15), Vector2(diameter * 0.3, diameter * 0.3)), false)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		for i in range(segments.size()):
			var mid := rotation_angle - PI / 2.0 + (float(i) + 0.5) * segment_angle
			var text_pos: Vector2 = center + Vector2(cos(mid), sin(mid)) * radius * 0.66
			var label := str(segments[i]["label"])
			draw_string_outline(ThemeDB.fallback_font, text_pos + Vector2(-34, 7), label, HORIZONTAL_ALIGNMENT_CENTER, 68, 19, 4, Color("#29160A"))
			draw_string(ThemeDB.fallback_font, text_pos + Vector2(-34, 7), label, HORIZONTAL_ALIGNMENT_CENTER, 68, 19, Color("#FFF4C8"))
		var pointer_tip := center + Vector2(0, -radius + 14)
		var pointer_base_y := center.y - radius - 30
		var pointer := PackedVector2Array([
			pointer_tip,
			Vector2(center.x - 25, pointer_base_y),
			Vector2(center.x + 25, pointer_base_y),
		])
		draw_colored_polygon(pointer, Color("#5A190E"))
		var pointer_inner := PackedVector2Array([
			pointer_tip + Vector2(0, -2),
			Vector2(center.x - 19, pointer_base_y + 4),
			Vector2(center.x + 19, pointer_base_y + 4),
		])
		draw_colored_polygon(pointer_inner, Color("#E9B94F"))
