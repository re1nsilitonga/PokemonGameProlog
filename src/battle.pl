% TYPING AND MOVESETS (Along with effects)
% -- Battle Engine Pokemon Prolog --
% mypokemon(Idx, Name, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, Skill1, Skill2, Level, Exp, NewName, CurEffects).
% enemypokemon(Id, Name, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, Skill1, Skill2, Level, _, _, CurEffects).
:- dynamic(enemypokemon/14).


% TODO:
% - Testing

% skill(Nama, Tipe, Power, Efek)
% Keterangan:
% - Efek: none, burn, atk_down, paralyze, heal_40_sleep, dot_5
% - Peluang: dalam persen, 100 jika pasti (Untuk status effect)
	skill(attack, normal, 1, none).
	skill(tackle, normal, 35, none).
	skill(scratch, normal, 35, none).
	skill(ember, fire, 40, burn).
	skill(water_gun, water, 40, none).
	skill(gust, flying, 30, none).
	skill(fire_spin, fire, 35, dot_5).
	skill(bubble, water, 30, atk_down).
	skill(thunder_shock, electric, 40, paralyze).
	skill(quick_attack, normal, 30, none).
	skill(rock_throw, rock, 50, none).
	skill(rest, normal, 0, heal_40_sleep).
	skill(ice_shard, ice, 40, none).
	skill(psychic_blast, psychic, 25, paralyze).
	skill(mind_shock, psychcic, 20, aoe).

% TYPING
	super_effective(fire, ice).
	super_effective(water, fire).
	super_effective(water, rock).
	super_effective(electric, water).
	super_effective(electric, flying).
	super_effective(rock, fire).
	super_effective(rock, flying).
	super_effective(rock, ice).
	super_effective(ice, flying).

	not_effective(water, electric).
	not_effective(water, water).
	not_effective(fire, water).
	not_effective(fire, rock).
	not_effective(fire, fire).
	not_effective(electric, electric).
	not_effective(electric, rock).
	not_effective(flying, rock).
	not_effective(flying, ice).
	not_effective(flying, electric).
	not_effective(rock, water).
	not_effective(rock, rock).
	not_effective(ice, fire).
	not_effective(ice, rock).
	not_effective(ice, water).
	not_effective(ice, ice).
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

% Replace a party member by CustomName
replace_party_by_customname([], _, _, []).
replace_party_by_customname([mypokemon(Idx, Name, HP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, Level, Exp, CustomName, Effects)|T], CustomName, NewPoke, [NewPoke|T]) :-
    !.
replace_party_by_customname([H|T], CustomName, NewPoke, [H|R]) :-
    replace_party_by_customname(T, CustomName, NewPoke, R).

% UPDATE PARTY
update_party :-
    mypokemon(_, Name, HP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, Level, Exp, CustomName, Effects),
    party(PartyList),
    NewPoke = mypokemon(_, Name, HP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, Level, Exp, CustomName, Effects),
    replace_party_by_customname(PartyList, CustomName, NewPoke, NewParty),
    retract(party(PartyList)),
    assertz(party(NewParty)).

% -- HANDLING EFFECTS --
% STATUS EFFECTS
% apply_effect(Skill, TargetBefore, TargetAfter)
	apply_effect(Skill, BPBefore, BPAfter) :-
		skill(Skill, _, _, Efek),
		apply_skill_effect(Efek, BPBefore, BPAfter), !.
	apply_effect(_, BP, BP).

% DOT -3 HP/turn selama 2 turn
	apply_skill_effect(burn, battlepokemon(Idx, Name, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, Skill1, Skill2, Level, Exp, NewName, CurEffects), 
    	battlepokemon(Idx, Name, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, Skill1, Skill2, Level, Exp, NewName, [dot(3,2)|CurEffects])).

% DOT -5 HP/turn selama 2 turn
	apply_skill_effect(dot_5, battlepokemon(Idx, Name, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, Skill1, Skill2, Level, Exp, NewName, CurEffects), 
    	battlepokemon(Idx, Name, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, Skill1, Skill2, Level, Exp, NewName, [dot(5,2)|CurEffects])).

