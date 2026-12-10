DROP DATABASE IF EXISTS Mongy;
CREATE DATABASE Mongy;
USE Mongy;

-- TABLA TIPO_USUARIO
CREATE TABLE Tipo_Usuario (
    idTipo_usuario INT NOT NULL PRIMARY KEY,
    nombre_tipo_usuario VARCHAR(45) NOT NULL
);

-- TABLA USUARIO
CREATE TABLE Usuario (
    idUsuario INT NOT NULL PRIMARY KEY,
    nombre_usuario VARCHAR(45) NOT NULL,
    correo_electronico VARCHAR(100) NOT NULL,
    contraseña VARCHAR(512) NOT NULL,
    idTipo_usuario INT NOT NULL,
FOREIGN KEY (idTipo_usuario) REFERENCES Tipo_Usuario(idTipo_usuario)
);

-- TABLA TIPO_ACTIVIDAD
CREATE TABLE Tipo_Actividad (
    idTipo_Actividad INT NOT NULL PRIMARY KEY,
    nombre_tipo_actividad VARCHAR(45) NOT NULL,
    descripcion VARCHAR(150)
);

-- TABLA TIPO_HABILIDAD
CREATE TABLE Tipo_Habilidad (
    idTipo_Habilidad INT NOT NULL PRIMARY KEY,
    nombre_habilidad VARCHAR(45) NOT NULL,
    descripcion VARCHAR(150)
);

-- TABLA TIPO_ELEMENTO
CREATE TABLE Tipo_Elemento (
    idTipo_Elemento INT NOT NULL PRIMARY KEY,
    nombre_tipo_elemento VARCHAR(45) NOT NULL,
    descripcion VARCHAR(150)
);

-- TABLA TIPO_LOGRO
CREATE TABLE Tipo_Logro (
    idTipo_Logro INT NOT NULL PRIMARY KEY,
    nombre_tipo_logro VARCHAR(100) NOT NULL
);

-- TABLA LOGROS
CREATE TABLE Logros (
    idLogros INT NOT NULL PRIMARY KEY,
    nombre_insignia VARCHAR(100) NOT NULL,
    descripcion VARCHAR(150) NOT NULL,
    idTipo_Logro INT NOT NULL,
    idUsuario INT NOT NULL,
FOREIGN KEY (idTipo_Logro) REFERENCES Tipo_Logro(idTipo_Logro),
FOREIGN KEY (idUsuario) REFERENCES Usuario(idUsuario)
);

-- TABLA CAPITULO
CREATE TABLE Capitulo (
    idCapitulo INT NOT NULL PRIMARY KEY,
    titulo_capitulo VARCHAR(45) NOT NULL,
    descripcion_historia VARCHAR(150) NOT NULL,
    idUsuario INT NOT NULL,
FOREIGN KEY (idUsuario) REFERENCES Usuario(idUsuario)
);

-- TABLA ACTIVIDAD
CREATE TABLE Actividad (
    idActividad INT NOT NULL PRIMARY KEY,
    instruccion VARCHAR(150) NOT NULL,
    respuesta_correcta VARCHAR(45) NOT NULL,
    puntos_recompensa INT NOT NULL,
    pistas VARCHAR(150),
    idCapitulo INT NOT NULL,
    idTipo_Actividad INT NOT NULL,
    idTipo_Habilidad INT NOT NULL,
    idUsuario INT NOT NULL,
FOREIGN KEY (idCapitulo) REFERENCES Capitulo(idCapitulo),
FOREIGN KEY (idTipo_Actividad) REFERENCES Tipo_Actividad(idTipo_Actividad),
FOREIGN KEY (idTipo_Habilidad) REFERENCES Tipo_Habilidad(idTipo_Habilidad),
FOREIGN KEY (idUsuario) REFERENCES Usuario(idUsuario)
);

-- TABLA BIBLIOTECA
CREATE TABLE Biblioteca (
    idBiblioteca INT NOT NULL PRIMARY KEY,
    significado VARCHAR(100) NOT NULL,
    ejemplo_uso VARCHAR(150) NOT NULL,
    idTipo_Elemento INT NOT NULL,
    idUsuario INT NOT NULL,
FOREIGN KEY (idTipo_Elemento) REFERENCES Tipo_Elemento(idTipo_Elemento),
FOREIGN KEY (idUsuario) REFERENCES Usuario(idUsuario)
);

-- TABLA PROGRESO
CREATE TABLE Progreso (
    idProgreso INT NOT NULL PRIMARY KEY,
    estado_progreso VARCHAR(20) NOT NULL,
    intentos_realizados INT NOT NULL,
    puntuacion_obtenida INT NOT NULL,
    porcentaje_avance VARCHAR(45) NOT NULL,
    idActividad INT NOT NULL,
    idUsuario INT NOT NULL,
FOREIGN KEY (idActividad) REFERENCES Actividad(idActividad),
FOREIGN KEY (idUsuario) REFERENCES Usuario(idUsuario)
);

-- 12. TABLA INSIGNIAS
CREATE TABLE Insignias (
    idUsuario INT NOT NULL,
    idLogros INT NOT NULL,
FOREIGN KEY (idUsuario) REFERENCES Usuario(idUsuario),
FOREIGN KEY (idLogros) REFERENCES Logros(idLogros)
);

