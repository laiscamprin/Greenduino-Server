CREATE DATABASE greenduino_db;
USE  greenduino_db;

CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nome_usuario VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    telefone VARCHAR(25) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL 
    );

 CREATE TABLE especies (
    id_especie INT AUTO_INCREMENT PRIMARY KEY,
    nome_especie VARCHAR(255) NOT NULL,
    nome_cientifico VARCHAR(255) NOT NULL,
    temperatura_minima DECIMAL(10,2),
    temperatura_ideal DECIMAL(10,2),
    temperatura_maxima DECIMAL(10,2),
    umidade_solo_minima DECIMAL(10,2),
    umidade_solo_ideal DECIMAL(10,2),
    umidade_solo_maxima DECIMAL(10,2),
    umidade_ar_minima DECIMAL(10,2),
    umidade_ar_ideal DECIMAL(10,2),
    umidade_ar_maxima DECIMAL(10,2)
    );

CREATE TABLE estufas (
    id_estufa INT AUTO_INCREMENT PRIMARY KEY,
    nome_estufa VARCHAR(255) NOT NULL,
    id_usuario INT NOT NULL,
    id_especie INT NOT NULL,
    modo_cultivo ENUM('VASO','HORTA') NOT NULL DEFAULT 'VASO',
    tamanho_vaso ENUM('P','M','G') NOT NULL DEFAULT 'M',
    area_m2 DECIMAL(6,2),
    vazao_bomba_ml_s DECIMAL(10,2),
    tempo_irrigacao DECIMAL(10,2),
    token_estufa VARCHAR(255) UNIQUE,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_especie) REFERENCES especies(id_especie)
    );



CREATE TABLE dados (
    id_log INT AUTO_INCREMENT PRIMARY KEY,
    id_estufa INT NOT NULL,
    temperatura_ar DECIMAL(10,2),
    umidade_ar DECIMAL(10,2),
    umidade_solo DECIMAL(10,2),
    bomba_acionada BOOLEAN NOT NULL,
	data_hora TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_estufa) REFERENCES estufas (id_estufa)
    );

SELECT*FROM usuarios;



INSERT INTO especies
(nome_especie, nome_cientifico,
 temperatura_minima, temperatura_ideal, temperatura_maxima,
 umidade_solo_minima, umidade_solo_ideal, umidade_solo_maxima,
 umidade_ar_minima, umidade_ar_ideal, umidade_ar_maxima)
VALUES
('Abóbora',     'Cucurbita maxima',            15.00, 24.00, 35.00, 50.00, 65.00, 80.00, 50.00, 65.00, 80.00),
('Abobrinha',   'Cucurbita pepo',              15.00, 24.00, 32.00, 50.00, 65.00, 80.00, 50.00, 65.00, 80.00),
('Alface',      'Lactuca sativa',               7.00, 18.00, 25.00, 60.00, 75.00, 85.00, 60.00, 70.00, 80.00),
('Alho',        'Allium sativum',               8.00, 18.00, 25.00, 40.00, 60.00, 75.00, 50.00, 60.00, 70.00),
('Batata',      'Solanum tuberosum',            7.00, 18.00, 25.00, 60.00, 75.00, 85.00, 60.00, 75.00, 90.00),
('Berinjela',   'Solanum melongena',           15.00, 25.00, 32.00, 55.00, 70.00, 80.00, 50.00, 65.00, 80.00),
('Beterraba',   'Beta vulgaris',                8.00, 20.00, 28.00, 55.00, 70.00, 80.00, 50.00, 65.00, 80.00),
('Brócolis',    'Brassica oleracea var. italica', 5.00, 18.00, 25.00, 60.00, 75.00, 85.00, 60.00, 75.00, 85.00),
('Cebola',      'Allium cepa',                 10.00, 20.00, 28.00, 50.00, 65.00, 75.00, 50.00, 65.00, 75.00),
('Cenoura',     'Daucus carota',                8.00, 20.00, 28.00, 55.00, 70.00, 80.00, 55.00, 70.00, 80.00),
('Couve',       'Brassica oleracea var. acephala', 5.00, 18.00, 27.00, 60.00, 75.00, 85.00, 60.00, 75.00, 85.00),
('Couve-flor',  'Brassica oleracea var. botrytis', 8.00, 17.00, 24.00, 60.00, 75.00, 85.00, 60.00, 75.00, 85.00),
('Ervilha',     'Pisum sativum',                4.00, 16.00, 24.00, 55.00, 70.00, 80.00, 55.00, 70.00, 80.00),
('Espinafre',   'Spinacia oleracea',            5.00, 16.00, 24.00, 60.00, 75.00, 85.00, 60.00, 70.00, 80.00),
('Mandioca',    'Manihot esculenta',           18.00, 26.00, 35.00, 40.00, 60.00, 75.00, 50.00, 65.00, 80.00),
('Pepino',      'Cucumis sativus',             16.00, 24.00, 32.00, 60.00, 75.00, 85.00, 60.00, 75.00, 90.00),
('Pimentão',    'Capsicum annuum',             15.00, 24.00, 32.00, 55.00, 70.00, 80.00, 50.00, 65.00, 80.00),
('Rúcula',      'Eruca sativa',                 8.00, 18.00, 26.00, 60.00, 75.00, 85.00, 55.00, 70.00, 80.00),
('Tomate',      'Solanum lycopersicum',        12.00, 24.00, 32.00, 55.00, 70.00, 80.00, 50.00, 65.00, 80.00),
('Vagem',       'Phaseolus vulgaris',          15.00, 22.00, 30.00, 55.00, 70.00, 80.00, 50.00, 65.00, 80.00);

