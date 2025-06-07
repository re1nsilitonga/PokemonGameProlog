% --- MOVE ---
moveUp :-
    game_started,
    player_pos(X, Y),
    Y1 is Y - 1,
    (Y1 < 0 ->
        write('Gagal bergerak ke atas!'), nl,
        write('Kamu berada di ujung map, silahkan bergerak ke arah yang berbeda!'), nl,
        showMap
    ;
        retract(player_pos(X, Y)),
        assertz(player_pos(X, Y1)),
        dec_moves,
        write('Bergerak ke atas.'), nl,
        heal_pokemon,
        after_move(X, Y1)
    ).

moveUp :-
    \+ game_started,
    write('Game belum dimulai!'), nl.

moveDown :-
    game_started,
    player_pos(X, Y),
    map_size(_, H),
    Y1 is Y + 1,
    (Y1 >= H ->
        write('Gagal bergerak ke bawah!'), nl,
        write('Kamu berada di ujung map, silahkan bergerak ke arah yang berbeda!'), nl,
        showMap
    ;
        retract(player_pos(X, Y)),
        assertz(player_pos(X, Y1)),
        dec_moves,
        write('Bergerak ke bawah.'), nl,
        heal_pokemon,
        after_move(X, Y1)
    ).

moveDown :-
    \+ game_started,
    write('Game belum dimulai!'), nl.

moveLeft :-
    game_started,
    player_pos(X, Y),
    X1 is X - 1,
    (X1 < 0 ->
        write('Gagal bergerak ke kiri!'), nl,
        write('Kamu berada di ujung map, silahkan bergerak ke arah yang berbeda!'), nl,
        showMap
    ;
        retract(player_pos(X, Y)),
        assertz(player_pos(X1, Y)),
        dec_moves,
        write('Bergerak ke kiri.'), nl,
        heal_pokemon,
        after_move(X1, Y)
    ).

moveLeft :-
    \+ game_started,
    write('Game belum dimulai!'), nl.

moveRight :-
    game_started,
    player_pos(X, Y),
    map_size(W, _),
    X1 is X + 1,
    (X1 >= W ->
        write('Gagal bergerak ke kanan!'), nl,
        write('Kamu berada di ujung map, silahkan bergerak ke arah yang berbeda!'), nl,
        showMap
    ;
        retract(player_pos(X, Y)),
        assertz(player_pos(X1, Y)),
        dec_moves,
        write('Bergerak ke kanan.'), nl,
        heal_pokemon,
        after_move(X1, Y)
    ).

moveRight :-
    \+ game_started,
    write('Game belum dimulai!'), nl.

dec_moves :-
    moves_left(M),
    M1 is M - 1,
    retract(moves_left(M)),
    assertz(moves_left(M1)).

heal_pokemon :-
    heal_party,
    heal_bag,
    write('HP Pokemon dipulihkan sebanyak 20% dari total max HP masing-masing.'), nl.

heal_party :-
    % implemen heal party
    true.
heal_bag :-
    % implemen heal bag
    true.

after_move(X, Y) :-
    (   tile(X, Y, grass) ->
        write('Kamu memasuki semak-semak!'), nl,
        (   pokemon_on_tile(Name, Rarity, X, Y, Level) ->
            format('Kamu menemukan ~w (Lv.~w, Rarity: ~w)!~n', [Name, Level, Rarity]),
            start_encounter,
            end_encounter
        ;   write('Sepertinya tidak ada tanda-tanda kehidupan disini...'), nl,
            showMap
        )
    ;   showMap
    ).
