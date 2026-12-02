-- SportFit: datos iniciales para una base recién creada.
-- Cada sentencia ocupa una sola línea para el lector de import.sql de Hibernate.

-- ROLES
INSERT INTO rol (id_rol, nombre, descripcion) VALUES (1, 'ROLE_CLIENTE', 'Usuario cliente del sistema');
INSERT INTO rol (id_rol, nombre, descripcion) VALUES (2, 'ROLE_ADMINISTRADOR', 'Usuario administrador del sistema');

-- USUARIOS
-- Se conserva el orden de inserción y se mantienen los hashes BCrypt existentes.
-- 9 cuentas: 3 administradores (1, 4 y 5) y 6 clientes (2, 3, 6, 7, 8 y 9). Pedro (9) está inactivo.

-- =========================================================
-- USUARIOS DE SEGURIDAD (para login/JWT)
-- Passwords hasheados con BCrypt strength 10
-- admin123 -> $2a$10$mjtz6jbcUGJekzBSgDE0uOxp4xYVTmSLXai2EFhEOv5BoKrdXDOxG
-- cliente123 -> $2a$10$73qbe7brB/2QaIvYyq44Suf5aE2txQ6OhqwjAAAzEnBtlZnZZEJSW
-- =========================================================
INSERT INTO usuario (nombre, apellido, dni, telefono, correo, contrasena_hash, activo, creado_por, f_creacion, id_rol, img_usuario) VALUES ('Admin', 'Sistema', '00000000', '000000000', 'admin@sportfit.com', '$2a$10$mjtz6jbcUGJekzBSgDE0uOxp4xYVTmSLXai2EFhEOv5BoKrdXDOxG', true, 'import.sql', TIMESTAMPTZ '2026-10-01 00:00:00-05', 2, 'http://imagen.pe');
INSERT INTO usuario (nombre, apellido, dni, telefono, correo, contrasena_hash, activo, creado_por, f_creacion, id_rol, img_usuario) VALUES ('Cliente', 'Prueba', '00000001', '000000001', 'cliente@sportfit.com', '$2a$10$73qbe7brB/2QaIvYyq44Suf5aE2txQ6OhqwjAAAzEnBtlZnZZEJSW', true, 'import.sql', TIMESTAMPTZ '2026-10-01 00:00:00-05', 1, 'http://imagen.pe');

-- =========================================================
-- USUARIOS DE NEGOCIO (existentes)
-- Contraseña de demo: 123456.
-- =========================================================

INSERT INTO usuario (nombre, apellido, dni, telefono, correo, contrasena_hash, activo, creado_por, f_creacion, id_rol, img_usuario) VALUES ('Juan', 'Perez', '12345678', '987654321', 'jperez@correo.com', '$2a$12$R/CseIQ.R/ElyHhZvFNkmuLxC35yWMO9ILU8rCAYFZTBb8DIylFg2', true, 'import.sql', TIMESTAMPTZ '2026-10-01 00:00:00-05', 1, 'http://imagen.pe');
INSERT INTO usuario (nombre, apellido, dni, telefono, correo, contrasena_hash, activo, creado_por, f_creacion, id_rol, img_usuario) VALUES ('María', 'Gomez', '10000002', '900000002', 'mgomez@correo.com', '$2a$12$R/CseIQ.R/ElyHhZvFNkmuLxC35yWMO9ILU8rCAYFZTBb8DIylFg2', true, 'import.sql', TIMESTAMPTZ '2026-10-01 00:00:00-05', 2, 'http://imagen.pe');
INSERT INTO usuario (nombre, apellido, dni, telefono, correo, contrasena_hash, activo, creado_por, f_creacion, id_rol, img_usuario) VALUES ('Carlos', 'Ramirez', '10000003', '900000003', 'cramirez@correo.com', '$2a$12$R/CseIQ.R/ElyHhZvFNkmuLxC35yWMO9ILU8rCAYFZTBb8DIylFg2', true, 'import.sql', TIMESTAMPTZ '2026-10-01 00:00:00-05', 2, 'http://imagen.pe');
INSERT INTO usuario (nombre, apellido, dni, telefono, correo, contrasena_hash, activo, creado_por, f_creacion, id_rol, img_usuario) VALUES ('Lucía', 'Torres', '10000004', '900000004', 'ltorres@correo.com', '$2a$12$R/CseIQ.R/ElyHhZvFNkmuLxC35yWMO9ILU8rCAYFZTBb8DIylFg2', true, 'import.sql', TIMESTAMPTZ '2026-10-01 00:00:00-05', 1, 'http://imagen.pe');
INSERT INTO usuario (nombre, apellido, dni, telefono, correo, contrasena_hash, activo, creado_por, f_creacion, id_rol, img_usuario) VALUES ('Diego', 'Flores', '10000005', '900000005', 'dflores@correo.com', '$2a$12$R/CseIQ.R/ElyHhZvFNkmuLxC35yWMO9ILU8rCAYFZTBb8DIylFg2', true, 'import.sql', TIMESTAMPTZ '2026-10-01 00:00:00-05', 1, 'http://imagen.pe');
INSERT INTO usuario (nombre, apellido, dni, telefono, correo, contrasena_hash, activo, creado_por, f_creacion, id_rol, img_usuario) VALUES ('Ana', 'Castillo', '10000006', '900000006', 'acastillo@correo.com', '$2a$12$R/CseIQ.R/ElyHhZvFNkmuLxC35yWMO9ILU8rCAYFZTBb8DIylFg2', true, 'import.sql', TIMESTAMPTZ '2026-10-01 00:00:00-05', 1, 'http://imagen.pe');
INSERT INTO usuario (nombre, apellido, dni, telefono, correo, contrasena_hash, activo, creado_por, f_creacion, id_rol, img_usuario) VALUES ('Pedro', 'Huaman', '10000007', '900000007', 'phuaman@correo.com', '$2a$12$R/CseIQ.R/ElyHhZvFNkmuLxC35yWMO9ILU8rCAYFZTBb8DIylFg2', false, 'import.sql', TIMESTAMPTZ '2026-10-01 00:00:00-05', 1, 'http://imagen.pe');

