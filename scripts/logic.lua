PROSTHETICS = {"shuriken","firecrackers","flame_barrel","shinobi_axe","mist_raven_feathers","sabimaru","iron_fortress","large_fan","broken_horn","slender_finger"}

-- Access Functions
function ashina_castle_access()
	if has("region_locks") then
		return has("whistle")
		and has("prosthetic")
		and is_collected("@AC/Ashina Castle entrance - miniboss drop/Shinobi Medicine Rank 2")
	end
	return has("prosthetic")
end

function dungeon_access()
	if has("region_locks") then
		return has("dungeon_key")
		and ashina_castle_access()
	end
	return ashina_castle_access()
end

function depths_access()
	if has("region_locks") then
		return has("depths_key")
		and dungeon_access()
	end
	return ashina_castle_access()
end

function senpou_access()
	if has("region_locks") then
		return has("senpou_key")
		and dungeon_access()
	end
	return ashina_castle_access()
end

function sv_access()
	if has("region_locks") then
		return has("disbell")
		and ashina_castle_access()
	end
	return ashina_castle_access()
end

function svp_access()
	return has("gun_fort_key")
	and sv_access()
	and is_collected("@SV/Gun Fort shrine - miniboss drop/Prayer Bead")
end

function first_invasion_access()
	return has("mortal_blade")
	and has("lotus")
	and has("shelter_stone")
	and ashina_castle_access()
	and is_collected("@AC/boss arena - boss drop/Memory - Genichiro")
	and (depths_access() or senpou_access()
	or sv_access() or has("young_bell"))
end

function hirata2_access()
	return has("young_bell")
	and has("hidden_temple_key")
	and first_invasion_access()
	and is_collected("@HE2/boss arena - boss drop/Memory - Lady Butterfly")
end

function fountainhead_access()
	return first_invasion_access()
	and has("branch")
	and is_collected("@ACI/boss arena - boss drop/Memory - Great Shinobi")
	and depths_access()
end

function fountainhead2_access()
	return fountainhead_access()
	and has("mibu_breathing")
end

function second_invasion_access()
	return fountainhead2_access() 
	and is_collected("@FP2/Sanctuary - boss drop/Divine Dragons Tears")
end

function has_three_prosthetics()
	local count = 0
	for _, item in pairs(PROSTHETICS) do
		if has(item) then
			count = count + 1
		end
	end
	return count >=3
end

function has_any_precious_bait()
	return has("truly_precious_bait_h")
	or has("truly_precious_bait_k")
end

function headless_logic()
	if not has("randomize_headless") or not has("enemy_randomizer") then
		return has("dragons_tally_board")
	end
	return true
end

function full_game()
	return has("goal_full_game")
end

function shura()
	return has("goal_shura")
end

function shinobi_text()
	if has("replace_esoteric_texts_with_skills") then
		return ashina_castle_access()
	end
	return has("prosthetic")
end

function mushin()
	if has("replace_esoteric_texts_with_skills") then
		return has("shadowrush") or has("living_force")
		or has("ashina_cross") or has("high_monk")
	end
	return false
end

function mushin_visib()
	return has("replace_esoteric_texts_with_skills")
end

function missable()
	return has("setting_show_missable")
end

function missable_shura()
	return has("setting_show_missable") or not has("goal_shura")
end

function missable_full_game()
	return has("setting_show_missable") or not has("goal_full_game")
end

function headless_ape_logic()
	if has("enemy_randomizer") and has("randomize_bosses") then
		return true
	end
	return has("mortal_blade")
end
