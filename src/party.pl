init_party :-
    retractall(party(_)),
    assertz(party([none, none, none, none])).  % Party dengan 4 slot kosong

/* Show Party dengan index 0-based */
showParty :-
    game_started,
    party(PartyList),
    write('════════════════════════════════════════════════'), nl,
    write('                  PARTY AKTIF                   '), nl,
    write('════════════════════════════════════════════════'), nl,
    print_party_with_index(PartyList, 0),
    write('════════════════════════════════════════════════'), nl, !.

showParty :-
    \+ game_started,
    write('Game belum dimulai!'), nl.

showPartyBoss :-
    party(PartyList),
    write('════════════════════════════════════════════════'), nl,
    write('                  PARTY AKTIF                   '), nl,
    write('════════════════════════════════════════════════'), nl,
    print_party_with_index(PartyList, 0),
    write('════════════════════════════════════════════════'), nl, !.

print_party_with_index([], _).
print_party_with_index([none|T], Index) :-
    write('['), write(Index), write('] (kosong)'), nl,
    NextIndex is Index + 1,
    print_party_with_index(T, NextIndex).
print_party_with_index([mypokemon(_, Species, CurHp, MaxHp, _, _, _, _, _, _, Lvl, Exp, CustomName, _)|T], Index) :-
    write('['), write(Index), write('] '), write(CustomName), write(' ('), write(Species), write(') - HP: '), 
    write(CurHp), write('/'), write(MaxHp), write(', Lv: '), write(Lvl), write(', Exp: '), write(Exp), nl,
    NextIndex is Index + 1,
    print_party_with_index(T, NextIndex).

/* SetParty */
setParty(PartyIndex, BagIndex) :-
    game_started,
    % Validasi input
    ( (PartyIndex < 0 ; PartyIndex > 3) ->
        write('Party index harus 0-3!'), nl, fail
    ; true ),
    
    % Ambil Pokemon dari bag
    ( get_pokemon_from_bag(BagIndex, Pokemon) ->
        true
    ; write('Pokemon tidak ditemukan di bag index '), write(BagIndex), write('!'), nl, fail ),
    
    % Cek apakah slot party sudah terisi
    party(CurrentParty),
    nth0(PartyIndex, CurrentParty, CurrentSlot),
    
    % Jika slot sudah terisi, kembalikan Pokemon lama ke tas
    ( CurrentSlot \= none ->
        % Kembalikan Pokemon lama ke pokeball kosong di tas
        return_pokemon_to_bag(CurrentSlot),
        CurrentSlot = mypokemon(_, OldSpecies, _, _, _, _, _, _, _, _, _, _, OldName, _),
        write('Pokemon lama '), write(OldName), write(' ('), write(OldSpecies), write(') dikembalikan ke tas.'), nl
    ; true ),
    
    % Update party dengan Pokemon baru
    replace_at_index(CurrentParty, PartyIndex, Pokemon, NewParty),
    retract(party(CurrentParty)),
    assertz(party(NewParty)),
    
    % Hapus Pokemon dari bag
    remove_pokemon_from_bag(BagIndex, _),
    
    % Tampilkan hasil
    Pokemon = mypokemon(_, Species, _, _, _, _, _, _, _, _, _, _, CustomName, _),
    write(CustomName), write(' ('), write(Species), write(') telah dimasukkan ke party slot '), write(PartyIndex), write('!'), nl,
    
    % Tampilkan party saat ini
    write('Pokemon yang ada di party saat ini:'), nl,
    show_current_party_members(NewParty, 0),
    !.

setParty(PartyIndex, BagIndex) :-
    \+ game_started,
    % Validasi input
    ( (PartyIndex < 0 ; PartyIndex > 3) ->
        write('Party index harus 0-3!'), nl, fail
    ; true ),

    ( (BagIndex < 0 ; BagIndex > 39) ->
        write('Party index harus 0-39!'), nl, fail
    ; true ),

    write('Game belum dimulai!'), nl.

/* Helper untuk mengembalikan Pokemon ke tas */
return_pokemon_to_bag(Pokemon) :-
    fill_first_empty_pokeball(Pokemon, _).

/* Helper untuk mengganti elemen di index tertentu */
replace_at_index([_|T], 0, NewItem, [NewItem|T]) :- !.
replace_at_index([H|T], Index, NewItem, [H|R]) :-
    Index > 0,
    NextIndex is Index - 1,
    replace_at_index(T, NextIndex, NewItem, R).

/* Tampilkan anggota party yang tidak kosong */
show_current_party_members([], _).
show_current_party_members([none|T], Index) :-
    NextIndex is Index + 1,
    show_current_party_members(T, NextIndex).
show_current_party_members([mypokemon(_, Species, _, _, _, _, _, _, _, _, _, _, CustomName, _)|T], Index) :-
    write('  '), write(Index), write('. '), write(CustomName), write(' ('), write(Species), write(')'), nl,
    NextIndex is Index + 1,
    show_current_party_members(T, NextIndex).

length_list([], 0).
length_list([_|T], N) :-
    length_list(T, N1),
    N is N1 + 1.

append_list([], L, L).
append_list([H|T], L, [H|R]) :-
    append_list(T, L, R).