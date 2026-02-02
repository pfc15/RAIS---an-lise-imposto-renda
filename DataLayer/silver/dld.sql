-- ============================================================================
-- SILVER LAYER: vinculo 
-- Camada Silver - Dados limpos e validados da RAIS
-- ============================================================================

-- Criação do schema silver (caso não exista)
CREATE SCHEMA IF NOT EXISTS silver;

-- Comentário no schema
COMMENT ON SCHEMA silver IS 'Camada Silver - Dados limpos e validados';

-- ============================================================================
-- TABELA: Vinculo
-- ============================================================================
DROP TABLE IF EXISTS silver.product CASCADE;

CREATE TABLE silver.vinculo (
    id BIGINT PRIMARY KEY,

    cbo_2002_ocupacao_cod INTEGER,

    ind_vinculo_ativo_cod BOOLEAN,

    faixa_etaria_cod SMALLINT
        CHECK (faixa_etaria_cod >= 0),

    faixa_rem_media_sm_cod SMALLINT
        CHECK (faixa_rem_media_sm_cod BETWEEN 0 AND 11),

    faixa_tempo_emprego_cod SMALLINT
        CHECK (faixa_tempo_emprego_cod BETWEEN 1 AND 8),

    escolaridade_pos_2005_cod SMALLINT
        CHECK (escolaridade_pos_2005_cod IN (-1,1,2,3,4,5,6,7,8,9,10,11)),

    qtd_hora_contr SMALLINT
        CHECK (qtd_hora_contr BETWEEN 1 AND 6),

    idade SMALLINT
        CHECK (idade BETWEEN 0 AND 120),

    municipio_cod SMALLINT
        CHECK (municipio_cod >= 0),

    ind_portador_defic_cod SMALLINT
        CHECK (ind_portador_defic_cod IN (0,1)),

    raca_cor_cod SMALLINT
        CHECK (raca_cor_cod IN (-1,1,2,4,6,8,9)),

    valor_rem_media_nom SMALLINT
        CHECK (vl_rem_media_nom >= 0),

    valor_rem_media_sm SMALLINT
        CHECK (vl_rem_media_sm >= 0),

    sexo_cod SMALLINT
        CHECK (sexo_cod IN (-1,1,2)),

    tamanho_estab_cod SMALLINT
        CHECK (tamanho_estab_cod IN (-1,1,2,3,4,5,6,7,8,9,10)),

    tipo_admissao_trab_cod SMALLINT
        CHECK (
            tipo_admissao_trab_cod IN
            (-1,0,1,2,3,4,6,7,8,9,10,11,12,13,14)
        ),

    tipo_estab_cod SMALLINT
        CHECK (tipo_estab_cod IN (-1,1,3,9)),

    tipo_vinculo_cod SMALLINT
        CHECK (
            tipo_vinculo_cod IN
            (-1,10,15,20,25,30,31,35,40,50,55,60,65,70,75,80,90,95,96,97)
        ),

    ibge_subsetor_cod SMALLINT
        CHECK (ibge_subsetor_cod BETWEEN 1 AND 25)
);