-- 13. TABLA AUDITORIA_ACTIVIDAD
CREATE TABLE Auditoria_actividad
(
	id_auditoria_actividad INT AUTO_INCREMENT PRIMARY KEY,
    instruccion_anterior VARCHAR(255),
    instruccion_nueva VARCHAR(255),
    respuesta_anterior VARCHAR(100),
    respuesta_nueva VARCHAR(100),
    puntos_anterior INT,
    puntos_nuevos INT,
    pistas_anterior VARCHAR(150),
    pistas_nuevas VARCHAR(150),
    accion VARCHAR(20) NOT NULL,
    cambiado_en DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usuario_bd VARCHAR(100),
    idActividad INT NOT NULL
);

-- 14.TABLA AUDITORIA_CAPITULO
CREATE TABLE Auditoria_capitulo
(
	idAuditoria_capitulo INT AUTO_INCREMENT PRIMARY KEY,
    titulo_anterior VARCHAR(80),
    titulo_nuevo VARCHAR(80),
	descripcion_anterior VARCHAR(255),
    descripcion_nueva VARCHAR(255),
    accion VARCHAR(20) NOT NULL,
    cambiado_en DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usuario_bd VARCHAR(45),
    idCapitulo INT NOT NULL
);

-- 14.TABLA AUDITORIA_LOGROS
CREATE TABLE Auditoria_logros
(
	idAuditoria_logros INT AUTO_INCREMENT PRIMARY KEY,
    nombre_insignia_anterior VARCHAR(80),
    nombre_insignia_nueva VARCHAR(80),
	descripcion_anterior VARCHAR(255),
    descripcion_nueva VARCHAR(255),
    accion VARCHAR(20) NOT NULL,
    cambiado_en DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    usuario_bd VARCHAR(45),
    idLogros INT NOT NULL
);
    








-- INSERTAR DATOS: TIPO_USUARIO
INSERT INTO Tipo_Usuario (idTipo_usuario, nombre_tipo_usuario)
VALUES
(1, 'Estudiante'),
(2, 'Administrador');

-- INSERTAR DATOS: USUARIO
INSERT INTO Usuario (idUsuario, nombre_usuario, correo_electronico, contraseña, idTipo_usuario) VALUES
-- Administradores
(1, 'samuele_MONGO', 'samurodriguez2008@gmail.com', 'skinyeans', 2),
(2, 'karollo_MONGO', 'karolmoreno6c@gmail.com', 'MiloRoberto6440', 2),
(3, 'danala_MONGO', 'valentinromero016@gmail.com', 'danano', 2),
-- Estudiantes
(4, 'sofia01', 'sofia01@mail.com', 'Est01', 1),
(5, 'juan02', 'juan02@mail.com', 'Est02', 1),
(6, 'valentina03', 'valentina03@mail.com', 'Est03', 1),
(7, 'santiago04', 'santiago04@mail.com', 'Est04', 1),
(8, 'isabella05', 'isabella05@mail.com', 'Est05', 1),
(9, 'tomas06', 'tomas06@mail.com', 'Est06', 1),
(10, 'camila07', 'camila07@mail.com', 'Est07', 1),
(11, 'mateo08', 'mateo08@mail.com', 'Est08', 1),
(12, 'lucia09', 'lucia09@mail.com', 'Est09', 1),
(13, 'daniel10', 'daniel10@mail.com', 'Est10', 1);

-- INSERTAR DATOS: TIPO_ACTIVIDAD
INSERT INTO Tipo_Actividad(idTipo_Actividad, nombre_tipo_actividad, descripcion) VALUES
(1, 'Seleccion multiple', 'Elegir la respuesta correcta entre varias opciones'),
(2, 'Completar oración', 'Completar espacios vacíos utilizando palabras adecuadas'),
(3, 'Escucha y responde', 'Escuchar audios y responder preguntas sobre su contenido'),
(4, 'Ordenar palabras', 'Organizar palabras para formar oraciones con sentido'),
(5, 'Reconstruir dialogos', 'Organizar frases para construir conversaciones coherentes');

-- INSERTAR DATOS: TIPO_HABILIDAD
INSERT INTO Tipo_Habilidad (idTipo_Habilidad, nombre_habilidad, descripcion) VALUES
(1, 'Listening', 'Desarrolla la comprensión auditiva mediante la escucha de palabras, frases y conversaciones en inglés.'),
(2, 'Reading', 'Fortalece la comprensión lectora mediante la lectura e interpretación de textos en inglés.'),
(3, 'Writing', 'Desarrolla la expresión escrita mediante la construcción de palabras, oraciones y textos en inglés.');

-- INSERTAR DATOS: TIPO_ELEMENTO
INSERT INTO Tipo_Elemento (idTipo_Elemento, nombre_tipo_elemento, descripcion) VALUES
(1, 'Vocabulario', 'Contiene palabras en inglés y sus significados para ampliar el vocabulario del estudiante.'),
(2, 'Gramática', 'Incluye reglas y estructuras gramaticales para aprender a construir oraciones correctamente en inglés.'),
(3, 'Expresiones', 'Presenta frases y expresiones comunes en inglés utilizadas en situaciones de la vida cotidiana.');

-- INSERTAR DATOS: TIPO_LOGRO
INSERT INTO Tipo_Logro (idTipo_Logro, nombre_tipo_logro) VALUES
(1, 'Vocabulario'),
(2, 'Puntuación'),
(3, 'Habilidad');

