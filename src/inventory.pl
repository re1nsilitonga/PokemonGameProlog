init_bag :-
    retractall(bag(_)),
    create_initial_pokeballs(20, InitialBag),
    assertz(bag(InitialBag)).

/* Helper untuk membuat 20 pokeball kosong di awal */
create_initial_pokeballs(0, []) :- !.
create_initial_pokeballs(N, [pokeball(empty)|Rest]) :-
    N > 0,
    N1 is N - 1,
    create_initial_pokeballs(N1, Rest).

add_empty_pokeball :-
    bag(Bag),
    append(Bag, [pokeball(empty)], NewBag),
    retract(bag(Bag)),
    assertz(bag(NewBag)).

/* Tidak perlu lagi karena pokeball sudah dibuat di init_bag */
% give_starter_pokeballs :-
%     forall(between(1, 20, _), add_empty_pokeball).

fill_first_empty_pokeball(Mypoke, NewBag) :-
    bag(Bag),
    fill_first_empty_pokeball_helper(Bag, Mypoke, NewBag),
    retract(bag(Bag)),
    assertz(bag(NewBag)).

fill_first_empty_pokeball_helper([], _, []) :- fail.
fill_first_empty_pokeball_helper([pokeball(empty)|T], Mypoke, [pokeball(Mypoke)|T]).
fill_first_empty_pokeball_helper([H|T], Mypoke, [H|R]) :-
    fill_first_empty_pokeball_helper(T, Mypoke, R).

showBag :-
    game_started,
    bag(Bag),
    count_pokeballs(Bag, EmptyCount, FilledList),
    length(FilledList, FilledCount),
    write('════════════════════════════════════════════════'), nl,
    write('                    YOUR BAG                    '), nl,
    write('════════════════════════════════════════════════'), nl,
    write('• Pokéball Kosong: '), write(EmptyCount), nl,
    nl,
    ( FilledCount > 0 ->
        write('• Pokéball Terisi: '), write(FilledCount), nl,
        write('=== ISI POKEBALL ==='), nl,
        print_filled_pokeballs_numbered_with_real_index(Bag)
    ; write('• Pokéball Terisi: 0'), nl ),
    write('════════════════════════════════════════════════'), nl,
    !.

showBag :-
    \+ game_started,
    write('Game belum dimulai!'), nl.

showBagBoss :-
    bag(Bag),
    count_pokeballs(Bag, EmptyCount, FilledList),
    length(FilledList, FilledCount),
    write('════════════════════════════════════════════════'), nl,
    write('                    YOUR BAG                    '), nl,
    write('════════════════════════════════════════════════'), nl,
    write('• Pokéball Kosong: '), write(EmptyCount), nl,
    nl,
    ( FilledCount > 0 ->
        write('• Pokéball Terisi: '), write(FilledCount), nl,
        write('=== ISI POKEBALL ==='), nl,
        print_filled_pokeballs_numbered_with_real_index(Bag)
    ; write('• Pokéball Terisi: 0'), nl ),
    write('════════════════════════════════════════════════'), nl,
    !.

count_pokeballs([], 0, []).
count_pokeballs([pokeball(empty)|T], N, F) :-
    count_pokeballs(T, N1, F),
    N is N1 + 1.
count_pokeballs([pokeball(Mypoke)|T], N, [Mypoke|F]) :-
    count_pokeballs(T, N, F).
count_pokeballs([_|T], N, F) :-
    count_pokeballs(T, N, F).

print_filled_pokeballs_numbered_with_real_index(Bag) :-
    print_filled_pokeballs_with_real_index(Bag, 0).

print_filled_pokeballs_with_real_index([], _).
print_filled_pokeballs_with_real_index([pokeball(empty)|T], Index) :-
    NextIndex is Index + 1,
    print_filled_pokeballs_with_real_index(T, NextIndex).