% Paralyze: 20% gagal serang
	apply_skill_effect(paralyze, battlepokemon(Idx, Name, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, Skill1, Skill2, Level, Exp, NewName, CurEffects), 
    	battlepokemon(Idx, Name, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, Skill1, Skill2, Level, Exp, NewName, [paralyze|CurEffects])).

% ATK Down: -3 ATK permanen (selama battle)
	apply_skill_effect(atk_down, battlepokemon(Idx, Name, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, Skill1, Skill2, Level, Exp, NewName, CurEffects), 
    	battlepokemon(Idx, Name, CurHp, MaxHp, NewAtk, MaxAtk, CurDef, MaxDef, Skill1, Skill2, Level, Exp, NewName, CurEffects)) :-
    	NewAtk is max(1, CurAtk - 3).  % Minimal di atas satu

	apply_skill_effect(none, BP, BP).

% process_effects(TargetBefore, TargetAfter)
process_effects(
    battlepokemon(I, N, CurHP, MaxHP, CurATK, MaxATK, CurDEF, MaxDEF, S1, S2, Lvl, Exp, Nick, EffectsBefore),
    battlepokemon(I, N, NewHP, MaxHP, CurATK, MaxATK, CurDEF, MaxDEF, S1, S2, Lvl, Exp, Nick, EffectsAfter)
) :-
    process_dot_effects(EffectsBefore, CurHP, NewHP, EffectsAfter).

% Tidak ada efek
process_dot_effects([], HP, HP, []).

% Efek dot: kurangi HP, kurangi durasi, simpan kembali jika masih aktif
process_dot_effects([dot(Dur, Dmg)|Rest], CurHP, FinalHP, [dot(NewDur, Dmg)|RestEff]) :-
    NewHP is max(0, CurHP - Dmg),
    NewDur is Dur - 1,
    NewDur > 0,
    process_dot_effects(Rest, NewHP, FinalHP, RestEff).

% Efek dot habis durasi, jangan disimpan
process_dot_effects([dot(Dur, Dmg)|Rest], CurHP, FinalHP, RestEff) :-
    NewHP is max(0, CurHP - Dmg),
    NewDur is Dur - 1,
    NewDur =< 0,
    process_dot_effects(Rest, NewHP, FinalHP, RestEff).

% Efek lain tidak diproses, tapi tetap disimpan
process_dot_effects([E|Rest], CurHP, FinalHP, [E|RestEff]) :-
    E \= dot(_, _),
    process_dot_effects(Rest, CurHP, FinalHP, RestEff).

% --- Paralyze Effect Analysis ---
% is_paralyzed(BattlePokemon)
is_paralyzed(battlepokemon(_, _, _, _, _, _, _, _, _, _, _, _, _, Effects)) :-
	member(paralyze, Effects).


% --- Skill Use ---
use_skill_to_enemy(Skill) :-
  	write('Kamu menggunakan skill: '), write(Skill), write('!'), nl,
	(Skill = rest ->
		write('Pokemon kamu beristirahat dan memulihkan 40% HP, namun tidak bisa menyerang pada giliran ini.'), nl,
		mypokemon(_, Name, HP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, Effects),
		Heal is round(0.4 * MaxHP),
		NewHP is min(MaxHP, HP + Heal),
		retract(mypokemon(_, Name, _, _, _, _, _, _, _, _, _, _, _, _)),
		asserta(mypokemon(_, Name, NewHP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, Effects))
	;
		enemypokemon(I, Name, HP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, Effects),
		mypokemon(_, AttackerName, _, _, IncomingATK, _, _, _, _, _, _, _, _, _),
		skill(Skill, TypeSerangan, Power, _),
		pokemon(Name, _, TypeBertahan, _, _, _, _, _, _, _),
		damage(Power, IncomingATK, DEF, TypeSerangan, TypeBertahan, FinalDamage),
		format('~w melakukan ~w damage!\n', [AttackerName, FinalDamage]),
		NewHP is max(0, HP - FinalDamage),

		retract(enemypokemon(I, Name, _, _, _, _, _, _, _, _, _, _, _, _)),
		apply_effect(Skill,
			battlepokemon(I, Name, NewHP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, Effects),
			battlepokemon(I, Name, FinalHP, MaxHP, NewATK, MaxATK, NewDEF, MaxDEF, S1, S2, L, E, NN, NewEffects)),
		asserta(enemypokemon(I, Name, FinalHP, MaxHP, NewATK, MaxATK, NewDEF, MaxDEF, S1, S2, L, E, NN, NewEffects))).