-- TIPOS DE CANCHA
INSERT INTO tipo_cancha (deporte, descripcion, aforo, f_creacion) VALUES ('FUTBOL', 'Cancha de grass sintetico con arcos reglamentarios', 22, '2026-10-01');
INSERT INTO tipo_cancha (deporte, descripcion, aforo, f_creacion) VALUES ('BASKET', 'Cancha techada con tablero profesional', 10, '2026-10-01');
INSERT INTO tipo_cancha (deporte, descripcion, aforo, f_creacion) VALUES ('VOLEY', 'Cancha de piso de cemento con red entrenada', 12, '2026-10-01');
INSERT INTO tipo_cancha (deporte, descripcion, aforo, f_creacion) VALUES ('TENIS', 'Cancha de cemento con superficie markings', 4, '2026-10-01');
INSERT INTO tipo_cancha (deporte, descripcion, aforo, f_creacion) VALUES ('FUTSAL', 'Cancha cubierta con porterias metalicas', 12, '2026-10-01');

-- SEDES (id_usuario identifica al administrador responsable)
INSERT INTO sede (nombre, distrito, direccion, url_ubicacion, id_usuario, img_sede) VALUES ('Sede Surco', 'Surco', 'Av. Los Pinos 120', 'https://maps.google.com/?q=-12.1469,-76.9706', 1, 'http://imagen.pe');
INSERT INTO sede (nombre, distrito, direccion, url_ubicacion, id_usuario, img_sede) VALUES ('Sede San Miguel', 'San Miguel', 'Calle La Paz 345', 'https://maps.google.com/?q=-12.0821,-77.0035', 4, 'http://imagen.pe');
INSERT INTO sede (nombre, distrito, direccion, url_ubicacion, id_usuario, img_sede) VALUES ('Sede Miraflores', 'Miraflores', 'Av. Arequipa 1500', 'https://maps.google.com/?q=-12.1280,-77.0300', 5, 'http://imagen.pe');
INSERT INTO sede (nombre, distrito, direccion, url_ubicacion, id_usuario, img_sede) VALUES ('Sede Barranco', 'Barranco', 'Malecón 99', 'https://maps.google.com/?q=-12.1440,-77.0200', 5, 'http://imagen.pe');

-- CANCHAS POR SEDE
INSERT INTO sede_cancha (nombre, estado, precio, id_sede, id_tipo_cancha, img_cancha) VALUES ('Cancha Futbol Surco A', true, 45.00, 1, 1, 'http://imagen.pe');
INSERT INTO sede_cancha (nombre, estado, precio, id_sede, id_tipo_cancha, img_cancha) VALUES ('Cancha Voley Surco', true, 30.00, 1, 3, 'http://imagen.pe');
INSERT INTO sede_cancha (nombre, estado, precio, id_sede, id_tipo_cancha, img_cancha) VALUES ('Cancha Basket Surco', true, 35.00, 1, 2, 'http://imagen.pe');
INSERT INTO sede_cancha (nombre, estado, precio, id_sede, id_tipo_cancha, img_cancha) VALUES ('Cancha Futbol San Miguel A', true, 50.00, 2, 1, 'http://imagen.pe');
INSERT INTO sede_cancha (nombre, estado, precio, id_sede, id_tipo_cancha, img_cancha) VALUES ('Cancha Futsal San Miguel', true, 40.00, 2, 5, 'http://imagen.pe');
INSERT INTO sede_cancha (nombre, estado, precio, id_sede, id_tipo_cancha, img_cancha) VALUES ('Cancha Basket San Miguel', true, 35.00, 2, 2, 'http://imagen.pe');
INSERT INTO sede_cancha (nombre, estado, precio, id_sede, id_tipo_cancha, img_cancha) VALUES ('Cancha Voley Miraflores', true, 30.00, 3, 3, 'http://imagen.pe');
INSERT INTO sede_cancha (nombre, estado, precio, id_sede, id_tipo_cancha, img_cancha) VALUES ('Cancha Tenis Miraflores', false, 55.00, 3, 4, 'http://imagen.pe');
INSERT INTO sede_cancha (nombre, estado, precio, id_sede, id_tipo_cancha, img_cancha) VALUES ('Cancha Futbol Barranco A', true, 42.00, 4, 1, 'http://imagen.pe');
INSERT INTO sede_cancha (nombre, estado, precio, id_sede, id_tipo_cancha, img_cancha) VALUES ('Cancha Futsal Barranco', true, 38.00, 4, 5, 'http://imagen.pe');
INSERT INTO sede_cancha (nombre, estado, precio, id_sede, id_tipo_cancha, img_cancha) VALUES ('Cancha Tenis Barranco', true, 60.00, 4, 4, 'http://imagen.pe');
INSERT INTO sede_cancha (nombre, estado, precio, id_sede, id_tipo_cancha, img_cancha) VALUES ('Cancha Basket Barranco', true, 33.00, 4, 2, 'http://imagen.pe');
INSERT INTO sede_cancha (nombre, estado, precio, id_sede, id_tipo_cancha, img_cancha) VALUES ('Cancha Futbol Surco B', true, 25.00, 1, 1, 'http://imagen.pe');
INSERT INTO sede_cancha (nombre, estado, precio, id_sede, id_tipo_cancha, img_cancha) VALUES ('Cancha Futbol Surco C', true, 45.00, 1, 1, 'http://imagen.pe');
INSERT INTO sede_cancha (nombre, estado, precio, id_sede, id_tipo_cancha, img_cancha) VALUES ('Cancha Futbol Surco D', true, 45.00, 1, 1, 'http://imagen.pe');

-- RESERVAS: fechas fijas de 2026. Estados de demo al 02/12/2026 a las 12:00, hora de Lima.

