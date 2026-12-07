extends Control

# Frasco de seleção Agitar
@onready var botao_mel = $Frascos/Mel/ButtonMel
@onready var botao_agua = $Frascos/Agua/ButtonAgua
@onready var botao_oleo = $Frascos/Oleo/ButtonOleo
@onready var botao_alcool = $Frascos/Alcool/ButtonAlcool

@onready var mistura_mel = $Mistura/FrascoAgitar/Mel
@onready var mistura_agua = $Mistura/FrascoAgitar/Agua
@onready var mistura_oleo = $Mistura/FrascoAgitar/Oleo
@onready var mistura_alcool = $Mistura/FrascoAgitar/Alcool

@onready var botao_adicionar = $Reação/Adicionar/ButtonAdicionar
@onready var solubilidade = $Reação/Agitar/Solubilidade
@onready var densidade = $Reação/Adicionar/Densidade

@onready var area_agitar = $Reação/Agitar
@onready var area_adicionar = $Reação/Adicionar

@onready var botao_agitar = $Reação/Agitar/ButtonAgitar

# Frasco de seleção Adicionar
@onready var mistura2_mel = $Mistura/FrascoAdicionar/Mel
@onready var mistura2_agua = $Mistura/FrascoAdicionar/Agua
@onready var mistura2_oleo = $Mistura/FrascoAdicionar/Oleo
@onready var mistura2_alcool = $Mistura/FrascoAdicionar/Alcool

# EnunciadoQuestão
@onready var questao = $Questao
@onready var enunciado = $Questao/Enunciado
@onready var feedback = $Questao/Feedback

@onready var alternativa_a = $Questao/Alternativas/AlternativaA
@onready var alternativa_b = $Questao/Alternativas/AlternativaB
@onready var alternativa_c = $Questao/Alternativas/AlternativaC
@onready var alternativa_d = $Questao/Alternativas/AlternativaD
@onready var alternativa_e = $Questao/Alternativas/AlternativaE
@onready var botao_voltar = $BotaoVoltar

var selecao_completa: bool = false
var experimento_agitado: bool = false

var selecao_completa2: bool = false
var experimento_adicionado: bool = false

var questao_concluida: bool = false

func _ready() -> void:
	# Frasco Agitar
	botao_voltar.pressed.connect(_voltar)
	botao_agitar.pressed.connect(_agitar)
	botao_mel.pressed.connect(_selecionar_mel)
	botao_agua.pressed.connect(_selecionar_agua)
	botao_oleo.pressed.connect(_selecionar_oleo)
	botao_alcool.pressed.connect(_selecionar_alcool)
	_inicializar_experimento()
	# Frasco Adicionar 
	botao_adicionar.pressed.connect(_adicionar)
	
	# Conexão das alternaticvas 
	alternativa_a.pressed.connect(func(): _verificar_resposta("A"))
	alternativa_b.pressed.connect(func(): _verificar_resposta("B"))
	alternativa_c.pressed.connect(func(): _verificar_resposta("C"))
	alternativa_d.pressed.connect(func(): _verificar_resposta("D"))
	alternativa_e.pressed.connect(func(): _verificar_resposta("E"))
	
	_configurar_questao()
func _agitar() -> void:

	if not selecao_completa or experimento_agitado:
		return

	experimento_agitado = true

	botao_agitar.hide()
	solubilidade.show()

	# Libera novamente os frascos de origem.
	botao_mel.disabled = false
	botao_agua.disabled = false
	botao_oleo.disabled = false
	botao_alcool.disabled = false

	print("Primeiro experimento concluído!")
	
func _adicionar() -> void:

	if not selecao_completa2 or experimento_adicionado:
		return

	experimento_adicionado = true

	botao_adicionar.hide()
	densidade.show()

	questao.show()

	print("Segundo experimento concluído!")
	
func _inicializar_experimento() -> void:

# Frasco Agitar
	mistura_mel.hide()
	mistura_agua.hide()
	mistura_oleo.hide()
	mistura_alcool.hide()

	botao_mel.disabled = false
	botao_agua.disabled = false
	botao_oleo.disabled = false
	botao_alcool.disabled = false

	botao_agitar.hide()
	botao_adicionar.hide()

	solubilidade.hide()
	densidade.hide()

	selecao_completa = false
	experimento_agitado = false
	
