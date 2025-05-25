/* Fakta-fakta dasar Pokemon, tipe, efektivitas, dan sebagainya */

% Pokemon
pokemon(charmander).
pokemon(squirtle).
pokemon(pidgey).
pokemon(charmeleon).
pokemon(wartortle).
pokemon(pikachu).
pokemon(geodude).
pokemon(snorlax).
pokemon(articuno).

% Rarity
rarity(charmander, common).
rarity(squirtle, common).
rarity(pidgey, common).
rarity(charmeleon, common).
rarity(wartortle, common).
rarity(pikachu, rare).
rarity(geodude, rare).
rarity(snorlax, epic).
rarity(articuno, legendary).

% Type
type(charmander, fire).
type(squirtle, water).
type(pidgey, flying).
type(charmeleon, fire).
type(wartortle, water).
type(pikachu, electric).
type(geodude, rock).
type(snorlax, normal).
type(articuno, ice).

% Base Stats : base_stat(Pokemon, HP, Attack, Defense)
base_stat(charmander, 35, 15, 10).
base_stat(squirtle, 40, 12, 15).
base_stat(pidgey, 30, 14, 10).



% type_effectiveness(AttackingType, DefendingType, Multiplier).
type_effectiveness(fire, grass, 2.0).
type_effectiveness(fire, water, 0.5).
type_effectiveness(water, fire, 2.0).
type_effectiveness(grass, water, 2.0).
% default 1.0 untuk kombinasi lain