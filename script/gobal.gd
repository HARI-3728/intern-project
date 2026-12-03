extends Node

#see the player.gd file then use realize why we created it
const In:=[0,1,2,3]

#to get the input value
var move:=[]

#prelloaded icons.no needed to load everytime in script of the sepific node
var icons=[
	preload("res://sprite/icons/left.svg"),
	preload("res://sprite/icons/up.svg"),
	preload("res://sprite/icons/right.svg"),
	preload("res://sprite/icons/down.svg")
]

var last_pos:=Vector2.ZERO
