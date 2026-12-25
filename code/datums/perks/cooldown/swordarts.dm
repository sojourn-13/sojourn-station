/datum/perk/cooldown/ignis_gladius_artium
	name = "Sword Art: Ignis Gladius Artium (Corrected) (Imminitation) (Weakened)"
	desc = "Something is correcting your movements and adjusting your stance."
	icon_state = "scuttlebug"
	perk_lifetime = 30 SECONDS
	gain_text = null
	lose_text = null
	var/sezionatura = 2
	var/ammo_shots = 0

/datum/perk/cooldown/ignis_gladius_artium/assign(mob/living/L)
	..()

/datum/perk/cooldown/ignis_gladius_artium/on_process()
	if(sezionatura > 5)
		sezionatura -= 0.1 //Slow lose it
	if(ammo_shots)
		ammo_shots -= 0.5
		if(ammo_shots < 0)
			ammo_shots = 0
	..()

/datum/perk/cooldown/nt_swords
	name = "Fractal Weapon Art: Dividing Strikes"
	desc = "The most basic and standard of the Absolute's arts, used from ranks of fractals to high ranks of crusaders."
	icon_state = "scuttlebug"
	perk_lifetime = 300 SECONDS
	gain_text = null
	lose_text = null
	var/swings = 0

/datum/perk/cooldown/nt_swords/assign(mob/living/L)
	..()

	if(L.stats.getPerk(PERK_NT_SHIELD) \
	&& L.stats.getPerk(PERK_NT_DAGGER) \
	&& L.stats.getPerk(PERK_NT_HAMMER) \
	&& L.stats.getPerk(PERK_NT_SPEARS))
		L.stats.addPerk(PERK_NT_FURIOSO)

/datum/perk/cooldown/nt_shield
	name = "Fractal Weapon Art: Parentheses"
	desc = "The strangest of the Fractal Weapon Arts as the main use of the shield is to draw aggression to the user, or for defense \
	the art however makes use of overwhelming defense as offence."
	icon_state = "scuttlebug"
	perk_lifetime = 300 SECONDS
	gain_text = null
	lose_text = null
	var/swings = 0

/datum/perk/cooldown/nt_shield/assign(mob/living/L)
	..()
	if(L.stats.getPerk(PERK_NT_SWORDS) \
	&& L.stats.getPerk(PERK_NT_DAGGER) \
	&& L.stats.getPerk(PERK_NT_HAMMER) \
	&& L.stats.getPerk(PERK_NT_SPEARS))
		L.stats.addPerk(PERK_NT_FURIOSO)

/datum/perk/cooldown/nt_dagger
	name = "Fractal Weapon Art: Mult Point"
	desc = "A fast movement based art that makes full use of the weapons swing to leave deeper stabs and faster slashes."
	icon_state = "scuttlebug"
	perk_lifetime = 300 SECONDS
	gain_text = null
	lose_text = null
	var/swings = 0

/datum/perk/cooldown/nt_dagger/assign(mob/living/L)
	..()

	if(L.stats.getPerk(PERK_NT_SWORDS) \
	&& L.stats.getPerk(PERK_NT_SHIELD) \
	&& L.stats.getPerk(PERK_NT_HAMMER) \
	&& L.stats.getPerk(PERK_NT_SPEARS))
		L.stats.addPerk(PERK_NT_FURIOSO)

/datum/perk/cooldown/nt_spears
	name = "Fractal Weapon Art: Subtracted Battle"
	desc = "When it comes to Fractal Weapon Arts, the Subtracted Battle movements are counted as a jackpot. \
	The mix between range and increased speed allows the user to keep use a style of evade and strike that many lean towards."
	icon_state = "scuttlebug"
	perk_lifetime = 300 SECONDS
	gain_text = null
	lose_text = null
	var/swings = 0

