class_name BanquetData
extends RefCounted

## Eight courses for one long banquet. Early courses scale the familiar
## 2 : 1 : 2 recipe from 4 servings; later courses change the base serving
## size (2, 3, 4), the ratio (1:2:2, 3:2:2, 2:2:1) and the ingredients
## (cheese, apple, fish, honey, mushroom). Every target and cap stays within
## the 3x3 platter (at most 9 portions of any one food).

const BREAD := "bread"
const MEAT := "meat"
const GRAPES := "grapes"
const MUSHROOM := "mushroom"
const CHEESE := "cheese"
const APPLE := "apple"
const FISH := "fish"
const HONEY := "honey"
const STARS_PER_WAVE := 3
const PLATTER_LIMIT := 9


static func waves() -> Array[Dictionary]:
	var list: Array[Dictionary] = []

	list.append(_wave(
		"첫 번째 상", 4, 4,
		[BREAD, MEAT, GRAPES], ["빵", "고기", "포도"],
		[BREAD, MEAT, GRAPES], [2, 1, 2], [4, 3, 4],
		"king", "왕 아르투르",
		"4인분 기준 · 빵 2 : 고기 1 : 포도 2",
		"손님 4명. 조리법 그대로 한 상을 차리면 돼요.",
		"4인분이면 이 조리법 그대로예요.",
		"빵 2, 고기 1, 포도 2",
		"딱 맞는 한 상이야!",
		"손님이 접시를 들여다봐요."
	))

	list.append(_wave(
		"두 번째 상", 8, 4,
		[BREAD, MEAT, GRAPES], ["빵", "고기", "포도"],
		[BREAD, MEAT, GRAPES], [2, 1, 2], [6, 4, 6],
		"king", "왕 아르투르",
		"4인분 기준 · 손님이 두 배!",
		"손님이 8명이에요. 4인분의 두 배로 차려 볼까요?",
		"8명은 4명의 두 배예요. 4인분 조리법을 두 배로 늘려요.",
		"빵 4, 고기 2, 포도 4",
		"두 배로 차려도 같은 맛이야!",
		"손님이 고개를 갸웃해요."
	))

	list.append(_wave(
		"세 번째 상", 12, 4,
		[BREAD, MUSHROOM, GRAPES], ["빵", "버섯", "포도"],
		[BREAD, MUSHROOM, GRAPES], [2, 1, 2], [8, 5, 8],
		"elf", "공작 엘린",
		"공작은 고기를 먹지 않아요. 버섯으로 차려요.",
		"손님이 12명! 공작은 고기 대신 버섯을 먹어요.",
		"12명은 4명의 세 배예요. 4인분 조리법을 세 배로 늘려요.",
		"빵 6, 버섯 3, 포도 6",
		"공작이 미소 지었어요!",
		"공작이 조용히 접시를 밀어냈어요."
	))

	list.append(_wave(
		"네 번째 상", 6, 2,
		[BREAD, CHEESE, APPLE], ["빵", "치즈", "사과"],
		[BREAD, CHEESE, APPLE], [2, 2, 1], [8, 8, 5],
		"knight", "기사 로한",
		"2인분 기준 · 빵 2 : 치즈 2 : 사과 1",
		"손님 6명! 이번 조리법은 2인분 기준이에요.",
		"6명은 2명의 세 배예요. 2인분 조리법을 세 배로 늘려요.",
		"빵 6, 치즈 6, 사과 3",
		"새로운 재료도 세 배로 딱 맞았어요!",
		"기사가 접시를 살펴봐요."
	))

	list.append(_wave(
		"다섯 번째 상", 9, 3,
		[BREAD, FISH, APPLE], ["빵", "생선", "사과"],
		[BREAD, FISH, APPLE], [1, 2, 2], [6, 8, 8],
		"king", "왕 아르투르",
		"3인분 기준 · 빵 1 : 생선 2 : 사과 2",
		"손님 9명! 3인분 조리법을 세 배로 차려요.",
		"9명은 3명의 세 배예요. 3인분 조리법을 세 배로 늘려요.",
		"빵 3, 생선 6, 사과 6",
		"3인분도 세 배로 척척!",
		"왕이 잔을 내려놓았어요."
	))

	list.append(_wave(
		"여섯 번째 상", 8, 4,
		[BREAD, FISH, HONEY], ["빵", "생선", "꿀"],
		[BREAD, FISH, HONEY], [3, 2, 2], [8, 6, 6],
		"knight", "기사 로한",
		"4인분 기준 · 빵 3 : 생선 2 : 꿀 2",
		"손님 8명. 이번에는 3:2:2 조리법이에요.",
		"8명은 4명의 두 배예요. 4인분 조리법을 두 배로 늘려요.",
		"빵 6, 생선 4, 꿀 4",
		"새 비율도 두 배로 정확해요!",
		"기사가 꿀 단지를 들여다봐요."
	))

	list.append(_wave(
		"일곱 번째 상", 12, 3,
		[BREAD, MEAT, GRAPES], ["빵", "고기", "포도"],
		[BREAD, MEAT, GRAPES], [2, 1, 2], [9, 6, 9],
		"king", "왕 아르투르",
		"3인분 기준 · 빵 2 : 고기 1 : 포도 2",
		"손님 12명! 3인분 조리법을 네 배로 늘려요.",
		"12명은 3명의 네 배예요. 3인분 조리법을 네 배로 늘려요.",
		"빵 8, 고기 4, 포도 8",
		"네 배로 차려도 흔들림 없어요!",
		"손님들이 접시를 기다려요."
	))

	list.append(_wave(
		"여덟 번째 상", 12, 3,
		[BREAD, MUSHROOM, APPLE], ["빵", "버섯", "사과"],
		[BREAD, MUSHROOM, APPLE], [2, 2, 1], [9, 9, 6],
		"elf", "공작 엘린",
		"3인분 기준 · 빵 2 : 버섯 2 : 사과 1",
		"마지막 상! 손님 12명. 버섯으로 4배 만찬을 차려요.",
		"12명은 3명의 네 배예요. 2:2:1 조리법을 네 배로 늘려요.",
		"빵 8, 버섯 8, 사과 4",
		"왕의 대연회가 완성됐어요!",
		"공작이 마지막 접시를 살펴봐요."
	))

	return list


static func _wave(
	title: String,
	guests: int,
	base: int,
	ids: Array,
	names: Array,
	icon_files: Array,
	parts: Array,
	caps: Array,
	guest_key: String,
	guest_name: String,
	note: String,
	intro: String,
	tip: String,
	bottom_out: String,
	success: String,
	fail: String
) -> Dictionary:
	var icons := PackedStringArray()
	for file in icon_files:
		icons.append("res://assets/art/food/%s.png" % str(file))
	return {
		"title": title,
		"guests": guests,
		"base": base,
		"ids": PackedStringArray(ids),
		"names": PackedStringArray(names),
		"icons": icons,
		"parts": PackedInt32Array(parts),
		"caps": PackedInt32Array(caps),
		"guest_key": guest_key,
		"guest_name": guest_name,
		"note": note,
		"intro": intro,
		"tip": tip,
		"bottom_out": bottom_out,
		"success": success,
		"fail": fail,
	}


static func max_stars() -> int:
	return waves().size() * STARS_PER_WAVE


static func make_recipe(wave: Dictionary) -> BanquetRecipe:
	var parts: PackedInt32Array = wave["parts"]
	var ids: PackedStringArray = wave["ids"]
	var names: PackedStringArray = wave["names"]
	return BanquetRecipe.new(parts, int(wave["base"]), ids, names)
