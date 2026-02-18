// --- INPUT ---
var move = keyboard_check(vk_right) - keyboard_check(vk_left);
hsp = move * spd;

// --- JUMPING ---
if (keyboard_check_pressed(vk_space) && on_ground) {
    vsp = jump_force;
}

// --- GRAVITY ---
vsp += grv;

// --- GROUND COLLISION ---
on_ground = false;
if (place_meeting(x, y + 1, oGround)) {
    on_ground = true;
}

// Stop falling when hitting floor
if (place_meeting(x, y + vsp, oGround)) {
    while (!place_meeting(x, y + sign(vsp), oGround)) {
        y += sign(vsp);
    }
    vsp = 0;
}

// Stop horizontal movement on walls
if (place_meeting(x + hsp, y, oGround)) {
    while (!place_meeting(x + sign(hsp), y, oGround)) {
        x += sign(hsp);
    }
    hsp = 0;
}

// --- FALL OUT OF BOUNDS ---
if (y > room_height + 100) {
    room_restart();
}

// --- APPLY MOVEMENT ---
x += hsp;
y += vsp;

// --- DEATH ---
if (place_meeting(x, y, oSpike)) {
    room_restart();
}

// --- ANIMATION ---
if (move != 0) {
    image_index = 1;
} else {
    image_index = 0;
}

// Flip sprite based on direction
if (move != 0) {
    image_xscale = sign(move);
}

// --- FLAG ---
if (place_meeting(x, y, oFlag)) {
    audio_play_sound(sSound, 1, false);
    room_restart();
}