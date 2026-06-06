:- consult(permisos).

:- set_test_options([format(log)]).

:- begin_tests(permisos).

test("usuario existente") :-
  usuario(tom).

test("usuario inexistente", fail) :-
  usuario(pepe).

test("tipo de permiso valido") :-
  tipoPermiso(lectura).

test("creador tiene permiso de escritura", nondet) :-
  tienePermiso(tom, escritura, parcial).

test("creador tiene permiso de lectura", nondet) :-
  tienePermiso(tom, lectura, parcial).

test("docente tiene permiso de escritura", nondet) :-
  tienePermiso(facu, escritura, parcial).

test("estudiante tiene permiso de lectura", nondet) :-
  tienePermiso(ezequiel, lectura, parcial).

test("estudiante no tiene permiso de escritura", fail) :-
  tienePermiso(ezequiel, escritura, parcial).

test("usuario sin rol ni autoria no tiene permiso", fail) :-
  tienePermiso(mati, lectura, parcial).

test("tipo de permiso invalido falla", fail) :-
  tienePermiso(tom, borrar, parcial).

test("estudiante tiene lectura en parcial", nondet) :-
  tienePermiso(ezequiel, lectura, parcial).

test("estudiante tiene lectura en seguimiento", nondet) :-
  tienePermiso(ezequiel, lectura, seguimiento).

:- end_tests(permisos).
