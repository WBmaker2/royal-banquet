@tool
extends McpTestSuite

## Guards against clipped Hangul on the screens this slice actually ships.

func suite_name() -> String:
	return "font"


func test_wave_strings_have_glyphs() -> void:
	var texts: Array[String] = []
	for wave in BanquetData.waves():
		for key in ["title", "note", "intro", "tip", "bottom_out", "success", "fail", "guest_name"]:
			texts.append(str(wave[key]))
		var names: PackedStringArray = wave["names"]
		for name in names:
			texts.append(str(name))
	texts.append_array([
		"왕의 만찬",
		"손님 수에 맞춰, 같은 비율로 한 상을 차려라",
		"여덟 개의 상, 조리법을 손님 수에 맞게 늘려요",
		"만찬 시작", "설정", "일시정지", "봉사하기", "힌트 보기",
		"접시 위: 0개", "첫 번째 상", "두 번째 상", "세 번째 상", "네 번째 상",
		"다섯 번째 상", "여섯 번째 상", "일곱 번째 상", "여덟 번째 상",
		"손님 4명 · 4인분 기준", "손님 6명 · 2인분 기준", "손님 9명 · 3인분 기준",
		"손님 12명 · 3인분 기준", "이번 상 ★☆☆", "오늘의 조리법",
		"4인분 기준", "2인분 기준", "3인분 기준",
		"빵", "고기", "포도", "버섯", "치즈", "사과", "생선", "꿀", "몫",
		"완벽한 만찬!", "훌륭한 만찬!", "따뜻한 만찬",
		"첫 시도 성공", "힌트", "최고 기록", "다시 차리기", "처음으로",
		"느긋한 만찬 — 시간 제한 없음", "움직임 줄이기", "글자 크게 (다음 화면부터)",
		"비율은 맞았어요", "재료의 비율이 맞지 않아요", "촛불이 다 타 버렸어요",
		"공작은 고기를 먹지 않아요. 버섯으로 차려요.",
		"아트 · SPIRIT CLAW  Claw & Blade v3.0", "v0.2  여덟 상 만찬",
		"첫 만찬을 차려 보세요",
		"마우스·터치: + / -   ·   키보드: 1·2·3 더하기, Q·W·E 빼기, Enter 봉사, H 힌트, Esc 멈춤",
	])
	# Also check every character used anywhere in scripts/ (dynamic wave text,
	# hint wording, result numbers) so the release font subset never misses UI text.
	var queue: Array[String] = ["res://scripts"]
	while not queue.is_empty():
		var dir_path: String = queue.pop_back()
		var dir := DirAccess.open(dir_path)
		if dir == null:
			continue
		dir.list_dir_begin()
		var entry := dir.get_next()
		while entry != "":
			if dir.current_is_dir():
				if not entry.begins_with("."):
					queue.append(dir_path + "/" + entry)
			elif entry.ends_with(".gd"):
				var source := FileAccess.get_file_as_string(dir_path + "/" + entry)
				if not source.is_empty():
					texts.append(source)
			entry = dir.get_next()
		dir.list_dir_end()
	var fonts: Array[Font] = [UI.regular(), UI.bold()]
	for font in fonts:
		assert_true(font != null, "font failed to load")
		var missing: Dictionary = {}
		for text in texts:
			for i in text.length():
				var code := text.unicode_at(i)
				if code < 0x20 or code == 0x7F:
					continue
				if not font.has_char(code):
					missing[code] = true
		if not missing.is_empty():
			var sample := PackedStringArray()
			for code in missing.keys().slice(0, 12):
				sample.append("U+%04X %s" % [int(code), String.chr(int(code))])
			assert_true(false, "font is missing glyphs: " + ", ".join(sample))
