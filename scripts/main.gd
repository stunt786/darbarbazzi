extends Control

const EMERALD := Color("#12382D")
const EMERALD_DARK := Color("#09251E")
const GOLD := Color("#DDBB72")
const IVORY := Color("#FFF8E8")
const SURFACE := Color("#173F34")
const MUTED_RED := Color("#A84C45")

var content: VBoxContainer
var header: HBoxContainer
var balance_label: Label
var game_content: Control
var wager: int = 100
var selected_game := ""
var wheel_busy := false
var jhandi_selected: Array[String] = []

func _ready() -> void:
	_build_theme()
	Wallet.balance_changed.connect(_on_balance_changed)
	var backdrop := RoyalBackdrop.new()
	backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	backdrop.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(backdrop)
	move_child(backdrop, 0)
	_build_shell()
	show_home()

func _build_theme() -> void:
	var bg := StyleBoxFlat.new()
	bg.bg_color = EMERALD_DARK
	add_theme_stylebox_override("panel", bg)
	var sb := StyleBoxFlat.new()
	sb.bg_color = SURFACE
	sb.border_width_left = 2
	sb.border_width_top = 2
	sb.border_width_right = 2
	sb.border_width_bottom = 2
	sb.border_color = GOLD
	sb.corner_radius_top_left = 14
	sb.corner_radius_top_right = 14
	sb.corner_radius_bottom_left = 14
	sb.corner_radius_bottom_right = 14
	theme = Theme.new()
	theme.set_stylebox("panel", "Panel", sb)

func _build_shell() -> void:
	var root := VBoxContainer.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.add_theme_constant_override("separation", 0)
	add_child(root)

	header = HBoxContainer.new()
	header.custom_minimum_size.y = 82
	header.add_theme_constant_override("separation", 12)
	var header_bg := PanelContainer.new()
	header_bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var hdr_style := StyleBoxFlat.new()
	hdr_style.bg_color = EMERALD
	hdr_style.border_width_bottom = 2
	hdr_style.border_color = GOLD
	header_bg.add_theme_stylebox_override("panel", hdr_style)
	header_bg.add_child(header)
	root.add_child(header_bg)
	var header_margin := MarginContainer.new()
	header_margin.add_theme_constant_override("margin_left", 18)
	header_margin.add_theme_constant_override("margin_right", 18)
	header_margin.add_theme_constant_override("margin_top", 12)
	header_margin.add_theme_constant_override("margin_bottom", 8)
	header_bg.remove_child(header)
	header_margin.add_child(header)
	header_bg.add_child(header_margin)

	var avatar := Label.new()
	avatar.text = "M"
	avatar.custom_minimum_size = Vector2(50, 50)
	avatar.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	avatar.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	avatar.add_theme_font_size_override("font_size", 21)
	avatar.add_theme_color_override("font_color", EMERALD_DARK)
	var avatar_style := StyleBoxFlat.new()
	avatar_style.bg_color = GOLD
	avatar_style.corner_radius_top_left = 25
	avatar_style.corner_radius_top_right = 25
	avatar_style.corner_radius_bottom_left = 25
	avatar_style.corner_radius_bottom_right = 25
	avatar.add_theme_stylebox_override("normal", avatar_style)
	header.add_child(avatar)

	var title := Label.new()
	title.text = "RANGMANCH"
	title.add_theme_font_size_override("font_size", 24)
	title.add_theme_color_override("font_color", GOLD)
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(title)

	balance_label = Label.new()
	balance_label.text = "◆ %d" % Wallet.balance
	balance_label.add_theme_font_size_override("font_size", 20)
	balance_label.add_theme_color_override("font_color", IVORY)
	header.add_child(balance_label)

	game_content = Control.new()
	game_content.size_flags_vertical = Control.SIZE_EXPAND_FILL
	root.add_child(game_content)

	var nav := HBoxContainer.new()
	nav.custom_minimum_size.y = 86
	nav.add_theme_constant_override("separation", 2)
	for item in [["HOME", "home"], ["GAMES", "games"], ["WALLET", "wallet"], ["PROFILE", "profile"]]:
		var button := Button.new()
		button.text = item[0]
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.pressed.connect(func() -> void:
			if item[1] == "home":
				show_home()
			elif item[1] == "games":
				show_games()
			elif item[1] == "wallet":
				show_wallet()
			else:
				show_profile()
		)
		_style_button(button, false)
		nav.add_child(button)
	root.add_child(nav)

func _on_balance_changed(_value: int) -> void:
	if is_instance_valid(balance_label):
		balance_label.text = "◆ %d" % Wallet.balance

