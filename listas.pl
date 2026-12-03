% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre:Alejandro Villamizar
%  Carnet: 2210439
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida)
comprimir(A,C) :- comprimir_remix(A,C,[]).

%comprimir_remix(+Lista,?Comprimido,+Visitados)
comprimir_remix([],_,[])
comprimir_remix([A|Resto],[A-K|C],Visitados) :- no_miembro(A,Visitados),contar(A,Resto,K),comprimir_remix(Resto,C,[A|Visitados]) .
comprimir_remix([A|Resto],C,Visitados) :miembro(A,Visitados),comprimir_remix(Resto,C,Visitados).

% contar(+Elemento,+Lista,-total)
% devuelve las repeticiones de un elemento en una lista
contar(_,[],0).
contar(A,[B|Resto],Total) :- A == B, contar(A,Resto,SubTotal) Total is SubTotal + 1.
contar(A,[B|Resto],Total) :- A \==B, contar(A,Resto,Total).

% miembro(?X, ?Lista)
% verifica que un X forme parte de una lista 
miembro(X, [X | _]).
miembro(X, [_ | Resto]) :-
    miembro(X, Resto).

% no_miembro(+X, +Lista)
% da Verdadero si el elemento que se pasa no esta en la lista pasada
no_miembro(_,[]).
no_miembro(X,[Y|Resto]) :- X \== Y,no_miembro(X,Resto).

% expandir(+Comprimida, ?Lista)
