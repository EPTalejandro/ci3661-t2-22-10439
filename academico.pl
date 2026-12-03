% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 2: base de datos académica
%  Nombre: Alejandro Villamizar
%  Carnet: 2210439
% =====================================================================
:- encoding(utf8).

% ------------------------------------------------- hechos (no los cambies)
% dicta(Profesor, Materia)
dicta(leonardo, ci3661).
dicta(kazuko,   ci3725).
dicta(kazuko,   ci2613).
dicta(junko,    ma1111).

% cursa(Estudiante, Materia): el estudiante está o estuvo inscrito.
cursa(madoka, ma1111).
cursa(madoka, ci2613).
cursa(madoka, ci3661).
cursa(homura, ci2613).
cursa(homura, ci3725).
cursa(homura, ci3661).
cursa(sayaka, ci2613).
cursa(sayaka, ci3661).
cursa(kyoko,  ma1111).
cursa(kyoko,  ci3725).
cursa(mami,   ci3725).

% nota(Estudiante, Materia, Nota), sobre 100. Se aprueba con 50 o más.
nota(madoka, ma1111, 77).
nota(madoka, ci2613, 62).
nota(homura, ci2613, 98).
nota(homura, ci3725, 91).
nota(sayaka, ci2613, 41).
nota(kyoko,  ma1111, 35).
nota(kyoko,  ci3725, 48).
nota(mami,   ci3725, 85).
% Las demás inscripciones todavía no tienen nota (se están cursando).

% requisitos(Materia, Lista): las prelaciones directas de cada materia.
requisitos(ci3661, [ci2613, ci3641]).
requisitos(ci3725, [ci3641, ci2527]).
requisitos(ci3825, [ci2613]).
requisitos(ma1112, [ma1111]).
requisitos(ci2525, [ma1111]).

% ------------------------------------------------- Problema 2

% profesor_de(?Profesor, ?Estudiante)
% Verdadero si Profesor dicta alguna materia que cursa/curso Estudiante.
profesor_de(A,B) :- dicta(A,X),cursa(B,X).

% aprobado(?Estudiante, ?Materia)
% retorna verdadero si un estudiante aprobo la materia pasada
aprobado(E,M) :- cursa(E,M),aprobo(E,M,_).

%verifica si la nota de un estudiante en una amteria es mayor a 50
aprobo(E,M,C) :- nota(E,M,C), C>=50.

% aplazado(?Estudiante)
% retorna verdadero si el estudiante a aplazado alguna materia, no importa si tambien ha pasado
aplazado(E) :- cursa(E,X),nota(E,X,C), C< 50.

% aprobo_todas(?Estudiante, +Materias)
% retorna verdadero si se pasa una lista de materias la cual el estudiante ya aprobo
aprobo_todas(_,[]).
aprobo_todas(A,[B|Materias]) :- aprobado(A,B),aprobo_todas(A,Materias).

% puede_inscribir(?Estudiante, ?Materia)
% retorna verdadero si el estudiante ya aprobo todas las materias que prelan a una dada
puede_inscribir(E,M) :- requisitos(M,X),aprobo_todas(E,X).

% companeros(?E1, ?E2)
% dice si dos personas distintas, cursan o cursaron el mismo curso
companeros(A,B) :- cursa(A,X),cursa(B,X),A\==B.