-- INSERTAR DATOS: LOGROS
INSERT INTO Logros (idLogros, nombre_insignia, descripcion, idTipo_Logro, idUsuario) VALUES
(1, 'Primeras palabras', 'Aprendió sus primeras palabras en inglés.', 1, 1),
(2, 'Coleccionista de palabras', 'Aprendió diez palabras nuevas en inglés.', 1, 2),
(3, 'Vocabulario avanzado', 'Completó actividades de vocabulario.', 1, 3),
(4, 'Primeros puntos', 'Consiguió sus primeros puntos en Mongy.', 2, 1),
(5, 'Gran puntuación', 'Acumuló cien puntos en diferentes actividades.', 2, 2),
(6, 'Maestro de puntos', 'Alcanzó una puntuación destacada.', 2, 3),
(7, 'Oído atento', 'Completó actividades de Listening.', 3, 1),
(8, 'Lector destacado', 'Completó actividades de Reading.', 3, 2),
(9, 'Escritor creativo', 'Completó actividades de Writing.', 3, 3),
(10, 'Aprendiz completo', 'Demostró avances en las tres habilidades.', 3, 1);


-- INSERTAR DATOS: CAPITULO
INSERT INTO Capitulo (idCapitulo, titulo_capitulo, descripcion_historia, idUsuario) VALUES
(1, 'La estación', 'Aprende a comunicarte y saludar durante un viaje', 1),
(2, 'El hotel', 'Practica expresiones para registrarte y hospedarte', 1),
(3, 'La biblioteca', 'Descubre vocabulario relacionado con libros y lectura', 2),
(4, 'El bosque', 'Explora la naturaleza y aprende a describir tu entorno', 2),
(5, 'La iglesia', 'Aprende palabras y expresiones relacionadas con este lugar', 3),
(99, 'Capitulo de prueba', 'Lograr encontrar palabras claves', 3);


-- INSERTAR DATOS: ACTIVIDAD
INSERT INTO Actividad (idActividad, instruccion, respuesta_correcta, puntos_recompensa, pistas, idCapitulo, idTipo_Actividad, idTipo_Habilidad, idUsuario) VALUES
(1, 'Choose the correct greeting', 'Hello', 10, 'Se utiliza para saludar.', 1, 1, 2, 4),
(2, 'Complete: I want to book a ___', 'Room', 15, 'Es el lugar donde te hospedas en un hotel.', 2, 2, 3, 5),
(3, 'Listen and identify the book', 'Book', 20, 'Escucha atentamente el audio.', 3, 3, 1, 6),
(4, 'Organize the words: is the tree tall', 'The tree is tall', 15, 'Recuerda el orden de las palabras.', 4, 4, 3, 7),
(5, 'Reconstruct the greeting dialogue', 'Hello, how are you?', 20, 'Organiza las frases de la conversación.', 1, 5, 2, 8),
(6, 'Choose the correct place in the hotel', 'Reception', 10, 'Es el lugar donde te registras al llegar.', 2, 1, 2, 9),
(7, 'Complete: I read a ___', 'Book', 15, 'Es un objeto que encuentras en la biblioteca.', 3, 2, 3, 10),
(8, 'Listen and identify the forest animal', 'Bird', 20, 'Escucha el sonido del animal.', 4, 3, 1, 12),
(9, 'Write a sentence about the church', 'The church is big', 25, 'Describe cómo es este lugar.', 5, 2, 3, 13),
(10, 'Order the words: the is church beautiful', 'The church is beautiful', 20, 'Recuerda la estructura de una oración.', 5, 4, 3, 4),
(99, 'Choose the correct animal', 'Dog', 15, 'It is a common pet', 1, 1, 2, 6);

-- INSERTAR DATOS: BIBLIOTECA
INSERT INTO Biblioteca (idBiblioteca, significado, ejemplo_uso, idTipo_Elemento, idUsuario) VALUES
(1, 'Perro', 'The dog is friendly.', 1, 4),
(2, 'Comer', 'I eat an apple.', 1, 5),
(3, 'Escuela', 'I go to school.', 1, 6),
(4, 'Verbo to be', 'I am a student.', 2, 7),
(5, 'Presente simple', 'She plays tennis.', 2, 8),
(6, 'Artículos', 'I have a book.', 2, 9),
(7, 'Buenos días', 'Good morning!', 3, 10),
(8, '¿Cómo estás?', 'How are you?', 3, 11),
(9, 'Muchas gracias', 'Thank you very much.', 3, 12),
(10, 'Hasta luego', 'See you later!', 3, 13);


-- INSERTAR DATOS: PROGRESO
INSERT INTO Progreso (idProgreso, estado_progreso, intentos_realizados, puntuacion_obtenida, porcentaje_avance, idActividad, idUsuario) VALUES
(1, 'Completado', 1, 10, '100%', 1, 4),
(2, 'Completado', 2, 15, '100%', 2, 4),
(3, 'En proceso', 2, 10, '60%', 3, 5),
(4, 'Completado', 1, 15, '100%', 4, 6),
(5, 'En proceso', 3, 12, '70%', 5, 7),
(6, 'Completado', 1, 20, '100%', 6, 8),
(7, 'Pendiente', 0, 0, '0%', 7, 9),
(8, 'Completado', 2, 20, '100%', 8, 10),
(9, 'En proceso', 2, 14, '80%', 9, 11),
(10, 'Completado', 1, 20, '100%', 10, 12);


-- INSERTAR DATOS: INSIGNIAS
INSERT INTO Insignias(idUsuario, idLogros) VALUES
(4, 1),
(4, 4),
(5, 2),
(6, 5),
(7, 7),
(8, 3),
(9, 6),
(10, 8),
(11, 9),
(13, 10);






