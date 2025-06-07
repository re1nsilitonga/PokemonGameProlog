/* include necessary modules */
:- include('pokemon.pl').
:- include('catch.pl').
:- include('inventory.pl').
:- include('party.pl').
:- include('startgame.pl').
:- include('print.pl').
:- include('map.pl').
:- include('encounter.pl').
:- include('move.pl').
:- include('battle.pl').
:- include('endgame.pl').

/* fakta dinamis */
:- dynamic(game_started/0).
% mypokemon(Idx, Name, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, Skill1, Skill2, Level, Exp, NewName, CurEffects).
:- dynamic(mypokemon/14).
% enemypokemon(Id, Name, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, Skill1, Skill2, Level, CurEffects).
:- dynamic(enemypokemon/14).
% party([]). (array yang berisi mypokemon di party)
:- dynamic(party/1).
% remaining_moves(N) jumlah sisa langkah yang bisa digunakan
:- dynamic(remaining_moves/1).
% inventory(List). (daftar item yang dimiliki player atau bag)
:- dynamic(inventory/1).
% pokeball(Id, State, Inside). (Id = ID Pokeball, State = apakah pokeball itu kosong atau tidak, Inside = nama pokemon yang ada di dalam pokeball).
:- dynamic(pokeball/3).
% encounter_active(PokemonName, Level)
:- dynamic(encounter_active/2).

/* fakta statis */
% pokemon(Name, Rarity, Type, HP, Atk, Def, Skill1, Skill2, EvLvl, EvTo).
pokemon(charmander, common, fire, 35, 15, 10, scratch, ember, 15, charmeleon).
pokemon(squirtle, common, water, 40, 12, 15, tackle, water_gun, 15, wartortle).
pokemon(pidgey, common, flying, 30, 14, 10, tackle, gust, 0, none).
pokemon(charmeleon, common, fire, 63, 29, 24, ember, fire_spin, 0, none).
pokemon(wartortle, common, water, 68, 26, 29, water_gun, bubble, 0, none).
pokemon(pikachu, rare, electric, 30, 16, 10, thunder_shock, quick_attack, 0, none).
pokemon(geodude, rare, rock, 30, 20, 25, tackle, rock_throw, 0, none).
pokemon(snorlax, epic, normal, 70, 30, 20, tackle, rest, 0, none).
pokemon(articuno, legendary, ice, 60, 28, 35, gust, ice_shard, 0, none).
