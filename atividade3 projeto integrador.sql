
CREATE DATABASE padaria;

USE padaria;

CREATE TABLE produto(
idProduto INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR (45) NOT NULL,
data DATE NOT NULL,
preco DECIMAL NOT NULL
);

INSERT INTO produto(nome, data, preco) VALUES 
('farinha','2025-04-05','50.00'),
('leite','2025-04-10','100.00'),
('ovos','2025-04-07','50.00'),
('acucares','2025-10-15','70.00'),
('manteiga','2025-08-01','60.00'),
('oleos vegetais','2025-04-01','100.00'),
('fermento biologico','2025-04-10','60.00'),
('emulsificantes','2025-04-20','80.00'),
('conservantes','2025-04-11','90.00'),
('cacau em pó alcalino','2025-05-10','50.00');


SELECT* FROM produto;

SELECT* FROM produto WHERE nome = 'fermento biologico';

SELECT nome FROM produto WHERE nome='fermento biologico';

 SET SQL_SAFE_UPDATES = 0;
 
 SET SQL_SAFE_UPDATES = 1;

UPDATE produto SET nome= 'gordurahidrogenada' WHERE nome='oleos vegetais';

 DELETE FROM produto WHERE idProduto='10';
 
 

CREATE TABLE validade(
idValidade INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
idProduto INT NOT NULL,
data DATE NOT NULL,
FOREIGN KEY (idProduto) REFERENCES produto (idProduto));

INSERT INTO validade(idProduto,data) VALUES
('1','2025-12-01'),
('2','2026-01-10'),
('3','2025-08-10'),
('4','2026-10-15'),
('5','2026-12-01'),
('6','2027-01-01'),
('7','2025-12-10'),
('8','2026-02-20'),
('9','2027-03-11'),
('10','2027-05-20');


SELECT* FROM validade;

SELECT* FROM validade WHERE data= '2027-03-11';

SELECT  data FROM validade WHERE data='2026-12-01';


 UPDATE validade SET data='2026-10-15' WHERE data ='2026-02-20';

 DELETE FROM validade WHERE idProduto='10';
 
 
CREATE TABLE fornecedores(
idFornecedores INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
idProduto INT NOT NULL,
nome VARCHAR (45),
FOREIGN KEY (idProduto) REFERENCES produto (idProduto));

INSERT INTO fornecedores(idProduto,nome) VALUES
('1','Padaria Pão de Ouro'),
('2','Laticínios do Vale'),
('3','Granja Santa Clara'),
('4','Açúcar União'),
('5','Manteiga Santa Mônica'),
('6','Óleo de Soja'),
('7','Fermento Fleischmann'),
('8','Ácido Láctico'),
('9','Sorbato de Potássio'),
('10','Mundo do Cacau');


SELECT* FROM fornecedores;

SELECT* FROM fornecedores WHERE nome ='Padaria Pão de Ouro';

SELECT nome FROM fornecedores WHERE nome ='Padaria Pão de Ouro';

UPDATE fornecedores SET nome  ='fermento royal' WHERE nome='Fermento Fleischmann';

DELETE FROM fornecedores WHERE idFornecedores='10';



CREATE TABLE telefone(
idTelefone INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
idFornecedores INT NOT NULL,
telefone VARCHAR (45),
FOREIGN KEY (idFornecedores) REFERENCES fornecedores (idFornecedores));

INSERT INTO telefone(idFornecedores,telefone) VALUES
('1','(22) 98765-4321'),
('2','(22) 2701-1234'),
('3','(21) 99876-5432'),
('4','(24) 2233-4455'),
('5','(22) 2665-6789'),
('6','(22) 99123-4567'),
('7','(21) 2555-6677'),
('8','(24) 98877-6655'),
('9','(22) 2643-2109'),
('10','(22)2543-9920)');


SELECT* FROM telefone;

SELECT* FROM telefone WHERE idFornecedores = '6';

SELECT idFornecedores FROM telefone WHERE idFornecedores ='9';

UPDATE telefone SET telefone='(24)8696-9588' WHERE telefone='(24) 98877-6655';

DELETE FROM telefone WHERE idFornecedores='10';



CREATE TABLE endereco(
idEndereco INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
idFornecedores INT NOT NULL,
rua VARCHAR (45) NOT NULL,
bairro VARCHAR (45) NOT NULL,
cep VARCHAR (45) NOT NULL,
FOREIGN KEY (idFornecedores) REFERENCES fornecedores (idFornecedores));

INSERT INTO endereco(idFornecedores,rua, bairro, cep) VALUES
('1','Rua Coronel Tamarindo','Centro','28010-170'),
('2','Avenida Getúlio Vargas','Parque Hotel','28970-000'),
('3','Rua das Acácias','Flamengo',' 22210-020'),
('4','Avenida Getúlio Vargas','Centro','25620-030'),
('5','Avenida Nossa Senhora da Conceição','Centro','28908-320'),
('6','Rua da Paz','Jardim Caiçara','28930-000'),
('7','Avenida Atlântica','Copacabana','22021-001'),
('8','Rua Vereador Luiz Gonzaga','Aterrado','27213-030'),
('9','Rua dos Hibiscos','Areal','28970-000'),
('10','Rua das Palmeiras','Centro',' 28970-000');