-- TRIGGER DELETE ACTIVIDAD
DELIMITER $$
CREATE TRIGGER trg_auditoria_actividades_ad
AFTER DELETE ON actividad
FOR EACH ROW
BEGIN
INSERT INTO Auditoria_actividad (instruccion_anterior, respuesta_anterior, puntos_anterior, pistas_anterior, accion, cambiado_en, usuario_bd, idActividad)
VALUES ( OLD.instruccion, OLD.respuesta_correcta, OLD.puntos_recompensa, OLD.pistas, 'DELETE', NOW(), CURRENT_USER(), OLD.idActividad);
END $$
DELIMITER ;

-- TRIGGER INSERT ACTIVIDAD
DELIMITER $$
CREATE TRIGGER trg_auditoria_actividad_ai
AFTER INSERT ON actividad
FOR EACH ROW 
BEGIN 
INSERT INTO Auditoria_actividad (instruccion_nueva, respuesta_nueva, puntos_nuevos, pistas_nuevas, accion, cambiado_en, usuario_bd, idActividad)
VALUES ( NEW.instruccion, NEW.respuesta_correcta, NEW.puntos_recompensa, NEW.pistas, 'INSERT', NOW(), CURRENT_USER(), NEW.idActividad);
END $$
DELIMITER ;



-- TRIGGER DELETE CAPITULO
DELIMITER $$
CREATE TRIGGER trg_auditoria_capitulo_ad
AFTER DELETE ON Capitulo
FOR EACH ROW
BEGIN 
INSERT INTO Auditoria_capitulo (titulo_anterior, descripcion_anterior, accion, cambiado_en, usuario_bd, idCapitulo)
VALUES ( OLD.titulo_capitulo, OLD.descripcion_historia, 'DELETE', NOW(), CURRENT_USER(), OLD.idCapitulo);
END $$
DELIMITER ;

-- TRIGGER INSERT CAPITULO 
DELIMITER $$
CREATE TRIGGER trg_auditoria_capitulo_ai
AFTER INSERT ON Capitulo
FOR EACH ROW 
BEGIN 
INSERT INTO Auditoria_capitulo (titulo_nuevo, descripcion_nueva, accion, cambiado_en, usuario_bd, idCapitulo)
VALUES ( NEW.titulo_capitulo, NEW.descripcion_historia, 'INSERT', NOW(), CURRENT_USER(), NEW.idCapitulo);
END$$
DELIMITER ;



-- TRIGGER DELETE LOGROS
DELIMITER $$
CREATE TRIGGER trg_auditoria_logros_ad
AFTER DELETE ON Logros
FOR EACH ROW
BEGIN 
INSERT INTO Auditoria_logros (nombre_insignia_anterior, descripcion_anterior, accion, cambiado_en, usuario_bd, idLogros)
VALUES ( OLD.nombre_insignia, OLD.descripcion, 'DELETE', NOW(), CURRENT_USER(), OLD.idLogros);
END $$
DELIMITER ;

-- TRIGGER INSERT LOGROS
DELIMITER $$
CREATE TRIGGER trg_auditoria_logros_ai
AFTER INSERT ON Logros
FOR EACH ROW 
BEGIN 
INSERT INTO Auditoria_logros (nombre_insignia_nueva, descripcion_nueva, accion, cambiado_en, usuario_bd, idLogros)
VALUES (NEW.nombre_insignia, NEW.descripcion, 'INSERT', NOW(), CURRENT_USER(), NEW.idLogros);
END $$
DELIMITER ;

-- TRIGGER UPDATE LOGROS
DELIMITER $$
CREATE TRIGGER trg_auditoria_logros_au
AFTER UPDATE ON Logros
FOR EACH ROW 
BEGIN 
INSERT INTO Auditoria_logros (nombre_insignia_anterior, nombre_insignia_nueva, descripcion_anterior, descripcion_nueva, accion, cambiado_en, usuario_bd, idLogros)
VALUES (OLD.nombre_insignia, NEW.nombre_insignia, OLD.descripcion, NEW.descripcion, 'UPDATE', NOW(), CURRENT_USER(), NEW.idLogros);
END$$
DELIMITER ;








-- ENCRIPTAR CONTRASEÑAS ADMINISTRADORES, ESTUDIANTES 
SELECT * FROM usuario;
UPDATE Usuario SET contraseña = HEX(AES_ENCRYPT(contraseña, 'Mongy_Clave_2026')) WHERE idTipo_usuario = 1;
UPDATE usuario SET contraseña = HEX(AES_ENCRYPT(contraseña, 'Mongy_Clave_2026')) WHERE idTipo_usuario = 2;
SELECT * FROM usuario;

-- DESENCRIPTAR CONTRASEÑAS MEDIANTE EL CAST 
SELECT idUsuario, nombre_usuario, CAST(AES_DECRYPT(UNHEX(contraseña), 'Mongy_Clave_2026') AS CHAR(255)) AS contraseña_original FROM usuario WHERE idTipo_usuario = 1;
SELECT idUsuario, nombre_usuario, CAST(AES_DECRYPT(UNHEX(contraseña), 'Mongy_Clave_2026') AS CHAR(255)) AS contraseña_original FROM usuario WHERE idTipo_usuario = 2;







-- CONSULTAS


-- 1. Consultar los tipos de logros que tienen registros asociados 
SELECT 
	Tipo_Logro.idTipo_Logro, 
    Tipo_Logro.nombre_tipo_logro
