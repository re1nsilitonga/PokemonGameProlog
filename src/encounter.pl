:- include('pokemon.pl').

% encounter_active(PokemonName, Level)
:- dynamic(encounter_active/2).

% Memicu encounter jika berada di tile tertentu
trigger_encounter :-
    player_position(X, Y),
    is_grass_tile(X, Y),
    \+ encounter_active(_, _),
    random_encounter_pokemon(PokeName, Level),
    assertz(encounter_active(PokeName, Level)),
    write('Pokemon liar muncul: '), write(PokeName), write(' (Lv '), write(Level), write(')!'), nl.

% Rule untuk menentukan tile rumput (hanya untuk percobaan lokal) 
is_grass_tile(X, Y) :-
    X >= 2, X =< 5,
    Y >= 2, Y =< 5.

% Memilih pokemon liar secara acak dari daftar pokemon
random_encounter_pokemon(PokeName, Level) :-
    findall(Name, pokemon(Name, _, _, _, _, _, _, _, _, _), List),
    random_member(PokeName, List),
    random(1, 6, Level). % Level 1-5

% Mengakhiri encounter (misal setelah battle atau lari)
end_encounter :-
    retractall(encounter_active(_, _)),
    write('Encounter selesai.'), nl.

% Cek apakah sedang encounter
is_in_encounter :-
    encounter_active(PokeName, Level),
    write('Sedang encounter dengan '), write(PokeName), write(' (Lv '), write(Level), write(').'), nl.