-- OCTUBRE DE 2026 (25 reservas)
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (51, '2026-10-02', '08:00', '10:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-10-01 08:00:00-05', 6, 4);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (17, '2026-10-02', '16:00', '18:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-10-01 16:00:00-05', 6, 10);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (18, '2026-10-03', '08:00', '10:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-10-02 08:00:00-05', 7, 9);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (52, '2026-10-03', '19:00', '21:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-10-02 19:00:00-05', 3, 6);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (19, '2026-10-04', '09:00', '11:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-10-03 09:00:00-05', 2, 2);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (53, '2026-10-04', '10:00', '12:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-10-03 10:00:00-05', 6, 5);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (20, '2026-10-05', '13:00', '15:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-10-04 13:00:00-05', 3, 4);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (54, '2026-10-06', '16:00', '18:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-10-05 16:00:00-05', 8, 2);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (21, '2026-10-06', '20:00', '22:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-10-05 20:00:00-05', 6, 6);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (22, '2026-10-07', '08:00', '10:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-10-06 08:00:00-05', 6, 1);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (23, '2026-10-08', '11:00', '13:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-10-07 11:00:00-05', 7, 3);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (55, '2026-10-08', '18:00', '20:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-10-07 18:00:00-05', 6, 11);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (24, '2026-10-09', '15:00', '17:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-10-08 15:00:00-05', 3, 9);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (25, '2026-10-10', '18:00', '20:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-10-09 18:00:00-05', 3, 10);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (26, '2026-10-11', '21:00', '23:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-10-10 21:00:00-05', 3, 10);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (27, '2026-10-12', '09:00', '11:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-10-11 09:00:00-05', 2, 1);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (28, '2026-10-13', '18:00', '20:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-10-12 18:00:00-05', 2, 4);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (29, '2026-10-14', '10:00', '12:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-10-13 10:00:00-05', 2, 2);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (30, '2026-10-15', '15:00', '17:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-10-14 15:00:00-05', 2, 3);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (31, '2026-10-16', '19:00', '21:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-10-15 19:00:00-05', 2, 11);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (32, '2026-10-17', '08:00', '10:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-10-16 08:00:00-05', 2, 9);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (33, '2026-10-18', '16:00', '18:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-10-17 16:00:00-05', 2, 10);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (34, '2026-10-19', '20:00', '22:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-10-18 20:00:00-05', 2, 6);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (35, '2026-10-20', '13:00', '15:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-10-19 13:00:00-05', 2, 12);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (36, '2026-10-21', '21:00', '23:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-10-20 21:00:00-05', 2, 14);

-- NOVIEMBRE DE 2026 (25 reservas)
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (66, '2026-11-02', '10:00', '12:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-11-01 10:00:00-05', 6, 4);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (67, '2026-11-04', '18:00', '20:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-11-03 18:00:00-05', 7, 5);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (68, '2026-11-06', '08:00', '09:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-11-05 08:00:00-05', 6, 2);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (69, '2026-11-08', '17:00', '19:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-11-07 17:00:00-05', 2, 6);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (56, '2026-11-09', '09:00', '10:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-11-08 09:00:00-05', 7, 4);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (70, '2026-11-09', '19:00', '21:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-11-08 19:00:00-05', 3, 14);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (71, '2026-11-11', '09:00', '11:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-11-10 09:00:00-05', 6, 7);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (57, '2026-11-11', '19:00', '21:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-11-10 19:00:00-05', 2, 7);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (58, '2026-11-13', '10:00', '12:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-11-12 10:00:00-05', 6, 5);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (72, '2026-11-13', '18:00', '20:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-11-12 18:00:00-05', 7, 5);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (73, '2026-11-15', '16:00', '18:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-11-14 16:00:00-05', 8, 11);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (59, '2026-11-15', '17:00', '19:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-11-14 17:00:00-05', 3, 1);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (60, '2026-11-17', '19:00', '21:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-11-16 19:00:00-05', 8, 4);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (74, '2026-11-17', '19:00', '21:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-11-16 19:00:00-05', 6, 6);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (61, '2026-11-19', '08:00', '10:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-11-18 08:00:00-05', 2, 10);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (75, '2026-11-19', '08:00', '10:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-11-18 08:00:00-05', 2, 4);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (62, '2026-11-21', '12:00', '14:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-11-20 12:00:00-05', 7, 12);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (76, '2026-11-21', '15:00', '17:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-11-20 15:00:00-05', 3, 9);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (63, '2026-11-23', '17:00', '19:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-11-22 17:00:00-05', 6, 6);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (77, '2026-11-24', '18:00', '20:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-11-23 18:00:00-05', 6, 5);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (78, '2026-11-25', '09:00', '11:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-11-24 09:00:00-05', 7, 10);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (64, '2026-11-25', '16:00', '18:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-11-24 16:00:00-05', 8, 11);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (79, '2026-11-26', '16:00', '18:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-11-25 16:00:00-05', 8, 4);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (65, '2026-11-27', '19:00', '21:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-11-26 19:00:00-05', 3, 9);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (80, '2026-11-28', '10:00', '12:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-11-27 10:00:00-05', 6, 11);

