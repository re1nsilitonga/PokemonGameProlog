/* include necessary modules */
:- include('pokemon.pl').
:- include('catch.pl').
:- include('inventory.pl').
:- include('party.pl').
:- include('startgame.pl').
:- include('print.pl').

/* fakta dinamis */
:- dynamic(game_started/0).
% mypokemon(Idx, Name, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, Skill1, Skill2, Level, Exp, NewName).
:- dynamic(mypokemon/13).
% enemypokemon(Id, Name, CurHp, MaxHp, CurAtk, MaxAtk, CurDef, MaxDef, Skill1, Skill2, Level).
:- dynamic(enemypokemon/11).
% party([]). (array yang berisi mypokemon di party)
:- dynamic(party/1).
% remaining_moves(N) jumlah sisa langkah yang bisa digunakan
:- dynamic(remaining_moves/1).
% inventory(List). (daftar item yang dimiliki player atau bag)
:- dynamic(inventory/1).
% pokeball(Id, State, Inside). (Id = ID Pokeball, State = apakah pokeball itu kosong atau tidak, Inside = nama pokemon yang ada di dalam pokeball).
:- dynamic(pokeball/3).