FROM Tipo_Logro
WHERE EXISTS 
(
	SELECT 1
	FROM Logros
	WHERE Logros.idTipo_Logro = Tipo_Logro.idTipo_Logro
);
-- y los que todavía no tienen ningún logro registrado.
SELECT Tipo_Logro.idTipo_Logro, Tipo_Logro.nombre_tipo_logro
FROM Tipo_Logro
WHERE NOT EXISTS 
(
	SELECT 1
	FROM Logros
	WHERE Logros.idTipo_Logro = Tipo_Logro.idTipo_Logro
);


-- 2. Identificar los estudiantes que tienen insignias asignadas 
SELECT 
	Usuario.idUsuario AS id_Usuario,
	Usuario.nombre_usuario AS Nombre_Usuario,
	Insignias.idLogros AS id_Logro
FROM Usuario
INNER JOIN Tipo_Usuario ON Usuario.idTipo_usuario = Tipo_Usuario.idTipo_usuario
INNER JOIN Insignias ON Usuario.idUsuario = Insignias.idUsuario
WHERE Tipo_Usuario.nombre_tipo_usuario = 'Estudiante';
-- y aquellos que todavía no han recibido ninguna.
SELECT
	Usuario.idUsuario AS ID_Estudiante,
	Usuario.nombre_usuario AS Nombre_Estudiante
FROM Usuario
INNER JOIN Tipo_Usuario ON Usuario.idTipo_usuario = Tipo_Usuario.idTipo_usuario
LEFT JOIN Insignias ON Usuario.idUsuario = Insignias.idUsuario
WHERE Tipo_Usuario.nombre_tipo_usuario = 'Estudiante' AND Insignias.idLogros IS NULL;


-- 3. Mostrar un historial de las insignias obtenidas por cada estudiante,  incluyendo el nombre del logro y su categoría
SELECT 
	Usuario.idUsuario AS id_Usuario, 
	Usuario.nombre_usuario AS Nombre_Usuario, 
    Logros.nombre_insignia AS Nombre_Insignia, 
    Tipo_Logro.nombre_tipo_logro AS Categoria_Logro
FROM Usuario
INNER JOIN Insignias ON Usuario.idUsuario = Insignias.idUsuario
INNER JOIN Logros ON Insignias.idLogros = Logros.idLogros
INNER JOIN Tipo_Logro ON Logros.idTipo_Logro = Tipo_Logro.idTipo_Logro
ORDER BY Usuario.nombre_usuario ASC;


-- 4. Consultar cuántos logros tiene cada categoría y cuál es la cantidad total de logros registrados.
SELECT 
	Tipo_Logro.nombre_tipo_logro AS Categoria_del_logro, 
	COUNT(Logros.idLogros) AS Cantidad_de_logros
FROM Tipo_Logro
LEFT JOIN Logros ON Tipo_Logro.idTipo_Logro = Logros.idTipo_Logro
GROUP BY Tipo_Logro.idTipo_Logro, Tipo_Logro.nombre_tipo_logro
UNION ALL
SELECT 'Total general' AS Categoria_del_logro, COUNT(Logros.idLogros) AS Cantidad_de_logros
FROM Logros;


-- 5. Identificar las categorías de logros cuya cantidad de registros sea superior a un valor promedio.
SELECT 
	Tipo_Logro.nombre_tipo_logro AS Categoria, 
	COUNT(Logros.idLogros) AS Cantidad
FROM Tipo_Logro
LEFT JOIN Logros ON Tipo_Logro.idTipo_Logro = Logros.idTipo_Logro
GROUP BY Tipo_Logro.idTipo_Logro, Tipo_Logro.nombre_tipo_logro
HAVING COUNT(Logros.idLogros) > 
(
SELECT 
	AVG(promedio_por_categoria.cantidad_logros)
FROM 
(
SELECT 
	COUNT(Logros.idLogros) AS cantidad_logros
FROM Tipo_Logro
LEFT JOIN Logros ON Tipo_Logro.idTipo_Logro = Logros.idTipo_Logro
GROUP BY Tipo_Logro.idTipo_Logro ) AS promedio_por_categoria
);


-- 6. Mostrar los usuarios relacionados con logros cuya puntuación o recompensa asociada supere el promedio general de puntos obtenidos en Progreso.
SELECT DISTINCT 
	Usuario.idUsuario AS Identificador, 
    Usuario.nombre_usuario AS Estudiante, 
    Logros.nombre_insignia AS Insignia, 
    Progreso.puntuacion_obtenida AS Puntuacion
FROM Usuario
INNER JOIN Tipo_Usuario ON Usuario.idTipo_usuario = Tipo_Usuario.idTipo_usuario
INNER JOIN Insignias ON Usuario.idUsuario = Insignias.idUsuario
INNER JOIN Logros ON Insignias.idLogros = Logros.idLogros
INNER JOIN Progreso ON Usuario.idUsuario = Progreso.idUsuario
WHERE Tipo_Usuario.nombre_tipo_usuario = 'Estudiante'
AND Progreso.puntuacion_obtenida > 
(
	SELECT AVG(Progreso.puntuacion_obtenida)
	FROM Progreso
);

-- 7. Identificar los estudiantes que han recibido más insignias que  el promedio de insignias entregadas por estudiante.
SELECT 
	Usuario.idUsuario AS Identificador, 
    Usuario.nombre_usuario AS Estudiante, 
    COUNT(Insignias.idLogros) AS Cantidad_insignias
