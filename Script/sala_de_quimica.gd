
extends Control

# ==================================================
# REFERÊNCIAS
# ==================================================

@onready var botao_voltar = $BotaoVoltar
@onready var botao_frasco = $Botao_frasco
@onready var luz = $Botao_frasco/PointLight2D


func _ready() -> void:

	# Botão voltar
	botao_voltar.pressed.connect(_voltar)

	# Botão química
	botao_frasco.pressed.connect(_puzzles_quimica)

	# Iluminação
	botao_frasco.mouse_entered.connect(_on_puzzlesquimica_mouse_entered)
	botao_frasco.mouse_exited.connect(_on_puzzlesquimica_mouse_exited)

	luz.energy = 0.0


# ==================================================
# BOTÃO VOLTAR
# ==================================================

func _voltar() -> void:

	botao_voltar.disabled = true

	get_tree().change_scene_to_file("res://Cenas/computador.tscn")


# ==================================================
# BOTÃO QUÍMICA
# ==================================================

func _puzzles_quimica() -> void:

	get_tree().change_scene_to_file(
		"res://Cenas/cenas de quimica/PuzzleDeQuimica.tscn"
	)


# ==================================================
# ILUMINAÇÃO
# ==================================================

func _on_puzzlesquimica_mouse_entered() -> void:

	luz.energy = 1.0


func _on_puzzlesquimica_mouse_exited() -> void:

	luz.energy = 0.0
