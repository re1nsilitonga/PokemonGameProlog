:- include('pokemon.pl').
:- dynamic(pokeball/3).

calculate_catch_rate(Name, Rate) :-
    pokemon(Name, Rarity, _, HP, _, _, _, _, _, _),
    ( Rarity = legendary -> Base is 10
    ; Rarity = epic      -> Base is 25
    ; Rarity = rare      -> Base is 40
    ; Base is 60 ),
    Rate is Base.

attempt_catch(Name) :-
    has_item(pokeball),
    calculate_catch_rate(Name, Rate),
    random(1, 101, Roll),
    ( Roll =< Rate ->
        write('Berhasil menangkap Pokemon!'), nl,
        remove_from_bag(pokeball),
        create_mypokemon(Name, NewPoke),
        assertz(pokeball(_, filled, Name)),
        add_to_party_if_possible(NewPoke)
    ; write('Gagal menangkap Pokemon.'), nl,
      remove_from_bag(pokeball)
    ).

add_to_party_if_possible(Mon) :-
    party(Party),
    length_list(Party, Len),
    ( Len < 4 ->
        add_to_party(Mon)
    ; write('Party penuh! Pokemon masuk ke pokeball saja.'), nl
    ).

create_mypokemon(Name, M) :-
    pokemon(Name, _, _, MaxHp, MaxAtk, MaxDef, Skill1, Skill2, _, _),
    Level = 1, Exp = 0,
    M = mypokemon(_, Name, MaxHp, MaxHp, MaxAtk, MaxAtk, MaxDef, MaxDef, Skill1, Skill2, Level, Exp, Name).

% Utility: length (karena GNU tidak punya length/2)
length_list([], 0).
length_list([_|T], N) :-
    length_list(T, N1),
    N is N1 + 1.