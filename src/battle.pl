%TYPING AND MOVESETS (Along with effects)

	% skill(Nama, Tipe, Power, Efek, Peluang)
	% Keterangan:
	% - Efek: none, burn, atk_down, paralyze, heal_40_sleep, dot_5
	% - Peluang: dalam persen, 100 jika pasti (Untuk status effect)
		skill(tackle, normal, 35, none, 0).
		skill(scratch, normal, 35, none, 0).
		skill(ember, fire, 40, burn, 10).
		skill(water_gun, water, 40, none, 0).
		skill(gust, flying, 30, none, 0).
		skill(fire_spin, fire, 35, dot_5, 100).
		skill(bubble, water, 30, atk_down, 10).
		skill(thunder_shock, electric, 40, paralyze, 10).
		skill(quick_attack, normal, 30, none, 0).
		skill(rock_throw, rock, 50, none, 0).
		skill(rest, normal, 0, heal_40_sleep, 100).
		skill(ice_shard, ice, 40, none, 0).

	% TYPING
	% Fire
	super_effective(fire, ice).
	not_effective(fire, water).
	not_effective(fire, rock).
	not_effective(fire, fire).

	% Water
    super_effective(water, fire).
	super_effective(water, rock).
	not_effective(water, electric).
	not_effective(water, water).

	% Electric
    super_effective(electric, water).
	super_effective(electric, flying).
	not_effective(electric, electric).
	not_effective(electric, rock).

	% flying
	not_effective(flying, electric).
	not_effective(flying, rock).
	not_effective(flying, ice).

	% Rock
    super_effective(rock, fire).
	super_effective(rock, flying).
	super_effective(rock, ice).
	not_effective(rock, water).
	not_effective(rock, rock).

	% Ice
    super_effective(ice, flying).
	not_effective(ice, fire).
	not_effective(ice, rock).
	not_effective(ice, water).
	not_effective(ice, ice).

	% Normal
	not_effective(normal, rock).

	% effectiveness_multiplier(AttackType, TargetType, Multiplier)
	effectiveness_multiplier(A, B, 1.5) :- super_effective(A, B), !.
	effectiveness_multiplier(A, B, 0.5) :- not_effective(A, B), !.
	effectiveness_multiplier(_, _, 1.0).  % Netral
	
	% DAMAGE CALCS
	% damage(Power, AtkPenyerang, DefBertahan, TipeSkill, TipeTarget, Damage)
	damage(Power, Atk, Def, TipeSkill, TipeTarget, Damage) :-
		effectiveness_multiplier(TipeSkill, TipeTarget, Modifier),
		BaseDamage is (Power * Atk / Def) * 0.2,
		Damage is round(BaseDamage *  Modifier).


	% STATUS EFFECTS
	% apply_effect(Skill, TargetBefore, TargetAfter)
	apply_effect(Skill, pokemon(Nama, HP, MaxHP, ATK, Status, Effects), pokemon(Nama, HP2, MaxHP, ATK2, Status2, NewEffects)) :-
		skill(Skill, _, _, _, Efek, Chance),
		maybe(Chance),  % probabilitas efek
		apply_skill_effect(Efek, pokemon(Nama, HP, MaxHP, ATK, Status, Effects), 
								 pokemon(Nama, HP2, MaxHP, ATK2, Status2, NewEffects)), !.
		% Kalau efek tidak terjadi (karena chance gagal)
		apply_effect(_, Pokemon, Pokemon).

	% Burn: -3 HP/turn selama 2 turn
	apply_skill_effect(burn, pokemon(N, HP, MaxHP, ATK, Status, Effects),
							 pokemon(N, HP, MaxHP, ATK, Status, [burn(2)|Effects])).

	% Damage Over Time -5 HP/turn selama 2 turn
	apply_skill_effect(dot_5, pokemon(N, HP, MaxHP, ATK, Status, Effects),
							 pokemon(N, HP, MaxHP, ATK, Status, [dot(5,2)|Effects])).

	% Paralyze: 20% gagal serang
	apply_skill_effect(paralyze, pokemon(N, HP, MaxHP, ATK, _, Effects),
							  pokemon(N, HP, MaxHP, ATK, paralyze, Effects)).

	% ATK Down: -3 ATK permanen (selama battle)
	apply_skill_effect(atk_down, pokemon(N, HP, MaxHP, ATK, Status, Effects),
							  pokemon(N, HP, MaxHP, ATK2, Status, Effects)) :-
		ATK2 is max(0, ATK - 3).  % pastikan tidak negatif

	% Heal 40% Max HP dan tidur 1 turn
	apply_skill_effect(heal_40_sleep, pokemon(N, HP, MaxHP, ATK, _, Effects),
								 pokemon(N, NewHP, MaxHP, ATK, sleep(1), Effects)) :-
		Heal is round(0.4 * MaxHP),
		TempHP is HP + Heal,
		NewHP is min(MaxHP, TempHP).
		
		
	% PROSES EFEK YANG SEDANG ADA
	% Base case: tidak ada efek
	process_effects([], HP, HP, Status, Status, []).

	% Burn: -3 HP/turn, durasinya dikurang 1
	process_effects([burn(Dur)|Rest], HP1, HP3, Status1, Status3, [burn(Dur1)|RestProcessed]) :-
		HP2 is max(0, HP1 - 3),
		Dur1 is Dur - 1,
		process_effects(Rest, HP2, HP3, Status1, Status3, RestProcessed).

	% DOT: -X HP/turn, durasinya dikurang 1
	process_effects([dot(Dmg,Dur)|Rest], HP1, HP3, Status1, Status3, [dot(Dmg,Dur1)|RestProcessed]) :-
		HP2 is max(0, HP1 - Dmg),
		Dur1 is Dur - 1,
		process_effects(Rest, HP2, HP3, Status1, Status3, RestProcessed).

	% Sleep: gak bisa gerak sekali
	process_effects([sleep(Dur)|Rest], HP1, HP3, sleep(Dur), NewStatus, [sleep(Dur1)|RestProcessed]) :-
		Dur1 is Dur - 1,
		process_effects(Rest, HP1, HP3, sleep(Dur), NewStatus, RestProcessed).

	% Efek dkk
	process_effects([E|Rest], HP1, HP3, Status1, Status3, [E|RestProcessed]) :-
		process_effects(Rest, HP1, HP3, Status1, Status3, RestProcessed).
		