-- DICIEMBRE DE 2026 (30 reservas)
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (3, '2026-12-01', '09:00', '11:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-11-30 09:00:00-05', 6, 2);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (41, '2026-12-01', '18:00', '20:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-11-30 18:00:00-05', 6, 4);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (47, '2026-12-01', '19:00', '21:00', 'completada', 'import.sql', TIMESTAMPTZ '2026-11-30 19:00:00-05', 7, 6);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (1, '2026-12-02', '08:00', '10:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-12-01 08:00:00-05', 3, 1);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (50, '2026-12-02', '17:00', '19:00', 'confirmada', 'import.sql', TIMESTAMPTZ '2026-12-01 17:00:00-05', 8, 5);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (38, '2026-12-03', '19:00', '21:00', 'solicitada', 'import.sql', TIMESTAMPTZ '2026-12-01 18:00:00-05', 6, 5);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (14, '2026-12-04', '09:00', '11:00', 'confirmada', 'import.sql', TIMESTAMPTZ '2026-12-01 21:00:00-05', 2, 1);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (2, '2026-12-04', '16:00', '18:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-12-02 09:00:00-05', 6, 4);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (45, '2026-12-05', '09:00', '11:00', 'solicitada', 'import.sql', TIMESTAMPTZ '2026-12-02 08:00:00-05', 3, 6);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (15, '2026-12-05', '10:00', '12:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-12-01 20:00:00-05', 3, 12);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (11, '2026-12-06', '08:00', '10:00', 'solicitada', 'import.sql', TIMESTAMPTZ '2026-12-02 00:00:00-05', 6, 4);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (43, '2026-12-06', '18:00', '20:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-12-02 10:00:00-05', 6, 5);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (42, '2026-12-07', '19:00', '21:00', 'confirmada', 'import.sql', TIMESTAMPTZ '2026-12-02 11:00:00-05', 6, 6);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (4, '2026-12-08', '10:00', '12:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-12-02 07:00:00-05', 7, 5);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (12, '2026-12-08', '11:00', '13:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-12-01 23:00:00-05', 6, 9);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (37, '2026-12-09', '18:00', '20:00', 'confirmada', 'import.sql', TIMESTAMPTZ '2026-12-01 19:00:00-05', 6, 4);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (9, '2026-12-10', '15:00', '17:00', 'cancelada', 'import.sql', TIMESTAMPTZ '2026-12-02 02:00:00-05', 7, 1);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (44, '2026-12-11', '10:00', '12:00', 'confirmada', 'import.sql', TIMESTAMPTZ '2026-12-02 09:00:00-05', 6, 11);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (6, '2026-12-12', '08:00', '10:00', 'solicitada', 'import.sql', TIMESTAMPTZ '2026-12-02 05:00:00-05', 6, 9);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (16, '2026-12-14', '14:00', '16:00', 'solicitada', 'import.sql', TIMESTAMPTZ '2026-12-01 19:00:00-05', 6, 5);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (48, '2026-12-16', '20:00', '22:00', 'rechazada', 'import.sql', TIMESTAMPTZ '2026-12-02 05:00:00-05', 2, 4);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (7, '2026-12-17', '08:00', '10:00', 'confirmada', 'import.sql', TIMESTAMPTZ '2026-12-02 04:00:00-05', 6, 10);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (39, '2026-12-18', '18:00', '20:00', 'solicitada', 'import.sql', TIMESTAMPTZ '2026-12-01 17:00:00-05', 6, 6);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (5, '2026-12-19', '17:00', '19:00', 'confirmada', 'import.sql', TIMESTAMPTZ '2026-12-02 06:00:00-05', 3, 6);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (10, '2026-12-20', '19:00', '21:00', 'confirmada', 'import.sql', TIMESTAMPTZ '2026-12-02 01:00:00-05', 3, 3);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (13, '2026-12-22', '18:00', '20:00', 'confirmada', 'import.sql', TIMESTAMPTZ '2026-12-01 22:00:00-05', 7, 11);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (46, '2026-12-23', '19:00', '21:00', 'confirmada', 'import.sql', TIMESTAMPTZ '2026-12-02 07:00:00-05', 8, 5);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (8, '2026-12-24', '12:00', '13:00', 'solicitada', 'import.sql', TIMESTAMPTZ '2026-12-02 03:00:00-05', 2, 7);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (40, '2026-12-25', '09:00', '11:00', 'confirmada', 'import.sql', TIMESTAMPTZ '2026-12-01 16:00:00-05', 6, 11);
INSERT INTO reserva (id_reserva, f_reserva, h_inicio, h_fin, estado, creado_por, f_creacion, id_usuario, id_sede_cancha) VALUES (49, '2026-12-26', '17:00', '19:00', 'solicitada', 'import.sql', TIMESTAMPTZ '2026-12-02 04:00:00-05', 8, 5);

-- Los IDs explícitos conservan las relaciones de cada reserva.
SELECT setval(pg_get_serial_sequence('reserva', 'id_reserva'), (SELECT max(id_reserva) FROM reserva));

