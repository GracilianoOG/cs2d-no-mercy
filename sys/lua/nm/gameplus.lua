local game_plus = {
  armory = false,
	arsenal = false,
	chainsaw = false,
	hardcore = false,
}

function unlock_bonus(name)
  game_plus[name] = true
end

function check_bonus(name)
  return game_plus[name]
end
