extends Node
var finish=false
var day=1
var max_day=30
var money=1000
var money_per_day=1
var lighthouse_progress=0
var lighthouse_build_time=10
var price:Dictionary={"城牆":100,"肥料":100}
var level:Dictionary={"城牆":0,"肥料":0}

func _ready() -> void:
	%左側資訊欄.visible=false
	%右側命令選單.visible=false
	%網格.visible=false
	%開始按鈕.visible=true
	%故事.visible=true
	%選單背景.visible=false
	%關閉.visible=false
	update()

func _process(delta: float) -> void:
	pass

func _on_開始按鈕_pressed() -> void:
	%左側資訊欄.visible=true
	%網格.visible=true
	%開始按鈕.visible=false
	%故事.visible=false

func _on_下一回合按鈕_pressed() -> void:
	if finish==false: 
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
	
func _on_肥料_pressed() -> void:
	if money>=price["肥料"]:
		money-=price["肥料"]
		level["肥料"]+=1
		money_per_day+=1
		update()
		
