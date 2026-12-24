extends Node
@export var target_buttons: Array[Button]	
const monster = preload("res://Asset/Picture/icon.svg")
const spearman = preload("res://Asset/Picture/icon.svg")
const cavalry = preload("res://Asset/Picture/icon.svg")
const archer = preload("res://Asset/Picture/icon.svg")

var finish_command=false
var day=1
var max_day=30
var money=1000
var money_per_day=1
var lighthouse_progress=0
var lighthouse_build_time=10
var number =["城牆","瞭望塔","肥料","增加農田數","水圳","軍營","長槍兵","騎兵","弓箭手","升級防具","升級武器","升級回復"]
var price:Dictionary={"城牆":100,"瞭望塔":100,"肥料":100,"增加農田數":100,"水圳":100,"軍營":100,"長槍兵":100,"騎兵":100,"弓箭手":100,"升級防具":100,"升級武器":100,"升級回復":100}
var level:Dictionary={"城牆":0,"瞭望塔":0,"肥料":0,"增加農田數":0,"水圳":0,"軍營":0,"長槍兵":0,"騎兵":0,"弓箭手":0,"升級防具":0,"升級武器":0,"升級回復":0}
var money_plus:Dictionary={"城牆":1,"瞭望塔":1,"肥料":1,"增加農田數":1,"水圳":1,"軍營":1,"長槍兵":1,"騎兵":1,"弓箭手":1,"升級防具":1,"升級武器":1,"升級回復":1}
#戰鬥系統
var unit_list: Dictionary #所有單位
var player_phase:bool = true

func _ready() -> void:
	%左側資訊欄.visible=false
	%右側命令選單.visible=false
	%網格.visible=false
	%開始按鈕.visible=true
	%故事.visible=true
	%選單背景.visible=false
	%關閉.visible=false
	update()
	for btn in target_buttons:
		btn.pressed.connect(_on_button_pressed.bind(btn.name))

func _process(delta: float) -> void:
	pass

func _on_開始按鈕_pressed() -> void:
	%左側資訊欄.visible=true
	%網格.visible=true
	%開始按鈕.visible=false
	%故事.visible=false

func _on_下一回合按鈕_pressed() -> void:
	if finish_command==false:
		%選單背景.visible=false
		%關閉.visible=false
		computer_phase()
		%左側資訊欄.visible=true
		day+=1
		money+=money_per_day
		update()
		
func computer_phase() -> void:
	%左側資訊欄.visible=false
	
func update()->void:
	%日期.text="日期:1/"+str(day)
	%資源數量顯示.text="金錢:"+str(money)+"(+"+str(money_per_day)+")"
	%剩餘天數.text="剩餘天數:"+str(max_day-day)
	for i in 12:
		get_node("%"+str(number[i])).text=str(number[i])+"\n"+"$"+str(price[number[i]])
	for i in 12:
		get_node("%"+str(number[i])+"等級").text="目前等級:"+str(level[number[i]])

func generate_soldier(id: String , grid_pos: Vector2i , picture: CompressedTexture2D) -> void:
	var sprite = Sprite2D.new()
	sprite.texture = picture
	grid_pos=change_local_to_global(grid_pos)
	sprite.position = grid_pos
	add_child(sprite)
	unit_list[id] = sprite

func change_local_to_global(local_pos:Vector2) -> Vector2:
	var global_pos:Vector2
	global_pos=%網格.to_global(%網格.map_to_local(local_pos))
	return(global_pos)

func _on_科技升級按鈕_pressed() -> void:
	%選單背景.visible=true
	%關閉.visible=true
	%軍事.visible=false
	%科技.visible=true

func _on_軍事升級按鈕_pressed() -> void:
	%選單背景.visible=true
	%關閉.visible=true
	%軍事.visible=true
	%科技.visible=false

func _on_關閉_pressed() -> void:
	%選單背景.visible=false
	%關閉.visible=false
	%右側命令選單.visible=false
	
func _on_button_pressed(btn_name: String):
	change(btn_name)
func change(A:String):
	if money>=price[A]:
		money-=price[A]
		price[A]=int(price[A]*1.5)
		level[A]+=1
		money_per_day+=money_plus[A]
		update()
