/* Memulai encounter jika ada Pokemon di lokasi pemain */
start_encounter :-
    game_started,
    player_pos(X, Y),
    pokemon_on_tile(Name, Rarity, X, Y, Level),
    \+ encounter_active(_, _),
    assertz(encounter_active(Name, Level)),
    format('Kamu bertemu dengan Pokemon liar: ~w (Lv.~w, Rarity: ~w)!~n', [Name, Level, Rarity]),
    write('Pilih aksi:'), nl,
    write('1. Bertarung'), nl,
    write('2. Tangkap'), nl,
    write('3. Kabur'), nl,
    write('Masukkan pilihan (1/2/3): '),
    read_encounter_choice.

/* Membaca pilihan pemain dalam encounter */
read_encounter_choice :-
    read(Choice),
    (   Choice = 1 -> start_battle
    ;   Choice = 2 -> attempt_catch 
    ;   Choice = 3 -> flee_encounter
    ;   write('Pilihan tidak valid! Masukkan 1, 2, atau 3: '), nl,
        read_encounter_choice
    ).

/* Kabur dari encounter */
flee_encounter :-
    write('Kamu kabur dari Pokemon liar!'), nl,
    end_encounter,
    showMap.

/* Mengakhiri encounter */
end_encounter :-
    retractall(encounter_active(_, _)),
    retractall(enemypokemon(_, _, _, _, _, _, _, _, _, _, _, _, _, _)).