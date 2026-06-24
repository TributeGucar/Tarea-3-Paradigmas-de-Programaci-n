% base de datos con mas de 30 estudiantes, los dividi en 4 asignaturas
estudiante(pepito, ptec102, 5.5).
estudiante(juanito, ptec102, 3.8).
estudiante(francisca, ptec102, 6.2).
estudiante(javiera, ptec102, 4.0).
estudiante(marcos, ptec102, 2.5).
estudiante(fabiola, ptec102, 7.0).
estudiante(matias, ptec102, 3.9).
estudiante(camila, ptec102, 5.1).
estudiante(ignacio, ptec102, 6.5).
estudiante(sofia, ptec102, 4.2).
estudiante(joaquin, cinf102, 3.0).
estudiante(valentina, cinf102, 4.8).
estudiante(felipe, cinf102, 5.9).
estudiante(constanza, cinf102, 6.8).
estudiante(tomas, cinf102, 3.5).
estudiante(diego, cinf102, 5.0).
estudiante(catalina, cinf102, 4.5).
estudiante(nicolas, cinf102, 3.2).
estudiante(isidora, cinf102, 5.7).
estudiante(sebastian, cinf102, 6.0).
estudiante(fernanda, redes, 2.8).
estudiante(benjamin, redes, 5.4).
estudiante(antonia, redes, 4.9).
estudiante(martin, redes, 6.4).
estudiante(daniela, redes, 3.7).
estudiante(lucas, bases, 5.2).
estudiante(martina, bases, 6.1).
estudiante(vicente, bases, 4.1).
estudiante(paula, bases, 5.8).
estudiante(gabriel, bases, 3.4).
estudiante(macarena, bases, 4.7).

% se verifica si pertenece a la clase y si aprobó o reprobó
pertenece(Nombre, Curso) :- estudiante(Nombre, Curso, _).
aprobado(Nombre) :- estudiante(Nombre, _, Nota), (Nota >= 4.0).
reprobado(Nombre) :- estudiante(Nombre, _, Nota), (Nota < 4.0).

% se consulta el estado de un alumno
mostrar_estado_estudiante :- write('ingresa el nombre del estudiante: '),
    read(Nombre),
    estudiante(Nombre, _, Nota),
    write('la nota obtenida es: '), write(Nota), nl,
    imprimir_estado(Nombre).

% aqui se pide los datos del estudiante y el curso para verificar si pertenece a el, luego lo imprime por pantalla
verificar_pertenencia :- write('ingresa el nombre del estudiante: '),
    read(Nombre),
    write('ingresa el nombre del curso: '),
    read(Curso),
    revisar_inscripcion(Nombre, Curso).

revisar_inscripcion(Nombre, Curso) :- pertenece(Nombre, Curso), write('el estudiante pertenece al curso'), nl, !.
revisar_inscripcion(_, _) :- write('el estudiante no pertenece al curso'), nl.
imprimir_estado(Nombre) :- aprobado(Nombre), write('estado: aprobado'), nl.
imprimir_estado(Nombre) :- reprobado(Nombre), write('estado: reprobado'), nl.

% menú para la calculadora
calculadora :- write('ingresa el primer numero: '),
    read(N1),
    write('ingresa el segundo numero: '),
    read(N2),
    write('ingresa la operacion (+, -, *, /): '),
    read(Op),
    calcular(N1, N2, Op, Res),
    write('el resultado es: '), write(Res), nl.

% se realizan las operaciones de suma, resta, multiplicacion y division
calcular(N1, N2, +, Res) :- Res is N1 + N2.
calcular(N1, N2, -, Res) :- Res is N1 - N2.
calcular(N1, N2, *, Res) :- Res is N1 * N2.
calcular(N1, N2, /, Res) :- Res is N1 / N2.

% menú principal
menu :- repeat,
    nl,
    write('Sistema de Centro de Apoyo Académico:'), nl,
    write('1. consultar estado de estudiante'), nl,
    write('2. verificar pertenencia a un curso'), nl,
    write('3. calculadora'), nl,
    write('4. salir'), nl,
    write('elige una opcion: '),
    read(Opcion),
    ejecutar_opcion(Opcion),
    Opcion = 4, !.

ejecutar_opcion(1) :- mostrar_estado_estudiante, !.
ejecutar_opcion(2) :- verificar_pertenencia, !.
ejecutar_opcion(3) :- calculadora, !.
ejecutar_opcion(4) :- write('saliendo del sistema...'), nl, !.
ejecutar_opcion(_) :- write('opcion no valida, intenta de nuevo'), nl.