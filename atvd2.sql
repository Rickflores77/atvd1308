CREATE TABLE Filmes (
    IdFilme INT PRIMARY KEY,
    Titulo VARCHAR(100),
    Genero VARCHAR(50),
    Ano INT
);

CREATE TABLE Sessoes (
    IdSessao INT PRIMARY KEY,
    IdFilme INT,
    Data DATE,
    Hora TIME,
    FOREIGN KEY (IdFilme) REFERENCES Filmes(IdFilme)
);

INSERT INTO Filmes (IdFilme, Titulo, Genero, Ano) VALUES
(1, 'Velozes e Furiosos 9', 'Ação', 2021),
(2, 'O Poderoso Chefão', 'Drama', 1972),
(3, 'Homem-Aranha: Sem Volta para Casa', 'Ação', 2021);


INSERT INTO Sessoes (IdSessao, IdFilme, Data, Hora) VALUES
(1, 1, '2025-08-20', '19:30'),
(2, 1, '2025-08-21', '21:00'),
(3, 2, '2025-08-19', '18:00'),
(4, 3, '2025-08-20', '20:00'),
(5, 3, '2025-08-21', '22:00');

-- 1)
SELECT * 
FROM Filmes
WHERE Genero = 'Ação';

-- 2) 
SELECT s.*
FROM Sessoes s
JOIN Filmes f ON s.IdFilme = f.IdFilme
WHERE f.Ano > 2020;

-- 3) 
SELECT f.Titulo, COUNT(s.IdSessao) AS TotalSessoes
FROM Filmes f
LEFT JOIN Sessoes s ON f.IdFilme = s.IdFilme
GROUP BY f.Titulo;

-- 4)
SELECT f.Titulo, s.Data
FROM Filmes f
JOIN Sessoes s ON f.IdFilme = s.IdFilme
ORDER BY s.Data;

