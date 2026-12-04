% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Gabriel rojas
%  Carnet: 15-11278
% =====================================================================
:- encoding(utf8).

% comprimir_aux(+Resto, +Actual, +Cuenta, ?Comprimida)
% Predicado auxiliar que acumula en Cuenta las apariciones consecutivas de Actual
% y construye la lista Comprimida con pares Elemento-Cantidad.
comprimir_aux([], Actual, Cuenta, [Actual-Cuenta]).
comprimir_aux([X | Xs], Actual, Cuenta, Comprimida) :-
    X == Actual,
    NuevaCuenta is Cuenta + 1,
    comprimir_aux(Xs, Actual, NuevaCuenta, Comprimida).
comprimir_aux([X | Xs], Actual, Cuenta, [Actual-Cuenta | RestoComprimida]) :-
    X \== Actual,
    comprimir_aux(Xs, X, 1, RestoComprimida).

% comprimir(+Lista, ?Comprimida)
% Verdadero si Comprimida es la codificacion por longitud de corridas de Lista.
comprimir([], []).
comprimir([X | Xs], Comprimida) :-
    comprimir_aux(Xs, X, 1, Comprimida).

% repetir(+Elemento, +N, ?Lista)
% Verdadero si Lista contiene exactamente N repeticiones consecutivas de Elemento.
repetir(_, 0, []).
repetir(X, N, [X | Xs]) :-
    N > 0,
    N1 is N - 1,
    repetir(X, N1, Xs).

% expandir(+Comprimida, ?Lista)
% Verdadero si Lista resulta de expandir cada par Elemento-Cantidad de Comprimida.
expandir([], []).
expandir([X-N | Resto], Lista) :-
    N > 0,
    repetir(X, N, Prefijo),
    expandir(Resto, Sufijo),
    append(Prefijo, Sufijo, Lista).
