/* Rumus Catch Rate yang baru */
calculate_catch_rate(Name, CatchRate) :-
    randomize,
    pokemon(Name, Rarity, _, _, _, _, _, _, _, _),
    ( Rarity = legendary -> RarityValue = 280
    ; Rarity = epic      -> RarityValue = 25
    ; Rarity = rare      -> RarityValue = 30
    ;                      RarityValue = 40 ),  % untuk common
    random(0, 36, RandomValue),  % random(0, 36) menghasilkan angka 0-35
    CatchRate is RarityValue + RandomValue.

/* Fungsi utama tangkap yang diperbarui */
attempt_catch(Name) :-
    has_item(pokeball),
    calculate_catch_rate(Name, CatchRate),
    random(0, 101, Roll),  % menghasilkan angka 0-100
    ( Roll =< CatchRate ->  % jika Roll <= CatchRate maka berhasil
        write('Berhasil menangkap Pokemon!'), nl,
        remove_from_bag(pokeball),
        input_pokemon_name(Name, CustomName),
        create_mypokemon(Name, CustomName, NewPoke),
        add_to_party_or_bag(NewPoke)
    ;
        write('Gagal menangkap Pokemon.'), nl,
        remove_from_bag(pokeball),
        fail
    ).

/* Minta nama dari pemain */
input_pokemon_name(Species, CustomName) :-
    format('Beri nama untuk ~w: ', [Species]),
    read(CustomName).

/* Masukkan ke party jika belum penuh, jika penuh masukkan ke bag */
add_to_party_or_bag(Mon) :-
    party(Party),
    length_list(Party, Len),
    Mon = mypokemon(_, _, _, _, _, _, _, _, _, _, _, _, CustomName),
    ( Len < 4 ->
        add_to_party(Mon),
        format('~w telah ditambahkan ke party Anda!', [CustomName]), nl
    ;   add_to_bag(Mon),
        format('Party penuh. ~w masuk ke tas.', [CustomName]), nl
    ).

/* Buat struktur mypokemon */
create_mypokemon(Species, CustomName, M) :-
    pokemon(Species, _, _, HP, Atk, Def, Skill1, Skill2, _, _),
    Level = 1, Exp = 0,
    M = mypokemon(_, Species, HP, HP, Atk, Atk, Def, Def, Skill1, Skill2, Level, Exp, CustomName).