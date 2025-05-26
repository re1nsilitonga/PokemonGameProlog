:- dynamic(bag/1).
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

show_bag :-
    bag(Bag),
    ( Bag = [] ->
        write('Tas kosong.'), nl
    ; write('Isi tas:'), nl,
      print_list(Bag)
    ).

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