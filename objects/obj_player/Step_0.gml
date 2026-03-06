/// =======================
/// HORIZONTAL INPUT
/// =======================

hmove = 0;

if (keyboard_check(vk_right)) {
    hmove = walk_speed;
}

if (keyboard_check(vk_left)) {
    hmove = -walk_speed;
}

/// =======================
/// GRAVITY
/// =======================

vmove += gravity;

/// =======================
/// VERTICAL COLLISION (GROUND)
/// =======================

on_ground = false;

if (place_meeting(x, y + vmove, obj_block)) {
    
    while (!place_meeting(x, y + sign(vmove), obj_block)) {
        y += sign(vmove);
    }
    
    vmove = 0;
    on_ground = true;
}

y += vmove;

/// =======================
/// JUMP
/// =======================

if (keyboard_check_pressed(vk_space) && on_ground) {
    vmove = jump_force;
}

/// =======================
/// HORIZONTAL COLLISION
/// =======================

if (place_meeting(x + hmove, y, obj_block)) {
    
    while (!place_meeting(x + sign(hmove), y, obj_block)) {
        x += sign(hmove);
    }
    
    hmove = 0;
}

x += hmove;