INSERT INTO especies
(nome_especie, nome_cientifico,
 temperatura_minima, temperatura_ideal, temperatura_maxima,
 umidade_solo_minima, umidade_solo_ideal, umidade_solo_maxima,
 umidade_ar_minima, umidade_ar_ideal, umidade_ar_maxima)
VALUES
('Amor-perfeito',   'Viola × wittrockiana',       5.00, 15.00, 24.00, 55.00, 70.00, 80.00, 50.00, 65.00, 80.00),
('Azaleia',         'Rhododendron simsii',       10.00, 18.00, 26.00, 60.00, 75.00, 85.00, 60.00, 70.00, 85.00),
('Begônia',         'Begonia semperflorens',     12.00, 21.00, 28.00, 55.00, 70.00, 80.00, 60.00, 70.00, 85.00),
('Camélia',         'Camellia japonica',          5.00, 18.00, 27.00, 55.00, 70.00, 80.00, 60.00, 70.00, 85.00),
('Copo-de-leite',   'Zantedeschia aethiopica',   10.00, 20.00, 28.00, 65.00, 80.00, 90.00, 60.00, 75.00, 90.00),
('Cravo',           'Dianthus caryophyllus',      8.00, 16.00, 24.00, 45.00, 60.00, 75.00, 50.00, 65.00, 75.00),
('Crisântemo',      'Chrysanthemum morifolium',  10.00, 18.00, 26.00, 55.00, 70.00, 80.00, 60.00, 70.00, 80.00),
('Dália',           'Dahlia pinnata',            10.00, 20.00, 28.00, 55.00, 70.00, 80.00, 50.00, 65.00, 80.00),
('Gérbera',         'Gerbera jamesonii',         10.00, 21.00, 28.00, 55.00, 70.00, 80.00, 55.00, 70.00, 80.00),
('Girassol',        'Helianthus annuus',         10.00, 24.00, 35.00, 45.00, 60.00, 75.00, 40.00, 60.00, 75.00),
('Hortênsia',       'Hydrangea macrophylla',      5.00, 18.00, 27.00, 60.00, 75.00, 85.00, 60.00, 75.00, 90.00),
('Íris',            'Iris germanica',             5.00, 18.00, 28.00, 45.00, 60.00, 75.00, 45.00, 60.00, 75.00),
('Lavanda',         'Lavandula angustifolia',     5.00, 20.00, 30.00, 30.00, 45.00, 60.00, 35.00, 50.00, 65.00),
('Lírio',           'Lilium longiflorum',         8.00, 18.00, 26.00, 55.00, 70.00, 80.00, 55.00, 70.00, 80.00),
('Margarida',       'Leucanthemum vulgare',       5.00, 18.00, 28.00, 50.00, 65.00, 75.00, 50.00, 65.00, 80.00),
('Orquídea',        'Phalaenopsis amabilis',     15.00, 24.00, 32.00, 50.00, 65.00, 75.00, 60.00, 70.00, 85.00),
('Petúnia',         'Petunia × hybrida',         10.00, 22.00, 30.00, 50.00, 65.00, 75.00, 50.00, 65.00, 80.00),
('Rosa',            'Rosa × hybrida',             8.00, 20.00, 28.00, 55.00, 70.00, 80.00, 60.00, 70.00, 80.00),
('Tulipa',          'Tulipa gesneriana',          2.00, 15.00, 22.00, 50.00, 65.00, 75.00, 50.00, 65.00, 75.00),
('Violeta',         'Saintpaulia ionantha',      15.00, 21.00, 27.00, 55.00, 70.00, 80.00, 60.00, 70.00, 80.00);


