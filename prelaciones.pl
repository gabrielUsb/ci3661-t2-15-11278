% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Gabriel rojas
%  Carnet: 15-11278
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

% ------------------------------------------------- tus predicados

% prelacion_total(?A, ?B)
% Verdadero si la materia A prela directa o indirectamente a la materia B.
prelacion_total(A, B) :-
    prela(A, B).
prelacion_total(A, B) :-
    prela(A, C),
    prelacion_total(C, B).

% cadena(?A, ?B, ?Camino)
% Verdadero si Camino es una lista de materias que comienza en A, termina en B,
% y cada materia prela directamente a la siguiente.
cadena(A, B, [A, B]) :-
    prela(A, B).
cadena(A, B, [A | Resto]) :-
    prela(A, C),
    cadena(C, B, Resto).

% no_miembro(+X, +L)
% Verdadero si el atomo X no es identico a ningun elemento de la lista L.
no_miembro(_, []).
no_miembro(X, [Cabeza | Cola]) :-
    X \== Cabeza,
    no_miembro(X, Cola).

% cadena_segura_aux(+Actual, ?B, +Visitados, ?Camino)
% Predicado auxiliar que construye un Camino desde Actual hasta B sin pasar
% por materias ya incluidas en la lista Visitados.
cadena_segura_aux(Actual, B, Visitados, [Actual, B]) :-
    prela(Actual, B),
    no_miembro(B, Visitados).
cadena_segura_aux(Actual, B, Visitados, [Actual | Resto]) :-
    prela(Actual, C),
    no_miembro(C, Visitados),
    cadena_segura_aux(C, B, [C | Visitados], Resto).

% cadena_segura(+A, ?B, ?Camino)
% Verdadero si Camino es una cadena de prelaciones directas desde A hasta B
% sin repetir ninguna materia.
cadena_segura(A, B, Camino) :-
    cadena_segura_aux(A, B, [A], Camino).
