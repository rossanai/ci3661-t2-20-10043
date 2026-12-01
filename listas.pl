% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Rossana Ilardo
%  Carnet: 20-10043
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida)
comprimir([], []).
comprimir([X | Cola], C) :-
    contar(Cola, X, 1, C).

% contar(+Lista, +X, +N, ?Comprimida)
% comprimida es el resultado cuando ya se llevan N repeticiones de X y falta revisar lista
contar([], X, N, [X-N]).
contar([Y | Cola], X, N, C) :-
    X == Y,
    M is N + 1,
    contar(Cola, X, M, C).
contar([Y | Cola], X, N, [X-N | Resto]) :-
    X \== Y,
    contar(Cola, Y, 1, Resto).

% expandir(+Comprimida, ?Lista)
% lista tiene cada elemento X de comprimida repetido N veces y positivo
expandir([], []).
expandir([X-1 | Cola], [X | L]) :-
    expandir(Cola, L).
expandir([X-N | Cola], [X | L]) :-
    N > 1,
    M is N - 1,
    expandir([X-M | Cola], L).