func _clear_content() -> void:
	for child in game_content.get_children():
		child.queue_free()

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
	panel.add_theme_stylebox_override("panel", theme.get_stylebox("panel", "Panel"))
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
	button.add_theme_stylebox_override("hover", normal)
	button.add_theme_color_override("font_color", EMERALD_DARK if primary else IVORY)
	button.add_theme_font_size_override("font_size", 16)
	button.custom_minimum_size.y = 54

func show_home() -> void:
	selected_game = ""
	_clear_content()
	var page := _make_page("Royal Lobby")
	var reward := _panel()
	var reward_box := HBoxContainer.new()
	reward_box.add_theme_constant_override("separation", 12)
	reward.add_child(reward_box)
	var reward_text := Label.new()
	reward_text.text = "Daily Darbar Reward\nClaim 200 virtual points"
	reward_text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	reward_text.add_theme_color_override("font_color", IVORY)
	reward_box.add_child(reward_text)
	var claim := Button.new()
	claim.text = "CLAIM"
	claim.custom_minimum_size = Vector2(120, 54)
	claim.pressed.connect(_claim_reward)
	_style_button(claim)
	reward_box.add_child(claim)
	page.add_child(reward)

	var featured := Label.new()
	featured.text = "FEATURED TABLES"
	featured.add_theme_font_size_override("font_size", 19)
	featured.add_theme_color_override("font_color", GOLD)
	page.add_child(featured)

	for game in [["Spin Wheel", "Fortune & fate", "SPIN"], ["Teen Patti", "Three-card royal table", "PATTI"], ["Andar Bahar", "Classic dealer duel", "DARBAR"], ["Jhandi Munda", "Six dice, one symbol", "DICE"]]:
		var card := _game_card(game[0], game[1], game[2])
		page.add_child(card)

func _claim_reward() -> void:
	if Wallet.daily_reward():
		_toast("Reward claimed: +200")
	else:
		_toast("Today's reward is already claimed")

func _game_card(name: String, description: String, icon: String) -> PanelContainer:
	var panel := _panel()
	panel.custom_minimum_size.y = 138
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 14)
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	panel.add_child(row)
	var emblem := Label.new()
	emblem.text = icon
	emblem.custom_minimum_size = Vector2(92, 92)
	emblem.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	emblem.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	emblem.add_theme_font_size_override("font_size", 19)
	emblem.add_theme_color_override("font_color", GOLD)
	var emblem_style := StyleBoxFlat.new()
	emblem_style.bg_color = EMERALD_DARK
	emblem_style.border_width_left = 2
	emblem_style.border_width_top = 2
	emblem_style.border_width_right = 2
	emblem_style.border_width_bottom = 2
	emblem_style.border_color = GOLD
	emblem_style.corner_radius_top_left = 46
	emblem_style.corner_radius_top_right = 46
	emblem_style.corner_radius_bottom_left = 46
	emblem_style.corner_radius_bottom_right = 46
	emblem.add_theme_stylebox_override("normal", emblem_style)
	row.add_child(emblem)
	var text_box := VBoxContainer.new()
	text_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var title := Label.new()
	title.text = name
	title.add_theme_font_size_override("font_size", 21)
	title.add_theme_color_override("font_color", IVORY)
	var desc := Label.new()
	desc.text = description + "\nMin. bet: 50"
	desc.add_theme_color_override("font_color", GOLD)
	text_box.add_child(title)
	text_box.add_child(desc)
	row.add_child(text_box)
	var play := Button.new()
	play.text = "PLAY"
	play.custom_minimum_size = Vector2(96, 54)
	play.pressed.connect(func() -> void: open_game(name))
	_style_button(play)
	row.add_child(play)
	return panel

func show_games() -> void:
	show_home()