FROM Usuario
INNER JOIN Tipo_Usuario ON Usuario.idTipo_usuario = Tipo_Usuario.idTipo_usuario
LEFT JOIN Insignias ON Usuario.idUsuario = Insignias.idUsuario
WHERE Tipo_Usuario.nombre_tipo_usuario = 'Estudiante'
GROUP BY Usuario.idUsuario, Usuario.nombre_usuario
HAVING COUNT(Insignias.idLogros) > 
(
	SELECT AVG(promedio_insignias.cantidad_insignias)
	FROM 
(
	SELECT 
		COUNT(Insignias.idLogros) AS cantidad_insignias
	FROM Usuario 
	INNER JOIN Tipo_Usuario ON Usuario.idTipo_usuario = Tipo_Usuario.idTipo_usuario
	LEFT JOIN Insignias ON Usuario.idUsuario = Insignias.idUsuario
	WHERE Tipo_Usuario.nombre_tipo_usuario = 'Estudiante'
	GROUP BY Usuario.idUsuario
) AS promedio_insignias
);


-- 8. Crear una vista permanente que muestre el historial de insignias de cada estudiante, incluyendo su nombre, logro y tipo de logro.
CREATE VIEW Vista_historial_insignias AS
SELECT 
	Usuario.idUsuario AS Identificador, 
    Usuario.nombre_usuario AS Estudiante, 
    Logros.nombre_insignia AS Insignia, 
    Logros.descripcion AS Descripcion, 
    Tipo_Logro.nombre_tipo_logro AS Categoria
FROM Usuario
INNER JOIN Tipo_Usuario ON Usuario.idTipo_usuario = Tipo_Usuario.idTipo_usuario
INNER JOIN Insignias ON Usuario.idUsuario = Insignias.idUsuario
INNER JOIN Logros ON Insignias.idLogros = Logros.idLogros
INNER JOIN Tipo_Logro ON Logros.idTipo_Logro = Tipo_Logro.idTipo_Logro
WHERE Tipo_Usuario.nombre_tipo_usuario = 'Estudiante';

SELECT * FROM Vista_historial_insignias;


-- 9. Modificar la información de un logro existente y  comprobar que el cambio quedó registrado en la tabla de auditoría.
UPDATE Logros SET nombre_insignia = 'Primeras palabras modificada', descripcion = 'Insignia por aprender las primeras palabras en ingles.'
WHERE idLogros = 1;
-- comprobar la actualización
SELECT * FROM Logros
WHERE idLogros = 1;
-- mirar si se actualizo en la auditoria_logros
SELECT * FROM Auditoria_logros WHERE idLogros = 1
AND accion = 'UPDATE';


-- 10. Consultar el historial de modificaciones de los logros, mostrando el nombre anterior, el nombre nuevo, la acción realizada y la fecha del cambio.
SELECT 
	Auditoria_logros.idLogros AS Identificador, 
	Auditoria_logros.nombre_insignia_anterior AS Nombre_anterior, 
	Auditoria_logros.nombre_insignia_nueva AS Nombre_nuevo, 
    Auditoria_logros.accion AS Accion, 
    Auditoria_logros.cambiado_en AS Fecha
FROM Auditoria_logros
WHERE Auditoria_logros.accion = 'UPDATE'
ORDER BY Auditoria_logros.cambiado_en DESC;


-- 11. Identificar las habilidades que tienen actividades registradas y aquellas que todavía no tienen ninguna actividad relacionada.	
SELECT 
	idTipo_Habilidad, 
    nombre_habilidad 
FROM tipo_habilidad 
WHERE EXISTS (
	SELECT idActividad, idTipo_habilidad
    FROM Actividad
    WHERE Actividad.idTipo_Habilidad = tipo_habilidad.idTipo_Habilidad
)
OR NOT EXISTS (
	SELECT idActividad, idTipo_habilidad
    FROM Actividad
    WHERE Actividad.idTipo_Habilidad = tipo_habilidad.idTipo_Habilidad
);


-- 12. Consultar los capítulos que tienen actividades y los capítulos que todavía no tienen ninguna.
SELECT 
	Capitulo.idCapitulo, 
	Capitulo.titulo_capitulo,
CASE 
WHEN Actividad.idActividad IS NULL THEN 'Sin actividades'
ELSE 'Tiene actividades'
END AS estado_actividades
FROM Capitulo LEFT JOIN Actividad ON Capitulo.idCapitulo = Actividad.idCapitulo;


-- 13. Mostrar el catálogo completo de actividades, incluyendo su capítulo, tipo de actividad, habilidad y administrador responsable.	
SELECT 
	actividad.instruccion, 
    capitulo.titulo_capitulo, 
    tipo_actividad.nombre_tipo_actividad, 
    tipo_habilidad.nombre_habilidad, 
    usuario.Nombre_usuario
FROM actividad
INNER JOIN capitulo ON actividad.idCapitulo = capitulo.idCapitulo
INNER JOIN tipo_actividad ON actividad.idTipo_actividad = Tipo_actividad.idTipo_actividad 
INNER JOIN tipo_habilidad ON actividad.idTipo_habilidad = tipo_habilidad.idTipo_habilidad
INNER JOIN usuario ON actividad.idUsuario = usuario.idUsuario;


-- 14.  Identificar y clasificar las actividades según la cantidad de registros de progreso que tienen: ninguno, uno o varios.
SELECT * from actividad; select * from progreso;
SELECT 
	actividad.idActividad, 
    actividad.instruccion, 