-- PAGOS
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (90.00, 'Tarjeta', 'http://imagen.pe', 1);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (100.00, 'Yape', 'http://imagen.pe', 2);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (60.00, 'Plin', 'http://imagen.pe', 3);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (80.00, 'Tarjeta', 'http://imagen.pe', 4);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (70.00, 'Yape', 'http://imagen.pe', 5);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (84.00, 'Tarjeta', 'http://imagen.pe', 6);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (76.00, 'Yape', 'http://imagen.pe', 7);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (30.00, 'Plin', 'http://imagen.pe', 8);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (90.00, 'Yape', 'http://imagen.pe', 9);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (70.00, 'Yape', 'http://imagen.pe', 10);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (100.00, 'Tarjeta', 'http://imagen.pe', 11);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (84.00, 'Plin', 'http://imagen.pe', 12);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (120.00, 'Plin', 'http://imagen.pe', 13);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (90.00, 'Yape', 'http://imagen.pe', 14);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (66.00, 'Plin', 'http://imagen.pe', 15);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (80.00, 'Yape', 'http://imagen.pe', 16);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (76.00, 'Yape', 'http://imagen.pe', 17);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (84.00, 'Yape', 'http://imagen.pe', 18);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (60.00, 'Plin', 'http://imagen.pe', 19);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (100.00, 'Tarjeta', 'http://imagen.pe', 20);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (70.00, 'Yape', 'http://imagen.pe', 21);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (90.00, 'Yape', 'http://imagen.pe', 22);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (70.00, 'Tarjeta', 'http://imagen.pe', 23);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (84.00, 'Tarjeta', 'http://imagen.pe', 24);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (76.00, 'Yape', 'http://imagen.pe', 25);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (76.00, 'Plin', 'http://imagen.pe', 26);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (90.00, 'Yape', 'http://imagen.pe', 27);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (100.00, 'Plin', 'http://imagen.pe', 28);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (60.00, 'Yape', 'http://imagen.pe', 29);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (70.00, 'Yape', 'http://imagen.pe', 30);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (120.00, 'Plin', 'http://imagen.pe', 31);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (84.00, 'Tarjeta', 'http://imagen.pe', 32);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (76.00, 'Yape', 'http://imagen.pe', 33);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (70.00, 'Yape', 'http://imagen.pe', 34);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (66.00, 'Plin', 'http://imagen.pe', 35);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (90.00, 'Yape', 'http://imagen.pe', 36);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (100.00, 'Yape', 'http://imagen.pe', 37);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (80.00, 'Plin', 'http://imagen.pe', 38);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (70.00, 'Yape', 'http://imagen.pe', 39);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (120.00, 'Tarjeta', 'http://imagen.pe', 40);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (100.00, 'Yape', 'http://imagen.pe', 41);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (70.00, 'Plin', 'http://imagen.pe', 42);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (80.00, 'Yape', 'http://imagen.pe', 43);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (120.00, 'Tarjeta', 'http://imagen.pe', 44);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (70.00, 'Yape', 'http://imagen.pe', 45);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (80.00, 'Plin', 'http://imagen.pe', 46);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (70.00, 'Tarjeta', 'http://imagen.pe', 47);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (100.00, 'Yape', 'http://imagen.pe', 48);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (80.00, 'Plin', 'http://imagen.pe', 49);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (80.00, 'Yape', 'http://imagen.pe', 50);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (100.00, 'Yape', 'http://imagen.pe', 51);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (70.00, 'Plin', 'http://imagen.pe', 52);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (80.00, 'Yape', 'http://imagen.pe', 53);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (60.00, 'Tarjeta', 'http://imagen.pe', 54);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (120.00, 'Plin', 'http://imagen.pe', 55);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (50.00, 'Yape', 'http://imagen.pe', 56);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (60.00, 'Yape', 'http://imagen.pe', 57);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (80.00, 'Tarjeta', 'http://imagen.pe', 58);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (90.00, 'Yape', 'http://imagen.pe', 59);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (100.00, 'Plin', 'http://imagen.pe', 60);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (76.00, 'Tarjeta', 'http://imagen.pe', 61);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (66.00, 'Yape', 'http://imagen.pe', 62);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (70.00, 'Plin', 'http://imagen.pe', 63);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (120.00, 'Yape', 'http://imagen.pe', 64);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (84.00, 'Tarjeta', 'http://imagen.pe', 65);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (100.00, 'Plin', 'http://imagen.pe', 66);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (80.00, 'Yape', 'http://imagen.pe', 67);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (30.00, 'Plin', 'http://imagen.pe', 68);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (70.00, 'Tarjeta', 'http://imagen.pe', 69);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (90.00, 'Yape', 'http://imagen.pe', 70);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (60.00, 'Yape', 'http://imagen.pe', 71);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (80.00, 'Plin', 'http://imagen.pe', 72);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (120.00, 'Yape', 'http://imagen.pe', 73);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (70.00, 'Tarjeta', 'http://imagen.pe', 74);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (100.00, 'Yape', 'http://imagen.pe', 75);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (84.00, 'Plin', 'http://imagen.pe', 76);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (80.00, 'Tarjeta', 'http://imagen.pe', 77);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (76.00, 'Yape', 'http://imagen.pe', 78);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (100.00, 'Yape', 'http://imagen.pe', 79);
INSERT INTO pago (monto_total, metodo, url_comprobante, id_reserva) VALUES (120.00, 'Plin', 'http://imagen.pe', 80);

-- CANCELACIONES
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('Reservé por error', TIMESTAMPTZ '2026-12-01 08:30:00-05', 1);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('No podré asistir', TIMESTAMPTZ '2026-12-02 09:30:00-05', 2);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('No podré asistir', TIMESTAMPTZ '2026-12-02 07:30:00-05', 4);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('Problemas de salud', TIMESTAMPTZ '2026-12-02 02:30:00-05', 9);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('Problemas de transporte', TIMESTAMPTZ '2026-12-01 23:30:00-05', 12);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('Reservé por error', TIMESTAMPTZ '2026-10-01 16:30:00-05', 17);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('Otro', TIMESTAMPTZ '2026-10-17 16:30:00-05', 33);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('No podré asistir', TIMESTAMPTZ '2026-10-18 20:30:00-05', 34);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('Reservé por error', TIMESTAMPTZ '2026-10-20 21:30:00-05', 36);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('Problemas de transporte', TIMESTAMPTZ '2026-12-02 10:30:00-05', 43);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('No podré asistir', TIMESTAMPTZ '2026-10-03 10:30:00-05', 53);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('Problemas de transporte', TIMESTAMPTZ '2026-11-08 09:30:00-05', 56);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('Reservé por error', TIMESTAMPTZ '2026-11-18 08:30:00-05', 61);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('Problemas de salud', TIMESTAMPTZ '2026-11-24 16:30:00-05', 64);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('Reservé por error', TIMESTAMPTZ '2026-11-05 08:30:00-05', 68);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('No podré asistir', TIMESTAMPTZ '2026-11-12 18:30:00-05', 72);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('Problemas de transporte', TIMESTAMPTZ '2026-11-20 15:30:00-05', 76);
INSERT INTO cancelacion (tipo_cancelacion, f_cancelacion, id_reserva) VALUES ('Otro', TIMESTAMPTZ '2026-11-25 16:30:00-05', 79);

