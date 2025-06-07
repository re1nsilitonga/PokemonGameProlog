% --- MOVE ---
moveUp :-
    game_started,
    player_pos(X, Y),
    Y1 is Y - 1,
    (Y1 < 0 ->
        write('Gagal bergerak ke atas!'), nl,
        write('Kamu berada di ujung map, silahkan bergerak ke arah yang berbeda!'), nl
    ;
        retract(player_pos(X, Y)),
        assertz(player_pos(X, Y1)),
        dec_moves,
        write('Bergerak ke atas.'), nl,
        heal_pokemon,
        showMap
    ),
    check_endgame.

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
        write('Kamu berada di ujung map, silahkan bergerak ke arah yang berbeda!'), nl
    ;
        retract(player_pos(X, Y)),
        assertz(player_pos(X, Y1)),
        dec_moves,
        write('Bergerak ke bawah.'), nl,
        heal_pokemon,
        showMap
    ),
    check_endgame.

moveDown :-
    \+ game_started,
    write('Game belum dimulai!'), nl.

moveLeft :-
    game_started,
    player_pos(X, Y),
    X1 is X - 1,
    (X1 < 0 ->
        write('Gagal bergerak ke kiri!'), nl,
        write('Kamu berada di ujung map, silahkan bergerak ke arah yang berbeda!'), nl
    ;
        retract(player_pos(X, Y)),
        assertz(player_pos(X1, Y)),
        dec_moves,
        write('Bergerak ke kiri.'), nl,
        heal_pokemon,
        showMap   
    ),
    check_endgame.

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
        write('Kamu berada di ujung map, silahkan bergerak ke arah yang berbeda!'), nl
    ;
        retract(player_pos(X, Y)),
        assertz(player_pos(X1, Y)),
        dec_moves,
        write('Bergerak ke kanan.'), nl,
        heal_pokemon,
        showMap    
    ),
    check_endgame.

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