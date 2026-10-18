dofile("sys/lua/nm/setup.lua")
dofile("sys/lua/nm/loadout.lua")
dofile("sys/lua/nm/players.lua")
dofile("sys/lua/nm/death.lua")
dofile("sys/lua/nm/damage.lua")
dofile("sys/lua/nm/gameplus.lua")

function image_fadeout(image_id)
	tween_alpha(image_id, 800, 0)
end

function create_image(path, x, y, width, height)
	local GRID_CELL = 32
	local HIDE_ALL = 3
	local image_id
	image_id = image("gfx/" .. path, x * GRID_CELL, y * GRID_CELL, HIDE_ALL)
	imagescale(image_id, width, height)
	imagecolor(image_id, 0, 0, 0)
	timer(12000, "image_fadeout", image_id)
end

function teleport_team(team, x, y)
	local max_players = tonumber(game("sv_maxplayers"))
	for player_id = 1, max_players, 1 do
		if(player(player_id, "exists") == true) and (player(player_id, "team") == team) and (player(player_id, "health") > 0) then
			parse ("setpos " .. player_id .. " " .. x .. " " .. y)
		end
	end
end
