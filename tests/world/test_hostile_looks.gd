extends GdUnitTestSuite
## The hostiles' and loopers' placeholder colours follow Q7's answer (Sample
## case: the Drowned Market, How the hostiles and loopers look): no hostile
## is red, Reyka's security looks apart from the gang, and the drones are
## white with a dark lens.

const P = preload("res://game/art/art_palette.gd")


## How far red leads the other channels. A neutral or cool colour is at or
## below zero; the old red thugs were about 0.24.
func _redness(c: Color) -> float:
	return c.r - maxf(c.g, c.b)


func test_no_hostile_colour_is_red() -> void:
	var colours: Dictionary[String, Color] = {
		"gang": Hostile.GANG_TINT,
		"security": Hostile.SECURITY_TINT,
		"drone shell": Hostile.DRONE_SHELL,
		"drone lens": Hostile.DRONE_LENS,
		"looper rain gear": Looper.RAIN_GEAR,
	}
	for what: String in colours:
		var c: Color = colours[what]
		# A silhouette's lit top edge is the tint lightened, so check both.
		for shade: Color in [c, c.lightened(0.45)]:
			assert_float(_redness(shade)).override_failure_message("%s reads as red (%s)" % [what, shade.to_html(false)]).is_less_equal(0.03)


func test_reyka_security_looks_apart_from_the_gang() -> void:
	assert_that(Hostile.tint_for(Hostile.SECURITY_ROOM)).is_equal(Hostile.SECURITY_TINT)
	assert_that(Hostile.tint_for("cold")).is_equal(Hostile.GANG_TINT)
	assert_bool(Hostile.SECURITY_TINT.is_equal_approx(Hostile.GANG_TINT)).is_false()


func test_a_thug_is_drawn_in_its_room_colour() -> void:
	var expected: Dictionary[String, Color] = {"apt": Hostile.SECURITY_TINT, "cold": Hostile.GANG_TINT}
	for room: String in expected:
		var h: Hostile = auto_free(Hostile.make("thug", room, Vector2.ZERO))
		add_child(h)
		var body: Color = expected[room]
		var found: bool = false
		var img: Image = h._sprite.texture.get_image()
		for x: int in img.get_width():
			for y: int in img.get_height():
				if img.get_pixel(x, y).to_html(false) == body.to_html(false):
					found = true
		assert_bool(found).override_failure_message("a thug in %s isn't drawn in %s" % [room, body.to_html(false)]).is_true()
		h.free()


func test_drones_are_white_with_a_dark_lens() -> void:
	assert_float(Hostile.DRONE_SHELL.get_luminance()).is_greater(0.8)
	assert_float(Hostile.DRONE_LENS.get_luminance()).is_less(0.1)
	assert_bool(Hostile.DRONE_LENS.is_equal_approx(P.MAGENTA)).is_false()


func test_every_looper_kind_wears_the_same_colour() -> void:
	var tints: Array[String] = []
	for kind: String in Looper.KINDS:
		var l: Looper = auto_free(Looper.make_looper(kind, "arena", Vector2.ZERO, 640.0))
		add_child(l)
		var img: Image = l._sprite.texture.get_image()
		var c: String = ""
		for y: int in img.get_height():
			for x: int in img.get_width():
				var px: Color = img.get_pixel(x, y)
				if px.a > 0.5 and px.to_html(false) == Looper.RAIN_GEAR.to_html(false):
					c = px.to_html(false)
		tints.append(c)
		l.free()
	for c: String in tints:
		assert_str(c).is_equal(Looper.RAIN_GEAR.to_html(false))