func show_wallet() -> void:
	_clear_content()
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
	_clear_content()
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
	_clear_content()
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
		button.pressed.connect(func() -> void: wager = amount)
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
	var grid := GridContainer.new()
	grid.columns = 3
	page.add_child(grid)
	jhandi_selected.clear()
	for symbol in symbols:
		var button := Button.new()
		button.text = "%s\n%s" % [icons[symbol], symbol]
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
		var glow := Color("#1A4A3B")
		for i in range(14):
			var y := float(i) * size.y / 13.0
			draw_line(Vector2(0, y), Vector2(size.x, y), glow, 1)
		var center := size / 2.0
		draw_circle(center, min(size.x, size.y) * 0.36, Color(0.11, 0.28, 0.23, 0.32))
		draw_arc(center, min(size.x, size.y) * 0.30, 0, TAU, 48, GOLD, 2)
		for i in range(10):
			var angle := TAU * i / 10.0
			var p1: Vector2 = center + Vector2(cos(angle), sin(angle)) * min(size.x, size.y) * 0.30
			var p2: Vector2 = center + Vector2(cos(angle), sin(angle)) * min(size.x, size.y) * 0.34
			draw_line(p1, p2, Color(GOLD.r, GOLD.g, GOLD.b, 0.45), 2)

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
	var wheel := SpinWheelView.new()
	wheel.custom_minimum_size = Vector2(500, 500)
	wheel.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	page.add_child(wheel)
	_wager_row(page)
	var status := Label.new()
	status.text = "Bet 100 • Net = wager × multiplier - wager"
	status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	status.add_theme_color_override("font_color", IVORY)
	page.add_child(status)
	var spin := Button.new()
	spin.text = "SPIN"
	spin.pressed.connect(func() -> void:
		if wheel_busy:
			return
		if not Wallet.place_bet(wager, "Spin Wheel"):
			_toast("Insufficient virtual points"); return
		wheel_busy = true
		spin.disabled = true
		var outcome: Dictionary = wheel.pick_outcome()
		wheel.spin_to(outcome["index"])
		await wheel.finished
		var payout: int = 0
		if str(outcome["label"]) == "0.5x":
			payout = int(wager * 0.5)
		else:
			payout = wager * int(outcome["multiplier"])
		var net: int = payout - wager
		if net > 0:
			Wallet.award(net, "Spin Wheel win")
		status.text = "%s • Net %+d" % [outcome["label"], net]
		Wallet.record_game("Spin Wheel", outcome["label"], wager, net)
		spin.disabled = false
		wheel_busy = false
	)
	_style_button(spin)
	page.add_child(spin)

class SpinWheelView:
	extends Control
	signal finished
	var spinning := false
	var segments: Array[Dictionary] = [
		{"label": "0x", "multiplier": 0, "weight": 12},
		{"label": "0.5x", "multiplier": 0, "weight": 12},
		{"label": "1x", "multiplier": 1, "weight": 20},
		{"label": "2x", "multiplier": 2, "weight": 18},
		{"label": "3x", "multiplier": 3, "weight": 12},
		{"label": "5x", "multiplier": 5, "weight": 8},
		{"label": "BONUS", "multiplier": 10, "weight": 3},
	]
	var rotation_angle := 0.0

	func _ready() -> void:
		queue_redraw()

	func pick_outcome() -> Dictionary:
		var total := 0
		for segment in segments:
			total += int(segment["weight"])
		var roll := randi_range(1, total)
		var cumulative := 0
		for i in range(segments.size()):
			cumulative += int(segments[i]["weight"])
			if roll <= cumulative:
				var result: Dictionary = segments[i].duplicate()
				result["index"] = i
				if str(result["label"]) == "0.5x":
					result["multiplier"] = 0
				return result
		var fallback: Dictionary = segments[0].duplicate()
		fallback["index"] = 0
		return fallback

	func spin_to(index: int) -> void:
		spinning = true
		var segment_angle := TAU / segments.size()
		var target := TAU * 5.0 + (PI / 2.0 - (index + 0.5) * segment_angle) - fmod(rotation_angle, TAU)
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
		var radius: float = min(size.x, size.y) * 0.42
		draw_circle(center, radius + 18, GOLD)
		draw_circle(center, radius + 11, EMERALD_DARK)
		var segment_angle := TAU / segments.size()
		for i in range(segments.size()):
			var a0 := rotation_angle + i * segment_angle
			var points := PackedVector2Array()
			points.append(center)
			for j in range(18):
				var a := a0 + segment_angle * j / 17.0
				points.append(center + Vector2(cos(a), sin(a)) * radius)
			var segment_color := EMERALD if i % 2 == 0 else Color("#1E5A48")
			draw_colored_polygon(points, segment_color)
			draw_line(center, center + Vector2(cos(a0), sin(a0)) * radius, GOLD, 2)
			var mid := a0 + segment_angle * 0.5
			var text_pos: Vector2 = center + Vector2(cos(mid), sin(mid)) * radius * 0.68
			draw_string(ThemeDB.fallback_font, text_pos - Vector2(28, 8), str(segments[i]["label"]), HORIZONTAL_ALIGNMENT_CENTER, 56, 20, IVORY)
		draw_circle(center, radius * 0.12, GOLD)
		var pointer := PackedVector2Array([center + Vector2(0, -radius - 30), center + Vector2(-20, -radius - 4), center + Vector2(20, -radius - 4)])
		draw_colored_polygon(pointer, MUTED_RED)
