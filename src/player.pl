/* FACTS */

:- dynamic(player_name/1).
:- dynamic(player_remain_moves/1).
:- dynamic(player_position/2).
:- dynamic(player_pokemon/5).
:- dynamic(bag_item/3).
:- dynamic(player_has_won/0).
:- dynamic(player_has_lost/0).
:- dynamic(caught_pokemons/1).
:- dynamic(permainan_dimulai/0).

/* RULES */

/* Inisialisasi pemain dengan nama dan posisi acak, serta langkah awal */
initialize_player :-
    write('Masukkan nama Anda: '),
    read(Name),
    % Membersihkan fakta lama
    retractall(player_name(_)),
    retractall(player_remain_moves(_)),
    retractall(player_position(_, _)),
    % Menetapkan fakta baru
    assertz(player_name(Name)),
    assertz(player_remain_moves(20)),
    % Menghasilkan posisi acak antara 0-7 (8x8 grid)
    random(0, 8, X),
    random(0, 8, Y),
    assertz(player_position(X, Y)),
    % Pesan selamat datang
    format('Selamat datang, ~w! Posisi awal Anda: (~d,~d)~n', [Name, X, Y]).

/* Memilih dua pokemon starter untuk pemain */
choose_starters(P1, P2) :-
    assertz(player_pokemon(1, P1, 1, 30, 30)), /* Pokemon pertama */
    assertz(player_pokemon(2, P2, 1, 30, 30)), /* Pokemon kedua */
    write('Kamu telah memilih '), write(P1), write(' and '), write(P2), write(' sebagai Pokemon Starter'), nl.

/* Mencari slot kosong di tas */
find_empty_slot(SlotID) :-
    between(1, 40, SlotID), /* Slot tas dari 1 sampai 40 */
    \+ bag_item(SlotID, _, _), !. /* Slot kosong ditemukan */

/* Menambahkan pokemon ke party pada slot tertentu */
add_pokemon_to_party(Species, Level, Slot) :-
    MaxHP is 30 + (Level - 1) * 2, /* Hitung MaxHP berdasarkan level */
    assertz(player_pokemon(Slot, Species, Level, MaxHP, MaxHP)), 
    write(Species), write(' ditambahkan ke party pada slot '), write(Slot), nl. /* buat debugging */

/* Memindahkan pemain ke arah tertentu jika masih ada langkah dan tidak keluar map */
move(Direction) :-
    (move_delta(Direction, DX, DY) ->
        player_remain_moves(Moves),
        Moves > 0,
        player_position(X, Y),
        NX is X + DX, NY is Y + DY, /* Hitung posisi baru */
        (NX < 0 ; NX > 7 ; NY < 0 ; NY > 7) ->  /* Cek apakah posisi baru keluar dari map */
            write('Gagal bergerak ke '), write(Direction), write('. Kamu berada di ujung map!'), nl ;
        retract(player_position(X, Y)), 
        assertz(player_position(NX, NY)),
        NewMoves is Moves - 1, /* Kurangi langkah */
        retract(player_remain_moves(Moves)),
        assertz(player_remain_moves(NewMoves)),
        write('Bergerak ke '), write(Direction), write('. Sisa Move: '), write(NewMoves), nl
    ;
        write('Arah tidak valid! Gunakan up, down, left, atau right.'), nl
    ).

/* Mendefinisikan perubahan koordinat untuk setiap arah */
move_delta(up, -1, 0).
move_delta(down, 1, 0).
move_delta(left, 0, -1).
move_delta(right, 0, 1).

/* Menangkap pokemon dan memasukkannya ke tas pada slot kosong */
capturePokemon(X, Y) :-
    find_empty_slot(Slot),
    assertz(bag_item(Slot, pokeball, pokemon(X, Y))),
    write('Pokemon ditangkap dan dimasukkan ke tas di slot '), write(Slot), nl.

/* Menukar pokemon di party dengan pokemon di tas */
switchPokemon(PartyIdx, BagIdx) :-
    player_pokemon(PartyIdx, S, L, HP, MHP),
    bag_item(BagIdx, pokeball, pokemon(NewS, NewL)),
    retract(player_pokemon(PartyIdx, S, L, HP, MHP)),
    assertz(player_pokemon(PartyIdx, NewS, NewL, HP, MHP)),
    retract(bag_item(BagIdx, pokeball, pokemon(NewS, NewL))),
    assertz(bag_item(BagIdx, pokeball, pokemon(S, L))),
    write('Pokemon di party slot '), write(PartyIdx), write(' ditukar dengan yang ada di slot tas '), write(BagIdx), nl.

/* Menampilkan informasi pemain dan party pokemon */
showPlayerInfo :-
    player_name(Name),
    player_remain_moves(Move),
    player_position(X, Y),
    write('Player: '), write(Name), nl,
    write('Sisa Move: '), write(Move), nl,
    write('Posisi: ('), write(X), write(','), write(Y), write(')'), nl,
    forall(player_pokemon(Index, Species, Level, HP, MaxHP),
        (write('['), write(Index), write('] '), write(Species), write(' Lvl:'), write(Level),
        write(' HP:'), write(HP), write('/'), write(MaxHP), nl)).

/* Menampilkan isi tas pemain */
showBag :-
    forall(bag_item(SlotID, ItemType, Info),
        (write('Slot '), write(SlotID), write(': '), write(ItemType), write(' - '), write(Info), nl)).

/* Menampilkan map dan posisi pemain */
showMap :-
    player_remain_moves(M),
    write('Sisa Move: '), write(M), nl,
    forall(between(0, 7, I), ( 
        forall(between(0, 7, J), (  
            (player_position(I, J) -> write('P') ; write('.')))), nl)). /* P untuk pemain, . untuk kosong */
