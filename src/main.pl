/* include necessary modules */
:- include('pokemon.pl').
:- include('catch.pl').
:- include('inventory.pl').
:- include('party.pl').

:- dynamic(game_started/0).

/* ASCII Art dan Intro */
show_intro :-
    nl,
    write('                                  ,\'\\'), nl,
    write('    _.----.        ____         ,\'  _\\   ___    ___     ____'), nl,
    write('_,-\'       `.     |    |  /`.   \\,-\'    |   \\  /   |   |    \\  |`.'), nl,
    write('\\      __    \\    \'- .  | /   `.  ___    |    \\/    |   \'- .   \\ |  |'), nl,
    write(' \\.    \\ \\   |  __  |  |/    ,\',\'_  `.  |          | __  |    \\|  |'), nl,
    write('   \\    \\/   /,\' _`.|      ,\' / / / /   |          ,\' _`.|     |  |'), nl,
    write('    \\     ,-\'/  /   \\    ,\'   | \\/ / ,`.|         /  /   \\  |     |'), nl,
    write('     \\    \\ |   \\_/  |   `-.  \\    `\'  /|  |    ||   \\_/  | |\\    |'), nl,
    write('      \\    \\ \\      /       `-.`.___,-\' |  |\\  /| \\      /  | |   |'), nl,
    write('       \\    \\ `.__,\'|  |`-._    `|      |__| \\/ |  `.__,\'|  | |   |'), nl,
    write('        \\_.-\'       |__|    `-._ |              \'-.|     \'-.| |   |'), nl,
    write('                                `\'                            \'-._|'), nl,
    nl,
    write('                           ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀'), nl,
    write('                           ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣤⣄⣾⠀⠀⠀⠀⠀⠀'), nl,
    write('                           ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⢿⣿⣿⠀⠀⠀⠀⠀⠀'), nl,
    write('                           ⠀⠀⠀⠀⠀⠀⢰⣦⠀⠀⠀⣽⢿⣵⣿⡟⠀⠀⠀⠀⠀⠀'), nl,
    write('                           ⠀⠀⠀⠀⠀⣀⣀⣽⣷⣖⡤⣵⣿⣧⣭⠁⠀⠀⠀⠀⠀⠀'), nl,
    write('                           ⢀⡤⢦⣄⡈⠛⠈⠛⠋⠉⠋⠻⣿⣿⡿⣧⣀⠀⠀⠀⠀⠀'), nl,
    write('                           ⣾⠁⠀⠘⣷⣄⠀⠀⠀⠀⠀⠀⠙⣿⣿⡄⠉⠻⣦⠀⠀⠀'), nl,
    write('                           ⢹⡄⠀⠀⠘⣿⣦⡀⠀⠀⠀⣠⣾⣿⢯⣯⣤⡀⠈⣷⣄⠀'), nl,
    write('                           ⠈⢷⡄⠀⠀⠸⣿⣿⣦⣤⣼⣿⣿⣿⢾⣿⣿⣷⠈⠇⡹⡦'), nl,
    write('                           ⠀⠈⢿⣷⣄⡀⠘⢿⣿⡇⣿⣿⣿⣿⣿⣿⣿⡿⠀⠀⠀⠀'), nl,
    write('                           ⠀⠀⠀⠹⣿⣿⡄⠀⠙⢣⣿⠿⠿⠟⠛⣿⠟⠁⠀⠀⠀⠀'), nl,
    write('                           ⠀⠀⠀⠀⠀⠉⠀⠀⣠⡿⠃⠀⠀⠀⢠⣿⠀⠀⠀⠀⠀⠀'), nl,
    write('                           ⠀⠀⠀⠀⠀⠀⠀⢠⣿⡃⠀⠀⠀⠀⠶⠻⣷⣄⣀⢀⠀⠀'), nl,
    write('                           ⠀⠀⠀⠀⠀⠀⣰⣿⡿⣿⠀⠀⠀⠀⠀⠀⠈⠉⠉⠀⠀⠀'), nl,
    write('                           ⠀⠀⠀⠀⠀⠀⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀'), nl,
    nl,
    write('        Selamat datang di Dunia Pokemon!      '), nl,
    nl,
    write('Deskripsi Game:'), nl,
    write('- Petualangan Pokemon berbasis teks.'), nl,
    write('- Pilih 2 Pokemon common level 1 sebagai starter.'), nl,
    write('- Eksplorasi map 8x8, tangkap, dan bertarung!'), nl,
    write('- Selesaikan quest, kumpulkan item, dan kalahkan boss!'), nl,
    nl.

