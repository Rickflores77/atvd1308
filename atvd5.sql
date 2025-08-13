CREATE TABLE Motoristas (
    IdMotorista INT PRIMARY KEY,
    Nome VARCHAR(100),
    CNH VARCHAR(20)
);

CREATE TABLE Viagens (
    IdViagem INT PRIMARY KEY,
    IdMotorista INT,
    Origem VARCHAR(50),
    Destino VARCHAR(50),
    Data DATE,
    DistanciaKm INT,
    FOREIGN KEY (IdMotorista) REFERENCES Motoristas(IdMotorista)
);


INSERT INTO Motoristas (IdMotorista, Nome, CNH) VALUES
(1, 'Carlos Souza', 'ABC123456'),
(2, 'Mariana Lima', 'DEF987654'),
(3, 'João Pereira', 'GHI456789'),
(4, 'Ana Oliveira', 'JKL321654'); 

INSERT INTO Viagens (IdViagem, IdMotorista, Origem, Destino, Data, DistanciaKm) VALUES
(1, 1, 'São Paulo', 'Rio de Janeiro', '2025-08-01', 430),
(2, 1, 'São Paulo', 'Belo Horizonte', '2025-08-05', 586),
(3, 2, 'Curitiba', 'Porto Alegre', '2025-08-03', 711),
(4, 3, 'Brasília', 'Goiânia', '2025-08-04', 209),
(5, 3, 'Goiânia', 'Salvador', '2025-08-10', 1480);

-- 1) 
SELECT v.*
FROM Viagens v
JOIN Motoristas m ON v.IdMotorista = m.IdMotorista
WHERE m.Nome = 'Carlos Souza';

-- 2) 
SELECT m.Nome, SUM(v.DistanciaKm) AS DistanciaTotal
FROM Motoristas m
LEFT JOIN Viagens v ON m.IdMotorista = v.IdMotorista
GROUP BY m.Nome;

-- 3) 
SELECT *
FROM Viagens
WHERE DistanciaKm > 500;

-- 4) 
SELECT m.Nome
FROM Motoristas m
LEFT JOIN Viagens v ON m.IdMotorista = v.IdMotorista
WHERE v.IdViagem IS NULL;