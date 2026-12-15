@tool
extends McpTestSuite

## Course data stays consistent: eight waves, varied bases/ratios, clean scaling.

func suite_name() -> String:
	return "waves"


func _expected() -> Array:
	return [
		{"guests": 4, "base": 4, "parts": [2, 1, 2], "targets": [2, 1, 2], "total": 5},
		{"guests": 8, "base": 4, "parts": [2, 1, 2], "targets": [4, 2, 4], "total": 10},
		{"guests": 12, "base": 4, "parts": [2, 1, 2], "targets": [6, 3, 6], "total": 15},
		{"guests": 6, "base": 2, "parts": [2, 2, 1], "targets": [6, 6, 3], "total": 15},
		{"guests": 9, "base": 3, "parts": [1, 2, 2], "targets": [3, 6, 6], "total": 15},
		{"guests": 8, "base": 4, "parts": [3, 2, 2], "targets": [6, 4, 4], "total": 14},
		{"guests": 12, "base": 3, "parts": [2, 1, 2], "targets": [8, 4, 8], "total": 20},
		{"guests": 12, "base": 3, "parts": [2, 2, 1], "targets": [8, 8, 4], "total": 20},
	]


func test_eight_waves() -> void:
	var waves := BanquetData.waves()
	var expected := _expected()
	assert_eq(waves.size(), 8, "the banquet has eight courses")
	assert_eq(waves.size(), expected.size())
	for i in waves.size():
		var wave: Dictionary = waves[i]
		var want: Dictionary = expected[i]
		assert_eq(int(wave["guests"]), int(want["guests"]), "guest count wave %d" % (i + 1))
		assert_eq(int(wave["base"]), int(want["base"]), "base servings wave %d" % (i + 1))
		assert_eq(int(wave["guests"]) % int(wave["base"]), 0, "whole multiplier wave %d" % (i + 1))
		var recipe := BanquetData.make_recipe(wave)
		var want_parts: Array = want["parts"]
		var want_targets: Array = want["targets"]
		assert_eq(recipe.parts.size(), 3)
		for k in 3:
			assert_eq(recipe.parts[k], int(want_parts[k]), "ratio wave %d part %d" % [i + 1, k])
		var target := recipe.target_counts(int(wave["guests"]))
		assert_eq(target.size(), 3)
		var sum := 0
		for k in 3:
			assert_eq(target[k], int(want_targets[k]), "target wave %d part %d" % [i + 1, k])
			sum += target[k]
		assert_eq(sum, int(want["total"]), "total wave %d" % (i + 1))
		assert_eq(recipe.target_total(int(wave["guests"])), int(want["total"]))
		var result := recipe.validate(target, int(wave["guests"]))
		assert_true(bool(result["ok"]), "wave %d target must validate: %s" % [i + 1, str(result["message"])])


func test_max_stars_follow_wave_count() -> void:
	assert_eq(BanquetData.STARS_PER_WAVE, 3)
	assert_eq(BanquetData.max_stars(), 24)
	assert_eq(BanquetData.max_stars(), BanquetData.waves().size() * 3)


func test_caps_allow_mistakes_and_fit_platters() -> void:
	for i in BanquetData.waves().size():
		var wave: Dictionary = BanquetData.waves()[i]
		var recipe := BanquetData.make_recipe(wave)
		var target := recipe.target_counts(int(wave["guests"]))
		var caps: PackedInt32Array = wave["caps"]
		assert_eq(caps.size(), 3)
		for k in 3:
			assert_true(caps[k] >= target[k], "cap below target would make wave %d impossible" % (i + 1))
			assert_true(caps[k] <= BanquetData.PLATTER_LIMIT, "cap exceeds 3x3 platter in wave %d" % (i + 1))
			assert_true(target[k] <= BanquetData.PLATTER_LIMIT, "target exceeds 3x3 platter in wave %d" % (i + 1))


