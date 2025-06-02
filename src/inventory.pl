:- include('pokemon.pl').

init_bag :-
    retractall(bag(_)),
    assertz(bag([])).

add_to_bag(Item) :-
    bag(Bag),
    length_list(Bag, Len),
    ( Len < 40 ->
        append_list(Bag, [Item], NewBag),
        retract(bag(Bag)),
        assertz(bag(NewBag)),
        write(Item), write(' ditambahkan ke tas.'), nl
    ; write('Tas penuh! Tidak bisa menambahkan item lagi.'), nl
    ).

remove_from_bag(Item) :-
    bag(Bag),
    remove_item(Bag, Item, NewBag),
    !,
    retract(bag(Bag)),
    assertz(bag(NewBag)),
    write(Item), write(' dihapus dari tas.'), nl.

remove_from_bag(Item) :-
    write('Item '), write(Item), write(' tidak ditemukan di tas.'), nl.

/* Show Bag */
show_bag :-
    inventory(List),
    (   List = [] ->
        write('Tas kosong.'), nl
    ;   write('Isi tas:'), nl,
        forall(member(Item, List), (write('- '), write(Item), nl))
    ), !.
show_bag :-
    write('Tas kosong.'), nl.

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

/* Show Pokemon Detail */
show_pokemon_detail(Name) :-
    pokemon(Name, Rarity, Type, BaseHp, BaseAtk, BaseDef, Skill1, Skill2, EvLvl, EvTo),
    write('  Rarity : '), write(Rarity), nl,
    write('  Type   : '), write(Type), nl,
    write('  Base   : HP '), write(BaseHp), write(' / ATK '), write(BaseAtk), write(' / DEF '), write(BaseDef), nl,
    write('  Skill1 : '), write(Skill1), nl,
    (Skill2 \= none -> write('  Skill2 : '), write(Skill2), nl ; true),
    (EvLvl > 0 -> write('  Evolusi ke: '), write(EvTo), write(' (Lv '), write(EvLvl), write(')'), nl ; true),
    nl, !.
show_pokemon_detail(_) :- !.

has_item(Item) :-
    bag(Bag),
    member(Item, Bag), !.

has_item(Item) :-
    write('Tidak punya '), write(Item), write('!'), nl,
    fail.

% Utility functions
print_list([]).
print_list([H|T]) :-
    write('- '), write(H), nl,
    print_list(T).

length_list([], 0).
length_list([_|T], N) :-
    length_list(T, N1),
    N is N1 + 1.

append_list([], L, L).
append_list([H|T], L, [H|R]) :-
    append_list(T, L, R).

remove_item([X|T], X, T).
remove_item([H|T], X, [H|R]) :-
    remove_item(T, X, R).