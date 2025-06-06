init_bag :-
    retractall(bag(_)),
    create_pokeballs(20, Pokeballs),
    assertz(bag(Pokeballs)).

create_pokeballs(0, []) :- !.
create_pokeballs(N, [pokeball|T]) :-
    N > 0,
    N1 is N - 1,
    create_pokeballs(N1, T).

add_to_bag(pokeball) :-
    bag(Bag),
    count_pokeballs(Bag, Count),
    Count >= 20,
    !,
    write('Anda sudah memiliki maksimal 20 pokeball!'), nl.

add_to_bag(Item) :-
    bag(Bag),
    length(Bag, Len),
    Len < 40,
    append(Bag, [Item], NewBag),
    retract(bag(Bag)),
    assertz(bag(NewBag)),
    write('Berhasil ditambahkan ke tas.'), nl.

remove_from_bag(Item) :-
    bag(Bag),
    remove_item(Bag, Item, NewBag),
    retract(bag(Bag)),
    assertz(bag(NewBag)),
    write(Item), write(' dihapus dari tas.'), nl,
    !.

remove_from_bag(Item) :-
    write('Item '), write(Item), write(' tidak ditemukan di tas.'), nl,
    fail.

/* Show Bag */
show_bag :-
    bag(Bag),
    count_items(Bag, ItemCounts),
    write('════════════════════════════════════════════════'), nl,
    write('                    YOUR BAG                    '), nl,
    write('════════════════════════════════════════════════'), nl,
    display_bag_items(ItemCounts),
    write('════════════════════════════════════════════════'), nl.

count_items([], []).
count_items([H|T], Counts) :-
    count_items(T, Counts1),
    ( select((H-N), Counts1, Rest) ->
        N1 is N + 1,
        Counts = [(H-N1)|Rest]
    ; Counts = [(H-1)|Counts1]
    ).

display_bag_items([]).
display_bag_items([(Item-Count)|T]) :-
    ( Item == pokeball ->
        write('  • POKÉBALLS: '), write(Count),
        (Count < 10 -> write(' ') ; true),
        write('                        '), nl
    ; atom(Item) ->
        write('  • '), write(Item), write(': '), write(Count),
        (Count < 10 -> write(' ') ; true),
        write('                           '), nl
    ; Item = mypokemon(_,Name,_,_,_,_,_,_,_,_,Level,_,_) ->
        write('  • '), write(Name), write(' (Lv.'), 
        (Level < 10 -> write(' ') ; true), write(Level),
        write(')                      '), nl
    ),
    display_bag_items(T).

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