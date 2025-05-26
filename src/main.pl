:- include('pokemon.pl').
:- include('catch.pl').
:- include('inventory.pl').
:- include('party.pl').

:- dynamic(game_started/0).

/* ===== Inisialisasi Game ===== */
start_game :-
    \+ game_started,
    assertz(game_started),
    init_bag,
    init_party,
    give_starter_pokemon,
    write('Selamat datang di Dunia Pokemon!'), nl,
    write('Ketik `help.` untuk melihat perintah yang tersedia.'), nl.

start_game :-
    game_started,
    write('Game sudah dimulai!'), nl.

/* ===== Starter Pokémon ===== */
give_starter_pokemon :-
    write('Pilih starter Pokemon:'), nl,
    write('1. charmander'), nl,
    write('2. squirtle'), nl,
    write('3. pidgey'), nl,
    write('Masukkan nama pilihan Anda (huruf kecil): '), nl,
    read(PokeName),
    (   pokemon(PokeName, _, _, _, _, _, _, _, _, _) ->
        create_mypokemon(PokeName, M),
        add_to_party(M),
        write(PokeName), write(' telah ditambahkan ke party Anda!'), nl
    ;   write('Pokemon tidak dikenal, coba lagi dengan mengetik nama yang benar.'), nl,
        give_starter_pokemon
    ).

/* ===== Bantuan / Help ===== */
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

/* ===== Entry Point Default ===== */
:- initialization(start_game).