/* Menu Utama */
main_menu :-
    show_intro,
    repeat,
    write('Menu Utama:'), nl,
    write('1. Mulai Game'), nl,
    write('2. Bantuan'), nl,
    write('3. Keluar'), nl,
    write('Pilih menu (1-3): '),
    read(Menu),
    handle_menu(Menu), !.

handle_menu(1) :-
    (   game_started ->
        write('Game sudah dimulai!'), nl
    ;   start_game
    ).
handle_menu(2) :-
    help, fail.
handle_menu(3) :-
    write('Terima kasih telah bermain!'), nl, halt.
handle_menu(_) :-
    write('Pilihan tidak valid.'), nl, fail.

/* Inisialisasi Game */
start_game :-
    \+ game_started,
    write('Masukkan nama Anda: '), read(Name),
    write('Selamat datang di Dunia Pokemon, '),
    write(Name),
    write('! Anda telah memulai petualangan baru.'), nl,
    write('Ketik `help.` untuk melihat perintah yang tersedia.'), nl,
    assertz(game_started),
    init_bag,
    init_party,
    give_starter_pokemon.

start_game :-
    game_started,
    write('Game sudah dimulai!'), nl.

/* Starter Pokémon */
give_starter_pokemon :-
    write('Pilih 2 starter Pokemon (pisahkan dengan koma, huruf kecil):'), nl,
    write('1. charmander'), nl,
    write('2. squirtle'), nl,
    write('3. pidgey'), nl,
    write('Contoh input: charmander, pidgey'), nl,
    read(Input),
    (   parse_starter_input(Input, Poke1, Poke2),
        pokemon(Poke1, _, _, _, _, _, _, _, _, _),
        pokemon(Poke2, _, _, _, _, _, _, _, _, _),
        Poke1 \= Poke2 ->
        create_mypokemon(Poke1, M1),
        create_mypokemon(Poke2, M2),
        add_to_party(M1),
        add_to_party(M2),
        write(Poke1), write(' dan '), write(Poke2), write(' telah ditambahkan ke party Anda!'), nl
    ;   write('Input tidak valid atau Pokemon tidak dikenal, coba lagi.'), nl,
        give_starter_pokemon
    ).

/* Parse input starter */
parse_starter_input(Input, Poke1, Poke2) :-
    (   Input = (A, B) -> Poke1 = A, Poke2 = B
    ;   Input =.. [','|[A,B]] -> Poke1 = A, Poke2 = B
    ;   fail
    ).

/* Help */
help :-
    nl,
    write('Daftar perintah:'), nl,
    write('- start_game.           : Memulai permainan'), nl,
    write('- help.                 : Menampilkan bantuan'), nl,
    write('- show_bag.             : Menampilkan isi tas'), nl,
    write('- show_party.           : Menampilkan party aktif'), nl,
    write('- add_to_bag(Item).     : Menambahkan item ke tas'), nl,
    write('- remove_from_bag(Item).: Menghapus item dari tas'), nl,
    write('- attempt_catch(Name).  : Mencoba menangkap Pokemon (dengan pokeball)'), nl,
    write('- use_potion(Name, Type). : Menggunakan potion pada Pokemon'), nl,
    nl.

/* Entry Point Default */
:- initialization(main_menu).