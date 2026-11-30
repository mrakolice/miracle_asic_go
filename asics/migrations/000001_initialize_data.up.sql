create table pools
(
    id         int PRIMARY KEY,
    created_at timestamptz,
    updated_at timestamptz,
    deleted_at timestamptz NULL,
    status     text,
    address    text,
    username   text
);


create table farms
(
    id         int PRIMARY KEY,
    created_at timestamptz,
    updated_at timestamptz,
    deleted_at timestamptz NULL,
    name       text
);

create table asics
(
    id                 int PRIMARY KEY,
    created_at         timestamptz,
    updated_at         timestamptz,
    deleted_at         timestamptz NULL,
    client_id          int         NOT NULL,
    asic_type          int         NOT NULL DEFAULT 0,
    crypt_type         int         NOT NULL DEFAULT 0,
    algorithm_type     int         NOT NULL DEFAULT 0,
    name               text,
    ip_address         text,
    host_name          text,
    username           text,
    password           text,
    status             text,
    default_rate       float,
    measure            int,
    miner_name         text,
    full_rate          float,
    stop_update        bool,
    resume_update_date timestamptz,

    farm_id            int,
    pool_id            int,
    last_asic_info_id  int,

    CONSTRAINT fk_asics_farm_id
        FOREIGN KEY (farm_id)
            REFERENCES farms (id)
            ON DELETE CASCADE
            ON UPDATE CASCADE,
    CONSTRAINT fk_asics_pool_id
        FOREIGN KEY (pool_id)
            REFERENCES pools (id)
            ON DELETE CASCADE
            ON UPDATE CASCADE
);

create index idx_asics_farm_id on asics(farm_id);
create index idx_asics_pool_id on asics(pool_id);
create index idx_asics_last_asic_info_id on asics(last_asic_info_id);

create table asic_infos
(
    id         int PRIMARY KEY,
    created_at timestamptz,
    updated_at timestamptz,
    deleted_at timestamptz NULL,
    miner_name text,
    host_name  text,
    full_rate  float,
    json_data  jsonb,
    asic_id    int,
    pool_id    int,
    CONSTRAINT fk_asic_infos_asic_id
        FOREIGN KEY (asic_id)
            REFERENCES asics (id)
            ON DELETE CASCADE
            ON UPDATE CASCADE,
    CONSTRAINT fk_asic_infos_pool_id
        FOREIGN KEY (pool_id)
            REFERENCES pools (id)
            ON DELETE CASCADE
            ON UPDATE CASCADE
);
create index idx_asic_infos_asic_id on asic_infos(asic_id);
create index idx_asic_infos_pool_id on asic_infos(pool_id);

create table chain_infos
(
    id            int PRIMARY KEY,
    created_at    timestamptz,
    updated_at    timestamptz,
    deleted_at    timestamptz NULL,
    temperature   float,
    frequency     float,
    rate          float,
    measure       int,
    all_chips     int,
    wrong_chips   int,
    working_chips int,
    asic_id       int,
    CONSTRAINT fk_chain_infos_asic_id
        FOREIGN KEY (asic_id)
            REFERENCES asics (id)
            ON DELETE CASCADE
            ON UPDATE CASCADE
);
create index idx_chain_infos_asic_id on chain_infos(asic_id);


create table fan_infos
(
    id         int PRIMARY KEY,
    created_at timestamptz,
    updated_at timestamptz,
    deleted_at timestamptz NULL,
    name       text,
    speed      float,
    asic_id    int,
    CONSTRAINT fk_fan_infos_asic_id
        FOREIGN KEY (asic_id)
            REFERENCES asics (id)
            ON DELETE CASCADE
            ON UPDATE CASCADE
);
create index idx_fan_infos_asic_id on fan_infos(asic_id);

create table asic_type_rates
(
    id           int PRIMARY KEY,
    created_at   timestamptz,
    updated_at   timestamptz,
    deleted_at   timestamptz NULL,
    asic_type    int,
    default_rate float,
    measure      int
);


