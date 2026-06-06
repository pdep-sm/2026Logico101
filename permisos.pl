% usuario(Usuario)
usuario(tom).
usuario(facu).
usuario(mati).

% creador(Documento, Usuario)
creador(parcial, tom).
creador(seguimiento, mati).

% rol(Usuario, Rol)
rol(tom, docente).
rol(facu, docente).
rol(ezequiel, estudiante).
rol(agustina, estudiante).

% permiso(Documento, Tipo, Rol)
permiso(parcial, escritura, docente).
permiso(parcial, lectura, estudiante).
permiso(seguimiento, escritura, docente).
permiso(seguimiento, lectura, estudiante).

% permiso(Tipo)
tipoPermiso(escritura).
tipoPermiso(lectura).

% tienePermiso(Usuario, Tipo, Documento)
tienePermiso(Usuario, Tipo, Documento):-  % Un usuario tiene un tipo de permiso para un documento cuando:
  creador(Documento, Usuario),              % ese usuario es el creador del documento...
  tipoPermiso(Tipo).                        % ... y el tipo de permiso es uno de los existentes.
tienePermiso(Usuario, Tipo, Documento):-  % O también, un usuario tiene un tipo de permiso para un documento cuando:
  rol(Usuario, Rol),                        % ese usuario tiene un rol...
  permiso(Documento, Tipo, Rol).            % ... y ese rol le da el tipo de permiso indicado para ese documento.