COUNT(progreso.idProgreso) AS cant_registros,
IF (
	COUNT(Progreso.idProgreso) = 0, 'Sin progreso', 
    IF(COUNT(Progreso.idProgreso) = 1, 'Un registro', 'Varios registros')
) AS estado
FROM actividad
LEFT JOIN progreso ON actividad.idActividad = progreso.idActividad
GROUP BY Actividad.idActividad, actividad.instruccion;


-- 15. Consultar la cantidad de actividades por tipo, sus puntos totales y promedio, identificando cuáles ofrecen recompensas superiores al promedio general.
SELECT 
	tipo_actividad.nombre_tipo_actividad, 
	COUNT(actividad.idActividad) AS cant_actividades, 
    SUM(actividad.puntos_recompensa) AS total_puntos, 
    AVG(actividad.puntos_recompensa) AS promedio_puntos
FROM Actividad
INNER JOIN Tipo_actividad ON Actividad.idTipo_actividad = Tipo_actividad.idTipo_actividad
GROUP BY Tipo_actividad.nombre_tipo_actividad 
HAVING AVG(actividad.puntos_recompensa) > 
(
	SELECT AVG(actividad.puntos_recompensa) 
    FROM actividad
);


-- 16. Identificar las actividades cuya recompensa supera el promedio general, clasificándolas según su tipo 
SELECT 
	tipo_actividad.nombre_tipo_actividad, 
    actividad.instruccion, 
    actividad.puntos_recompensa
FROM actividad
INNER JOIN tipo_actividad ON actividad.idTipo_actividad = tipo_actividad.idTipo_actividad
WHERE actividad.puntos_recompensa >
(
	SELECT AVG(actividad.puntos_recompensa)
    FROM actividad
)
ORDER BY tipo_actividad.nombre_tipo_actividad ASC;


-- 17. Identificar los estudiantes que han completado más actividades que el promedio general, mostrando su cantidad de actividades, puntuación total y promedio obtenido.
SELECT 
	usuario.idTipo_usuario, 
    usuario.nombre_usuario, 
    COUNT(Progreso.idActividad) AS cantidad_actividades, 
    SUM(Progreso.puntuacion_obtenida) AS puntuación_total
FROM Usuario
INNER JOIN Progreso ON usuario.idUsuario = progreso.idUsuario
WHERE progreso.estado_progreso = 'completado'
GROUP BY Usuario.idUsuario, Usuario.nombre_usuario
HAVING COUNT(Progreso.idActividad) >
(
	SELECT AVG(cantidad)
    FROM 
    (
        SELECT COUNT(Progreso.idActividad) AS cantidad
        FROM Progreso
        WHERE Progreso.estado_progreso = 'Completado'
        GROUP BY Progreso.idUsuario
    ) AS promedio_estudiantes
);


-- 18. Crear una vista permanente que muestre el rendimiento de cada habilidad, incluyendo cantidad de actividades, intentos realizados y puntuación promedio obtenida.
CREATE VIEW view_rendimiento_habilidad AS 
SELECT 
	tipo_habilidad.nombre_habilidad, 
    COUNT(actividad.idActividad) AS cant_actividades, 
    SUM(progreso.intentos_realizados) AS total_intentos, 
    AVG(progreso.puntuacion_obtenida) AS promedio_puntuación
FROM actividad
INNER JOIN tipo_habilidad ON actividad.idTipo_habilidad = tipo_habilidad.idTipo_habilidad 
INNER JOIN progreso ON actividad.idActividad = progreso.idActividad
GROUP BY tipo_habilidad.nombre_habilidad;
SELECT * FROM view_rendimiento_habilidad;


-- 19. Registrar una nueva actividad y comprobar que el trigger almacena automáticamente sus datos en la tabla de auditoría.
INSERT INTO Actividad (idActividad, instruccion, respuesta_correcta, puntos_recompensa, pistas, idCapitulo, idTipo_Actividad, idTipo_Habilidad, idUsuario) VALUES
(31, 'Selecciona la palabra correcta para decir "manzana', 'apple', 15, 'es una fruta roja o verde', 1, 1, 3, 10);


-- 20. Consultar las actividades registradas en la auditoría, mostrando cuales fueron insertadas y sus datos correpondientes
SELECT * FROM Auditoria_actividad
WHERE idActividad = 31;


-- 21. Identificar los capítulos que todavía no tienen actividades registradas.
SELECT 
	Capitulo.idCapitulo, 
    Capitulo.titulo_capitulo
FROM Capitulo
WHERE NOT EXISTS 
(
    SELECT 1
    FROM Actividad
    WHERE Actividad.idCapitulo = Capitulo.idCapitulo
);


-- 22. Consultar los administradores que tienen capítulos asignados y aquellos que todavía no han creado ninguno.
SELECT 
	Usuario.idUsuario, 
    Usuario.nombre_usuario, 
    Usuario.correo_electronico, 
    Capitulo.titulo_capitulo
FROM Usuario
LEFT JOIN Capitulo ON Usuario.idUsuario = Capitulo.idUsuario
WHERE Usuario.idTipo_usuario = 2;


-- 23. Mostrar el contenido de cada capítulo, incluyendo sus actividades, habilidades y tipos de actividad.
SELECT 
	Capitulo.idCapitulo, 
    Capitulo.titulo_capitulo, 
    Actividad.idActividad, 
    Actividad.instruccion, 
    Tipo_Actividad.nombre_tipo_actividad, 
    Tipo_Habilidad.nombre_habilidad
