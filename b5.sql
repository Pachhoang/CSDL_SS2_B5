CREATE TABLE ViTien (
    id_vi INT PRIMARY KEY,            
    id_chu_so_huu INT UNIQUE,          
    so_du DECIMAL NOT NULL DEFAULT 0,   
    
    CONSTRAINT xac_thuc_so_du CHECK (so_du >= 0) 
);
CREATE TABLE GiaoDich (
    id_gd INT PRIMARY KEY,
    id_vi INT REFERENCES ViTien(id_vi), 
    so_tien DECIMAL CHECK (so_tien > 0), 
    loai_gd TEXT NOT NULL      
);