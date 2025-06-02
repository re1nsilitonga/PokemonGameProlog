:- include('pokemon.pl').

init_party :-
    retractall(party(_)),
    assertz(party([])).

/* Show Party */
show_party :-
    party(PartyList),
    (   PartyList = [] ->
        write('Party kosong.'), nl
    ;   write('Party aktif:'), nl,
        forall(
            member(Mon, PartyList),
            (
                mypokemon(Mon, Name, CurHp, MaxHp, _, _, _, _, _, _, Level, Exp, _),
                write('- '), write(Name),
                write(' (HP: '), write(CurHp), write('/'), write(MaxHp), write(', Lv: '), write(Level), write(', Exp: '), write(Exp), write(')'), nl,
                show_pokemon_detail(Name)
            )
        )
    ), !.
show_party :-
    write('Party kosong.'), nl.

print_party([]).
print_party([mypokemon(_, Name, CurHp, _, _, _, _, _, _, _, Lvl, Exp, _)|T]) :-
    write('- '), write(Name), write(' (HP: '), write(CurHp),
    write(', Lv: '), write(Lvl), write(', Exp: '), write(Exp), write(')'), nl,
    print_party(T).

add_to_party(Mon) :-
    party(Party),
    length_list(Party, Len),
    ( Len < 4 ->
        append_list(Party, [Mon], NewParty),
        retract(party(Party)),
        assertz(party(NewParty)),
        Mon = mypokemon(_, Name, _, _, _, _, _, _, _, _, _, _, _),
        write(Name), write(' dimasukkan ke party.'), nl
    ; write('Party penuh! Tidak bisa menambahkan.'), nl
    ).

% Utility function reused
length_list([], 0).
length_list([_|T], N) :-
    length_list(T, N1),
    N is N1 + 1.

append_list([], L, L).
append_list([H|T], L, [H|R]) :-
    append_list(T, L, R).