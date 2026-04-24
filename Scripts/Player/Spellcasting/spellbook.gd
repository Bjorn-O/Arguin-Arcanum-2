class_name Spellbook

extends Node

var _spellCount: int = 0

@export var pages:Array[Page]

func _ready():
	if pages.size() != 4:
		for child: Node in get_children():
			if child is Page:
				pages.push_back(child)

func castSpell() -> void:
	return

func interruptSpell() -> void:
	return
	
func scribeSpell(pageSlot: int, spell: Spell) -> bool:
	if pages[pageSlot].checkPage(): eraseSpell(pageSlot)
	if _spellCount > 4: false
	pages[pageSlot].setSpell(spell)
	_spellCount += 1
	return true
	
		
func eraseSpell(pageSlot: int) -> void:
	_spellCount -=1
	return
