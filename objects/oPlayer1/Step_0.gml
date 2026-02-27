ysp = 1.25
xsp = 0

if keyboard_check(vk_left)
{
	xsp = -2
	
}

if keyboard_check(vk_right)
{
	xsp = +2
	
}

if place_meeting(x, y+1, oGround)
{
	ysp = 0
	if keyboard_check(vk_up)
	{
		ysp = -70
	}
}

move_and_collide(xsp, ysp, oGround)

//cat enemy and stick collisions

if place_meeting(x, y, oStick)
{
	room_goto_next()
}

if place_meeting(x, y, oCat)
{
	room_restart()
}

if place_meeting(x, y, oHotdog)
{
	room_goto(Room1)
}