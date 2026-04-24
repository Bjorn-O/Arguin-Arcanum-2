class_name Page

extends Node

var _isSet: bool = false
var _spell: Spell = null


func setSpell(spell: Spell) -> void:
	if _isSet: return
	add_child(spell)
	var children = get_children()
	if children.size() == 1 && children[0] is Spell:
		_spell = children[0]
	else: return
	_isSet = true

func checkPage() -> bool:
	return _isSet
