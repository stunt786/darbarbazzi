@tool
class_name GameCard
extends PanelContainer

signal play_requested(game_name: String)

@export var game_name := "Spin Wheel"
@export var description := "Try your luck!"
@export var artwork: Texture2D

@onready var cover: TextureRect = $Margin/CardContent/Cover
@onready var title_label: Label = $Margin/CardContent/Title
@onready var description_label: Label = $Margin/CardContent/Description
@onready var play_button: Button = $Margin/CardContent/PlayButton

func _ready() -> void:
	_refresh()
	if not Engine.is_editor_hint():
		play_button.pressed.connect(func() -> void: play_requested.emit(game_name))

func set_artwork(texture: Texture2D) -> void:
	artwork = texture
	_refresh()

func _refresh() -> void:
	if not is_node_ready():
		return
	cover.texture = artwork
	title_label.text = game_name
	description_label.text = description