-- INCIDENCIAS
INSERT INTO incidencia (tipo, asunto, descripcion, estado, respuesta_admin, f_creacion, f_respuesta, id_usuario) VALUES ('Técnico', 'Error al visualizar mis reservas', 'Al ingresar a Mis reservas, algunas reservas confirmadas no aparecen en el historial.', 'Pendiente', NULL, TIMESTAMPTZ '2026-10-06 09:00:00-05', NULL, 6);
INSERT INTO incidencia (tipo, asunto, descripcion, estado, respuesta_admin, f_creacion, f_respuesta, id_usuario) VALUES ('Instalaciones', 'Iluminación de la cancha en San Miguel', 'Dos reflectores de la cancha de fútbol no encendieron durante el turno de la noche.', 'Atendido', 'Mantenimiento reemplazó los reflectores y verificó la iluminación de la cancha.', TIMESTAMPTZ '2026-10-10 10:00:00-05', TIMESTAMPTZ '2026-10-10 13:00:00-05', 6);
INSERT INTO incidencia (tipo, asunto, descripcion, estado, respuesta_admin, f_creacion, f_respuesta, id_usuario) VALUES ('Preguntas', 'Consulta sobre cambio de horario', 'Quisiera saber cómo proceder si ya no puedo asistir a una reserva confirmada.', 'Atendido', 'Puedes cancelar desde Mis reservas y consultar los horarios disponibles para solicitar otro turno.', TIMESTAMPTZ '2026-10-14 11:00:00-05', TIMESTAMPTZ '2026-10-14 14:00:00-05', 6);
INSERT INTO incidencia (tipo, asunto, descripcion, estado, respuesta_admin, f_creacion, f_respuesta, id_usuario) VALUES ('Técnico', 'Comprobante que no aparece', 'Adjunté el comprobante de Yape para mi solicitud en San Miguel y la vista de detalle no lo muestra.', 'Pendiente', NULL, TIMESTAMPTZ '2026-10-18 08:00:00-05', NULL, 6);
INSERT INTO incidencia (tipo, asunto, descripcion, estado, respuesta_admin, f_creacion, f_respuesta, id_usuario) VALUES ('Instalaciones', 'Red floja en la cancha de futsal', 'Una de las redes de la cancha de San Miguel quedó suelta por la parte inferior.', 'Pendiente', NULL, TIMESTAMPTZ '2026-10-22 09:00:00-05', NULL, 6);
INSERT INTO incidencia (tipo, asunto, descripcion, estado, respuesta_admin, f_creacion, f_respuesta, id_usuario) VALUES ('Preguntas', 'Horario de ingreso a la sede', 'Quisiera saber si mi equipo puede llegar unos minutos antes del turno.', 'Atendido', 'La recepción de San Miguel puede registrar al equipo desde 15 minutos antes del turno.', TIMESTAMPTZ '2026-11-05 10:00:00-05', TIMESTAMPTZ '2026-11-05 13:00:00-05', 6);
INSERT INTO incidencia (tipo, asunto, descripcion, estado, respuesta_admin, f_creacion, f_respuesta, id_usuario) VALUES ('Técnico', 'Problema al abrir el comprobante', 'El detalle de mi reserva de San Miguel no permitía abrir el comprobante adjunto.', 'Atendido', 'Se revisó el enlace del comprobante y ya se puede abrir desde el detalle de la reserva.', TIMESTAMPTZ '2026-11-09 11:00:00-05', TIMESTAMPTZ '2026-11-09 14:00:00-05', 2);
INSERT INTO incidencia (tipo, asunto, descripcion, estado, respuesta_admin, f_creacion, f_respuesta, id_usuario) VALUES ('Preguntas', 'Métodos de pago disponibles', '¿Es posible enviar un comprobante de Plin para una reserva en Surco?', 'Pendiente', NULL, TIMESTAMPTZ '2026-11-13 08:00:00-05', NULL, 2);
INSERT INTO incidencia (tipo, asunto, descripcion, estado, respuesta_admin, f_creacion, f_respuesta, id_usuario) VALUES ('Instalaciones', 'Tablero de básquet desajustado', 'El tablero de una de las canastas de San Miguel vibra al recibir el balón.', 'Pendiente', NULL, TIMESTAMPTZ '2026-11-17 09:00:00-05', NULL, 3);
INSERT INTO incidencia (tipo, asunto, descripcion, estado, respuesta_admin, f_creacion, f_respuesta, id_usuario) VALUES ('Técnico', 'Horario no visible en el móvil', 'En el celular no se alcanza a ver el final del horario seleccionado.', 'Pendiente', NULL, TIMESTAMPTZ '2026-11-21 10:00:00-05', NULL, 3);
INSERT INTO incidencia (tipo, asunto, descripcion, estado, respuesta_admin, f_creacion, f_respuesta, id_usuario) VALUES ('Preguntas', 'Aforo para un turno de tenis', 'Quisiera confirmar cuántas personas pueden ingresar a una reserva de tenis en Barranco.', 'Atendido', 'El aforo de la cancha de tenis es de cuatro personas por turno.', TIMESTAMPTZ '2026-12-02 11:00:00-05', TIMESTAMPTZ '2026-12-02 12:00:00-05', 7);
INSERT INTO incidencia (tipo, asunto, descripcion, estado, respuesta_admin, f_creacion, f_respuesta, id_usuario) VALUES ('Instalaciones', 'Piso húmedo en el acceso', 'El ingreso a la cancha de futsal de San Miguel permaneció húmedo durante la tarde.', 'Atendido', 'El equipo de la sede secó el acceso y colocó señalización.', TIMESTAMPTZ '2026-12-01 08:00:00-05', TIMESTAMPTZ '2026-12-01 11:00:00-05', 7);
INSERT INTO incidencia (tipo, asunto, descripcion, estado, respuesta_admin, f_creacion, f_respuesta, id_usuario) VALUES ('Instalaciones', 'Falta de señalización de la cancha', 'Costó ubicar la entrada de futsal desde la recepción de San Miguel.', 'Atendido', 'Se colocaron indicaciones entre la recepción y el acceso a futsal.', TIMESTAMPTZ '2026-12-02 09:00:00-05', TIMESTAMPTZ '2026-12-02 12:00:00-05', 8);
INSERT INTO incidencia (tipo, asunto, descripcion, estado, respuesta_admin, f_creacion, f_respuesta, id_usuario) VALUES ('Preguntas', 'Ingreso de acompañantes', 'Quisiera saber si se permite el ingreso de acompañantes a la zona de espectadores de San Miguel.', 'Pendiente', NULL, TIMESTAMPTZ '2026-12-01 10:00:00-05', NULL, 8);
INSERT INTO incidencia (tipo, asunto, descripcion, estado, respuesta_admin, f_creacion, f_respuesta, id_usuario) VALUES ('Técnico', 'Confirmación ausente en notificaciones', 'La reserva aparece confirmada, pero no recibí ninguna notificación al aprobarse.', 'Pendiente', NULL, TIMESTAMPTZ '2026-12-02 11:00:00-05', NULL, 8);