/datum/perk/cooldown/nt_spears/assign(mob/living/L)
	..()

	if(L.stats.getPerk(PERK_NT_SWORDS) \
	&& L.stats.getPerk(PERK_NT_DAGGER) \
	&& L.stats.getPerk(PERK_NT_SHIELD) \
	&& L.stats.getPerk(PERK_NT_HAMMER))
		L.stats.addPerk(PERK_NT_FURIOSO)

/datum/perk/cooldown/nt_hammer
	name = "Fractal Weapon Art: Fraction Heave"
	desc = "The Fraction Heave Fractal Weapon Art leaves much to be desired, its finality and uninteresting movements leave many \
	disappointed with its showing of force."
	icon_state = "scuttlebug"
	perk_lifetime = 300 SECONDS
	gain_text = null
	lose_text = null
	var/swings = 0

/datum/perk/cooldown/nt_hammer/assign(mob/living/L)
	..()

	if(L.stats.getPerk(PERK_NT_SWORDS) \
	&& L.stats.getPerk(PERK_NT_DAGGER) \
	&& L.stats.getPerk(PERK_NT_SHIELD) \
	&& L.stats.getPerk(PERK_NT_SPEARS))
		L.stats.addPerk(PERK_NT_FURIOSO)

/datum/perk/cooldown/nt_furioso
	name = "Prime Weapon Art: Furioso Calculation"
	desc = "A weapon art rarely used do to its conditions. \
	One of the few Prime Weapon Arts recognized by the Church of the Absolute's New Testament weapons division"
	icon_state = "scuttlebug"
	perk_lifetime = 300 SECONDS
	gain_text = "The cruciform burns hot, correcting your movements and forms rapidly swapping arts as you wield them"
	lose_text = "A coldness borrows into your cruciform, as it completes its calculations."

/datum/perk/cooldown/nt_furioso/assign(mob/living/L)
	..()

/datum/perk/vast_endless_ocean
	name = "Vast Endless Ocean Bladeworks"
	desc = "A flowing sword art divided into twenty-two movements."
	gain_text = "The sword in your hand corrects the your movements and footwork..."
	lose_text = "Your mind feels like seafoam as the memeory of that swordstyle is washed away."

	icon_state = "scuttlebug"
	passivePerk = TRUE

	var/qi = 100
	var/qi_max = 100
	var/heat = 0
	var/footworks = 0
	var/art_level = 1
	var/selected_movement = 2
	var/list/unlocked_movements = list(1, 2, 3)
	var/damage_bonus_next = FALSE
	var/discount_next_movement = FALSE
	var/uses = 0
	var/preserve_selection = FALSE
	var/gatcha_pull_odds = 0
	var/explanation_movement = 0

/datum/perk/vast_endless_ocean/ui_state(mob/user)
	return GLOB.always_state

/datum/perk/vast_endless_ocean/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "VastEndlessOcean", name)
		ui.set_autoupdate(TRUE)
		ui.open()

/datum/perk/vast_endless_ocean/ui_data(mob/user)
	var/list/data = list()
	data["qi"] = round(qi)
	data["qiMax"] = qi_max
	data["heat"] = round(heat)
	data["level"] = art_level
	data["selectedMovement"] = selected_movement
	data["explanationMovement"] = explanation_movement
	data["explanation"] = explanation_movement ? movement_explanation(explanation_movement) : ""

	var/list/movement_data = list()
	for(var/movement = 1 to 22)
		var/list/movement_entry = list()
		movement_entry["id"] = movement
		movement_entry["name"] = movement_name(movement)
		movement_entry["unlocked"] = (movement in unlocked_movements)
		movement_entry["randomOnly"] = movement == 22
		movement_data += list(movement_entry)
	data["movements"] = movement_data
	return data

/datum/perk/vast_endless_ocean/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return

	switch(action)
		if("select")
			var/movement = text2num(params["movement"])
			if(movement == 22 || !(movement in unlocked_movements))
				return TRUE
			selected_movement = movement
			to_chat(holder, SPAN_NOTICE("You set your bladework to [movement]. [movement_name(movement)]."))
			SStgui.update_uis(src)
			return TRUE
		if("explain")
			explanation_movement = text2num(params["movement"])
			SStgui.update_uis(src)
			return TRUE