SELECT* FROM endereco;

SELECT* FROM endereco WHERE cep = '22021-001';

SELECT cep FROM endereco WHERE cep ='22021-001';

UPDATE endereco SET cep='28010-178' WHERE cep='28010-170';

DELETE FROM endereco WHERE idFornecedores='10';



CREATE TABLE vencidos(
idVencidos INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
idProduto INT NOT NULL,
idValidade INT NOT NULL,
nome VARCHAR (45) NOT NULL,
data DATE NOT NULL,
FOREIGN KEY (idProduto) REFERENCES produto (idProduto),
FOREIGN KEY (idValidade) REFERENCEs validade (idValidade));

INSERT INTO vencidos( idProduto, idValidade, nome, data) VALUES
('1','1','farinha','2025-12-01'),
('2','2','leite','2026-01-10'),
('3','3','ovos','2025-08-10'),
('4','4','acucares','2026-10-15'),
('5','5','manteiga','2026-12-01'),
('6','6','oleos vegetais','2027-01-01'),
('7','7','fermento biologico','2025-12-10'),
('8','8','emulsificantes','2026-02-20'),
('9','9','conservantes','2027-03-11'),
('10','10','cacau em pó alcalino','2027-05-20');


SELECT* FROM vencidos;

SELECT* FROM vencidos WHERE nome = 'ovos';

SELECT nome FROM vencidos WHERE nome LIKE '%vo%';

UPDATE vencidos SET data='2025-10-15' WHERE data='2025-08-10';

DELETE FROM vencidos WHERE idProduto = '10';



CREATE TABLE metodo_pagamento(
idMetodo_pagamento INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
nome_metodo VARCHAR (45) NOT NULL);

INSERT INTO metodo_pagamento( nome_metodo) VALUES
('dinheiro'),
('pix'),
('cartao de credito'),
('cartao de debito'),
('transferencia bancaria'),
('vale alimentacao');


SELECT* FROM metodo_pagamento;
 
SELECT* FROM metodo_pagamento WHERE nome_metodo = 'pix';

SELECT nome_metodo FROM metodo_pagamento WHERE nome_metodo LIKE '%nhe%'; 

UPDATE metodo_pagamento SET nome_metodo='cheque' WHERE nome_metodo='Transferência Bancária';

DELETE FROM metodo_pagamento WHERE idMetodo_pagamento='6';



CREATE TABLE funcionarios(
idFuncionarios INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR (45) NOT NULL,
data DATE NOT NULL);

INSERT INTO funcionarios(nome,data) VALUES
('Filipe','2005-07-01'),
('Eber', '1986-02-28'),
('Katia', '1988-10-03'),
('Fabio', '1985-03-11'),
('Myllena', '2004-12-26'),
('Maria','2007-02-11');


SELECT* FROM funcionarios;

SELECT* FROM funcionarios WHERE nome ='Filipe';

SELECT nome FROM funcionarios WHERE nome ='Filipe';

UPDATE funcionarios SET data='2005-10-01' WHERE data='2005-07-01';

DELETE FROM funcionarios WHERE idFuncionarios='6';



CREATE TABLE endereco_funcionarios(
idEndereco_funcionarios INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
idFuncionarios INT NOT NULL,
rua VARCHAR (45) NOT NULL,
bairro VARCHAR (45) NOT NULL,
cep VARCHAR (45) NOT NULL,
FOREIGN KEY (idFuncionarios) REFERENCES funcionarios (idFuncionarios)); 

INSERT INTO endereco_funcionarios(idFuncionarios, rua, bairro, cep) VALUES
('1','Rua da Amizade', 'Centro','28970-000'),
('2', 'Travessa das Palmeiras', 'Parque Hotel', '28970-000'),
('3', 'Rua do Sol', 'Praia Seca','28982-000'),
('4', 'Avenida dos Lagos', 'Pontinha', '28979-000'),
('5', 'Rua da Lua', 'Jardim Primavera', '28970-000'),
('6','Rua dos Lírios','Parque Hotel',28970-123);


SELECT* FROM endereco_funcionarios;

 SELECT* FROM endereco_funcionarios WHERE bairro = 'Praia Seca';
 
 SELECT rua FROM endereco_funcionarios WHERE idFuncionarios='3';
 
 UPDATE endereco_funcionarios SET bairro='Iguaba' WHERE bairro='Centro';
 
 DELETE FROM endereco_funcionarios WHERE idFuncionarios='6';
 
 
 
CREATE TABLE telefone_funcionarios(
idTelefone_funcionarios  INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
idFuncionarios INT NOT NULL,
telefone VARCHAR (45) NOT NULL,
FOREIGN KEY (idFuncionarios) REFERENCES funcionarios (idFuncionarios));

INSERT INTO telefone_funcionarios(idFuncionarios, telefone) VALUES
('1', '(22) 98123-4567'),
('2', '(22) 2665-9876'),
('3', '(22) 99987-6543'),
('4', '(22) 2645-1230'),
('5', '(22) 98876-5432'),
('6','(22) 3060-9010');


