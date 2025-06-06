init_party :-
    retractall(party(_)),
    assertz(party([])).

/* Show Party */
show_party :-
    party(PartyList),
    (   PartyList = [] ->
        write('Party kosong.'), nl
    ;   write('Party aktif:'), nl,
        print_party(PartyList)  % Menggunakan print_party yang sudah ada
    ), !.
show_party :-
    write('Party kosong.'), nl.

print_party([]).
print_party([mypokemon(_, Name, CurHp, MaxHp, _, _, _, _, _, _, Lvl, Exp, NewName)|T]) :-
    write('- '), write(NewName), write(' ('), write(Name), write(')'), write(' (HP: '), write(CurHp), write('/'), write(MaxHp),
    write(', Lv: '), write(Lvl), write(', Exp: '), write(Exp), write(')'), nl,
    print_party(T).

add_to_party(Mon) :-
    party(Party),
    length_list(Party, Len),
    ( Len < 4 ->
        Mon = mypokemon(_, _, _, _, _, _, _, _, _, _, _, _, CustomName),
        ( member(mypokemon(_, _, _, _, _, _, _, _, _, _, _, _, CustomName), Party) ->
            write('Sudah ada Pokémon dengan nama '), write(CustomName), write(' di party! Gunakan nama unik.'), nl
        ;
            append_list(Party, [Mon], NewParty),
            retract(party(Party)),
            assertz(party(NewParty)),
            write(CustomName), write(' dimasukkan ke party.'), nl
        )
    ; write('Party penuh! Tidak bisa menambahkan.'), nl
    ).

length_list([], 0).
length_list([_|T], N) :-
    length_list(T, N1),
    N is N1 + 1.

append_list([], L, L).
append_list([H|T], L, [H|R]) :-
    append_list(T, L, R).