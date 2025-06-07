/* Check apakah game sudah berakhir (langkah sisa = 0) */
check_endgame :-
    moves_left(M),
    M =< 0,
    game_started,
    retract(game_started),
    write('Langkahmu telah habis... Tapi sesuatu muncul!'), nl,
    sleep(1),
    trigger_final_boss_battle.


trigger_final_boss_battle :-
    nl,
    write('======================================='), nl,
    write('      FINAL TRIAL: MEWTWO’S WRATH      '), nl,
    write('======================================='), nl,
    sleep(1),
    write('Dimensi bergetar, Dunia berguncang... Mewtwo muncul!'), nl,
    sleep(1),
    retractall(player_pos(_, _)),
    assertz(player_pos(-1, -1)),  % Masuk ke Mewtwo
    retractall(pokemon_on_tile(_, _, _, _, _)),
    assertz(pokemon_on_tile(mewtwo, legendary, -1, -1, 20)), 
    start_battle,
    party(PartyList),
    forall(member(mypokemon(_, _, 0, _, _, _, _, _, _, _, _, _, _, _), PartyList), 
           (write('Semua Pokemon di party telah pingsan! Kamu kalah!'), nl,
            write('Game Over!'), nl,
            retractall(game_started),
            halt)),
    write('Kamu telah mengalahkan Mewtwo!'), nl,
    write('Kamu telah menyelesaikan petualangan ini!'), nl,
    write('Terima kasih telah bermain!'), nl,
    retractall(game_started),
    halt.
    
exit :-
    write('Terima kasih telah bermain Pokemon!'), nl,
    write('Sampai jumpa lagi!'), nl,
    halt.