/datum/perk/vast_endless_ocean/on_process()
	if(!..())
		return
	if(!isliving(holder))
		return

	var/mob/living/L = holder
	if(heat > 0)
		L.bodytemperature += heat / 100
		heat = max(0, heat - 0.25)
	qi = min(qi_max, qi + 0.5)

/datum/perk/vast_endless_ocean/proc/movement_name(var/movement)
	switch(movement)
		if(1) return "Calm Port Waters"
		if(2) return "Rolling Waves"
		if(3) return "Slip-current"
		if(4) return "Reflection of the Setting Sun"
		if(5) return "Crashing Waves"
		if(6) return "Choppy Waters"
		if(7) return "Warm Coasts"
		if(8) return "Brine Salt Water"
		if(9) return "Raging Storms"
		if(10) return "Ocean Trenches"
		if(11) return "Clear Calm Water"
		if(12) return "Lagoon"
		if(13) return "Lost in the Shades of Blue"
		if(14) return "Vast Lakes"
		if(15) return "Hydrothermal Vents"
		if(16) return "Coral Reefs"
		if(17) return "Waters Below"
		if(18) return "Sea Serpent"
		if(19) return "Reverse Waves"
		if(20) return "Sea Lion"
		if(21) return "Sea Kingcrab"
		if(22) return "Endless Ocean View at the Edge of the Coast"

/datum/perk/vast_endless_ocean/proc/movement_explanation(var/movement)
	switch(movement)
		if(1) return "Spend Qi to restore sanity on use. Reaching near-max sanity returns extra Qi to the sword."
		if(2) return "Spend Qi for an armor-piercing follow-up strike. This movement changes the base attack damage."
		if(3) return "Spend Qi to reduce the user's attack cooldown after the strike."
		if(4) return "Apply 3 fire stacks. If the target is already burning, consume their fire and deal burn damage based on that heat."
		if(5) return "Spend Qi for a heavier armor-piercing damaging follow-up."
		if(6) return "Spend Qi for a forced second hit and throw the target."
		if(7) return "Apply fire; repeated use escalates stacks toward seven, at which point this movement invokes Choppy Waters."
		if(8) return "Spend Qi and sanity (if above 70%) to return Qi to the sword."
		if(9) return "Randomly uses Calm Port Waters, Rolling Waves, or Crashing Waves, then selects Clear Calm Water."
		if(10) return "Spend Qi to provide a temporary heat-defense effect and slightly lower body temperature."
		if(11) return "Restore Qi and make the next attack deal 20% more damage."
		if(12) return "Spend Qi to heal a little brute and burn damage. Synthetic users repair robotic limbs."
		if(13) return "Spend Qi to teleport the wielder to a random safe nearby tile through bluespace."
		if(14) return "Spend Qi so the next movement costs 25% less Qi."
		if(15) return "Spend Qi, cool the wielder, and restore some Qi."
		if(16) return "Spend Qi and slightly cool the wielder."
		if(17) return "Randomly invokes Coral Reefs, Hydrothermal Vents, or Ocean Trenches."
		if(18) return "Spend Qi to deal toxin damage on the target."
		if(19) return "Spend Qi to apply fire stacks based on the wielder's body temperature."
		if(20) return "Spend Qi to restore sanity to nearby allies, or repair nearby silicons."
		if(21) return "Spend Qi to average the body temperature of the wielder and nearby living beings."
		if(22) return "Fully restore Qi, expand maximum Qi, reduce stored heat, and reset the selection to Calm Port Waters."

/datum/perk/vast_endless_ocean/proc/open_menu()
	if(holder)
		ui_interact(holder)

