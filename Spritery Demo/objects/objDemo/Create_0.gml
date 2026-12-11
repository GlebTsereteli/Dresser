
SpriteryFormat(function(_entity, _state) {
	return $"spr{_entity}{_state}";
});

sprites = new Spritery("PlatformerPlayer")
.States(["Idle", "Run", "Jump", "Fall"])
.Build();

show_message(json_stringify(sprites.GetAll(), true));