INSERT INTO especies
(nome_especie, nome_cientifico,
 temperatura_minima, temperatura_ideal, temperatura_maxima,
 umidade_solo_minima, umidade_solo_ideal, umidade_solo_maxima,
 umidade_ar_minima, umidade_ar_ideal, umidade_ar_maxima)
VALUES
('Abacate',      'Persea americana',            10.00, 24.00, 32.00, 55.00, 70.00, 80.00, 60.00, 70.00, 85.00),
('Abacaxi',      'Ananas comosus',              18.00, 27.00, 35.00, 40.00, 60.00, 75.00, 60.00, 70.00, 85.00),
('Acerola',      'Malpighia emarginata',        18.00, 26.00, 34.00, 50.00, 65.00, 80.00, 60.00, 75.00, 85.00),
('Banana',       'Musa × paradisiaca',          15.00, 27.00, 35.00, 60.00, 75.00, 85.00, 65.00, 80.00, 90.00),
('Caqui',        'Diospyros kaki',               5.00, 18.00, 30.00, 50.00, 65.00, 80.00, 50.00, 65.00, 80.00),
('Goiaba',       'Psidium guajava',             15.00, 25.00, 35.00, 50.00, 65.00, 80.00, 50.00, 70.00, 85.00),
('Graviola',     'Annona muricata',             18.00, 26.00, 34.00, 55.00, 70.00, 85.00, 65.00, 78.00, 90.00),
('Jabuticaba',   'Plinia cauliflora',           12.00, 24.00, 32.00, 60.00, 75.00, 85.00, 60.00, 75.00, 90.00),
('Kiwi',         'Actinidia deliciosa',          5.00, 18.00, 28.00, 60.00, 75.00, 85.00, 60.00, 75.00, 85.00),
('Laranja',      'Citrus × sinensis',           12.00, 24.00, 35.00, 50.00, 65.00, 80.00, 50.00, 65.00, 80.00),
('Limão',        'Citrus × limon',              12.00, 25.00, 35.00, 50.00, 65.00, 80.00, 50.00, 65.00, 80.00),
('Maçã',         'Malus domestica',              0.00, 18.00, 28.00, 50.00, 65.00, 80.00, 50.00, 65.00, 80.00),
('Mamão',        'Carica papaya',               18.00, 26.00, 35.00, 55.00, 70.00, 85.00, 60.00, 75.00, 85.00),
('Manga',        'Mangifera indica',            15.00, 27.00, 38.00, 45.00, 60.00, 75.00, 50.00, 65.00, 80.00),
('Maracujá',     'Passiflora edulis',           15.00, 26.00, 35.00, 55.00, 70.00, 85.00, 60.00, 75.00, 85.00),
('Melancia',     'Citrullus lanatus',           18.00, 26.00, 35.00, 50.00, 65.00, 80.00, 50.00, 65.00, 80.00),
('Morango',      'Fragaria × ananassa',          5.00, 18.00, 28.00, 60.00, 75.00, 85.00, 60.00, 70.00, 80.00),
('Pêssego',      'Prunus persica',               0.00, 18.00, 30.00, 50.00, 65.00, 80.00, 50.00, 65.00, 80.00),
('Tangerina',    'Citrus reticulata',           10.00, 23.00, 33.00, 50.00, 65.00, 80.00, 50.00, 65.00, 80.00),
('Uva',          'Vitis vinifera',               8.00, 22.00, 35.00, 40.00, 60.00, 75.00, 40.00, 60.00, 75.00);