/datum/perk/vast_endless_ocean/proc/spend_qi(var/amount)
	if(discount_next_movement)
		amount = round(amount * 0.75)
		discount_next_movement = FALSE
	if(amount <= 0)
		return TRUE
	if(qi < amount)
		return FALSE
	qi -= amount
	heat += amount * 0.5
	if(isliving(holder))
		var/mob/living/L = holder
		L.bodytemperature += amount * 0.12
	return TRUE

/datum/perk/vast_endless_ocean/proc/advance_after_attack()
	if(preserve_selection)
		preserve_selection = FALSE
		return
	preserve_selection = FALSE

	var/list/available = list()
	for(var/movement in unlocked_movements)
		if(movement != 22)
			available += movement
	if(available.len)
		selected_movement = pick(available)

/datum/perk/vast_endless_ocean/proc/execute_movement(var/movement, mob/living/target, mob/living/user, var/announce = TRUE)
	if(!target || !user)
		return
	if(target == user)
		to_chat(user, SPAN_NOTICE("The Endless Ocean bladeworks does not work when cutting inwards."))
		return
	preserve_selection = FALSE

	if(prob(gatcha_pull_odds) && movement != 22)
		to_chat(user, SPAN_NOTICE("Your body is forced into The Endless Ocean its final movement..."))
		movement = 22
		preserve_selection = TRUE
		gatcha_pull_odds -= 20 //Little to strong to constently be able to pull full refreshes on qi
	selected_movement = movement

	var/succeeded = FALSE
	var/mob/living/carbon/human/H

	if(ishuman(user))
		H = user


	switch(movement)
		if(1)
			if(!spend_qi(8))
				return
			footworks += 1 //Speedy!
			if(H && H.sanity)
				H.sanity.changeLevel(5)
				if(H.sanity.level >= H.sanity.max_level - 10)
					qi = min(qi_max, qi + 25)
			else if(issilicon(user))
				qi = min(qi_max, qi + 12)
				footworks += 1
			succeeded = TRUE

		if(2)
			if(!spend_qi(12))
				return
			target.damage_through_armor(force_amount(8), BRUTE, BP_CHEST, ARMOR_MELEE)
			succeeded = TRUE

		if(3)
			if(!spend_qi(8))
				return
			user.setClickCooldown(max(1, DEFAULT_ATTACK_COOLDOWN - 2))
			succeeded = TRUE

		if(4)
			if(!spend_qi(10))
				return
			target.adjust_fire_stacks(3)
			target.IgniteMob()
			if(target.on_fire)
				target.adjust_fire_stacks(-target.fire_stacks)
				target.adjustFireLoss(min(15, 2 + target.fire_stacks))
			succeeded = TRUE

		if(5)
			if(!spend_qi(12))
				return
			target.damage_through_armor(force_amount(6), BRUTE, BP_CHEST, ARMOR_MELEE)
			succeeded = TRUE

		if(6)
			if(!spend_qi(14))
				return
			target.damage_through_armor(force_amount(4), BRUTE, BP_CHEST, ARMOR_MELEE)
			footworks += 2
			succeeded = TRUE

		if(7)
			if(!spend_qi(10))
				return
			target.adjust_fire_stacks(1)
			if(target.fire_stacks >= 7)
				execute_movement(6, target, user, FALSE)
				selected_movement = 6
				preserve_selection = TRUE
			else
				target.adjust_fire_stacks(min(2, 7 - target.fire_stacks))
			succeeded = TRUE

		if(8)
			if(!spend_qi(6))
				return
			if(H && H.sanity && H.sanity.level > H.sanity.max_level * 0.7)
				H.sanity.changeLevel(-10)
			else if(issilicon(user))
				qi = min(qi_max, qi + 9)
			qi = min(qi_max, qi + 18)
			succeeded = TRUE

		if(9)
			var/random_movement = pick(1, 2, 5)
			execute_movement(random_movement, target, user, FALSE)
			selected_movement = 11
			preserve_selection = TRUE
			succeeded = TRUE

		if(10)
			if(!spend_qi(12))
				return
			user.bodytemperature -= 3
			succeeded = TRUE

		if(11)
			if(!spend_qi(0))
				return
			qi = min(qi_max, qi + 20)
			damage_bonus_next = TRUE
			succeeded = TRUE

		if(12)
			if(!spend_qi(8))
				return
			if(ishuman(user) && user.isSynthetic())
				user.heal_overall_damage(3, 3, TRUE)
			else
				user.heal_organ_damage(3, 3)
			succeeded = TRUE

		if(13)
			if(!spend_qi(18))
				return
			var/list/turfs = list()
			for(var/turf/T in oview(user, 5))
				if(!T.density || !T.is_wall || !T.is_hole)
					turfs += T
			if(turfs.len)
				go_to_bluespace(get_turf(user), 1, TRUE, user, pick(turfs))
			succeeded = TRUE

		if(14)
			if(!spend_qi(10))
				return
			discount_next_movement = TRUE
			succeeded = TRUE

		if(15)
			if(!spend_qi(10))
				return
			user.bodytemperature -= 8
			qi = min(qi_max, qi + 12)
			succeeded = TRUE

		if(16)
			if(!spend_qi(8))
				return
			user.bodytemperature -= 3
			succeeded = TRUE

		if(17)
			var/random_movement = pick(16, 15, 10)
			execute_movement(random_movement, target, user, FALSE)
			selected_movement = random_movement
			preserve_selection = TRUE
			succeeded = TRUE

		if(18)
			if(!spend_qi(12))
				return
			target.adjustToxLoss(8)
			succeeded = TRUE

		if(19)
			if(!spend_qi(10))
				return
			target.adjust_fire_stacks(round(clamp(user.bodytemperature - 290, 0, 7)))
			succeeded = TRUE

		if(20)
			if(!spend_qi(14))
				return
			for(var/mob/living/L in range(user, 3))
				if(L == user)
					continue
				if(ishuman(L))
					var/mob/living/carbon/human/SH = L
					SH.sanity.changeLevel(5)
				else if(issilicon(L) || L.faction == user.faction)
					L.adjustBruteLoss(-2) //Likely a friend
			succeeded = TRUE

		if(21)
			if(!spend_qi(18))
				return
			var/temperature = 290 //This tech is heat-sink not heat nullifier
			var/bodies = 1
			for(var/mob/living/L in range(user, 3))
				if(L.faction != user.faction) //Your setting enemies on fire, why heat become a heatsink for em?
					continue
				if(isnum(L.bodytemperature)) // Null or NaN is counted as 0
					temperature += L.bodytemperature
					bodies += 1
				else
					bodies += 1
			temperature = temperature / bodies
			if(temperature)
				for(var/mob/living/L in range(user, 3))
					if(L.faction != user.faction) //No offloading heat onto enemies
						continue
					L.bodytemperature = temperature
			succeeded = TRUE

		if(22)
			//Grow first
			qi_max += 10
			qi = qi_max //Set to maxium!
			heat = max(0, heat - 40) //Clear a lot of heat this IS meant to be a reset move
			selected_movement = 1 //We always move to the first movement after this
			preserve_selection = TRUE
			succeeded = TRUE

	if(succeeded && announce)
		to_chat(user, SPAN_NOTICE("You execute Movement [movement]: [movement_name(movement)]."))

	return succeeded

/datum/perk/vast_endless_ocean/proc/force_amount(var/amount)
	return amount

/datum/perk/vast_endless_ocean/proc/record_use(mob/living/target)
	if(!holder)
		return

	uses++
	heat += 3
	gatcha_pull_odds += 1
	if(isliving(holder))
		var/mob/living/L = holder
		L.bodytemperature += 0.5
	if(uses >= art_level * 5)
		uses = 0
		art_level = min(21, art_level + 1)
		var/list/available = list()
		for(var/i = 1 to 21)
			if(!(i in unlocked_movements))
				available += i
		if(available.len)
			unlocked_movements += pick(available)
		to_chat(holder, SPAN_NOTICE("Your Vast Endless Ocean bladeworks reach level [art_level]."))