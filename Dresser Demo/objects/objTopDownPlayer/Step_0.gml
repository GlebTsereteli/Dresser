
UpdateInput();
fsm.Update();
move_and_collide(speedX, speedY, collider);

// Update sprite
sprite_index = sprites.Get(fsm.GetCurrent(), dir);