enemy_use_skill(Skill) :-
	write('Musuh menggunakan skill: '), write(Skill), write('!'), nl,
	(Skill = rest ->
		write('Musuh beristirahat dan memulihkan 40% HP, namun tidak bisa menyerang pada giliran ini.'), nl,
		enemypokemon(I, Name, HP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, Effects),
		Heal is round(0.4 * MaxHP),
		NewHP is min(MaxHP, HP + Heal),
		retract(enemypokemon(I, Name, _, _, _, _, _, _, _, _, _, _, _, _)),
		asserta(enemypokemon(I, Name, NewHP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, Effects))
	;Skill = mind_shock ->
		write('MEWTWO menggunakan skill AoE: Mind Shock!'), nl,
		party(PartyList),
		enemypokemon(_, AttackerName, _, _, IncomingATK, _, _, _, _, _, _, _, _, _),
		skill(mind_shock, TypeSerangan, Power, _),
		mypokemon(_, Name, _, _, _, _, _, _, S1, S2, L, E, Active, Effects),
		% For each pokemon in party, apply damage and effect
		forall(
			member(mypokemon(Idx, Name, HP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, Effects), PartyList),
			(
				pokemon(Name, _, TypeBertahan, _, _, _, _, _, _, _),
				damage(Power, IncomingATK, DEF, TypeSerangan, TypeBertahan, FinalDamage),
				format('~w menerima ~w damage dari Mind Shock!\n', [NN, FinalDamage]),
				NewHP is max(0, HP - FinalDamage),
				replace_party_by_customname(PartyList, NN,
					mypokemon(Idx, Name, NewHP, MaxHP, NewATK, MaxATK, NewDEF, MaxDEF, S1, S2, L, E, NN, NewEffects),
					TempParty),
				retract(party(PartyList)),
				asserta(party(TempParty))
			)
		),
		party(NewPartyList),
		member(mypokemon(Idx2, ActiveName, HP2, MaxHP2, ATK2, MaxATK2, DEF2, MaxDEF2, S12, S22, L2, E2, Active, Effects2), NewPartyList),
		retractall(mypokemon(Idx2, ActiveName,_,_,_,_,_,_,_,_,_,_,_,_)),
		asserta(mypokemon(_,name, HP2, MaxHP2, ATK2, MaxATK2, DEF2, MaxDEF2, S12, S22, L2, E2, Active, Effects2))
	;
		mypokemon(_, Name, HP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, Effects),
		enemypokemon(_, AttackerName, _, _, IncomingATK, _, _, _, _, _, _, _, _, _),
		skill(Skill, TypeSerangan, Power, _),
		pokemon(Name, _, TypeBertahan, _, _, _, _, _, _, _),
		damage(Power, IncomingATK, DEF, TypeSerangan, TypeBertahan, FinalDamage),
		format('~w melakukan ~w damage!\n', [AttackerName, FinalDamage]),
		NewHP is max(0, HP - FinalDamage),

		retract(mypokemon(_, Name, _, _, _, _, _, _, _, _, _, _, _, _)),
		apply_effect(Skill,
			battlepokemon(I, Name, NewHP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, Effects),
			battlepokemon(I, Name, FinalHP, MaxHP, NewATK, MaxATK, NewDEF, MaxDEF, S1, S2, L, E, NN, NewEffects)),
		asserta(mypokemon(_, Name, FinalHP, MaxHP, NewATK, MaxATK, NewDEF, MaxDEF, S1, S2, L, E, NN, NewEffects))).

