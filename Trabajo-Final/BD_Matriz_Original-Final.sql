--  BASE DE DATOS: TurisTravel (Matriz_Original)
--  Autor: Jesús Andrés Vertel Bravo
--  Programa: Técnico en Programación de Software - SENA
--  Fecha: Octubre 2025

CREATE DATABASE Matriz_Original;
USE Matriz_Original;


-- TABLAS PRINCIPALES DE CONFIGURACIÓN

CREATE TABLE Roles (
    ID_rol INT AUTO_INCREMENT PRIMARY KEY,
    Nombre_rol VARCHAR(80) NOT NULL UNIQUE,
    Estado_rol INT DEFAULT 1
) ENGINE=InnoDB;


CREATE TABLE Modulos (
    ID_modulo INT AUTO_INCREMENT PRIMARY KEY,
    Nombre_modulo VARCHAR(80) NOT NULL UNIQUE,
    Descripcion VARCHAR(250)
) ENGINE=InnoDB;


CREATE TABLE Permisos (
    ID_permiso INT AUTO_INCREMENT PRIMARY KEY,
    ID_rol INT NOT NULL,
    ID_modulo INT NOT NULL,
    Estado_permiso INT DEFAULT 1,
    FOREIGN KEY (ID_rol) REFERENCES Roles(ID_rol) ON DELETE CASCADE,
    FOREIGN KEY (ID_modulo) REFERENCES Modulos(ID_modulo) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ============================================
-- TABLAS DE USUARIOS Y RECUPERACIÓN DE CONTRASEÑA
-- ============================================

CREATE TABLE Usuarios (
    ID_usuario INT AUTO_INCREMENT PRIMARY KEY,
    ID_rol INT,
    Nombre_usuario VARCHAR(50) NOT NULL,
    Correo VARCHAR(100) NOT NULL UNIQUE,
    Contrasena VARCHAR(250) NOT NULL,
    Estado INT DEFAULT 1,
    Observacion VARCHAR(100),
    Fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    Fecha_actualizacion DATETIME ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (ID_rol) REFERENCES Roles(ID_rol) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE Recuperacion_Contrasena (
    ID_recuperacion INT AUTO_INCREMENT PRIMARY KEY,
    ID_usuario INT NOT NULL,
    Token VARCHAR(250) NOT NULL UNIQUE,
    Expiracion DATE NOT NULL,
    Usado INT DEFAULT 0,
    FOREIGN KEY (ID_usuario) REFERENCES Usuarios(ID_usuario) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ============================================
-- TABLAS DE SERVICIOS Y PAQUETES TURÍSTICOS
-- ============================================

CREATE TABLE Servicios (
    ID_servicio INT AUTO_INCREMENT PRIMARY KEY,
    Nombre_servicio VARCHAR(100) NOT NULL UNIQUE,
    Descripcion VARCHAR(250),
    Estado VARCHAR(20) DEFAULT 'activo'
) ENGINE=InnoDB;

CREATE TABLE Paquetes_Turisticos (
    ID_paquete INT AUTO_INCREMENT PRIMARY KEY,
    Nombre_paquete VARCHAR(100) NOT NULL UNIQUE,
    Descripcion TEXT,
    Precio_base DECIMAL(10,2) NOT NULL,
    Fecha_inicio DATE,
    Fecha_fin DATE,
    Capacidad_maxima INT,
    Estado VARCHAR(20) DEFAULT 'borrador',
    Fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    Fecha_actualizacion DATETIME ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE Paquete_Servicio (
    ID_paquete INT,
    ID_servicio INT,
    PRIMARY KEY (ID_paquete, ID_servicio),
    FOREIGN KEY (ID_paquete) REFERENCES Paquetes_Turisticos(ID_paquete) ON DELETE CASCADE,
    FOREIGN KEY (ID_servicio) REFERENCES Servicios(ID_servicio) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE Itinerarios (
    ID_itinerario INT AUTO_INCREMENT PRIMARY KEY,
    ID_paquete INT,
    Nombre_itinerario VARCHAR(100) NOT NULL,
    Descripcion TEXT,
    Tipo_itinerario VARCHAR(50),
    Actividades VARCHAR(250),
    Duracion_dias INT,
    Fecha_inicio DATE,
    Fecha_fin DATE,
    Precio_por_persona DECIMAL(10,2),
    Estado VARCHAR(20) DEFAULT 'borrador',
    FOREIGN KEY (ID_paquete) REFERENCES Paquetes_Turisticos(ID_paquete) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ============================================
-- TABLAS DE TRANSPORTE Y CONDUCTORES
-- ============================================

CREATE TABLE Transportes (
    ID_transporte INT AUTO_INCREMENT PRIMARY KEY,
    ID_paquete INT,
    Tipo_vehiculo VARCHAR(50) NOT NULL,
    Capacidad INT,
    Disponibilidad INT DEFAULT 1,
    Estado VARCHAR(20) DEFAULT 'activo',
    FOREIGN KEY (ID_paquete) REFERENCES Paquetes_Turisticos(ID_paquete) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE Conductores (
    ID_conductor INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Licencia VARCHAR(50),
    Estado VARCHAR(20) DEFAULT 'activo'
) ENGINE=InnoDB;

CREATE TABLE Asignacion_Conductores (
    ID_asignacion INT AUTO_INCREMENT PRIMARY KEY,
    ID_conductor INT,
    ID_transporte INT,
    Fecha_asignacion DATE,
    FOREIGN KEY (ID_conductor) REFERENCES Conductores(ID_conductor) ON DELETE CASCADE,
    FOREIGN KEY (ID_transporte) REFERENCES Transportes(ID_transporte) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ============================================
-- TABLAS DE PROVEEDORES Y CONTRATOS
-- ============================================

CREATE TABLE Proveedores (
    ID_proveedor INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Tipo VARCHAR(50),
    Contacto VARCHAR(100),
    Direccion VARCHAR(250),
    Estado VARCHAR(20) DEFAULT 'activo'
) ENGINE=InnoDB;

CREATE TABLE Contratos (
    ID_contrato INT AUTO_INCREMENT PRIMARY KEY,
    ID_proveedor INT NOT NULL,
    Fecha_inicio DATE NOT NULL,
    Fecha_fin DATE NOT NULL,
    Condiciones TEXT,
    Estado VARCHAR(20) DEFAULT 'activo',
    FOREIGN KEY (ID_proveedor) REFERENCES Proveedores(ID_proveedor) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ============================================
-- TABLAS DE RESERVAS, NOTIFICACIONES Y RETROALIMENTACIÓN
-- ============================================

CREATE TABLE Reservas (
    ID_reserva INT AUTO_INCREMENT PRIMARY KEY,
    ID_usuario INT NOT NULL,
    ID_paquete INT,
    ID_itinerario INT,
    ID_transporte INT,
    Fecha_solicitud DATETIME DEFAULT CURRENT_TIMESTAMP,
    Estado VARCHAR(20) DEFAULT 'pendiente',
    Numero_pasajeros INT,
    Precio_total DECIMAL(10,2),
    FOREIGN KEY (ID_usuario) REFERENCES Usuarios(ID_usuario) ON DELETE CASCADE,
    FOREIGN KEY (ID_paquete) REFERENCES Paquetes_Turisticos(ID_paquete) ON DELETE SET NULL,
    FOREIGN KEY (ID_itinerario) REFERENCES Itinerarios(ID_itinerario) ON DELETE SET NULL,
    FOREIGN KEY (ID_transporte) REFERENCES Transportes(ID_transporte) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE Notificaciones (
    ID_notificacion INT AUTO_INCREMENT PRIMARY KEY,
    ID_reserva INT,
    Tipo VARCHAR(50),
    Fecha_envio DATETIME DEFAULT CURRENT_TIMESTAMP,
    Destinatario VARCHAR(100),
    Estado VARCHAR(20) DEFAULT 'enviada',
    FOREIGN KEY (ID_reserva) REFERENCES Reservas(ID_reserva) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE Retroalimentacion (
    ID_retroalimentacion INT AUTO_INCREMENT PRIMARY KEY,
    ID_reserva INT NOT NULL,
    Comentario TEXT,
    Puntuacion INT,
    Fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
    Anonimo INT DEFAULT 0,
    FOREIGN KEY (ID_reserva) REFERENCES Reservas(ID_reserva) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE Reportes (
    ID_reporte INT AUTO_INCREMENT PRIMARY KEY,
    Tipo VARCHAR(50),
    Fecha_generacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    Datos TEXT
) ENGINE=InnoDB;

-- ============================================
-- ÍNDICES DE OPTIMIZACIÓN
-- ============================================

CREATE INDEX idx_usuario_correo ON Usuarios(Correo);
CREATE INDEX idx_paquete_nombre ON Paquetes_Turisticos(Nombre_paquete);
CREATE INDEX idx_itinerario_nombre ON Itinerarios(Nombre_itinerario);
CREATE INDEX idx_reserva_usuario ON Reservas(ID_usuario);
CREATE INDEX idx_proveedor_nombre ON Proveedores(Nombre);

-- ============================================
-- REGISTROS INICIALES
-- ============================================

INSERT INTO Roles (Nombre_rol, Estado_rol) VALUES
('Admin', 1),
('Usuario', 1),
('Gerente', 1),
('Soporte', 1),
('Invitado', 0);

INSERT INTO Modulos (Nombre_modulo, Descripcion) VALUES
('Usuarios', 'Gestión de usuarios'),
('Paquetes', 'Gestión de paquetes turísticos'),
('Reservas', 'Gestión de reservas'),
('Proveedores', 'Gestión de proveedores'),
('Reportes', 'Generación de reportes');

INSERT INTO Servicios (Nombre_servicio, Descripcion) VALUES
('Vuelo', 'Transporte aéreo ida y regreso'),
('Hotel', 'Alojamiento incluido'),
('Tour', 'Recorridos guiados'),
('Comida', 'Alimentación completa'),
('Transporte terrestre', 'Traslados internos');

INSERT INTO Permisos (ID_rol, ID_modulo, Estado_permiso) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 3, 1),
(3, 4, 1),
(4, 5, 1);

INSERT INTO Usuarios (ID_rol, Nombre_usuario, Correo, Contrasena, Estado) VALUES
(1, 'Juan Perez', 'juan@example.com', 'pass123', 1),
(2, 'Maria Lopez', 'maria@example.com', 'pass456', 1),
(3, 'Carlos Ruiz', 'carlos@example.com', 'pass789', 1),
(4, 'Ana Gomez', 'ana@example.com', 'pass101', 1),
(5, 'Luis Martinez', 'luis@example.com', 'pass112', 0);

INSERT INTO Paquetes_Turisticos (Nombre_paquete, Descripcion, Precio_base, Fecha_inicio, Fecha_fin, Capacidad_maxima, Estado) VALUES
('Paquete Caribe', 'Todo incluido en hotel 5 estrellas con vuelo', 2999.99, '2025-12-01', '2025-12-08', 50, 'activo'),
('Paquete Andes', 'Trekking y aventura en los Andes colombianos', 2500.00, '2025-11-10', '2025-11-17', 40, 'activo'),
('Paquete Selva', 'Exploración ecológica en la selva amazónica', 1800.00, '2025-10-15', '2025-10-22', 30, 'borrador'),
('Paquete Costa', 'Turismo de playa y gastronomía caribeña', 3200.00, '2025-12-20', '2025-12-27', 45, 'activo'),
('Paquete Ciudad', 'Tour urbano por las principales ciudades', 2100.00, '2025-11-05', '2025-11-12', 35, 'activo');

INSERT INTO Paquete_Servicio (ID_paquete, ID_servicio) VALUES
(1, 1), (1, 2), (1, 5),
(2, 1), (2, 3), (2, 5);

INSERT INTO Itinerarios (ID_paquete, Nombre_itinerario, Descripcion, Tipo_itinerario, Actividades, Duracion_dias, Fecha_inicio, Fecha_fin, Precio_por_persona, Estado) VALUES
(1, 'Itinerario Caribe Premium', 'Playas, snorkeling y paseos en barco', 'familiar', 'playa, snorkeling, paseo en barco', 7, '2025-12-01', '2025-12-07', 499.99, 'activo'),
(2, 'Itinerario Andes Trek', 'Rutas de senderismo y camping', 'aventura', 'trekking, camping, fogata', 7, '2025-11-10', '2025-11-16', 399.99, 'activo'),
(3, 'Itinerario Selva Ecológica', 'Excursiones guiadas por la selva amazónica', 'ecológico', 'excursion, caminata, observación', 6, '2025-10-15', '2025-10-20', 349.50, 'borrador'),
(4, 'Itinerario Costa Relax', 'Spa, cenas y actividades playeras', 'romántico', 'spa, cenas, playa', 7, '2025-12-20', '2025-12-26', 599.99, 'activo'),
(5, 'Itinerario Ciudad Colonial', 'Tours por sitios históricos y culturales', 'cultural', 'tour urbano, museos, compras', 6, '2025-11-05', '2025-11-10', 299.99, 'activo');

INSERT INTO Transportes (ID_paquete, Tipo_vehiculo, Capacidad, Disponibilidad, Estado) VALUES
(1, 'Autobús', 40, 1, 'activo'),
(2, 'Van', 15, 1, 'activo'),
(3, 'Camión', 30, 0, 'inactivo'),
(4, 'Autobús', 50, 1, 'activo'),
(5, 'Van', 20, 1, 'activo');

INSERT INTO Conductores (Nombre, Licencia, Estado) VALUES
('Pedro Sánchez', 'LIC001', 'activo'),
('Laura Gómez', 'LIC002', 'activo'),
('Andrés Torres', 'LIC003', 'activo'),
('Sofía Restrepo', 'LIC004', 'activo'),
('Carlos Ramírez', 'LIC005', 'inactivo');

INSERT INTO Asignacion_Conductores (ID_conductor, ID_transporte, Fecha_asignacion) VALUES
(1, 1, '2025-11-30'),
(2, 2, '2025-11-10'),
(3, 3, '2025-10-15'),
(4, 4, '2025-12-20'),
(5, 5, '2025-11-05');

INSERT INTO Proveedores (Nombre, Tipo, Contacto, Direccion, Estado) VALUES
('AeroViajes S.A.', 'Transporte aéreo', 'contacto@aeroviajes.com', 'Av. del Aeropuerto 120', 'activo'),
('HotelSol Caribe', 'Hospedaje', 'recepcion@hotelsol.com', 'Calle 45 #10-21 Cartagena', 'activo'),
('ToursAndes', 'Excursiones', 'info@toursandes.com', 'Cra 8 #22-14 Medellín', 'activo'),
('GastroColombia', 'Alimentación', 'pedidos@gastrocol.com', 'Av. San Martín 501 Bogotá', 'activo'),
('ViajesExpress', 'Agencia asociada', 'info@viajesexpress.com', 'Carrera 10 #5-11 Cali', 'activo');

INSERT INTO Contratos (ID_proveedor, Fecha_inicio, Fecha_fin, Condiciones, Estado) VALUES
(1, '2025-09-01', '2025-12-31', 'Provisión de vuelos nacionales e internacionales.', 'activo'),
(2, '2025-09-10', '2025-12-15', 'Hospedaje en hoteles premium.', 'activo'),
(3, '2025-09-15', '2025-11-30', 'Tours guiados en distintas regiones.', 'activo'),
(4, '2025-10-01', '2025-12-31', 'Servicios de alimentación completa.', 'activo'),
(5, '2025-10-10', '2025-12-20', 'Apoyo logístico en viajes especiales.', 'activo');

INSERT INTO Reservas (ID_usuario, ID_paquete, ID_itinerario, ID_transporte, Fecha_solicitud, Estado, Numero_pasajeros, Precio_total) VALUES
(1, 1, 1, 1, '2025-10-01', 'pendiente', 2, 999.98),
(2, 2, 2, 2, '2025-10-02', 'confirmada', 1, 399.99),
(3, 3, 3, 3, '2025-10-03', 'pendiente', 3, 1048.50),
(4, 4, 4, 4, '2025-10-04', 'cancelada', 2, 1199.98),
(5, 5, 5, 5, '2025-10-05', 'confirmada', 4, 1199.96);

INSERT INTO Permisos (ID_rol, ID_modulo, Estado_permiso) VALUES
(1, 3, 1),  -- Admin -> Reservas
(1, 4, 1),  -- Admin -> Proveedores
(1, 5, 1),  -- Admin -> Reportes
(2, 1, 1),  -- Usuario -> Usuarios (ver/editar perfil)
(2, 2, 1),  -- Usuario -> Paquetes (ver)
(3, 2, 1),  -- Gerente -> Paquetes (gestión)
(4, 1, 1);  -- Soporte -> Usuarios (soporte)


INSERT INTO Paquete_Servicio (ID_paquete, ID_servicio) VALUES
(3, 2), -- Selva -> Hotel
(3, 3), -- Selva -> Tour
(3, 4), -- Selva -> Comida
(4, 2), -- Costa -> Hotel
(4, 4), -- Costa -> Comida
(5, 2), -- Ciudad -> Hotel
(5, 3), -- Ciudad -> Tour
(5, 5); -- Ciudad -> Transporte terrestre

INSERT INTO Recuperacion_Contrasena (ID_usuario, Token, Expiracion, Usado) VALUES
(1, 'tok_juan_20251020_001', '2025-11-20', 0),
(2, 'tok_maria_20251020_002', '2025-11-18', 0),
(3, 'tok_carlos_20251020_003', '2025-11-15', 0),
(4, 'tok_ana_20251020_004', '2025-11-10', 0),
(5, 'tok_luis_20251020_005', '2025-11-05', 1);

INSERT INTO Notificaciones (ID_reserva, Tipo, Fecha_envio, Destinatario, Estado) VALUES
(1, 'email', '2025-10-01 09:30:00', 'juan@example.com', 'enviada'),
(1, 'sms',   '2025-10-05 12:00:00', '+573001112233', 'enviada'),
(2, 'email', '2025-10-02 10:00:00', 'maria@example.com', 'enviada'),
(3, 'email', '2025-10-03 11:15:00', 'carlos@example.com', 'enviada'),
(4, 'email', '2025-10-04 08:45:00', 'ana@example.com', 'enviada'),
(5, 'email', '2025-10-05 13:20:00', 'luis@example.com', 'enviada'),
(2, 'recordatorio', '2025-10-30 09:00:00', 'maria@example.com', 'programada');


INSERT INTO Retroalimentacion (ID_reserva, Comentario, Puntuacion, Fecha, Anonimo) VALUES
(2, 'Excelente experiencia, guía muy profesional.', 5, '2025-10-10 14:20:00', 0),
(5, 'Buen alojamiento pero el transporte llegó tarde.', 4, '2025-10-12 09:10:00', 1),
(1, 'Todo correcto, puntualidad y atención muy buena.', 5, '2025-10-15 17:45:00', 0),
(3, 'Algunas actividades canceladas por clima.', 3, '2025-10-16 08:00:00', 0),
(4, 'Cancelación gestionada, reembolso parcial recibido.', 2, '2025-10-18 12:30:00', 0);


INSERT INTO Reportes (Tipo, Fecha_generacion, Datos) VALUES
('Ventas', '2025-10-06 10:00:00', '{ "periodo": "2025-10-01 a 2025-10-05", "total_reservas": 5, "ingresos": 5037.41 }'),
('Satisfaccion', '2025-10-18 12:00:00', '{ "promedio_puntuacion": 3.8, "comentarios": 5 }'),
('Disponibilidad_Transportes', '2025-10-06 11:00:00', '{ "autobus_activo": 2, "van_activa": 2, "camion_activo": 0 }');


INSERT INTO Usuarios (ID_rol, Nombre_usuario, Correo, Contrasena, Estado) VALUES
(2, 'Paola Rivera', 'paola@example.com', 'pass221', 1),
(3, 'Diego Herrera', 'diego@example.com', 'pass332', 1);

INSERT INTO Recuperacion_Contrasena (ID_usuario, Token, Expiracion, Usado) VALUES
((SELECT ID_usuario FROM Usuarios WHERE Correo = 'paola@example.com'), 'tok_paola_20251020_006', '2025-11-22', 0);

INSERT INTO Notificaciones (ID_reserva, Tipo, Fecha_envio, Destinatario, Estado) VALUES
(NULL, 'sistema', '2025-10-20 16:00:00', 'soporte@turistravel.local', 'enviada');