# Frasco Adicionar 
	mistura2_mel.hide()
	mistura2_agua.hide()
	mistura2_oleo.hide()
	mistura2_alcool.hide()

	selecao_completa2 = false
	experimento_adicionado = false
	
	questao_concluida = false

	
# Questão
	questao.hide()
	feedback.hide()
	
# Alternativas
	questao_concluida = false
	alternativa_a.disabled = false
	alternativa_b.disabled = false
	alternativa_c.disabled = false
	alternativa_d.disabled = false
	alternativa_e.disabled = false
	
func _verificar_selecao_completa() -> void:

	selecao_completa = (
		mistura_mel.visible
		and mistura_agua.visible
		and mistura_oleo.visible
		and mistura_alcool.visible
	)

	botao_agitar.visible = selecao_completa
	
func _verificar_selecao() -> void:

	if experimento_agitado:
		_verificar_selecao_completa2()
	else:
		_verificar_selecao_completa()

func _selecionar_mel() -> void:

	if experimento_agitado:
		mistura2_mel.show()
	else:
		mistura_mel.show()

	botao_mel.disabled = true
	_verificar_selecao()


func _selecionar_agua() -> void:

	if experimento_agitado:
		mistura2_agua.show()
	else:
		mistura_agua.show()

	botao_agua.disabled = true
	_verificar_selecao()


func _selecionar_oleo() -> void:

	if experimento_agitado:
		mistura2_oleo.show()
	else:
		mistura_oleo.show()

	botao_oleo.disabled = true
	_verificar_selecao()


func _selecionar_alcool() -> void:

	if experimento_agitado:
		mistura2_alcool.show()
	else:
		mistura_alcool.show()

	botao_alcool.disabled = true
	_verificar_selecao()
	
func _verificar_selecao_completa2() -> void:

	selecao_completa2 = (
		mistura2_mel.visible
		and mistura2_agua.visible
		and mistura2_oleo.visible
		and mistura2_alcool.visible
	)

	botao_adicionar.visible = selecao_completa2
	
func _verificar_resposta(resposta: String) -> void:

	if questao_concluida:
		return

	if resposta == "A":

		# Registra a conclusão no BancoMaterias.
		var registrada = BancoMaterias.concluir_atividade(
			"quimica",
			DadosOperador.conteudo,
			"experimento_misturas"
		)

		if not registrada:
			feedback.text = "Resposta correta, mas não foi possível\nregistrar a conclusão da atividade."
			feedback.show()

			print("ERRO: atividade não registrada no BancoMaterias.")
			return

		questao_concluida = true

		feedback.text = "Correto! Você identificou as propriedades\nenvolvidas nos experimentos."
		feedback.show()

		alternativa_a.disabled = true
		alternativa_b.disabled = true
		alternativa_c.disabled = true
		alternativa_d.disabled = true
		alternativa_e.disabled = true

		print("Atividade experimento_misturas concluída!")

	else:
		feedback.text = "Resposta incorreta.\nAnalise novamente os fenômenos observados."
		feedback.show()
		
		
func _configurar_questao() -> void:

	enunciado.text = """Para verificar o comportamento de diferentes líquidos, foram realizados dois experimentos utilizando mel, água, óleo e álcool etílico, em volumes iguais.

No primeiro experimento, os líquidos foram misturados e agitados.\nApós um período de repouso, observou-se a formação de duas fases.

No segundo experimento, os líquidos foram adicionados lentamente, sem agitação,\n observando-se a formação de quatro fases.

Os fenômenos observados nos dois experimentos estão relacionados, respectivamente, às propriedades:"""

	alternativa_a.text = "A) Solubilidade e densidade."
	alternativa_b.text = "B) Densidade e viscosidade."
	alternativa_c.text = "C) Viscosidade e solubilidade."
	alternativa_d.text = "D) Miscibilidade e viscosidade."
	alternativa_e.text = "E) Solubilidade e miscibilidade."
func _voltar():
	botao_voltar.disabled = true

	get_tree().change_scene_to_file(
		"res://Cenas/cenas de quimica/sala_de_quimica.tscn"
		
	)
