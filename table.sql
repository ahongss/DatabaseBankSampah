CREATE TABLE users (
    id_user SERIAL PRIMARY KEY,
    nama_user VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telepon VARCHAR(20),
    role VARCHAR(50) NOT NULL
);

CREATE TABLE jenis_sampah (
    id_sampah SERIAL PRIMARY KEY,
    nama_sampah VARCHAR(100) NOT NULL,
    jenis_sampah VARCHAR(50), 
    harga_per_kg NUMERIC(10, 2) NOT NULL
);

CREATE TABLE transaksi (
    id_transaksi SERIAL PRIMARY KEY,
    tgl_transaksi DATE NOT NULL,
    id_pelanggan INT REFERENCES users(id_user),
    id_petugas INT REFERENCES users(id_user)
);

CREATE TABLE detail_transaksi (
    id_detail SERIAL PRIMARY KEY,
    id_transaksi INT REFERENCES transaksi(id_transaksi),
    id_sampah INT REFERENCES jenis_sampah(id_sampah),
    berat_kg NUMERIC(10, 2) NOT NULL
);

CREATE TABLE tabungan (
    id_tabungan SERIAL PRIMARY KEY,
    id_user INT UNIQUE REFERENCES users(id_user),
    total_saldo NUMERIC(12, 2) NOT NULL DEFAULT 0.00
);