SELECT* FROM telefone_funcionarios;

SELECT* FROM telefone_funcionarios WHERE idFuncionarios ='3';

SELECT telefone FROM telefone_funcionarios WHERE idFuncionarios='3';

UPDATE telefone_funcionarios SET telefone='(21)3040-5060' WHERE telefone='(22) 99987-6543';

DELETE FROM telefone_funcionarios WHERE idFuncionarios='6';



CREATE TABLE manutencao_equipamentos(
idManutencao_equipamentos INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR (45) NOT NULL,
data DATE NOT NULL);

INSERT INTO manutencao_equipamentos(nome, data) VALUES
( 'Planeta Equipamentos','2025-03-15'),
( 'MaqRio - Cozinha Industrial','2025-01-28'),
( 'Vitaltec Assistência Técnica','2025-04-05'),
( 'Teccook Manutenção em Equipamento','2025-02-20'),
( 'J.A.M - Assistência técnica especializada','2025-03-10'),
('Aliança Padaria Manutenção','2025-04-02');


SELECT* FROM manutencao_equipamentos;

 SELECT* FROM manutencao_equipamentos WHERE nome ='J.A.M - Assistência técnica especializada';
 
 SELECT  nome  FROM manutencao_equipamentos WHERE nome='Planeta Equipamentos';
 
 UPDATE manutencao_equipamentos SET data='2025-05-20' WHERE data='2025-03-10';
 
  DELETE FROM manutencao_equipamentos WHERE idManutencao_equipamentos='6';
 

CREATE TABLE endereco_manutencao(
idEndereco_manutencao INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
idManutencao_equipamentos INT NOT NULL,
rua VARCHAR (45) NOT NULL,
bairro VARCHAR (45) NOT NULL,
cep VARCHAR (45) NOT NULL,
FOREIGN KEY (idManutencao_equipamentos) REFERENCES manutencao_equipamentos (idManutencao_equipamentos));

INSERT INTO endereco_manutencao(idManutencao_equipamentos,rua,bairro,cep) VALUES
('1', 'Rua Antônio Braune', 'Vila da Penha', '21220-320'),
('2', 'Avenida Meriti', 'Vila da Penha', ' 21220-006'),
('3', 'Rua Silva Cardoso', 'Bangu', '21810-030'),
('4', 'Estrada do Gabina', 'Freguesia ', '22763-153'),
('5', 'Rua das Margaridas', 'Centro','20000-000'), 
('6','Rua Vereador Antônio Teixeira de Macedo','Centro','28970-000');


SELECT* FROM endereco_manutencao; 

SELECT* FROM endereco_manutencao WHERE idManutencao_equipamentos = '3';

SELECT rua FROM endereco_manutencao WHERE idManutencao_equipamentos='3';

UPDATE endereco_manutencao SET rua='Rua das Flores' WHERE rua='Rua das Margaridas';

DELETE FROM endereco_manutencao WHERE idManutencao_equipamentos='6';



CREATE TABLE telefone_manutencao(
idTelefone_manutencao INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
idManutencao_equipamentos INT NOT NULL,
telefone VARCHAR (45) NOT NULL,
FOREIGN KEY (idManutencao_equipamentos) REFERENCES manutencao_equipamentos (idManutencao_equipamentos));

INSERT INTO telefone_manutencao(idManutencao_equipamentos,telefone) VALUES
('1', '(21) 98765-4321'),
('2', '(21) 2555-1234'),
('3', '(21) 99988-7766'),
('4', '(21) 3333-4444'),
('5', '(21) 97654-3210'),
('6','(21) 6040-2988');


SELECT* FROM telefone_manutencao;

SELECT* FROM telefone_manutencao WHERE idManutencao_equipamentos ='4';

SELECT idManutencao_equipamentos FROM telefone_manutencao WHERE telefone='4';

UPDATE telefone_manutencao SET telefone='(21)98301-9307' WHERE telefone='(21) 3333-4444';

DELETE FROM telefone_manutencao WHERE idManutencao_equipamentos='6';



CREATE TABLE produto_fornecedores(
idProduto_fornecedores INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
idProduto INT NOT NULL,
idFornecedores INT NOT NULL,
FOREIGN KEY(idProduto) REFERENCES produto (idProduto),
FOREIGN KEY (idFornecedores) REFERENCES fornecedores (idFornecedores));

INSERT INTO  produto_fornecedores (idProduto,idFornecedores) VALUES
('1', '1'),
('2', '2'),
('3', '3'),
('4', '4'),
('5', '5'),
('6', '6'),
('7', '7'),
('8', '8'),
('9' , '9'),
('10','10');


SELECT* FROM produto_fornecedores;

SELECT* FROM produto_fornecedores WHERE idProduto = '5';

SELECT idProduto FROM produto_fornecedores WHERE idProduto='5';

UPDATE produto_fornecedores SET idFornecedores = '9' WHERE idFornecedores='3';

 DELETE FROM produto_fornecedores  WHERE idProduto='10';

USE padaria;