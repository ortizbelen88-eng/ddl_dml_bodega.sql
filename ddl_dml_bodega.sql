-- ══════════════════════════════════════════
-- BodegaTech — Script de Inventario
-- Autor: Belén Ortiz
-- Fecha: 03/08/2026
-- ══════════════════════════════════════════

-- ── SECCIÓN DDL ────────────────────────── 

-- Paso 1: Eliminar la tabla si ya existe
DROP TABLE IF EXISTS inventario;
GO

-- Paso 2: Crear la tabla con comentarios explicativos sobre los tipos de datos

CREATE TABLE Inventario(		
	id_producto INT PRIMARY KEY, -- Elegimos INT porque los identificadores son números enteros únicos.
	nombre_producto VARCHAR (100) NOT NULL,
	categoria VARCHAR (50) NOT NULL,
	precio_unitario DECIMAL (10,2) NOT NULL, -- Elegimos DECIMAL(10,2) para evitar errores de redondeo en montos monetarios.
	stock_actual INT not null,
	stock_minimo INT NOT NULL,
	fecha_ingreso DATE NOT NULL, -- Elegimos DATE porque solo necesitamos guardar día, mes y año sin almacenar la hora.
	activo TINYINT
);
GO

-- ── SECCIÓN DML ──────────────────────────
-- Paso 3: Carga inicial de datos (10 productos)

INSERT INTO inventario (id_producto, nombre_producto, categoria, precio_unitario, stock_actual, stock_minimo, fecha_ingreso, activo) VALUES
(1, 'Laptop Pro 15', 'Computación', 1200.00, 15, 3, '2024-01-10', 1),
(2, 'Mouse Inalámbrico', 'Accesorios', 28.00, 80, 10, '2024-01-10', 1),
(3, 'Monitor 4K 27"', 'Computación', 450.00, 12, 2, '2024-01-15', 1),
(4, 'Teclado Mecánico', 'Accesorios', 95.00, 40, 5, '2024-01-15', 1),
(5, 'Laptop Basic 14', 'Computación', 650.00, 20, 3, '2024-02-01', 1),
(6, 'Auriculares BT Pro', 'Audio', 120.00, 35, 5, '2024-02-01', 1),
(7, 'Hub USB-C 7 puertos', 'Accesorios', 45.00, 60, 10, '2024-02-10', 1),
(8, 'Webcam HD 1080p', 'Accesorios', 85.00, 25, 5, '2024-02-10', 1),
(9, 'SSD Externo 1TB', 'Almacenamiento', 130.00, 18, 3, '2024-03-01', 1),
(10, 'Parlante Bluetooth', 'Audio', 60.00, 45, 8, '2024-03-01', 1);
GO

-- Paso 4: Registrar las ventas del día actualizando stock_actual

UPDATE inventario
SET stock_actual = stock_actual - 3
WHERE id_producto = 1;

UPDATE inventario
SET stock_actual = stock_actual - 12
WHERE id_producto = 2;

UPDATE inventario
SET stock_actual = stock_actual - 5
WHERE id_producto = 6;

-- Paso 5: Descontinuar producto (Webcam HD 1080p, id: 8)

UPDATE inventario
SET activo = 0
WHERE id_producto = 8;
GO

-- Paso 6: Validación de datos
SELECT * FROM inventario;
GO