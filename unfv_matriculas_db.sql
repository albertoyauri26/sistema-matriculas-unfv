CREATE DATABASE unfv_matriculas_db;
USE unfv_matriculas_db;

CREATE TABLE estudiantes (
    id_estudiante INT PRIMARY KEY AUTO_INCREMENT,
    nombres VARCHAR(100),
    apellidos VARCHAR(100),
    correo VARCHAR(100),
    escuela VARCHAR(100)
);

CREATE TABLE docentes (
    id_docente INT PRIMARY KEY AUTO_INCREMENT,
    nombres VARCHAR(100),
    especialidad VARCHAR(100),
    correo VARCHAR(100)
);

CREATE TABLE cursos (
    id_curso INT PRIMARY KEY AUTO_INCREMENT,
    nombre_curso VARCHAR(100),
    creditos INT,
    id_docente INT,
    FOREIGN KEY (id_docente) REFERENCES docentes(id_docente)
);

CREATE TABLE matriculas (
    id_matricula INT PRIMARY KEY AUTO_INCREMENT,
    id_estudiante INT,
    id_curso INT,
    ciclo VARCHAR(20),
    estado VARCHAR(30),
    FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id_estudiante),
    FOREIGN KEY (id_curso) REFERENCES cursos(id_curso)
);


INSERT INTO estudiantes(nombres, apellidos, correo, escuela)
VALUES
('Carlos','Ramirez','carlos@unfv.edu.pe','Ingeniería de Sistemas'),
('Ana','Lopez','ana@unfv.edu.pe','Ingeniería Industrial');

INSERT INTO docentes(nombres, especialidad, correo)
VALUES
('Luis Torres','Bases de Datos','luis@unfv.edu.pe'),
('Maria Perez','Programación','maria@unfv.edu.pe');

INSERT INTO cursos(nombre_curso, creditos, id_docente)
VALUES
('Base de Datos',4,1),
('Programación Web',3,2);

INSERT INTO matriculas(id_estudiante, id_curso, ciclo, estado)
VALUES
(1,1,'2026-I','Activo'),
(2,2,'2026-I','Activo');