func test_icons_and_labels() -> void:
	for i in BanquetData.waves().size():
		var wave: Dictionary = BanquetData.waves()[i]
		var ids: PackedStringArray = wave["ids"]
		var names: PackedStringArray = wave["names"]
		var icons: PackedStringArray = wave["icons"]
		assert_eq(ids.size(), 3)
		assert_eq(names.size(), 3)
		assert_eq(icons.size(), 3)
		for key in ["title", "note", "intro", "tip", "bottom_out", "success", "fail", "guest_name"]:
			assert_false(str(wave[key]).is_empty(), "wave %d missing %s" % [i + 1, key])
		for icon_path in icons:
			assert_true(FileAccess.file_exists(str(icon_path)), "missing icon: %s" % icon_path)


func test_third_course_is_mushroom() -> void:
	var waves := BanquetData.waves()
	var third: Dictionary = waves[2]
	var ids: PackedStringArray = third["ids"]
	var names: PackedStringArray = third["names"]
	assert_eq(str(ids[1]), BanquetData.MUSHROOM)
	assert_false(ids.has(BanquetData.MEAT))
	assert_eq(str(names[1]), "버섯")
	assert_contains(str(third["note"]), "버섯")


func test_targets_are_clean() -> void:
	var waves := BanquetData.waves()
	var recipe := BanquetData.make_recipe(waves[2])
	var target := recipe.target_counts(12)
	assert_eq(target[0], 6)
	assert_eq(target[1], 3)
	assert_eq(target[2], 6)
	var result := recipe.validate(target, 12)
	assert_true(bool(result["ok"]))


func test_new_courses_use_varied_recipes_and_ingredients() -> void:
	var waves := BanquetData.waves()
	# 4th: 2-serving base, 2:2:1, cheese + apple, x3 for 6 guests.
	var four: Dictionary = waves[3]
	assert_eq(str(four["ids"][1]), BanquetData.CHEESE)
	assert_eq(str(four["ids"][2]), BanquetData.APPLE)
	var four_target := BanquetData.make_recipe(four).target_counts(int(four["guests"]))
	assert_eq(four_target[0], 6)
	assert_eq(four_target[1], 6)
	assert_eq(four_target[2], 3)
	# 5th: 3-serving base, 1:2:2, fish + apple, x3 for 9 guests.
	var five: Dictionary = waves[4]
	assert_eq(str(five["ids"][1]), BanquetData.FISH)
	assert_eq(str(five["ids"][2]), BanquetData.APPLE)
	var five_target := BanquetData.make_recipe(five).target_counts(int(five["guests"]))
	assert_eq(five_target[0], 3)
	assert_eq(five_target[1], 6)
	assert_eq(five_target[2], 6)
	# 6th: 4-serving base, 3:2:2, fish + honey, x2 for 8 guests.
	var six: Dictionary = waves[5]
	assert_eq(str(six["ids"][2]), BanquetData.HONEY)
	var six_target := BanquetData.make_recipe(six).target_counts(int(six["guests"]))
	assert_eq(six_target[0], 6)
	assert_eq(six_target[1], 4)
	assert_eq(six_target[2], 4)
	# 7th: 3-serving base, familiar 2:1:2, x4 for 12 guests.
	var seven_target := BanquetData.make_recipe(waves[6]).target_counts(int(waves[6]["guests"]))
	assert_eq(seven_target[0], 8)
	assert_eq(seven_target[1], 4)
	assert_eq(seven_target[2], 8)
	# 8th: final 3-serving base, 2:2:1, mushroom + apple, x4 for 12 guests.
	var eight: Dictionary = waves[7]
	assert_eq(str(eight["ids"][1]), BanquetData.MUSHROOM)
	assert_eq(str(eight["ids"][2]), BanquetData.APPLE)
	var eight_target := BanquetData.make_recipe(eight).target_counts(int(eight["guests"]))
	assert_eq(eight_target[0], 8)
	assert_eq(eight_target[1], 8)
	assert_eq(eight_target[2], 4)