% --- Status Effect Handling ---
process_my_effects :-
    mypokemon(_, N, HP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, Effects),
    process_effects(
        battlepokemon(I, N, HP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, Effects),
        battlepokemon(I, N, NewHP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, NewEffects)
    ),
	(NewHP =< HP-1 ->
		Diff is HP - NewHP,
		write('Pokemon kamu terkena efek status! HP berkurang '), write(Diff), nl; true),
    retract(mypokemon(_, N, _, _, _, _, _, _, _, _, _, _, _, _)),
    asserta(mypokemon(_, N, NewHP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, NewEffects)).

process_enemy_effects :-
    enemypokemon(I, N, HP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, Effects),
    process_effects(
        battlepokemon(I, N, HP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, Effects),
        battlepokemon(I, N, NewHP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, NewEffects)
    ),
	(NewHP =< HP-1	 ->
		Diff is HP - NewHP,
		write('Pokemon lawan terkena efek status! HP berkurang '), write(Diff), nl;  true),
    retract(enemypokemon(I, N, _, _, _, _, _, _, _, _, _, _, _, _)),
    asserta(enemypokemon(I, N, NewHP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, L, E, NN, NewEffects)).

% --- Battle Engine Pokemon Prolog ---

% Awal Pertarungan
start_battle :-
    write('--- Battle Start! ---'), nl,
    retractall(mypokemon(_, _, _, _, _, _, _, _, _, _, _, _, _, _)),
    retractall(enemypokemon(_, _, _, _, _, _, _, _, _, _, _, _, _, _)),
    % Memilih index 0, jika index 0 ma
    party(PartyList),
    (   PartyList = [] ->
        write('Tidak ada Pokemon di party! Pertarungan tidak bisa dimulai.'), nl, fail
    ;   findall(mypokemon(Idx, Species, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, S1, S2, Lvl, Exp, CustomName, Effects), 
                (member(mypokemon(Idx, Species, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, S1, S2, Lvl, Exp, CustomName, Effects), PartyList), 
                 CurHp > 0), AliveList),
        (   AliveList = [] ->
            write('Semua Pokemon di party sudah mati! Pertarungan tidak bisa dimulai.'), nl, fail
        ;   AliveList = [mypokemon(Idx, Species, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, S1, S2, Lvl, Exp, CustomName, Effects)|_],
            retractall(mypokemon(_, _, _, _, _, _, _, _, _, _, _, _, _, _)),
            asserta(mypokemon(Idx, Species, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, S1, S2, Lvl, Exp, CustomName, Effects))
        )
    ),
    player_pos(X,Y),
    pokemon_on_tile(Name, _, X, Y, Level),
	% if pokemon is Mewtwo, set stats to (HP/ATK/DEF): 250 / 300 / 250, otherwise do the same as below
	(Name = mewtwo ->
		MaxHP is 250, MaxATK is 300, MaxDEF is 250, Skill1 = psychic_blast, Skill2 = mind_shock
	;
		pokemon(Name, _, _, BaseHP, BaseATK, BaseDEF, Skill1, Skill2, _, _),
		MaxHP is BaseHP + Level * 2, MaxATK is BaseATK + Level * 1, MaxDEF is BaseDEF + Level * 1,
		Effects = []),
	asserta(enemypokemon(0, Name, MaxHP, MaxHP, MaxATK, MaxATK, MaxDEF, MaxDEF, Skill1, Skill2, Level, 0, none, Effects)),
    battle_turn(player),
	!.


