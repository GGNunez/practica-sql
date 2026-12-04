.headers ON
.mode column

-- Nombre y duración de los cursos de 15 semanas o más, de mayor a menor duración.

SELECT nombre_curso, nivel, duracion_semanas
FROM Curso
WHERE duracion_semanas >= 15
ORDER BY duracion_semanas DESC;

-- Nombre de los cursos que se dan en la escuela.

SELECT nombre_curso
FROM Curso
WHERE en_escuela = 1;

-- Nombre y apellido de los profesores que enseñan inglés, como primer o como segundo idioma.

SELECT nombre, apellido
FROM Profesor
WHERE idioma_1 = 'Inglés' OR idioma_2 = 'Inglés';

-- Profesores nacidos antes de 1990.

SELECT nombre, apellido
FROM Profesor
WHERE fecha_nacimiento < '1990-00-00';

-- Cursos que empiezan entre el 1 de enero y el 31 de marzo de 2020, ordenados por fecha.

SELECT nombre_curso
FROM Curso
WHERE fecha_inicio > '2020-01-01' AND fecha_inicio < '2020-03-31';

-- Nombre y nivel de los cursos cuyo nombre contiene “intermedio”.

SELECT nombre_curso, nivel
FROM Curso
WHERE nombre_curso LIKE '%intermedio%';

-- Número de cursos por idioma

SELECT idioma, COUNT(*) AS cursos
FROM Curso
GROUP BY idioma;

-- Duración promedio de los cursos de cada idioma.

SELECT idioma, AVG(duracion_semanas) AS promedio
FROM Curso
GROUP BY idioma;

-- Cada curso con el nombre de su profesor

SELECT Curso.nombre_curso, Profesor.nombre, Profesor.apellido
FROM Curso
JOIN Profesor ON Curso.id_profesor = Profesor.id_profesor;

-- Nombre del curso y nombre de la empresa de los cursos contratados por empresas del sector Automotriz.

SELECT Cliente.nombre_empresa, Curso.nombre_curso
FROM Curso
JOIN Cliente ON Curso.id_cliente = Cliente.id_cliente
WHERE Cliente.sector = 'Automotriz';

-- Número de participantes de cada empresa (con el nombre de la empresa), de mayor a menor.

SELECT Cliente.nombre_empresa, id_participante, COUNT(*) AS cantidad
FROM Participante
JOIN Cliente ON Participante.id_cliente = Cliente.id_cliente
ORDER BY Cliente.nombre_empresa DESC;