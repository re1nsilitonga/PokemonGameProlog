/* Check apakah game sudah berakhir (langkah sisa = 0) */
check_endgame :-
    moves_left(M),
    M =< 0,
    game_started,
    retract(game_started),
    write('Langkahmu telah habis... Tapi sesuatu muncul!'), nl,
    sleep(1),
    trigger_final_boss_battle.

trigger_final_boss_battle :-
    nl,
    write('======================================='), nl,
    write('        FINAL TRIAL: MEWTWO’S WRATH    '), nl,
    write('======================================='), nl,
    sleep(1),
    write('Dimensi bergetar, Dunia berguncang... Mewtwo muncul!'), nl,
    sleep(1),
    setup_final_boss,
    boss_battle_loop.

setup_final_boss :-
    retractall(enemypokemon(_,_,_,_,_,_,_,_,_,_,_,_)),
    assertz(enemypokemon(
        99, mewtwo, 250, 250, 300, 300, 250, 250,
        psychic_blast, mind_shock, 20, []
    )),
    assertz(boss_cooldown(0)).

% Placeholder
boss_battle_loop :-
    repeat,
    % Tampilkan status pertarungan
    nl, write('--- STATUS BATTLE ---'), nl,
    showPartyBoss,
    enemypokemon(_, EnemyName, EnemyHP, EnemyMaxHP, _, _, _, _, _, _, _, _),
    format('Boss: ~w [HP: ~w/~w]~n', [EnemyName, EnemyHP, EnemyMaxHP]),

    % Giliran pemain
    player_boss_turn,
    
    % Cek akhir game
    ( \+ enemypokemon(_, _, HP, _, _, _, _, _, _, _, _, _), HP =< 0 ->
        write('Selamat! Kamu mengalahkan Mewtwo!'), nl,
        display_final_results, halt
    ; all_party_fainted ->
        write('Seluruh timmu tumbang. Mewtwo menang...'), nl,
        display_final_results, halt
    ; true ),

    % Giliran musuh
    boss_turn,

    % Cek akhir game lagi
    ( \+ enemypokemon(_, _, HP2, _, _, _, _, _, _, _, _, _), HP2 =< 0 ->
        write('Selamat! Kamu mengalahkan Mewtwo!'), nl,
        display_final_results, halt
    ; all_party_fainted ->
        write('Seluruh timmu tumbang. Mewtwo menang...'), nl,
        display_final_results, halt
    ; fail ). % ulangi loop

player_boss_turn :-
    nl, write('Giliranmu! Pilih aksi:'), nl,
    write('1. Serang menggunakan Pokemon pertama di party'), nl,
    write('2. Gunakan item dari tas'), nl,
    write('3. Kelola party'), nl,
    write('Pilihan (1-3): '),
    read(Choice),
    handle_player_choice(Choice).

handle_player_choice(1) :-
    party(Party),
    Party = [First|_],
    ( First = none ->
        write('Slot pertama kosong!'), nl,
        player_boss_turn
    ; First = mypokemon(_, Name, HP, _, Atk, _, _, _, Skill1, Skill2, _, _, _, _),
      ( HP =< 0 ->
          write(Name), write(' pingsan! Ganti Pokemon dulu.'), nl,
          player_boss_turn
      ;
          format('~w menyerang dengan ~w!~n', [Name, Skill1]),
          damage_to_boss(Atk)
      )).

handle_player_choice(2) :-
    showBagBoss,
    write('Gunakan item belum diimplementasi (placeholder).'), nl,
    player_boss_turn.  % setelahnya kembali ke pilihan agar tidak skip giliran

handle_player_choice(3) :-
    showBagBoss,
    showPartyBoss,
    write('Masukkan index party yang ingin diubah (0-3): '), read(PIdx),
    write('Masukkan index dari bag untuk dimasukkan: '), read(BIdx),
    ( setParty(PIdx, BIdx) -> true ; true ),
    player_boss_turn.

handle_player_choice(_) :-
    write('Pilihan tidak valid!'), nl,
    player_boss_turn.

all_party_fainted :-
    party(Party),
    forall(member(mypokemon(_, _, CurHp, _, _, _, _, _, _, _, _, _, _, _), Party), CurHp =< 0).

boss_turn :-
    write('Giliran Mewtwo...'), nl,
    random(1, 100, R),
    boss_cooldown(CD),
    ( R =< 40 -> boss_attack
    ; R =< 70 -> boss_defend
    ; CD =< 0 -> boss_mind_shock, retract(boss_cooldown(_)), assertz(boss_cooldown(2))
    ; boss_psychic_blast ),
    update_boss_cooldown.

update_boss_cooldown :-
    boss_cooldown(CD),
    CD > 0 -> CD1 is CD - 1, retract(boss_cooldown(CD)), assertz(boss_cooldown(CD1)) ; true.

boss_attack :-
    write('Mewtwo menyerang dengan serangan biasa!'), nl,
    damage_single(150).

boss_defend :-
    write('Mewtwo membentuk perisai psikis, DEF naik untuk 1 turn!'), nl.

boss_psychic_blast :-
    write('Mewtwo menggunakan Psychic Blast!'), nl,
    damage_single(200),
    random_between(1,100,R),
    (R =< 20 -> write('Pokemonmu menjadi bingung dan kehilangan 1 giliran!'), nl ; true).

boss_mind_shock :-
    write('Mewtwo menggunakan Mind Shock ke seluruh tim!'), nl,
    damage_all(150).

% Damage ke satu target
damage_single(Dmg) :-
    party([First|Rest]),
    First = mypokemon(Idx, Name, HP, MaxHP, Atk, MaxAtk, Def, MaxDef, S1, S2, Lvl, Exp, NewName, Effects),
    NewHP is max(0, HP - Dmg),
    retract(mypokemon(Idx, Name, HP, MaxHP, Atk, MaxAtk, Def, MaxDef, S1, S2, Lvl, Exp, NewName, Effects)),
    assertz(mypokemon(Idx, Name, NewHP, MaxHP, Atk, MaxAtk, Def, MaxDef, S1, S2, Lvl, Exp, NewName, Effects)),
    format('~w terkena ~w damage. HP tersisa: ~w~n', [Name, Dmg, NewHP]).

% Area damage
damage_all(Dmg) :-
    party(Party),
    forall(member(P, Party), (
        P = mypokemon(I, N, HP, MaxHP, A, MaxA, D, MaxD, S1, S2, L, E, CN, Eff),
        NewHP is max(0, HP - Dmg),
        retract(mypokemon(I, N, HP, MaxHP, A, MaxA, D, MaxD, S1, S2, L, E, CN, Eff)),
        assertz(mypokemon(I, N, NewHP, MaxHP, A, MaxA, D, MaxD, S1, S2, L, E, CN, Eff)),
        format('~w terkena ~w damage. HP tersisa: ~w~n', [N, Dmg, NewHP])
    )).

damage_to_boss(Dmg) :-
    enemypokemon(ID, Name, HP, MaxHP, Atk, MaxAtk, Def, MaxDef, S1, S2, Lv, Effects),
    RealDmg is max(1, Dmg - Def // 10),
    NewHP is max(0, HP - RealDmg),
    retract(enemypokemon(ID, Name, HP, MaxHP, Atk, MaxAtk, Def, MaxDef, S1, S2, Lv, Effects)),
    assertz(enemypokemon(ID, Name, NewHP, MaxHP, Atk, MaxAtk, Def, MaxDef, S1, S2, Lv, Effects)),
    format('Mewtwo terkena ~w damage! HP tersisa: ~w~n', [RealDmg, NewHP]).