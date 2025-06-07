:- dynamic(encounter_active/2).

/* Memulai encounter jika ada Pokemon di lokasi pemain */
start_encounter :-
    game_started,
    player_pos(X, Y),
    pokemon_on_tile(Name, _, X, Y, Level),
    \+ encounter_active(_, _),
    assertz(encounter_active(Name, Level)),
    pokemon(Name, _, _, BaseHP, BaseAtk, BaseDef, Skill1, Skill2, _, _),
    HP is BaseHP + (Level * 2),
    Atk is BaseAtk + Level,
    Def is BaseDef + Level,
    assertz(enemypokemon(0, Name, HP, HP, Atk, Atk, Def, Def, Skill1, Skill2, Level, [])),
    format('Kamu bertemu dengan Pokemon liar: ~w (Lv.~w)!~n', [Name, Level]).

/* Mengakhiri encounter */
end_encounter :-
    retractall(encounter_active(_, _)),
    retractall(enemypokemon(_, _, _, _, _, _, _, _, _, _, _, _)),
    write('Encounter selesai.'), nl.

/* Mengecek apakah encounter aktif */
check_encounter :-
    encounter_active(Name, Level),
    format('Encounter aktif dengan ~w Lv.~w~n', [Name, Level]), !.
check_encounter :-
    write('Tidak ada encounter yang sedang berlangsung.'), nl.

/* Untuk menambahkan Pokemon liar di map secara manual */
spawn_pokemon(Name, X, Y, Level) :-
    pokemon(Name, Rarity, _, _, _, _, _, _, _, _),
    assertz(pokemon_on_tile(Name, Rarity, X, Y, Level)),
    format('Pokemon ~w (Lv.~w) telah muncul di lokasi (~w,~w).~n', [Name, Level, X, Y]).

/* Bersihkan semua pokemon liar dari map */
clear_all_wild_pokemon :-
    retractall(pokemon_on_tile(_, _, _, _, _)),
    write('Semua Pokemon liar telah dihapus dari map.'), nl.

/* Untuk menampilkan semua Pokemon liar di map (debug) */
list_all_wild_pokemon :-
    forall(pokemon_on_tile(Name, _, X, Y, Level),
        format('~w Lv.~w ada di tile (~w,~w)~n', [Name, Level, X, Y])).