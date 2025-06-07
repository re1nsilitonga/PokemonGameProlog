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
    write('Ketik \'startGame.\' untuk memulai petualangan Anda!'), nl,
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
    write('PERHATIKAN: SEMUA INPUT YANG BERUPA STRING HARUS DIAWALI HURUF KECIL, DAN DIAKHIRI DENGAN TANDA TITIK'), nl,
    write('Contoh input yang benar: "halo.", "hAlo.", "h4L0." '), nl,
    nl,
    write('Daftar perintah:'), nl,
    write('1. startGame.                        : Memulai permainan'), nl,
    write('2. help.                             : Menampilkan bantuan'), nl,
    write('3. showBag.                          : Menampilkan isi tas'), nl,
    write('4. showParty.                        : Menampilkan party aktif'), nl,
    write('5. showMap.                          : Menampilkan posisi pemain di map'), nl,
    write('6. moveUp.                           : Bergerak ke atas 1 langkah'), nl,
    write('7. moveDown.                         : Bergerak ke bawah 1 langkah'), nl,
    write('8. moveLeft.                         : Bergerak ke kiri 1 langkah'), nl,
    write('9. moveRight.                        : Bergerak ke kanan 1 langkah'), nl,
    write('10. setParty(PartyIdx, BagIdx).      : Mengatur Pokemon di party (posisi index dimulai dari 0)'), nl,
    write('11. exit.                            : Keluar dari permainan'), nl,
    nl.

/* Inisialisasi Game */
startGame :-
    \+ game_started,
    randomize,
    inputNameHelper(Name),
    write('Selamat datang di Dunia Pokemon, '),
    write(Name),
    write('! Anda telah memulai petualangan baru.'), nl,
    write('Ketik `help.` untuk melihat perintah yang tersedia.'), nl,
    assertz(game_started),
    init_bag,
    init_map,
    init_party,
    give_starter_pokemon.

startGame :-
    game_started,
    write('Game sudah dimulai!'), nl.

/* Validasi input nama */
inputNameHelper(Name) :-
    write('Masukkan nama Anda: '),
    read(UserInput),
    (
        atom(UserInput),
        atom_chars(UserInput, [FirstChar|_]),
        char_code(FirstChar, Code),
        Code >= 97, Code =< 122  % 'a' to 'z'
    ->  Name = UserInput
    ;   printMerah('Nama harus dimulai dengan huruf kecil! Coba lagi.'), nl,
        inputNameHelper(Name)
    ).

/* Starter Pokémon */
starter_list([charmander, squirtle, pidgey]).

/* Starter selection */
give_starter_pokemon :-
    starter_list(Choices),
    write('Starter yang tersedia:'), nl,
    write_list_with_index(Choices, 1),
    nl,
    write('Pilih dua starter Pokemon Anda!'), nl,
    write('(contoh input: 1.)'), nl,
    
    write('Pilih Pokemon pertama: '), nl,
    read(I1),
    (   nth1(I1, Choices, Poke1) ->
        true
    ;   write('Input tidak valid. Coba lagi.'), nl,
        give_starter_pokemon, !
    ),

    write('Pilih Pokemon kedua: '), nl,
    read(I2),
    (   nth1(I2, Choices, Poke2) ->
        true
    ;   write('Input tidak valid. Coba lagi.'), nl,
        give_starter_pokemon, !
    ),

    input_unique_name(Poke1, Name1, []),
    input_unique_name(Poke2, Name2, [Name1]),
    create_mypokemon(Poke1, Name1, 1, M1),
    create_mypokemon(Poke2, Name2, 1, M2),
    fill_first_empty_pokeball(M1, _),
    fill_first_empty_pokeball(M2, _),
    nl, write(Name1), write(' ('), write(Poke1), write(') dan '),
    write(Name2), write(' ('), write(Poke2), write(') telah masuk ke pokeball di tas Anda!'), nl,
    write('Gunakan setParty(PartyIdx, BagIdx) untuk mengatur party aktif.'), nl.

/* Tampilkan list dengan nomor */
write_list_with_index([], _).
write_list_with_index([H|T], N) :-
    write(N), write('. '), write(H), nl,
    N1 is N + 1,
    write_list_with_index(T, N1).

/* Input nama unik */
input_unique_name(Species, Name, ExistingNames) :-
    inputPokemonNameHelper(UserName, Species),
    ( member(UserName, ExistingNames) ->
        write('Nama sudah digunakan, masukkan nama yang berbeda.'), nl,
        input_unique_name(Species, Name, ExistingNames)
    ;   Name = UserName
    ).

/* Validasi input nama pokemon */
inputPokemonNameHelper(Name, Species) :-
    format('Beri nama untuk ~w: ', [Species]),
    read(UserInput),
    (
        atom(UserInput),
        atom_chars(UserInput, [FirstChar|_]),
        char_code(FirstChar, Code),
        Code >= 97, Code =< 122  % 'a' to 'z'
    ->  Name = UserInput
    ;   printMerah('Nama harus dimulai dengan huruf kecil! Coba lagi.'), nl,
        inputPokemonNameHelper(Name, Species)
    ).

/* Help */
help :-
    nl,
    write('Daftar perintah:'), nl,
    write('1. startGame.                        : Memulai permainan'), nl,
    write('2. help.                             : Menampilkan bantuan'), nl,
    write('3. showBag.                          : Menampilkan isi tas'), nl,
    write('4. showParty.                        : Menampilkan party aktif'), nl,
    write('5. showMap.                          : Menampilkan posisi pemain di map'), nl,
    write('6. moveUp.                           : Bergerak ke atas 1 langkah'), nl,
    write('7. moveDown.                         : Bergerak ke bawah 1 langkah'), nl,
    write('8. moveLeft.                         : Bergerak ke kiri 1 langkah'), nl,
    write('9. moveRight.                        : Bergerak ke kanan 1 langkah'), nl,
    write('10. setParty(PartyIdx, BagIdx).      : Mengatur Pokemon di party (posisi index dimulai dari 0)'), nl,
    nl.

/* Entry Point Default */
:- initialization(main_menu).
