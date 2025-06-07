% --- Deklarasi Dinamis dan Konstanta ---
:- dynamic(tile/3). % tile(X, Y, Type)
:- dynamic(player_pos/2).
:- dynamic(moves_left/1).
:- dynamic(pokemon_on_tile/5). % pokemon_on_tile(Name, Rarity, X, Y, Level)

map_size(8,8).
total_grass(32).
total_common(10).
total_rare(5).
total_epic(3).
total_legendary(1).

% --- Inisialisasi Map dan Komponen ---
init_map :-
    retractall(tile(_,_,_)),
    retractall(player_pos(_,_)),
    retractall(moves_left(_)),
    retractall(pokemon_on_tile(_,_,_,_,_)),
    init_moves,
    init_player,
    place_grass(32),
    place_pokemon_by_rarity(common, 10),
    place_pokemon_by_rarity(rare, 5),
    place_pokemon_by_rarity(epic, 3),
    place_pokemon_by_rarity(legendary, 1).

init_moves :-
    assertz(moves_left(20)).

init_player :-
    map_size(W,H),
    random(0, W, X),
    random(0, H, Y),
    assertz(player_pos(X,Y)).

% --- Penempatan Rumput ---
place_grass(0) :- !.
place_grass(N) :-
    map_size(W,H),
    random(0, W, X),
    random(0, H, Y),
    (\+ tile(X,Y,_) -> assertz(tile(X,Y,grass)), N1 is N-1, place_grass(N1)
    ; place_grass(N)).

% --- Penempatan Pokemon Sesuai Rarity ---
place_pokemon_by_rarity(_, 0) :- !.
place_pokemon_by_rarity(Rarity, N) :-
    findall(Name, pokemon(Name, Rarity, _, _, _, _, _, _, _, _), Pool),
    Pool \= [],
    random_member(Name, Pool),
    random(3, 15, Level),
    map_size(W,H),
    repeat,
        random(0, W, X),
        random(0, H, Y),
        can_place_pokemon(Rarity, X, Y),
        assertz(pokemon_on_tile(Name, Rarity, X, Y, Level)),
        (Rarity = common, \+ tile(X,Y,grass) -> assertz(tile(X,Y,common)); true),
    !,
    N1 is N-1,
    place_pokemon_by_rarity(Rarity, N1).

can_place_pokemon(common, X, Y) :-
    (tile(X,Y,grass); \+ tile(X,Y,_)),
    \+ pokemon_on_tile(_,_,X,Y,_),
    \+ player_pos(X,Y).
can_place_pokemon(Rarity, X, Y) :-
    Rarity \= common,
    tile(X,Y,grass),
    \+ pokemon_on_tile(_,_,X,Y,_),
    \+ player_pos(X,Y).

% --- Random Member Fallback ---
random_member(X, List) :-
    length(List, Len),
    Len > 0,
    random(0, Len, Index),
    nth0(Index, List, X).

% --- Print Map ---
% --- Print Map dengan Sel Besar ---
showMap :-
    game_started,
    print_header_kolom,
    map_size(W, H),
    H1 is H - 1,
    forall(between(0, H1, Y),
        (
            print_border_horizontal(W),
            print_line_kosong(W),
            print_line_simbol(Y, W),
            print_line_kosong(W)
        )
    ),
    print_border_horizontal(W), nl,
    moves_left(M),
    player_pos(A, B),
    A1 is A + 1,
    B1 is B + 1,
    format('Posisi player: (~w,~w)~n', [A1,B1]),
    write('Langkah tersisa: '), write(M), nl, nl,
    (tile(A, B, grass) -> write('Kamu memasuki semak-semak!'), nl; true),
    (pokemon_on_tile(Name, Rarity, A, B, Level) ->
        start_encounter,
        end_encounter;  
        write('Sepertinya tidak ada tanda-tanda kehidupan disini...'), nl),
    !.

showMap :-
    \+ game_started,
    write('Game belum dimulai!'), nl.

print_header_kolom :-
    write('    '),
    forall(between(1, 8, N), format('    ~w     ', [N])),
    nl.

print_border_horizontal(W) :-
    write('   +'),
    forall(between(1, W, _), write('---------+')),
    nl.

print_line_kosong(W) :-
    write('   |'),
    forall(between(1, W, _), write('         |')),
    nl.

print_line_simbol(Y, W) :-
    RowNum is Y + 1,
    (RowNum < 10 -> format('~w  |', [RowNum]) ; format('~w |', [RowNum])),
    W1 is W - 1,
    forall(between(0, W1, X),
        (
            print_cell_content(X, Y, Symbol),
            format('    ~w    |', [Symbol])
        )
    ),
    nl.

print_cell_content(X,Y,'P') :- player_pos(X,Y), !.
print_cell_content(X,Y,'#') :- tile(X,Y,grass), !.
print_cell_content(X,Y,'C') :-
    tile(X,Y,common),
    pokemon_on_tile(_, common, X, Y, _), !.
print_cell_content(_,_,' ').