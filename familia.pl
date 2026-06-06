padre(homero, bart).
padre(homero, lisa).
padre(homero, maggie).
padre(abraham, homero).
padre(abraham, herbert).
padre(herbert, hugo).

abuelo(Abuelo, Nieto):-
  padre(Abuelo, Persona),
  padre(Persona, Nieto).
 
hermano(Hermano1, Hermano2):-
  padre(Padre, Hermano1),
  padre(Padre, Hermano2),
  Hermano1 \= Hermano2.

tio(Tio, Sobrino):-
  hermano(Tio, Persona),
  padre(Persona, Sobrino).

malTio(Tio, Sobrino):-
  abuelo(Abuelo, Sobrino),
  padre(Abuelo, Tio).

primo(Primo1, Primo2):-
  padre(Persona, Primo1),
  tio(Persona, Primo2).

ancestro(Ancestro, Persona):-
  padre(Ancestro, Persona).
ancestro(Ancestro, Persona):-
  padre(Padre, Persona),
  ancestro(Ancestro, Padre).