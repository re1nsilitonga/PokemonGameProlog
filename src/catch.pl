/* Rumus Catch Rate */
calculate_catch_rate(Name, CatchRate) :-
    randomize,
    pokemon(Name, Rarity, _, _, _, _, _, _, _, _),
    ( Rarity = legendary -> RarityValue = 280
    ; Rarity = epic      -> RarityValue = 25
    ; Rarity = rare      -> RarityValue = 30
    ;                      RarityValue = 40 ),  % untuk common
    random(0, 36, RandomValue),  % random(0, 36) menghasilkan angka 0-35
    CatchRate is RarityValue + RandomValue.

/* Fungsi utama tangkap pokemon */
attempt_catch :-
    encounter_active(Name, Level),
    player_pos(X, Y),
    (   has_item(pokeball(empty)) ->
        calculate_catch_rate(Name, CatchRate),
        random(0, 101, Roll),
        format('Melempar Pokeball... (Need: ~w, Roll: ~w)~n', [CatchRate, Roll]),
        (   Roll =< CatchRate ->
            write('Berhasil menangkap Pokemon!'), nl,
            input_pokemon_name(Name, CustomName),
            create_mypokemon(Name, CustomName, Level, NewPoke),
            fill_first_empty_pokeball(NewPoke, _),
            format('~w telah masuk ke pokeball di tas Anda!~n', [CustomName]),
            retract(pokemon_on_tile(Name, _, X, Y, Level)),
            write('Gunakan setParty(PartyIndex, BagIndex) untuk memasukkan ke party.'), nl,
            end_encounter,
            showMap
        ;   write('Pokemon berhasil kabur dari Pokeball!'), nl,
            remove_from_bag(pokeball(empty)),
            write('Kamu kehilangan 1 Pokeball kosong.'), nl,
            flee_encounter
        )
    ;   write('Kamu tidak memiliki Pokeball kosong!'), nl,
        write('Kembali ke pilihan...'), nl,
        start_encounter
    ).

/* Minta nama dari pemain */
input_pokemon_name(Species, CustomName) :-
    format('Beri nama untuk ~w: ', [Species]),
    read(CustomName).

/* Buat struktur mypokemon */
create_mypokemon(Species, CustomName, Level, M) :-
    pokemon(Species, _, _, HPBase, AtkBase, DefBase, Skill1, Skill2, _, _),
    HP is HPBase + (Level * 2),
    Atk is AtkBase + Level,
    Def is DefBase + Level,
    Exp = 0,
    CurEffects = [],
    M = mypokemon(_, Species, HP, HP, Atk, Atk, Def, Def, Skill1, Skill2, Level, Exp, CustomName, CurEffects).
