-- 1. Categorías (Ej: Tratamientos, Insumos, Productos)
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT
);

-- 2. Clientes (CRM)
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20) UNIQUE NOT NULL, -- Clave para el Bot de WhatsApp
    email VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Productos (Inventario)
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku_barcode VARCHAR(100) UNIQUE NOT NULL, -- Campo para el escáner (HID)
    name VARCHAR(255) NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    category_id INT REFERENCES categories(id),
    min_stock_alert INT DEFAULT 5 -- Para las alertas de inventario
);

-- 4. Registro de Inventario (Auditoría: Entradas, Salidas, Averías)
CREATE TABLE inventory_logs (
    id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(id),
    quantity_change INT NOT NULL, -- Positivo (entrada), Negativo (salida/avería)
    movement_type VARCHAR(50), -- 'SALE', 'PURCHASE', 'SHRINKAGE' (Avería)
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5. Ventas (Cabecera)
CREATE TABLE sales (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    total_amount DECIMAL(12, 2) NOT NULL,
    payment_method VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 6. Detalles de Venta (Productos vendidos en una sola venta)
CREATE TABLE sale_items (
    id SERIAL PRIMARY KEY,
    sale_id INT REFERENCES sales(id),
    product_id INT REFERENCES products(id),
    quantity INT NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL
);

-- 7. Citas / Agenda
CREATE TABLE appointments (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    appointment_date TIMESTAMP NOT NULL,
    status VARCHAR(20) DEFAULT 'PENDING', -- 'PENDING', 'COMPLETED', 'CANCELLED'
    notes TEXT
);