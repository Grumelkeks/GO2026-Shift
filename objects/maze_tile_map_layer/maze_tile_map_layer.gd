class_name MazeTileMapLayer extends TileMapLayer

enum INFO {
	StartPos = 0,
	ButtonPos = 1
}

enum TILES {
	Floor = 0,
	Wall = 1
}

@export var field_size: Vector2i = Vector2i(35, 15)
@export var button_field_field_size: Vector2i = Vector2i(6, 4)

func generate() -> Dictionary[int, Vector2]:
	
	
	
	return {
		INFO.StartPos : Vector2.ZERO,
		INFO.ButtonPos: Vector2.ZERO
	}
