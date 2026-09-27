dofile("sys/lua/nm/setup.lua")
dofile("sys/lua/nm/loadout.lua")
dofile("sys/lua/nm/players.lua")
dofile("sys/lua/nm/death.lua")
dofile("sys/lua/nm/damage.lua")

local colors = require("nm.colors")

-- Local Variables --
local image_id

-- Global Variables --
gamePlus = {
	bonusHardcore = false,
	bonusArmor = false,
	bonusChain = false,
	bonusFlame = false,
}

-- Fadeout --
function create_image()
	image_id = image("gfx/block.bmp", 128, 2208, 3)
	imagescale(image_id, 33, 20)
	imagepos(image_id, 128+528, 2208+320, 0)
	imagecolor(image_id, 0, 0, 0)
	timer(12000, "image_fadeout")
end

function image_fadeout()
	tween_alpha(image_id, 800, 0)
end

-- Cannot build with wrench --
addhook("build", "no_build")
function no_build(id)
	if(not(player(id, "weapontype") == 74)) then
		return 0 -- Can place mines --
	else
		msg2(id, colors.yellow .. "(!) " .. colors.orange .. "Wrench is only for " .. colors.red .. "combat!")
		return 1 -- Cannot build turrets, walls, etc. --
	end
end

-- Teleport Team "t" players "p" to "x,y" (in pixels) | Ex.: teleportTeam(2,96,96) --
function teleport_team(team, x, y)
	local max_players = tonumber(game("sv_maxplayers"))
	for player_id = 1, max_players, 1 do
		if(player(player_id, "exists") == true) and (player(player_id, "team") == team) and (player(player_id, "health") > 0) then
			parse ("setpos " .. player_id .. " " .. x .. " " .. y)
		end
	end
end
