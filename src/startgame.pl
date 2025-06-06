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
    write('- Pokemon ditangkap masuk ke pokeball di tas.'), nl,
    write('- Gunakan setParty untuk mengatur party aktif.'), nl,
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
    write('9. setParty(PartyIdx, BagIdx). : Mengatur Pokemon di party (0-indexed)'), nl,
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
    init_party,  % Party dimulai kosong
    give_starter_pokemon.

start_game :-
    game_started,
    write('Game sudah dimulai!'), nl.

/* Starter Pokémon */
starter_list([charmander, squirtle, pidgey]).

/* Starter selection */
give_starter_pokemon :-
    starter_list(Choices),
    write('Starter yang tersedia: '), nl,
    write_list_with_index(Choices, 1),
    nl,
    write('Pilih dua starter (input nomor, contoh: 1,3): '), nl,
    read((I1, I2)),
    (   nth1(I1, Choices, Poke1),
        nth1(I2, Choices, Poke2) ->
        input_unique_name(Poke1, Name1, []),
        input_unique_name(Poke2, Name2, [Name1]),
        create_mypokemon(Poke1, Name1, M1),
        create_mypokemon(Poke2, Name2, M2),
        fill_first_empty_pokeball(M1, _),
        fill_first_empty_pokeball(M2, _),
        write(Name1), write(' ('), write(Poke1), write(') dan '),
        write(Name2), write(' ('), write(Poke2), write(') telah masuk ke pokeball di tas Anda!'), nl,
        write('Gunakan setParty(PartyIdx, BagIdx) untuk mengatur party aktif.'), nl
    ;   
        write('Input tidak valid. Coba lagi.'), nl,
        give_starter_pokemon
    ).

/* Tampilkan list dengan nomor */
write_list_with_index([], _).
write_list_with_index([H|T], N) :-
    write(N), write('. '), write(H), nl,
    N1 is N + 1,
    write_list_with_index(T, N1).

/* Input nama unik */
input_unique_name(Species, Name, ExistingNames) :-
    format('Beri nama untuk ~w: ', [Species]),
    read(UserName),
    ( member(UserName, ExistingNames) ->
        write('Nama sudah digunakan, masukkan nama yang berbeda.'), nl,
        input_unique_name(Species, Name, ExistingNames)
    ;   Name = UserName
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
    write('9. setParty(PartyIdx, BagIdx). : Mengatur Pokemon di party (0-indexed)'), nl,
    nl.

/* Entry Point Default */
:- initialization(main_menu).