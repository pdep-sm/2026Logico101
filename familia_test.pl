:- consult(familia).

:- set_test_options([format(log)]).

:- begin_tests(familia).

test("padre existente", nondet) :-
  padre(homero, bart).

test("padre inexistente", fail) :-
  padre(bart, homero).

test("abuelo existente", nondet) :-
  abuelo(abraham, bart).

test("abuelo inexistente", fail) :-
  abuelo(homero, bart).

test("hermano existente", nondet) :-
  hermano(bart, lisa).

test("hermano no es reflexivo", fail) :-
  hermano(bart, bart).

test("tio existente", nondet) :-
  tio(herbert, bart).

test("tio inexistente", fail) :-
  tio(bart, hugo).

test("primo existente", nondet) :-
  primo(hugo, bart).

test("primo inexistente", fail) :-
  primo(bart, lisa).

test("ancestro directo", nondet) :-
  ancestro(homero, bart).

test("ancestro recursivo", nondet) :-
  ancestro(abraham, hugo).

test("ancestro inexistente", fail) :-
  ancestro(bart, homero).

:- end_tests(familia).
