% Warna:
% Merah     = 31
% Hijau     = 32
% Kuning    = 33
% Biru      = 34
% Magenta   = 35
% Cyan      = 36
% Putih     = 37
% Reset     = 0

printMerah(Teks) :-
    format("\x1B\[31m~w\x1B\[0m", [Teks]), nl.

printHijau(Teks) :-
    format("\x1B\[32m~w\x1B\[0m", [Teks]), nl.

printKuning(Teks) :-
    format("\x1B\[33m~w\x1B\[0m", [Teks]), nl.

printBiru(Teks) :-
    format("\x1B\[34m~w\x1B\[0m", [Teks]), nl.

printMagenta(Teks) :-
    format("\x1B\[35m~w\x1B\[0m", [Teks]), nl.

printCyan(Teks) :-
    format("\x1B\[36m~w\x1B\[0m", [Teks]), nl.