FROM Capitulo
LEFT JOIN Actividad ON Capitulo.idCapitulo = Actividad.idCapitulo
LEFT JOIN Tipo_Actividad ON Actividad.idTipo_Actividad = Tipo_Actividad.idTipo_Actividad
LEFT JOIN Tipo_Habilidad ON Actividad.idTipo_Habilidad = Tipo_Habilidad.idTipo_Habilidad
ORDER BY Capitulo.idCapitulo;


-- 24. Consultar el progreso de los estudiantes por capítulo, mostrando el nombre del estudiante, el capítulo, el estado y el porcentaje de avance.
SELECT 
	Usuario.nombre_usuario, 
    Capitulo.titulo_capitulo, 
    Progreso.estado_progreso, 
    Progreso.porcentaje_avance
FROM Usuario
INNER JOIN Progreso ON Usuario.idUsuario = Progreso.idUsuario
INNER JOIN Actividad ON Progreso.idActividad = Actividad.idActividad
INNER JOIN Capitulo ON Actividad.idCapitulo = Capitulo.idCapitulo
ORDER BY Usuario.nombre_usuario, Capitulo.idCapitulo;


-- 25. Identificar los capítulos con mayor participación de estudiantes, contando estudiantes diferentes por capítulo.
SELECT 
	Capitulo.idCapitulo, 
    Capitulo.titulo_capitulo, 
    COUNT(DISTINCT Progreso.idUsuario) AS cantidad_estudiantes
FROM Capitulo
INNER JOIN Actividad ON Capitulo.idCapitulo = Actividad.idCapitulo
INNER JOIN Progreso ON Actividad.idActividad = Progreso.idActividad
GROUP BY Capitulo.idCapitulo, Capitulo.titulo_capitulo
ORDER BY cantidad_estudiantes DESC;


-- 26. Mostrar los capítulos que tienen una cantidad de actividades superior al promedio de actividades por capítulo.
SELECT 
	Capitulo.idCapitulo, 
    Capitulo.titulo_capitulo, 
    COUNT(Actividad.idActividad) AS cantidad_actividades
FROM Capitulo
LEFT JOIN Actividad ON Capitulo.idCapitulo = Actividad.idCapitulo
GROUP BY Capitulo.idCapitulo, Capitulo.titulo_capitulo
HAVING COUNT(Actividad.idActividad) > 
(
    SELECT AVG(cantidad_actividades)
    FROM 
    (
        SELECT COUNT(Actividad.idActividad) AS cantidad_actividades
        FROM Capitulo
        LEFT JOIN Actividad
            ON Capitulo.idCapitulo = Actividad.idCapitulo
        GROUP BY Capitulo.idCapitulo
    ) AS promedio
);


-- 27. Identificar los estudiantes que han completado todas las actividades de un capítulo que tenga actividades registradas.
SELECT 
	Usuario.idUsuario, 
    Usuario.nombre_usuario, 
    Capitulo.idCapitulo, 
    Capitulo.titulo_capitulo
FROM Usuario
CROSS JOIN Capitulo
WHERE EXISTS (
    SELECT 1
    FROM Actividad
    WHERE Actividad.idCapitulo = Capitulo.idCapitulo
)
AND NOT EXISTS (
    SELECT 1
    FROM Actividad
    WHERE Actividad.idCapitulo = Capitulo.idCapitulo
    AND NOT EXISTS 
    (
        SELECT 1
        FROM Progreso
        WHERE Progreso.idActividad = Actividad.idActividad
        AND Progreso.idUsuario = Usuario.idUsuario
        AND Progreso.estado_progreso = 'Completado'
    )
)
ORDER BY Usuario.nombre_usuario, Capitulo.idCapitulo;


-- 28. Consultar un resumen de cada capítulo que muestre cantidad de actividades, estudiantes participantes, puntuación total y promedio de avance.
CREATE VIEW Resumen_Capitulos AS
SELECT Capitulo.idCapitulo, Capitulo.titulo_capitulo, 
(
	SELECT COUNT(*)
	FROM Actividad
	WHERE Actividad.idCapitulo = Capitulo.idCapitulo
) AS cantidad_actividades,
(
	SELECT COUNT(DISTINCT Progreso.idUsuario)
	FROM Actividad
	INNER JOIN Progreso ON Actividad.idActividad = Progreso.idActividad
	WHERE Actividad.idCapitulo = Capitulo.idCapitulo
) AS estudiantes_participantes,
(
	SELECT SUM(Progreso.puntuacion_obtenida)
	FROM Actividad
	INNER JOIN Progreso ON Actividad.idActividad = Progreso.idActividad
	WHERE Actividad.idCapitulo = Capitulo.idCapitulo
) AS puntuacion_total,
(
	SELECT AVG(CAST(REPLACE(Progreso.porcentaje_avance, '%', '') AS DECIMAL(5,2)))
	FROM Actividad
	INNER JOIN Progreso ON Actividad.idActividad = Progreso.idActividad
	WHERE Actividad.idCapitulo = Capitulo.idCapitulo
) AS promedio_avance
FROM Capitulo;


-- Consultar la vista creada.
SELECT * FROM Resumen_Capitulos;


-- 29. Eliminar el capitulo de prueba con el ID 99 y comprobar que la información eliminada quedo registrada en la tabla de auditoria
DELETE FROM Capitulo
WHERE idCapitulo = 99;
-- Consultar el registro de auditoría.
SELECT *
FROM Auditoria_capitulo
WHERE idCapitulo = 99
ORDER BY idAuditoria_capitulo DESC;

