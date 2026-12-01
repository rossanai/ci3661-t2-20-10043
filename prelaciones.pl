% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Rossana Ilardo
%  Carnet: 20-10043
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.     % para que las pruebas puedan agregar un ciclo

% ------------------------------------------------- hechos (no los cambies)
% prela(A, B): la materia A prela a la materia B, es decir, hay que
% aprobar A antes de poder inscribir B.
prela(ma1111, ma1112).
prela(ma1111, ci2525).
prela(ci2525, ci2526).
prela(ci2525, ci2611).
prela(ci2526, ci2527).
prela(ci2611, ci2612).
prela(ci2612, ci2613).
prela(ci2612, ci3641).
prela(ci2613, ci3661).
prela(ci3641, ci3661).
prela(ci3641, ci3725).
prela(ci2527, ci3725).
prela(ci2613, ci3825).
prela(ci3725, ci4721).
prela(ci4721, ma1111).

% ------------------------------------------------- tus predicados

% prelacion_total(?A, ?B)
% A prela a B si la prela directamente, o si prela a una materia C que a su vez prela a B
prelacion_total(A, B) :- prela(A, B).
prelacion_total(A, B) :-
    prela(A, C),
    prelacion_total(C, B).

% cadena(?A, ?B, ?Camino)
% Camino va de A a B y cada materia prela a la que sigue
cadena(A, B, [A, B]) :- prela(A, B).
cadena(A, B, [A | Cola]) :-
    prela(A, C),
    cadena(C, B, Cola).

% no_miembro(+X, +Lista)
% X no esta en la lista si esta vacia, o si es distinto del primero y tampoco esta en la cola
no_miembro(_, []).
no_miembro(X, [Y | Cola]) :-
    X \== Y,
    no_miembro(X, Cola).

% cadena_segura(+A, ?B, ?Camino) camino es una cadena de A a B que no repite materias
cadena_segura(A, B, Camino) :-
    cadena_visitadas(A, B, [A], Camino).

% cadena_visitadas(+A, ?B, +Visitadas, ?Camino)  camino va de A a B sin pasar por las materias de visitadas
cadena_visitadas(A, B, Visitadas, [A, B]) :-
    prela(A, B),
    no_miembro(B, Visitadas).
cadena_visitadas(A, B, Visitadas, [A | Cola]) :-
    prela(A, C),
    no_miembro(C, Visitadas),
    cadena_visitadas(C, B, [C | Visitadas], Cola).