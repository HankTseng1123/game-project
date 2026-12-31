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
var lighthouse_build_time=3
var upgrade_number =["城牆","瞭望塔","肥料","增加農田數","水圳","軍營","升級防具","升級武器","升級回復"]
var upgrade_price:Dictionary={"城牆":100,"瞭望塔":100,"肥料":100,"增加農田數":100,"水圳":100,"軍營":100,"升級防具":100,"升級武器":100,"升級回復":100}
var upgrade_level:Dictionary={"城牆":0,"瞭望塔":0,"肥料":0,"增加農田數":0,"水圳":0,"軍營":0,"升級防具":0,"升級武器":0,"升級回復":0}
var soldier_number =["長槍兵","騎兵","弓箭手"]
var soldier_price:Dictionary ={"長槍兵":100,"騎兵":100,"弓箭手":100}
var soldier_amount:Dictionary ={"長槍兵":0,"騎兵":0,"弓箭手":0}
var money_plus:Dictionary={"城牆":1,"瞭望塔":1,"肥料":1,"增加農田數":1,"水圳":1,"軍營":1,"升級防具":1,"升級武器":1,"升級回復":1}
#新聞
var news:Array=["無新聞","暴風雨"+"\n"+"燈塔建造停一天，降低接下來三天農作產值","強風"+"\n"+"燈塔建造暫停一天","滿月"+"\n"+"怪物當回合無法行動","城主誕辰紀念日"+"\n"+"全城放假一天，燈塔暫停建造一天，當日農產值為0","豐收日"+"\n"+"當日產值提升為兩倍"]
var news_number:int =5
#戰鬥系統
var unit_list: Dictionary #所有單位
var player_phase:bool = true
var unit_serial_number:int= 0 #所有單位編號變數
var all_enemy_serial_number:Array = [] #把unit_serial_number中是enemy的編號存進陣列
var all_soldier_serial_number:Array
var allow_buy_soldier:bool=false
var chosen_soldier#選擇士兵的圖片
var chosen_soldier_name:String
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
		computer_phase()
		%左側資訊欄.visible=true
		day+=1
		money+=money_per_day
		%建造進度條.value+=float(100.0/lighthouse_build_time)
		news_number=randi_range(0,5)
		update()
func computer_phase() -> void:
	%左側資訊欄.visible=false
	
func update()->void:
	%日期.text="日期:1/"+str(day)
	%資源數量顯示.text="金錢:"+str(money)+"(+"+str(money_per_day)+")"
	%剩餘天數.text="剩餘天數:"+str(max_day-day)
	%新聞內容.text=news[news_number]
	for i in 9:
		get_node("%"+str(upgrade_number[i])).text=str(upgrade_number[i])+"\n"+"$"+str(upgrade_price[upgrade_number[i]])
	for i in 3:
		get_node("%"+str(soldier_number[i])).text=str(soldier_number[i])+"\n"+"$"+str(soldier_price[soldier_number[i]])
	for i in 9:
		get_node("%"+str(upgrade_number[i])+"等級").text="目前等級:"+str(upgrade_level[upgrade_number[i]])
	for i in 3:
		get_node("%"+str(soldier_number[i])+"等級").text="士兵數量:"+str(soldier_amount[soldier_number[i]])
	
func generate_soldier(id: int , grid_pos: Vector2i , picture: CompressedTexture2D) -> void:
	var sprite = Sprite2D.new()
	sprite.texture = picture
	grid_pos=change_local_to_global(grid_pos)
	sprite.position = grid_pos
	add_child(sprite)
	unit_list[id] = sprite
func generate_enemy() -> void:
	var boundry_pos:Array = [Vector2i(0,0), Vector2i(1,0), Vector2i(2,0), Vector2i(3,0), Vector2i(4,0), Vector2i(5,0), Vector2i(6,0), Vector2i(7,0),
		Vector2i(7,1), Vector2i(7,2), Vector2i(7,3), Vector2i(7,4), Vector2i(7,5), Vector2i(7,6),
		Vector2i(7,7), Vector2i(6,7), Vector2i(5,7), Vector2i(4,7), Vector2i(3,7), Vector2i(2,7), Vector2i(1,7), Vector2i(0,7),
		Vector2i(0,6), Vector2i(0,5), Vector2i(0,4), Vector2i(0,3), Vector2i(0,2), Vector2i(0,1)]
	var pos = boundry_pos.pick_random()
	generate_soldier(unit_serial_number,pos,monster)
	all_enemy_serial_number.append(unit_serial_number)
	unit_serial_number+=1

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
	%右側命令選單.visible=false
	if allow_buy_soldier:
		%左側資訊欄.visible=true
		allow_buy_soldier=false
	%關閉.visible=false
	
func _on_button_pressed(btn_name: String):
	change(btn_name)
func change(A:String):
	if money>=upgrade_price[A]:
		money-=upgrade_price[A]
		upgrade_price[A]=int(upgrade_price[A]*1.5)
		upgrade_level[A]+=1
		money_per_day+=money_plus[A]
		update()


func _on_長槍兵_pressed() -> void:
	if money>=soldier_price["長槍兵"]:
		%選單背景.visible=false
		%關閉.visible=true
		%左側資訊欄.visible=false
		allow_buy_soldier=true
		chosen_soldier=spearman
		chosen_soldier_name="長槍兵"

func _on_騎兵_pressed() -> void:
	if money>=soldier_price["騎兵"]:
		%選單背景.visible=false
		%關閉.visible=true
		%左側資訊欄.visible=false
		allow_buy_soldier=true
		chosen_soldier=cavalry
		chosen_soldier_name="騎兵"

func _on_弓箭手_pressed() -> void:
	if money>=soldier_price["弓箭手"]:
		%選單背景.visible=false
		%關閉.visible=true
		%左側資訊欄.visible=false
		allow_buy_soldier=true
		chosen_soldier=archer
		chosen_soldier_name="弓箭手"

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if allow_buy_soldier:
			var local_pos: Vector2 = %網格.get_local_mouse_position()
			var map_coords: Vector2i =%網格.local_to_map(local_pos)
			if map_coords.x<8 and map_coords.x>=0 and map_coords.y<8 and map_coords.y>=0:
				generate_soldier(unit_serial_number,map_coords,chosen_soldier)
				all_soldier_serial_number.append(unit_serial_number)
				unit_serial_number+=1
				money-=soldier_price[chosen_soldier_name]
				soldier_amount[chosen_soldier_name]+=1
				update()
				allow_buy_soldier=false
				%左側資訊欄.visible=true
				%關閉.visible=false
			


func _on_選單背景_visibility_changed() -> void:#選單關閉時關閉按鈕跟消失
	%關閉.visible=!%關閉.visible