% --- Turn Handling ---
battle_turn(player) :-
    \+ is_battle_over,
    display_hp,
	mypokemon(Id, Name, HP, MaxHP, ATK, MaxATK, _, MaxDEF, S1, S2, L, E, NN, Effects),
	ResetDef is MaxDEF,
	retract(mypokemon(Id, Name, _, _, _, _, _, _, _, _, _, _, _, _)),
	asserta(mypokemon(Id, Name, HP, MaxHP, ATK, MaxATK, ResetDef, MaxDEF, S1, S2, L, E, NN, Effects)),
    mypokemon(_, _, _, _, _, _, _, _, S1, S2, _, _, _, Effects),
    (
        member(paralyze, Effects) -> random(1, 101, Chance), (Chance > 20 -> CanAct = true ; CanAct = false)
        ; CanAct = true
    ),
    (CanAct ->
		write('Giliranmu! Pilih opsi: \n1. Attack\n2. Defend\n3. Skill'), nl,
		write('Masukkan pilihan (1/2/3): '),
		read(Choice),
		(Choice = 1 -> 
			write('Kamu memilih untuk menyerang!\n'),
			use_skill_to_enemy(attack)
		; Choice = 2 ->
			write('Kamu memilih untuk bertahan!'),
			format("Kamu memilih untuk bertahan! Pertahanan ~w meningkat 30 persen untuk 1 turn.\n", [Name]),
			NewDEF is MaxDEF*130// 100, 
			retract(mypokemon(_, Name, _, _, _, _, _, _, _, _, _, _, _, _)),
			asserta(mypokemon(_, Name, HP, MaxHP, ATK, MaxATK, NewDEF, MaxDEF, S1, S2, L, E, NN, Effects))
		; Choice = 3 ->
			write('Kamu memilih untuk menggunakan skill!\n'),
			write('Pilih skill: '), nl,
			format("1. ~w\n2. ~w\n", [S1, S2]),
			write('Masukkan pilihan (1/2): '),
			read(SecondChoice), %wkwk lucu nama variabelnya
			(SecondChoice = 1 -> ChosenSkill = S1 ; ChosenSkill = S2),
			use_skill_to_enemy(ChosenSkill)
		)
    ;
        write('Pokemonmu tidak bisa bergerak!\n')
    ),
    process_my_effects,
	(Name = mewtwo -> true ; process_enemy_effects),
    battle_turn(enemy).

battle_turn(enemy) :-
    \+ is_battle_over,
    display_hp,
    write('Giliran musuh!\n'),
    enemypokemon(_, Name, HP, MaxHP, ATK, MaxATK, _, MaxDEF, S1, S2, L, E, NN, Effects),
	ResetDef is MaxDEF,
	retract(enemypokemon(_, Name, _, _, _, _, _, _, _, _, _, _, _, _)),
	asserta(enemypokemon(_, Name, HP, MaxHP, ATK, MaxATK, ResetDef, MaxDEF, S1, S2, L, E, NN, Effects)),
    random(1, 5, Choice), 
    (Choice = 1 -> enemy_use_skill(S1) ;
	 Choice = 2 -> enemy_use_skill(S2) ;
	 Choice = 3 -> enemy_use_skill(attack) ;
	 Choice = 4 ->
	 write('Musuh memilih untuk bertahan! Pertahanan meningkat 30 persen untuk 1 turn.\n'),
	 NewDEF is MaxDEF*130// 100,
	 retract(enemypokemon(_, Name, _, _, _, _, _, _, _, _, _, _, _, _)),
	 asserta(enemypokemon(_, Name, HP, MaxHP, ATK, MaxATK, NewDEF, MaxDEF, S1, S2, L, E, NN, Effects))
	),
    process_my_effects,
	(Name = mewtwo -> true ; process_enemy_effects),
	write('Tekan Enter untuk melanjutkan... (Jika di GNU, pastikan ada sesuatu sebelum  E.G. a.)'), nl,
    read(_),
    battle_turn(player).

battle_turn(_) :-
    display_battle_result.

% --- Display ---
display_hp :-
	write('=================================='), nl,
	write('Status Pertarungan:'), nl,
    mypokemon(Id, Me, HP1, Max1, _, _, _, _, _, _, _, _, NN, _),
    enemypokemon(_, Enemy, HP2, Max2, _, _, _, _, _, _, _, _, _, _),
    display_healthbar(NN, Me, HP1, Max1),
	display_healthbar('Musuh', Enemy, HP2, Max2),
	write('=================================='), nl.

