-- Tabel untuk menyimpan data Vendor/Mitra
CREATE TABLE vendors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nama_usaha VARCHAR(100),
    pemilik VARCHAR(100),
    no_wa VARCHAR(20),
    kategori_circle ENUM('Pangan', 'Gaya', 'Legal', 'Karya'),
    lokasi_sidoarjo TEXT
);

-- Tabel untuk Produk dan Jasa
CREATE TABLE items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    vendor_id INT,
    nama_item VARCHAR(255),
    tipe ENUM('Produk', 'Jasa'),
    harga DECIMAL(15, 2),
    stok INT DEFAULT 0,
    FOREIGN KEY (vendor_id) REFERENCES vendors(id)
);