/* ASCII Art dan Intro */
show_intro :-
    nl,
    printBiru('                                  ,\'\\'),
    printBiru('    _.----.        ____         ,\'  _\\   ___    ___     ____'),
    printBiru('_,-\'       `.     |    |  /`.   \\,-\'    |   \\  /   |   |    \\  |`.'),
    printBiru('\\      __    \\    \'- .  | /   `.  ___    |    \\/    |   \'- .   \\ |  |'),
    printKuning(' \\.    \\ \\   |  __  |  |/    ,\',\'_  `.  |          | __  |    \\|  |'),
    printKuning('   \\    \\/   /,\' _`.|      ,\' / / / /   |          ,\' _`.|     |  |'),
    printKuning('    \\     ,-\'/  /   \\    ,\'   | \\/ / ,`.|         /  /   \\  |     |'),
    printKuning('     \\    \\ |   \\_/  |   `-.  \\    `\'  /|  |    ||   \\_/  | |\\    |'),
    printBiru('      \\    \\ \\      /       `-.`.___,-\' |  |\\  /| \\      /  | |   |'),
    printBiru('       \\    \\ `.__,\'|  |`-._    `|      |__| \\/ |  `.__,\'|  | |   |'),
    printBiru('        \\_.-\'       |__|    `-._ |              \'-.|     \'-.| |   |'),
    printBiru('                                `\'                            \'-._|'),
    nl,
    printMerah('                        ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀'),
    printMerah('                        ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣤⣄⣾⠀⠀⠀⠀⠀⠀'),
    printMerah('                        ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⢿⣿⣿⠀⠀⠀⠀⠀⠀'),
    printMerah('                        ⠀⠀⠀⠀⠀⠀⢰⣦⠀⠀⠀⣽⢿⣵⣿⡟⠀⠀⠀⠀⠀⠀'),
    printMerah('                        ⠀⠀⠀⠀⠀⣀⣀⣽⣷⣖⡤⣵⣿⣧⣭⠁⠀⠀⠀⠀⠀⠀'),
    printMerah('                        ⢀⡤⢦⣄⡈⠛⠈⠛⠋⠉⠋⠻⣿⣿⡿⣧⣀⠀⠀⠀⠀⠀'),
    printMerah('                        ⣾⠁⠀⠘⣷⣄⠀⠀⠀⠀⠀⠀⠙⣿⣿⡄⠉⠻⣦⠀⠀⠀'),
    printMerah('                        ⢹⡄⠀⠀⠘⣿⣦⡀⠀⠀⠀⣠⣾⣿⢯⣯⣤⡀⠈⣷⣄⠀'),
    printMerah('                        ⠈⢷⡄⠀⠀⠸⣿⣿⣦⣤⣼⣿⣿⣿⢾⣿⣿⣷⠈⠇⡹⡦'),
    printMerah('                        ⠀⠈⢿⣷⣄⡀⠘⢿⣿⡇⣿⣿⣿⣿⣿⣿⣿⡿⠀⠀⠀⠀'),
    printMerah('                        ⠀⠀⠀⠹⣿⣿⡄⠀⠙⢣⣿⠿⠿⠟⠛⣿⠟⠁⠀⠀⠀⠀'),
    printMerah('                        ⠀⠀⠀⠀⠀⠉⠀⠀⣠⡿⠃⠀⠀⠀⢠⣿⠀⠀⠀⠀⠀⠀'),
    printMerah('                        ⠀⠀⠀⠀⠀⠀⠀⢠⣿⡃⠀⠀⠀⠀⠶⠻⣷⣄⣀⢀⠀⠀'),
    printMerah('                        ⠀⠀⠀⠀⠀⠀⣰⣿⡿⣿⠀⠀⠀⠀⠀⠀⠈⠉⠉⠀⠀⠀'),
    printMerah('                        ⠀⠀⠀⠀⠀⠀⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀'),
    nl,
    write('                   Selamat datang di Dunia Pokemon!           '), nl,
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
    show_game_info,
    show_command_list,
    nl,
    write('Ketik \'start_game.\' untuk memulai petualangan Anda!'), nl,
    nl.

show_game_info :-
    write('Deskripsi Game:'), nl,
    write('- Petualangan Pokemon berbasis teks.'), nl,
    write('- Pilih 2 Pokemon common level 1 sebagai starter.'), nl,
    write('- Eksplorasi map 8x8, tangkap, dan bertarung!'), nl,
    write('- Selesaikan quest, kumpulkan item, dan kalahkan boss!'), nl,
    nl.

show_command_list :-
    write('Daftar perintah:'), nl,
    write('1. start_game.           : Memulai permainan'), nl,
    write('2. help.                 : Menampilkan bantuan'), nl,
    write('3. show_bag.             : Menampilkan isi tas'), nl,
    write('4. show_party.           : Menampilkan party aktif'), nl,
    write('5. add_to_bag(Item).     : Menambahkan item ke tas'), nl,
    write('6. remove_from_bag(Item).: Menghapus item dari tas'), nl,
    write('7. attempt_catch(Name).  : Mencoba menangkap Pokemon (dengan pokeball)'), nl,
    write('8. use_potion(Name, Type). : Menggunakan potion pada Pokemon'), nl,
    nl.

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
    init_map,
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
    write('1. start_game.           : Memulai permainan'), nl,
    write('2. help.                 : Menampilkan bantuan'), nl,
    write('3. show_bag.             : Menampilkan isi tas'), nl,
    write('4. show_party.           : Menampilkan party aktif'), nl,
    write('5. add_to_bag(Item).     : Menambahkan item ke tas'), nl,
    write('6. remove_from_bag(Item).: Menghapus item dari tas'), nl,
    write('7. attempt_catch(Name).  : Mencoba menangkap Pokemon (dengan pokeball)'), nl,
    write('8. use_potion(Name, Type). : Menggunakan potion pada Pokemon'), nl,
    nl.

/* Entry Point Default */
:- initialization(main_menu).