display_healthbar(Name, Namepokemon, HP, MaxHP) :-
	Percent is (HP * 100) // MaxHP,
	BarLength is (Percent * 20) // 100,
	format('~w (~w)\n[', [Name, Namepokemon]),
	repeat_write(BarLength, '|'),
	Rest is 20 - BarLength,
	repeat_write(Rest, '-'),
	write('] '), write(Percent), write('%'), nl.

repeat_write(0, _) :- !.
repeat_write(N, Goal) :-
    N > 0,
    write(Goal),
    N1 is N - 1,
    repeat_write(N1, Goal).

display_battle_result :-
    mypokemon(_, Name1, HP1, _, _, _, _, _, _, _, _, _, _, _),
    enemypokemon(_, Name2, HP2, _, _, _, _, _, _, _, _, _, _, _),
    ( HP1 =< 0 -> format('~w telah kalah!\n', [Name1]), write('Loading party...\n'), update_party, switch_pokemon_if_possible
    ; HP2 =< 0 -> 
		format('~w telah dikalahkan!\n', [Name2]), 
		write('Kamu menang!\n'), 
		rewardexp,
		update_party,
		will_catch).

% Fungsi untuk ganti pokemon saat kalah
switch_pokemon_if_possible :-
    party(PartyList),
    findall(mypokemon(Idx, Species, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, S1, S2, Lvl, Exp, CustomName, Effects),
        (member(mypokemon(Idx, Species, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, S1, S2, Lvl, Exp, CustomName, Effects), PartyList),
         CurHp > 0), AliveList),
    ( AliveList = [] ->
        write('Semua Pokemon di party sudah dikalahkan! Game Over.\n')
    ;
        (AliveList = [OnlyOne] ->
            OnlyOne = mypokemon(NewIdx, NewSpecies, NewCurHp, NewMaxHp, NewCurAtk, NewMaxAtk, NewCurDef, NewMaxDef, NewS1, NewS2, NewLvl, NewExp, NewCustomName, NewEffects),
            retractall(mypokemon(_,_,_,_,_,_,_,_,_,_,_,_,_,_)),
            asserta(mypokemon(NewIdx, NewSpecies, NewCurHp, NewMaxHp, NewCurAtk, NewMaxAtk, NewCurDef, NewMaxDef, NewS1, NewS2, NewLvl, NewExp, NewCustomName, NewEffects)),
            write('Pokemon diganti otomatis ke: '), write(NewCustomName), nl,
            battle_turn(player)
        ;
            write('Pilih Pokemon dari party untuk bertarung:\n'),
            print_party_with_index(AliveList, 0),
            write('Masukkan nomor pilihan: '), read(Choice),
            nth0(Choice, AliveList, mypokemon(NewIdx, NewSpecies, NewCurHp, NewMaxHp, NewCurAtk, NewMaxAtk, NewCurDef, NewMaxDef, NewS1, NewS2, NewLvl, NewExp, NewCustomName, NewEffects)),
            retractall(mypokemon(_,_,_,_,_,_,_,_,_,_,_,_,_,_)),
            asserta(mypokemon(NewIdx, NewSpecies, NewCurHp, NewMaxHp, NewCurAtk, NewMaxAtk, NewCurDef, NewMaxDef, NewS1, NewS2, NewLvl, NewExp, NewCustomName, NewEffects)),
            write('Kamu telah mengganti Pokemon ke: '), write(NewCustomName), nl,
            write('Pokemon diganti! Pertarungan dilanjutkan.\n'),
            nl,
            battle_turn(player)
        )
    ).