print_filled_pokeballs_with_real_index([pokeball(mypokemon(_, Species, CurHp, MaxHp, _, _, _, _, _, _, Level, Exp, CustomName, _))|T], Index) :-
    write('['), write(Index), write('] '), write(CustomName), write(' ('), write(Species), write(') - HP: '), 
    write(CurHp), write('/'), write(MaxHp), write(', Lv: '), write(Level), write(', Exp: '), write(Exp), nl,
    NextIndex is Index + 1,
    print_filled_pokeballs_with_real_index(T, NextIndex).
print_filled_pokeballs_with_real_index([_|T], Index) :-  % Untuk selain pokeball
    NextIndex is Index + 1,
    print_filled_pokeballs_with_real_index(T, NextIndex).

/* Get Pokemon from bag by index */
get_pokemon_from_bag(Index, Pokemon) :-
    bag(Bag),
    get_filled_pokeballs(Bag, FilledList),
    nth0(Index, FilledList, Pokemon).

get_filled_pokeballs([], []).
get_filled_pokeballs([pokeball(Mypoke)|T], [Mypoke|F]) :-
    get_filled_pokeballs(T, F).
get_filled_pokeballs([pokeball(empty)|T], F) :-
    get_filled_pokeballs(T, F).
get_filled_pokeballs([_|T], F) :-
    get_filled_pokeballs(T, F).

/* Remove Pokemon from bag by index and return it */
remove_pokemon_from_bag(Index, Pokemon) :-
    bag(Bag),
    remove_pokemon_from_bag_helper(Bag, Index, 0, Pokemon, NewBag),
    retract(bag(Bag)),
    assertz(bag(NewBag)).

remove_pokemon_from_bag_helper([], _, _, _, []) :- fail.
remove_pokemon_from_bag_helper([pokeball(Mypoke)|T], TargetIndex, TargetIndex, Mypoke, [pokeball(empty)|T]) :- !.
remove_pokemon_from_bag_helper([pokeball(Mypoke)|T], TargetIndex, CurrentIndex, Pokemon, [pokeball(Mypoke)|R]) :-
    NextIndex is CurrentIndex + 1,
    remove_pokemon_from_bag_helper(T, TargetIndex, NextIndex, Pokemon, R).
remove_pokemon_from_bag_helper([pokeball(empty)|T], TargetIndex, CurrentIndex, Pokemon, [pokeball(empty)|R]) :-
    remove_pokemon_from_bag_helper(T, TargetIndex, CurrentIndex, Pokemon, R).
remove_pokemon_from_bag_helper([H|T], TargetIndex, CurrentIndex, Pokemon, [H|R]) :-
    remove_pokemon_from_bag_helper(T, TargetIndex, CurrentIndex, Pokemon, R).

add_to_bag(Item) :-
    bag(Bag),
    length(Bag, Len),
    ( Len >= 40 ->
        write('Tas penuh! Tidak bisa menambahkan item.'), nl, !, fail
    ; append(Bag, [Item], NewBag),
      retract(bag(Bag)),
      assertz(bag(NewBag)),
      write('Berhasil ditambahkan ke tas.'), nl).

remove_from_bag(Item) :-
    bag(Bag),
    remove_item(Bag, Item, NewBag),
    retract(bag(Bag)),
    assertz(bag(NewBag)),
    write(Item), write(' dihapus dari tas.'), nl, !.
remove_from_bag(Item) :-
    write('Item '), write(Item), write(' tidak ditemukan di tas.'), nl,
    fail.

remove_item([X|T], X, T).
remove_item([H|T], X, [H|R]) :-
    remove_item(T, X, R).

/* Check if has pokeball (empty or filled) */
has_item(pokeball(empty)) :-
    bag(Bag),
    member(pokeball(empty), Bag), !.

has_item(Item) :-
    bag(Bag),
    member(Item, Bag), !.

has_item(Item) :-
    write('Tidak punya '), write(Item), write('!'), nl,
    fail.