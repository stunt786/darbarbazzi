extends Node

signal balance_changed(new_balance: int)

const SAVE_PATH := "user://rangmanch_save.json"

var balance: int = 2500
var transactions: Array[Dictionary] = []
var history: Array[Dictionary] = []
var stats: Dictionary = {
	"games_played": 0,
	"wins": 0,
	"losses": 0,
	"points_earned": 0,
	"points_spent": 0,
}
var last_reward: String = ""

func _ready() -> void:
	load_data()
	balance_changed.emit(balance)

func can_afford(amount: int) -> bool:
	return amount > 0 and balance >= amount

func place_bet(amount: int, description: String) -> bool:
	if not can_afford(amount):
		return false
	balance -= amount
	stats["points_spent"] += amount
	_add_transaction(-amount, description)
	save_data()
	balance_changed.emit(balance)
	return true

func award(amount: int, description: String) -> void:
	if amount <= 0:
		return
	balance += amount
	stats["points_earned"] += amount
	_add_transaction(amount, description)
	save_data()
	balance_changed.emit(balance)

func record_game(game_name: String, prediction: String, wager: int, net_change: int) -> void:
	stats["games_played"] += 1
	if net_change > 0:
		stats["wins"] += 1
	elif net_change < 0:
		stats["losses"] += 1
	history.insert(0, {
		"game": game_name,
		"prediction": prediction,
		"wager": wager,
		"net": net_change,
		"balance": balance,
		"timestamp": Time.get_datetime_string_from_system(true),
	})
	history = history.slice(0, 50)
	save_data()

func daily_reward() -> bool:
	var date_key: String = Time.get_date_string_from_system()
	if last_reward == date_key:
		return false
	last_reward = date_key
	award(200, "Daily reward")
	save_data()
	return true

func reset_progress() -> void:
	balance = 2500
	transactions.clear()
	history.clear()
	last_reward = ""
	stats = {"games_played": 0, "wins": 0, "losses": 0, "points_earned": 0, "points_spent": 0}
	save_data()
	balance_changed.emit(balance)

func _add_transaction(amount: int, description: String) -> void:
	transactions.insert(0, {
		"amount": amount,
		"description": description,
		"timestamp": Time.get_datetime_string_from_system(true),
	})
	transactions = transactions.slice(0, 100)

func save_data() -> void:
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify({
			"version": 1,
			"balance": balance,
			"transactions": transactions,
			"history": history,
			"stats": stats,
			"last_reward": last_reward,
		}))

func load_data() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if not file:
		return
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	if typeof(parsed) != TYPE_DICTIONARY:
		return
	var data: Dictionary = parsed
	balance = int(data.get("balance", 2500))
	transactions.clear()
	var saved_transactions: Variant = data.get("transactions", [])
	if typeof(saved_transactions) == TYPE_ARRAY:
		for entry in saved_transactions:
			if typeof(entry) == TYPE_DICTIONARY:
				transactions.append(entry)
	history.clear()
	var saved_history: Variant = data.get("history", [])
	if typeof(saved_history) == TYPE_ARRAY:
		for entry in saved_history:
			if typeof(entry) == TYPE_DICTIONARY:
				history.append(entry)
	stats = data.get("stats", stats)
	last_reward = str(data.get("last_reward", ""))
