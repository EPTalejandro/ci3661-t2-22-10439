% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Alejandro Villamizar
%  Carnet: 2210439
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

% prela(ci4721, ma1111).

% ------------------------------------------------- tus predicados

% prelacion_total(?A, ?B)
% Verdadero si la materia A prela directa o indirectamente a la materia B.
prelacion_total(A, B) :- prela(A, B).
prelacion_total(A, B) :- prela(A, C),prelacion_total(C, B). 


% cadena(?A, ?B, ?Camino)
% retorna los posibles caminos de prelacion desde A hasta Btodo esto en Camino
cadena(A,B,[A,B]) :- prela(A,B).
cadena(A,B,[A|Materias]) :- prela(A,C),cadena(C,B,Materias).

% no_miembro(+X, +Lista)
% da Verdadero si el elemento que se pasa no esta en la lista pasada
no_miembro(_,[]).
no_miembro(X,[Y|Resto]) :- X \== Y,no_miembro(X,Resto).

% cadena_segura(+A, ?B, ?Camino)
% retorna los posibles caminos de prelacion desde A hasta B, pero esta funcion no explota de encontrarse con un ciclo

cadena_segura(A,B,Camino) :- cadena_segura_remix(A,B,[A],Camino).

% cadena_segura_remix(?A,?B,+Visitados,?Camino)
% Camino es una ruta sin materias repetidas desde A hasta B que no pasa por ninguna materia de Visitados.

cadena_segura_remix(A,B,Visitados,[A,B]) :- prela(A,B),no_miembro(B,Visitados).
cadena_segura_remix(A,B,Visitados,[A|Materias]) :- prela(A,C),no_miembro(C,Visitados),cadena_segura_remix(C,B,[C|Visitados],Materias).
