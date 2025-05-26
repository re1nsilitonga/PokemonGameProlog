:- dynamic(player_name/1).
:- dynamic(player_remain_moves/1).
:- dynamic(caught_pokemons/1).

player_position(baris,kolom).
player_pokemon(Index, Species, Level, CurrentHP, MaxHP)
bag_item(SlotID, ItemType, PokemonInfo) 

max_bag_slots(40).
initial_pokeballs(20).
initial_moves(20).

% Inisialisasi pemain
initialize_player(Name) :-
    retractall(player_name(_)),
    retractall(player_position(_, _)),
    retractall(player_remain_moves(_)),
    retractall(player_pokemon(_, _, _, _, _)),
    retractall(bag_item(_, _, _)),
    retractall(caught_pokemons(_)),
    assertz(player_name(Name)),
    assertz(player_remain_moves(20)),
    assertz(caught_pokemons(0)),
    generate_initial_bag,
    generate_map,
    place_player_randomly.

% 2 starter Pokémon
choose_starters(Pokemon1, Pokemon2) :-
    starter_pokemon(Pokemon1),
    starter_pokemon(Pokemon2),
    Pokemon1 \= Pokemon2,
    add_pokemon_to_party(Pokemon1, 1, 0),
    add_pokemon_to_party(Pokemon2, 1, 1),
    format("Starter ~w dan ~w telah ditambahkan ke party.~n", [Pokemon1, Pokemon2]).

% Tambah Pokemon ke slot party tertentu 
add_pokemon_to_party(Species, Level, Slot) :-
    Slot >= 0, Slot < 4,
    \+ player_pokemon(Slot, _, _, _, _),
    pokemon(Species, _, _, BaseHP, BaseATK, _, _),
    assertz(player_pokemon(Slot, Species, Level, BaseHP, BaseHP)).