% Fungsi untuk memberikan EXP setelah menang
% Rumus EXP: 10 untuk common, 20 untuk rare, 30 untuk epic, 50 untuk legendary
rewardexp :-
    mypokemon(Id, Name, HP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, Level, Exp, NewName, Effects),
    enemypokemon(_, EnemyName, _, _, _, _, _, _, _, _, EnemyLevel, _, _, _),
    pokemon(EnemyName,Rarity, _, _, _, _, _, _, _, _),  
    (
        Rarity = common -> ExpGain is 10
        ; Rarity = rare -> ExpGain is 20
        ; Rarity = epic -> ExpGain is 30
        ; Rarity = legendary -> ExpGain is 50
    ),
	FinalGain is ExpGain + EnemyLevel * 2,
    NewExp is Exp + FinalGain,
    format('~w mendapatkan ~w EXP!\n', [Name, FinalGain]),
    retract(mypokemon(Id, Name, _, _, _, _, _, _, _, _, Level, Exp, NewName, Effects)),
    asserta(mypokemon(Id, Name, HP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, Level, NewExp, NewName, Effects)).
    level_up.

level_up :-
	mypokemon(Id, Name, HP, MaxHP, ATK, MaxATK, DEF, MaxDEF, S1, S2, Level, Exp, NewName, Effects),
	pokemon(Name, Rarity, _, _, _, _, _, _, EvLvl, EvTo),
	(
		Rarity = common -> LevelUpThreshold is Level * 20
	; Rarity = rare -> LevelUpThreshold is Level * 30
	; Rarity = epic -> LevelUpThreshold is Level * 40
	; Rarity = legendary -> LevelUpThreshold is Level * 50
	),
	(Exp >= LevelUpThreshold ->
		NewLevel is Level + 1,
		NewMaxHP is MaxHP + 2,  
		NewATK is MaxATK + 1,   
		NewDEF is MaxDEF + 1,   
		format('~w naik level menjadi Lv. ~w!\n', [Name, NewLevel]),
		retractall(mypokemon(Id, Name, _, _, _, _, _, _, _, _, Level, Exp, NewName, Effects)),
		asserta(mypokemon(Id, Name, HP, NewMaxHP, ATK, NewATK, DEF, NewDEF, S1, S2, NewLevel, Exp - LevelUpThreshold, NewName, Effects)),
		% Jika Pokemon berevolusi
		(EvTo \= none, NewLevel = EvLvl ->
			format('~w berevolusi menjadi ~w!\n', [Name, EvTo]),
			retract(mypokemon(Id, Name, _, _, _, _, _, _, _, _, NewLevel, Exp, NewName, Effects)),
			asserta(mypokemon(Id, EvTo, NewMaxHP, NewMaxHP, NewATK, NewATK, NewDEF, NewDEF, S1, S2, EvLvl, Exp - LevelUpThreshold, EvTo, Effects))
		; true),
		level_up % Panggil level_up lagi untuk cek apakah masih bisa naik level
	).
	
will_catch :-
	enemypokemon(_, EnemyName, _, _, _, _, _, _, _, _, _, _, _, _),
    has_item(pokeball(empty)),
	write('Anda telah mengalahkan Pokemon: '), write(EnemyName), nl,
	write('Apakah Anda ingin menangkapnya? (y/n): '), 
	read(Response),
	(Response = 'y' -> obtain_pokemon ;
	Response = 'n' -> write('Anda memilih untuk tidak menangkap Pokemon tersebut.'), nl ).
obtain_pokemon :-
    enemypokemon(_, EnemyName, _, _, _, _, _, _, _, _, EnemyLevel, _, _, _),
    write('Berhasil menangkap Pokemon!'), nl,
   	inputPokemonNameHelper(CustomName, EnemyName),
	create_mypokemon(EnemyName, CustomName, EnemyLevel, NewPoke),
	fill_first_empty_pokeball(NewPoke, _),
	format('~w telah masuk ke pokeball di tas Anda!~n', [CustomName]),
	player_pos(X, Y),
	retract(pokemon_on_tile(EnemyName, _, X, Y, EnemyLevel)),
	write('Gunakan setParty(PartyIndex, BagIndex) untuk memasukkan ke party.'), nl,
	end_encounter,
	showMap.

is_battle_over :-
    mypokemon(_, _, HP1, _, _, _, _, _, _, _, _, _, _, _),
    enemypokemon(_, _, HP2, _, _, _, _, _, _, _, _, _, _, _),
    (HP1 =<0;HP2=<0).
