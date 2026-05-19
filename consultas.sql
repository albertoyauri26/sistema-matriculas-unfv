SELECT 
m.id_matricula,
e.nombres,
c.nombre_curso,
m.ciclo,
m.estado
FROM matriculas m
INNER JOIN estudiantes e 
ON m.id_estudiante = e.id_estudiante
INNER JOIN cursos c 
ON m.id_curso = c.id_curso;