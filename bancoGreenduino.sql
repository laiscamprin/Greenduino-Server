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
    umidade_minima DECIMAL(10,2)
    );
    
CREATE TABLE estufas (
    id_estufa INT AUTO_INCREMENT PRIMARY KEY,
    nome_estufa VARCHAR(255) NOT NULL,
    id_usuario INT NOT NULL,
    id_especie INT NOT NULL,
    tempo_irrigacao DECIMAL(5,2),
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

SELECT*FROM dados;

INSERT INTO usuarios (nome_usuario, email, telefone, senha) VALUES ('Lais','lais@lais.com', '11972424166', '1234');


USE greenduino_db;

ALTER TABLE especies
    ADD COLUMN temperatura_ideal  DECIMAL(10,2) NULL AFTER temperatura_minima,
    ADD COLUMN temperatura_maxima DECIMAL(10,2) NULL AFTER temperatura_ideal,
    ADD COLUMN umidade_ideal      DECIMAL(10,2) NULL AFTER umidade_minima,
    ADD COLUMN umidade_maxima     DECIMAL(10,2) NULL AFTER umidade_ideal;

ALTER TABLE estufas
    ADD COLUMN tamanho_vaso ENUM('P','M','G') NOT NULL DEFAULT 'M' AFTER id_especie,
    ADD COLUMN vazao_bomba_ml_s DECIMAL(10,2) NULL AFTER tamanho_vaso,
    MODIFY COLUMN tempo_irrigacao DECIMAL(10,2);
show tables;


INSERT INTO especies (
    nome_especie,
    nome_cientifico,
    temperatura_minima,
    temperatura_ideal,
    temperatura_maxima,
    umidade_minima,
    umidade_ideal,
    umidade_maxima
) VALUES (
    'Morango',
    'Fragaria x ananassa',
    10.00,
    20.00,
    30.00,
    60.00,
    70.00,
    80.00
);

INSERT INTO estufas (
    nome_estufa,
    id_usuario,
    id_especie,
    tamanho_vaso,
    vazao_bomba_ml_s,
    tempo_irrigacao,
    token_estufa
) VALUES (
    'Estufa Morango 01',
    8,
    1,
    'M',
    12.50,
    15.00,
    'G0001I2'
);



USE greenduino_db;

ALTER TABLE especies
    CHANGE COLUMN umidade_minima umidade_solo_minima DECIMAL(10,2),
    CHANGE COLUMN umidade_ideal  umidade_solo_ideal  DECIMAL(10,2),
    CHANGE COLUMN umidade_maxima umidade_solo_maxima DECIMAL(10,2),
    ADD COLUMN umidade_ar_minima DECIMAL(10,2) NULL AFTER umidade_solo_maxima,
    ADD COLUMN umidade_ar_ideal  DECIMAL(10,2) NULL AFTER umidade_ar_minima,
    ADD COLUMN umidade_ar_maxima DECIMAL(10,2) NULL AFTER umidade_ar_ideal;


ALTER TABLE estufas
    ADD COLUMN modo_cultivo ENUM('VASO','HORTA') NOT NULL DEFAULT 'VASO' AFTER id_especie,
    ADD COLUMN area_m2 DECIMAL(6,2) NULL AFTER tamanho_vaso;

INSERT INTO dados (
    id_estufa,
    temperatura_ar,
    umidade_ar,
    umidade_solo,
    bomba_acionada,
    data_hora
) VALUES
    (1, 24.50, 65.20, 48.00, FALSE, '2026-11-26 08:00:00'),
    (1, 26.80, 58.40, 31.50, TRUE,  '2026-11-26 08:10:00'),
    (1, 25.10, 62.00, 54.75, FALSE, '2026-11-26 08:20:00');

select*from usuarios;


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


INSERT INTO especies
(nome_especie, nome_cientifico,
 temperatura_minima, temperatura_ideal, temperatura_maxima,
 umidade_solo_minima, umidade_solo_ideal, umidade_solo_maxima,
 umidade_ar_minima, umidade_ar_ideal, umidade_ar_maxima)
VALUES
('Antúrio',               'Anthurium andraeanum',       15.00, 24.00, 30.00, 55.00, 70.00, 80.00, 60.00, 75.00, 90.00),
('Aspargo-samambaia',     'Asparagus densiflorus',      10.00, 21.00, 30.00, 45.00, 60.00, 75.00, 45.00, 60.00, 80.00),
('Avenca',                'Adiantum raddianum',         13.00, 21.00, 27.00, 65.00, 80.00, 90.00, 60.00, 75.00, 90.00),
('Babosa',                'Aloe vera',                  10.00, 24.00, 35.00, 20.00, 35.00, 50.00, 30.00, 45.00, 65.00),
('Bambu-da-sorte',        'Dracaena sanderiana',        15.00, 24.00, 32.00, 55.00, 70.00, 85.00, 45.00, 60.00, 80.00),
('Clorofito',             'Chlorophytum comosum',       10.00, 21.00, 30.00, 45.00, 60.00, 75.00, 40.00, 60.00, 75.00),
('Comigo-ninguém-pode',   'Dieffenbachia seguine',      15.00, 24.00, 32.00, 50.00, 65.00, 80.00, 55.00, 70.00, 85.00),
('Costela-de-adão',       'Monstera deliciosa',         15.00, 24.00, 32.00, 50.00, 65.00, 80.00, 55.00, 70.00, 85.00),
('Espada-de-são-jorge',   'Dracaena trifasciata',       10.00, 24.00, 35.00, 20.00, 35.00, 55.00, 30.00, 50.00, 70.00),
('Ficus-lira',            'Ficus lyrata',               15.00, 24.00, 30.00, 45.00, 60.00, 75.00, 45.00, 60.00, 80.00),
('Jiboia',                'Epipremnum aureum',          12.00, 23.00, 32.00, 45.00, 60.00, 75.00, 45.00, 65.00, 85.00),
('Lírio-da-paz',          'Spathiphyllum wallisii',     13.00, 22.00, 30.00, 55.00, 70.00, 85.00, 55.00, 70.00, 90.00),
('Maranta',               'Maranta leuconeura',         15.00, 23.00, 30.00, 55.00, 70.00, 85.00, 60.00, 75.00, 90.00),
('Orelha-de-elefante',    'Alocasia macrorrhizos',      15.00, 25.00, 33.00, 60.00, 75.00, 90.00, 60.00, 75.00, 90.00),
('Pacová',                'Philodendron martianum',     15.00, 24.00, 32.00, 50.00, 65.00, 80.00, 55.00, 70.00, 85.00),
('Palmeira-areca',        'Dypsis lutescens',           12.00, 24.00, 34.00, 45.00, 60.00, 75.00, 45.00, 60.00, 80.00),
('Peperômia',             'Peperomia obtusifolia',      13.00, 22.00, 30.00, 40.00, 55.00, 70.00, 50.00, 65.00, 80.00),
('Samambaia',             'Nephrolepis exaltata',       10.00, 21.00, 29.00, 60.00, 75.00, 85.00, 60.00, 75.00, 90.00),
('Trapoeraba-roxa',       'Tradescantia pallida',       10.00, 22.00, 32.00, 40.00, 55.00, 70.00, 40.00, 60.00, 80.00),
('Zamioculca',            'Zamioculcas zamiifolia',     12.00, 23.00, 32.00, 20.00, 35.00, 55.00, 30.00, 50.00, 70.00);
