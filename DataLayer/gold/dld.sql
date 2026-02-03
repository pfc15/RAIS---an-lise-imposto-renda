-- ============================================================================
-- SILVER LAYER: vinculo 
-- Camada Silver - Dados limpos e validados da RAIS
-- ============================================================================

-- Criação do schema dw (datawarehouse)
CREATE SCHEMA IF NOT EXISTS dw;

-- Comentário no schema
COMMENT ON SCHEMA dw IS 'Camada gold - Datawarehouse';

CREATE TABLE dim_loc (
    srk_dim_loc BIGSERIAL PRIMARY KEY,
    mun_cod INTEGER NOT NULL,
    nom_mun TEXT,
    etd_sgl CHAR(2)
);

CREATE TABLE dim_est (
    srk_est BIGSERIAL PRIMARY KEY,
    tmh_est SMALLINT,
    tip_est SMALLINT,
    ibg_set INTEGER
);


CREATE TABLE dim_pes (
    srk_dim_pes BIGSERIAL PRIMARY KEY,
    fxa_etr SMALLINT,
    esc_pos_2005 SMALLINT,
    ide SMALLINT,
    ind_prt_def SMALLINT,
    rac_cor SMALLINT,
    sex_cod SMALLINT
);



CREATE TABLE dim_rem (
    srk_rem BIGSERIAL PRIMARY KEY,
    fxa_rem_mda_sm SMALLINT,
    vlr_rem_mda_nom FLOAT,
    vlr_rem_mda_sm FLOAT
);




CREATE TABLE ft_vin (
    srk_vin BIGSERIAL PRIMARY KEY,
    tip_vin SMALLINT,
    cbo_2002_ocp INTEGER,
    qtd_hor_ctr SMALLINT,
    fxa_tmp_emp SMALLINT,
    tip_adm SMALLINT,

    fk_dim_pes BIGINT NOT NULL,
    fk_dim_rem BIGINT NOT NULL,
    fk_dim_est BIGINT NOT NULL,
    fk_dim_loc BIGINT NOT NULL,

    CONSTRAINT fk_vin_pes FOREIGN KEY (fk_dim_pes)
        REFERENCES dim_pes (srk_dim_pes),

    CONSTRAINT fk_vin_rem FOREIGN KEY (fk_dim_rem)
        REFERENCES dim_rem (srk_rem),

    CONSTRAINT fk_vin_est FOREIGN KEY (fk_dim_est)
        REFERENCES dim_est (srk_est),

    CONSTRAINT fk_vin_loc FOREIGN KEY (fk_dim_loc)
        REFERENCES dim_loc (srk_dim_loc)
);



CREATE INDEX idx_dim_loc_mun_cod
ON dim_loc (mun_cod);

CREATE INDEX idx_dim_rem_vlr_nom
ON nome_da_tabela (coluna);
