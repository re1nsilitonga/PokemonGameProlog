:- dynamic(remaining_moves/1).
:- dynamic(game_over/0).

% Memeriksa apakah game sudah selesai
check_endgame :-
    moves_left(0),
    \+ game_over, % Memastikan game sudah selesai
    display_endgame_message.

% Menampilkan pesan game sudah selesai
display_endgame_message :-
    write('--- Game Over! ---'), nl,
    write('You have run out of moves. Thank you for playing!'), nl,
    write('Final results will be displayed here.'), nl,
    % Additional logic to display final results can be added here
    halt. % Exit the game after displaying the message

% Memeriksa kondisi end game setiap move 
check_moves :-
    moves_left(M),
    M > 0, % Only check if there are moves left
    check_endgame.