-- NOTIFICACIONES
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #1 en Sede Surco para el 02/12/2026 fue cancelada. Motivo: Reservé por error.', TIMESTAMPTZ '2026-12-01 08:30:00-05', false, 3);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #2 en Sede San Miguel para el 04/12/2026 fue cancelada. Motivo: No podré asistir.', TIMESTAMPTZ '2026-12-02 09:30:00-05', false, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #4 en Sede San Miguel para el 08/12/2026 fue cancelada. Motivo: No podré asistir.', TIMESTAMPTZ '2026-12-02 07:30:00-05', false, 7);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Recordatorio', 'Recordatorio de reserva', 'Tu reserva #5 en Sede San Miguel es el 19/12/2026 a las 17:00.', TIMESTAMPTZ '2026-12-02 08:00:00-05', false, 3);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Solicitud', 'Nueva solicitud de reserva', 'La reserva #6 en Sede Barranco para el 12/12/2026 a las 08:00 está pendiente de revisión.', TIMESTAMPTZ '2026-12-02 05:00:00-05', false, 5);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Recordatorio', 'Recordatorio de reserva', 'Tu reserva #7 en Sede Barranco es el 17/12/2026 a las 08:00.', TIMESTAMPTZ '2026-12-02 06:00:00-05', false, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Solicitud', 'Nueva solicitud de reserva', 'La reserva #8 en Sede Miraflores para el 24/12/2026 a las 12:00 está pendiente de revisión.', TIMESTAMPTZ '2026-12-02 03:00:00-05', true, 5);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #9 en Sede Surco para el 10/12/2026 fue cancelada. Motivo: Problemas de salud.', TIMESTAMPTZ '2026-12-02 02:30:00-05', true, 7);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Recordatorio', 'Recordatorio de reserva', 'Tu reserva #10 en Sede Surco es el 20/12/2026 a las 19:00.', TIMESTAMPTZ '2026-12-02 03:00:00-05', false, 3);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Solicitud', 'Nueva solicitud de reserva', 'La reserva #11 en Sede San Miguel para el 06/12/2026 a las 08:00 está pendiente de revisión.', TIMESTAMPTZ '2026-12-02 00:00:00-05', false, 4);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #12 en Sede Barranco para el 08/12/2026 fue cancelada. Motivo: Problemas de transporte.', TIMESTAMPTZ '2026-12-01 23:30:00-05', true, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Recordatorio', 'Recordatorio de reserva', 'Tu reserva #13 en Sede Barranco es el 22/12/2026 a las 18:00.', TIMESTAMPTZ '2026-12-02 00:00:00-05', false, 7);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Recordatorio', 'Recordatorio de reserva', 'Tu reserva #14 en Sede Surco es el 04/12/2026 a las 09:00.', TIMESTAMPTZ '2026-12-01 23:00:00-05', false, 2);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #15 en Sede Barranco para el 05/12/2026 no fue aprobada.', TIMESTAMPTZ '2026-12-01 22:00:00-05', true, 3);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Solicitud', 'Nueva solicitud de reserva', 'La reserva #16 en Sede San Miguel para el 14/12/2026 a las 14:00 está pendiente de revisión.', TIMESTAMPTZ '2026-12-01 19:00:00-05', true, 4);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #17 en Sede Barranco para el 02/10/2026 fue cancelada. Motivo: Reservé por error.', TIMESTAMPTZ '2026-10-01 16:30:00-05', false, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #19 en Sede Surco para el 04/10/2026 no fue aprobada.', TIMESTAMPTZ '2026-10-03 11:00:00-05', false, 2);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #21 en Sede San Miguel para el 06/10/2026 no fue aprobada.', TIMESTAMPTZ '2026-10-05 22:00:00-05', true, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #24 en Sede Barranco para el 09/10/2026 no fue aprobada.', TIMESTAMPTZ '2026-10-08 17:00:00-05', true, 3);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #30 en Sede Surco para el 15/10/2026 no fue aprobada.', TIMESTAMPTZ '2026-10-14 17:00:00-05', true, 2);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #31 en Sede Barranco para el 16/10/2026 no fue aprobada.', TIMESTAMPTZ '2026-10-15 21:00:00-05', false, 2);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #33 en Sede Barranco para el 18/10/2026 fue cancelada. Motivo: Otro.', TIMESTAMPTZ '2026-10-17 16:30:00-05', true, 2);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #34 en Sede San Miguel para el 19/10/2026 fue cancelada. Motivo: No podré asistir.', TIMESTAMPTZ '2026-10-18 20:30:00-05', false, 2);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #35 en Sede Barranco para el 20/10/2026 no fue aprobada.', TIMESTAMPTZ '2026-10-19 15:00:00-05', false, 2);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #36 en Sede Surco para el 21/10/2026 fue cancelada. Motivo: Reservé por error.', TIMESTAMPTZ '2026-10-20 21:30:00-05', true, 2);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Recordatorio', 'Recordatorio de reserva', 'Tu reserva #37 en Sede San Miguel es el 09/12/2026 a las 18:00.', TIMESTAMPTZ '2026-12-01 21:00:00-05', false, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Solicitud', 'Nueva solicitud de reserva', 'La reserva #38 en Sede San Miguel para el 03/12/2026 a las 19:00 está pendiente de revisión.', TIMESTAMPTZ '2026-12-01 18:00:00-05', false, 4);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Solicitud', 'Nueva solicitud de reserva', 'La reserva #39 en Sede San Miguel para el 18/12/2026 a las 18:00 está pendiente de revisión.', TIMESTAMPTZ '2026-12-01 17:00:00-05', false, 4);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Recordatorio', 'Recordatorio de reserva', 'Tu reserva #40 en Sede Barranco es el 25/12/2026 a las 09:00.', TIMESTAMPTZ '2026-12-01 18:00:00-05', false, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Recordatorio', 'Recordatorio de reserva', 'Tu reserva #42 en Sede San Miguel es el 07/12/2026 a las 19:00.', TIMESTAMPTZ '2026-12-02 12:00:00-05', true, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #43 en Sede San Miguel para el 06/12/2026 fue cancelada. Motivo: Problemas de transporte.', TIMESTAMPTZ '2026-12-02 10:30:00-05', false, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Recordatorio', 'Recordatorio de reserva', 'Tu reserva #44 en Sede Barranco es el 11/12/2026 a las 10:00.', TIMESTAMPTZ '2026-12-02 11:00:00-05', false, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Solicitud', 'Nueva solicitud de reserva', 'La reserva #45 en Sede San Miguel para el 05/12/2026 a las 09:00 está pendiente de revisión.', TIMESTAMPTZ '2026-12-02 08:00:00-05', false, 4);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Recordatorio', 'Recordatorio de reserva', 'Tu reserva #46 en Sede San Miguel es el 23/12/2026 a las 19:00.', TIMESTAMPTZ '2026-12-02 09:00:00-05', false, 8);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #48 en Sede San Miguel para el 16/12/2026 no fue aprobada.', TIMESTAMPTZ '2026-12-02 07:00:00-05', true, 2);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Solicitud', 'Nueva solicitud de reserva', 'La reserva #49 en Sede San Miguel para el 26/12/2026 a las 17:00 está pendiente de revisión.', TIMESTAMPTZ '2026-12-02 04:00:00-05', false, 4);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Recordatorio', 'Recordatorio de reserva', 'Tu reserva #50 en Sede San Miguel es el 02/12/2026 a las 17:00.', TIMESTAMPTZ '2026-12-01 19:00:00-05', false, 8);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #52 en Sede San Miguel para el 03/10/2026 no fue aprobada.', TIMESTAMPTZ '2026-10-02 21:00:00-05', false, 3);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #53 en Sede San Miguel para el 04/10/2026 fue cancelada. Motivo: No podré asistir.', TIMESTAMPTZ '2026-10-03 10:30:00-05', false, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #55 en Sede Barranco para el 08/10/2026 no fue aprobada.', TIMESTAMPTZ '2026-10-07 20:00:00-05', false, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #56 en Sede San Miguel para el 09/11/2026 fue cancelada. Motivo: Problemas de transporte.', TIMESTAMPTZ '2026-11-08 09:30:00-05', false, 7);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #59 en Sede Surco para el 15/11/2026 no fue aprobada.', TIMESTAMPTZ '2026-11-14 19:00:00-05', false, 3);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #60 en Sede San Miguel para el 17/11/2026 no fue aprobada.', TIMESTAMPTZ '2026-11-16 21:00:00-05', true, 8);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #61 en Sede Barranco para el 19/11/2026 fue cancelada. Motivo: Reservé por error.', TIMESTAMPTZ '2026-11-18 08:30:00-05', false, 2);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #63 en Sede San Miguel para el 23/11/2026 no fue aprobada.', TIMESTAMPTZ '2026-11-22 19:00:00-05', true, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #64 en Sede Barranco para el 25/11/2026 fue cancelada. Motivo: Problemas de salud.', TIMESTAMPTZ '2026-11-24 16:30:00-05', false, 8);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #66 en Sede San Miguel para el 02/11/2026 no fue aprobada.', TIMESTAMPTZ '2026-11-01 12:00:00-05', true, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #68 en Sede Surco para el 06/11/2026 fue cancelada. Motivo: Reservé por error.', TIMESTAMPTZ '2026-11-05 08:30:00-05', false, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #70 en Sede Surco para el 09/11/2026 no fue aprobada.', TIMESTAMPTZ '2026-11-08 21:00:00-05', false, 3);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #72 en Sede San Miguel para el 13/11/2026 fue cancelada. Motivo: No podré asistir.', TIMESTAMPTZ '2026-11-12 18:30:00-05', true, 7);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #74 en Sede San Miguel para el 17/11/2026 no fue aprobada.', TIMESTAMPTZ '2026-11-16 21:00:00-05', false, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #75 en Sede San Miguel para el 19/11/2026 no fue aprobada.', TIMESTAMPTZ '2026-11-18 10:00:00-05', true, 2);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #76 en Sede Barranco para el 21/11/2026 fue cancelada. Motivo: Problemas de transporte.', TIMESTAMPTZ '2026-11-20 15:30:00-05', false, 3);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Cancelación', 'Cancelación de reserva', 'Tu reserva #79 en Sede San Miguel para el 26/11/2026 fue cancelada. Motivo: Otro.', TIMESTAMPTZ '2026-11-25 16:30:00-05', false, 8);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Rechazo', 'Solicitud de reserva rechazada', 'La solicitud #80 en Sede Barranco para el 28/11/2026 no fue aprobada.', TIMESTAMPTZ '2026-11-27 12:00:00-05', false, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Incidencia', 'Respuesta a tu incidencia', 'Se atendió tu incidencia: Iluminación de la cancha en San Miguel.', TIMESTAMPTZ '2026-10-10 13:00:00-05', true, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Incidencia', 'Respuesta a tu incidencia', 'Se atendió tu incidencia: Consulta sobre cambio de horario.', TIMESTAMPTZ '2026-10-14 14:00:00-05', false, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Incidencia', 'Respuesta a tu incidencia', 'Se atendió tu incidencia: Horario de ingreso a la sede.', TIMESTAMPTZ '2026-11-05 13:00:00-05', true, 6);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Incidencia', 'Respuesta a tu incidencia', 'Se atendió tu incidencia: Problema al abrir el comprobante.', TIMESTAMPTZ '2026-11-09 14:00:00-05', false, 2);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Incidencia', 'Respuesta a tu incidencia', 'Se atendió tu incidencia: Aforo para un turno de tenis.', TIMESTAMPTZ '2026-12-02 12:00:00-05', false, 7);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Incidencia', 'Respuesta a tu incidencia', 'Se atendió tu incidencia: Piso húmedo en el acceso.', TIMESTAMPTZ '2026-12-01 11:00:00-05', true, 7);
INSERT INTO notificacion (tipo, titulo, mensaje, f_notificacion, leido, id_usuario) VALUES ('Incidencia', 'Respuesta a tu incidencia', 'Se atendió tu incidencia: Falta de señalización de la cancha.', TIMESTAMPTZ '2026-12-02 12:00:00-05', false, 8);
