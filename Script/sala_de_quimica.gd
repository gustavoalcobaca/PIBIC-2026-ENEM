
extends Control

# ==================================================
# REFERÊNCIAS
# ==================================================

@onready var botao_voltar = $BotaoVoltar
@onready var botao_frasco = $Botao_frasco
@onready var luz = $Botao_frasco/PointLight2D


func _ready() -> void:

	botao_voltar.pressed.connect(_voltar)
	botao_frasco.pressed.connect(_abrir_puzzle_quimica)

	_atualizar_atividades()


# ==================================================
# CONTROLE DE ATIVIDADES
# ==================================================

func _atualizar_atividades() -> void:

	var ano_selecionado: String = DadosOperador.conteudo

	# Consulta as atividades de Química da série selecionada.
	var dados_ano: Dictionary = BancoMaterias.quimica.get(
		ano_selecionado,
		{}
	)

	var atividades: Dictionary = dados_ano.get(
		"atividades",
		{}
	)

	# Verifica se o experimento de misturas está cadastrado.
	var experimento: Dictionary = atividades.get(
		"experimento_misturas",
		{}
	)

	var disponivel: bool = experimento.get(
		"disponivel",
		false
	)

	# Controla a visibilidade do botão.
	botao_frasco.visible = disponivel
	


# ==================================================
# BOTÃO VOLTAR
# ==================================================

func _voltar() -> void:

	botao_voltar.disabled = true

	get_tree().change_scene_to_file(
		"res://Cenas/computador.tscn"
	)

# ==================================================
# ABRIR EXPERIMENTO
# ==================================================

func _abrir_puzzle_quimica() -> void:

	# Confere novamente antes de permitir o acesso.
	_atualizar_atividades()

	if not botao_frasco.visible:
		return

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
