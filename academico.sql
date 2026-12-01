-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 01-12-2026 a las 03:45:37
-- Versión del servidor: 10.11.16-MariaDB
-- Versión de PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `academico`
--
CREATE DATABASE IF NOT EXISTS `academico` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `academico`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carreras`
--

CREATE TABLE `carreras` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `carreras`
--

INSERT INTO `carreras` (`id`, `nombre`, `descripcion`) VALUES
(1, 'Biología', 'La biología es la ciencia natural que estudia la vida y los seres vivos, incluyendo su estructura, función, origen, evolución, distribución y relaciones con el entorno.'),
(2, 'Informática', 'La informática es la disciplina científica y tecnológica que estudia el tratamiento automático de datos e información en formato digital mediante sistemas computacionales. Integra hardware (componentes físicos como computadoras, teléfonos y circuitos).'),
(3, 'Producción musical', 'La producción musical es el proceso creativo y técnico de transformar una idea sonora o canción en una pieza terminada y lista para publicarse. Abarca desde la composición inicial hasta el acabado sonoro final.'),
(4, 'Proyección', 'Una proyección es la acción y el efecto de proyectar, es decir, lanzar, dirigir o trasladar algo hacia adelante, hacia afuera o sobre una superficie. Su significado exacto depende del contexto.');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estudiantes`
--

CREATE TABLE `estudiantes` (
  `id` int(11) NOT NULL,
  `nombre` varchar(80) NOT NULL,
  `apellido` varchar(80) NOT NULL,
  `correo` varchar(120) NOT NULL,
  `carrera_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `estudiantes`
--

INSERT INTO `estudiantes` (`id`, `nombre`, `apellido`, `correo`, `carrera_id`) VALUES
(1, 'Mateo', 'Quispe', 'mateo.quispe@correo.edu.bo', 1),
(2, 'Valeria', 'Mamani', 'valeria.mamani@correo.edu.bo', 3),
(3, 'Diego', 'Condori', 'diego.condori@correo.edu.bo', 2),
(4, 'Camila', 'Choque', 'camila.choque@correo.edu.bo', 4),
(5, 'Sebastián', 'Flores', 'sebastian.flores@correo.edu.bo', 1),
(6, 'Lucía', 'Apaza', 'lucia.apaza@correo.edu.bo', 2),
(7, 'Andrés', 'Huanca', 'andres.huanca@correo.edu.bo', 3),
(8, 'Sofía', 'Mendoza', 'sofia.mendoza@correo.edu.bo', 4),
(9, 'Nicolás', 'Vargas', 'nicolas.vargas@correo.edu.bo', 3),
(10, 'Martina', 'Rojas', 'martina.rojas@correo.edu.bo', 2),
(11, 'Gabriel', 'Laura', 'gabriel.laura@correo.edu.bo', 4),
(12, 'Renata', 'Cruz', 'renata.cruz@correo.edu.bo', 1),
(13, 'Tomás', 'Paredes', 'tomas.paredes@correo.edu.bo', 2),
(14, 'Isabella', 'Silvestre', 'isabella.silvestre@correo.edu.bo', 2),
(15, 'Bruno', 'Salazar', 'bruno.salazar@correo.edu.bo', 3);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `carreras`
--
ALTER TABLE `carreras`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `estudiantes`
--
ALTER TABLE `estudiantes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `correo` (`correo`),
  ADD KEY `fk_estudiantes_carrera` (`carrera_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `carreras`
--
ALTER TABLE `carreras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `estudiantes`
--
ALTER TABLE `estudiantes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `estudiantes`
--
ALTER TABLE `estudiantes`
  ADD CONSTRAINT `fk_estudiantes_carrera` FOREIGN KEY (`carrera_id`) REFERENCES `carreras` (`id`) ON UPDATE CASCADE;
--
-- Base de datos: `almacen`
--
CREATE DATABASE IF NOT EXISTS `almacen` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `almacen`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `IdCategoria` int(11) NOT NULL,
  `Categoria` varchar(20) NOT NULL,
  `Descripcion` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`IdCategoria`, `Categoria`, `Descripcion`) VALUES
(1, 'GOLOSINAS', 'GALLETAS,CHOCOLATES,CARAMELOS,TOFFES'),
(2, 'EMBUTIDOS', 'JAMONADAS,JAMONES,SALCHICHAS,CHORIZOS'),
(3, 'HIGIENE PERSONAL', 'JABONES,P.DENTALES,SHAMPOOS,P.H.'),
(4, 'LACTEOS', 'LECHES,YOGURES,QUESOS,MANTEQUILLAS'),
(5, 'LICORES Y GASEOSAS', 'VINOS,WHISKIES,BEBIDAS GASIFICADAS'),
(6, 'LIMPIEZA', 'DETERGENTES,DESINFECTANTES,ACCESORIOS');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `guia`
--

CREATE TABLE `guia` (
  `IdGuia` int(11) NOT NULL,
  `IdLocal` int(11) NOT NULL,
  `FechaSalida` datetime NOT NULL,
  `Transportista` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `guia`
--

INSERT INTO `guia` (`IdGuia`, `IdLocal`, `FechaSalida`, `Transportista`) VALUES
(1, 1, '2026-11-05 22:21:21', 'VELASQUEZ ORTIZ, FRANCISCO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `guia_detalle`
--

CREATE TABLE `guia_detalle` (
  `IdGuia` int(11) NOT NULL,
  `IdProducto` int(11) NOT NULL,
  `PrecioVenta` decimal(10,2) NOT NULL,
  `Cantidad` smallint(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `guia_detalle`
--

INSERT INTO `guia_detalle` (`IdGuia`, `IdProducto`, `PrecioVenta`, `Cantidad`) VALUES
(1, 1, 2.25, 20),
(1, 2, 1.50, 20);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `local`
--

CREATE TABLE `local` (
  `IdLocal` int(11) NOT NULL,
  `Direccion` varchar(60) DEFAULT NULL,
  `Distrito` varchar(20) DEFAULT NULL,
  `Telefono` varchar(15) DEFAULT NULL,
  `Fax` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `local`
--

INSERT INTO `local` (`IdLocal`, `Direccion`, `Distrito`, `Telefono`, `Fax`) VALUES
(1, 'AV. LA PAZ 659', 'MIRAFLORES', NULL, NULL),
(2, 'AV. BOLIVAR 1789', 'PUEBLO LIBRE', NULL, NULL),
(3, 'AV. SAENZ PEÑA 590', 'CALLAO', NULL, NULL),
(4, 'PANAMERICANA NORTE KM. 17.5', 'LOS OLIVOS', NULL, NULL),
(5, 'AV. ESPAÑA 775', 'BREÑA', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orden`
--

CREATE TABLE `orden` (
  `IdOrden` int(11) NOT NULL,
  `FechaOrden` datetime NOT NULL,
  `FechaEntrada` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `orden`
--

INSERT INTO `orden` (`IdOrden`, `FechaOrden`, `FechaEntrada`) VALUES
(1, '2026-11-05 22:21:21', '2026-11-06 22:21:21');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orden_detalle`
--

CREATE TABLE `orden_detalle` (
  `IdOrden` int(11) NOT NULL,
  `IdProducto` int(11) NOT NULL,
  `PrecioCompra` decimal(10,2) NOT NULL,
  `CantidadSolicitada` smallint(6) NOT NULL,
  `CantidadRecibida` smallint(6) DEFAULT NULL,
  `Estado` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `orden_detalle`
--

INSERT INTO `orden_detalle` (`IdOrden`, `IdProducto`, `PrecioCompra`, `CantidadSolicitada`, `CantidadRecibida`, `Estado`) VALUES
(1, 44, 11.50, 250, 250, 'Entregado');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `IdProducto` int(11) NOT NULL,
  `IdCategoria` int(11) NOT NULL,
  `IdProveedor` int(11) NOT NULL,
  `Nombre` varchar(40) NOT NULL,
  `UnidadMedida` varchar(30) DEFAULT NULL,
  `PrecioProveedor` decimal(10,2) DEFAULT NULL,
  `StockActual` smallint(6) DEFAULT NULL,
  `StockMinimo` smallint(6) DEFAULT NULL,
  `Descontinuado` bit(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`IdProducto`, `IdCategoria`, `IdProveedor`, `Nombre`, `UnidadMedida`, `PrecioProveedor`, `StockActual`, `StockMinimo`, `Descontinuado`) VALUES
(1, 1, 14, 'CARAMELOS BASTON VIENA ARCOR', 'PAQUETE 454 GR', 1.50, 200, 50, b'0'),
(2, 1, 15, 'CARAMELOS SURTIDO DE FRUTAS', 'PAQUETE 450 GR', 1.00, 300, 50, b'0'),
(3, 1, 14, 'CARAMELOS FRUTAS SURTIDA ARCOR', 'PAQUETE 520 GR', 1.50, 250, 50, b'0'),
(4, 1, 14, 'CARAMELOS FRUTAS MASTICABLES', 'PAQUETE 454 GR', 1.30, 250, 50, b'0'),
(5, 1, 15, 'CHUPETES LOLY AMBROSOLI', 'KILOGRAMO', 1.20, 150, 100, b'0'),
(6, 1, 15, 'FRUNA SURTIDA DONOFRIO', 'PAQUETE X 24 UNIDADES', 1.80, 500, 100, b'0'),
(7, 1, 15, 'CHOCOLATE DOÑA PEPA FIELD', 'PAQUETE X 6 UNIDADES', 2.20, 500, 100, b'0'),
(8, 1, 15, 'CHOCOLATE CUA CUA FIELD', 'PAQUETE X 6 UNIDADES', 1.60, 500, 100, b'0'),
(9, 1, 15, 'MELLOWS FAMILIAR FIELD', 'PAQUETE 454 GR', 2.10, 100, 50, b'0'),
(10, 1, 15, 'WAFER CHOCOLATE FIELD', 'PAQUETE X 9 UNIDADES', 0.70, 900, 100, b'0'),
(11, 1, 15, 'CHOCOLATE BARRA REGULAR', 'BARRA 2 ONZAS', 0.40, 350, 100, b'0'),
(12, 1, 15, 'CHOCOLATE MOSTRO FIELD', 'PAQUETE X 6 UNIDADES', 1.50, 250, 100, b'0'),
(13, 1, 14, 'CHOCOLATE BARRA MILKY WAY', 'BARRA 2.15 ONZAS', 0.80, 200, 100, b'0'),
(14, 1, 14, 'SNICKERS BAR KING SIZE', 'BARRA 3.7 ONZAS', 1.20, 100, 10, b'0'),
(15, 1, 14, 'CHOCOLATE BARRA MILK DOVE', 'UNIDAD', 1.30, 150, 100, b'0'),
(16, 1, 14, 'CHOCOLATE BARRA DARK DOVE', 'UNIDAD', 1.30, 250, 100, b'0'),
(17, 1, 14, 'MILKY WAY BAR KING SIZE', 'UNIDAD 3.6 ONZAS', 5.00, 100, 50, b'0'),
(18, 1, 15, 'GALLETAS CHIPS AHOY', 'PAQUETE X 6 UNIDADES', 1.00, 190, 100, b'0'),
(19, 1, 15, 'GALLETAS TUAREG COSTA', 'PAQUETE X 6 UNIDADES', 1.20, 700, 100, b'0'),
(20, 1, 15, 'GALLETAS VAINILLA COSTA', 'PAQUETE X 6 UNIDADES', 1.20, 120, 100, b'0'),
(21, 1, 14, 'GALLETAS SURTIDAS BUTTER COOKIES', 'ENVASE 16 ONZAS', 2.50, 200, 50, b'0'),
(22, 1, 14, 'CHOCOLATE LOVER CHIPS DELUXE', 'BARRA 16 ONZAS', 1.30, 230, 100, b'0'),
(23, 1, 14, 'FUDGE SHOPPE DELUXE GRAHAMS', 'UNIDAD', 12.50, 156, 50, b'0'),
(24, 1, 14, 'FUDGE SHOPPE STICKS KEEB', 'UNIDAD', 8.50, 250, 50, b'0'),
(25, 1, 14, 'GALLETAS DELICE', 'PAQUETE 100 GR', 2.30, 120, 100, b'0'),
(26, 2, 1, 'JAMONADA LAIVE', 'KILOGRAMO', 12.50, 80, 75, b'0'),
(27, 2, 12, 'JAMONADA ESPECIAL LA SEGOVIANA', 'KILOGRAMO', 10.50, 55, 75, b'0'),
(28, 2, 2, 'JAMONADA POLACA OTTO KUNZ', 'KILOGRAMO', 12.50, 90, 75, b'0'),
(29, 2, 4, 'JAMONADA DE POLLO SAN FERNANDO', 'KILOGRAMO', 10.00, 80, 75, b'0'),
(30, 2, 2, 'JAMONADA ESPECIAL OTTO KUNZ', 'KILOGRAMO', 17.00, 100, 75, b'0'),
(31, 2, 4, 'JAMON INGLES SAN FERNANDO', 'KILOGRAMO', 12.50, 55, 50, b'0'),
(32, 2, 1, 'JAMON INGLES LAIVE', 'KILOGRAMO', 20.50, 75, 50, b'0'),
(33, 2, 2, 'JAMON LIGHT BRAEDT', 'KILOGRAMO', 20.50, 80, 50, b'0'),
(34, 2, 2, 'JAMON YORK BRAEDT', 'KILOGRAMO', 22.50, 75, 50, b'0'),
(35, 2, 12, 'JAMON INGLES LA SEGOVIANA', 'KILOGRAMO', 11.50, 55, 50, b'0'),
(36, 2, 3, 'JAMON YORK SALCHICHERIA ALEMANA', 'KILOGRAMO', 21.50, 50, 50, b'0'),
(37, 2, 1, 'HOT DOG LAIVE PELADO', 'KILOGRAMO', 5.50, 120, 100, b'0'),
(38, 2, 12, 'HOT DOG LA SEGOVIANA', 'KILOGRAMO', 6.80, 120, 100, b'0'),
(39, 2, 2, 'HOT DOG AMERICANO OTTO KUNZ', 'KILOGRAMO', 7.50, 125, 100, b'0'),
(40, 2, 3, 'HOT DOG CERDEÑA', 'KILOGRAMO', 8.00, 95, 100, b'0'),
(41, 2, 2, 'HOTDOG AMERICANO BRAEDT', 'KILOGRAMO', 9.50, 100, 100, b'0'),
(42, 2, 4, 'SALCHICHA DE HUACHO', 'KILOGRAMO', 10.50, 80, 100, b'0'),
(43, 2, 4, 'HOT DOG EXTRA SAN FERNANDO', 'KILOGRAMO', 9.50, 90, 100, b'0'),
(44, 2, 1, 'CHORIZO PARRILLERO LAIVE', 'KILOGRAMO', 11.50, 55, 50, b'0'),
(45, 2, 2, 'CHORIZO PARRILLERO OTTO KUNZ', 'KILOGRAMO', 10.50, 60, 50, b'0'),
(46, 2, 2, 'CHORIZO PARRILLERO BRAEDT', 'KILOGRAMO', 15.50, 90, 50, b'0'),
(47, 2, 3, 'CHORIZO PARRILLERO CERDEÑA', 'KILOGRAMO', 11.50, 70, 50, b'0'),
(48, 2, 2, 'CHORIZO ITALIANO OTTO KUNZ', 'KILOGRAMO', 15.00, 55, 50, b'0'),
(49, 2, 2, 'CHORIZO NURENBERG BRAEDT', 'KILOGRAMO', 12.00, 65, 50, b'0'),
(50, 2, 3, 'CHORIZO PARRILLERO CATALANES', 'KILOGRAMO', 10.50, 70, 50, b'0'),
(51, 3, 5, 'ACEITE BABY JOHNSONS C/ALOE Y VIT. E', 'FRASCO 100 ML', 3.90, 175, 100, b'0'),
(52, 3, 5, 'ACEITE JOHNSONS', 'FRASCO 100 ML', 3.90, 123, 100, b'0'),
(53, 3, 5, 'ACEITE BABY JOHNSONS', 'FRASCO 300 ML', 7.95, 75, 100, b'0'),
(54, 3, 5, 'ACEITE BABY JOHNSONS C/ALOE Y VIT. E', 'FRASCO 300 ML', 7.95, 130, 100, b'0'),
(55, 3, 6, 'ACEITE P/BEBES DR. ZAIDMAN', 'FRASCO 120 ML', 4.30, 89, 100, b'0'),
(56, 3, 5, 'ACEITE JOHNSONS CREMOSO', 'FRASCO 200 ML', 4.10, 125, 100, b'0'),
(57, 3, 6, 'ACEITE P/BEBES NINET', 'FRASCO 230 ML', 8.00, 97, 100, b'0'),
(58, 3, 6, 'ACEITE P/BEBES CHICCO', 'FRASCO 200 ML', 12.00, 120, 100, b'0'),
(59, 3, 6, 'CEPILLO ODONTOLOGICA EXTRA MEDIANO', 'UNIDAD', 1.35, 75, 100, b'0'),
(60, 3, 6, 'CEPILLO ODONTOLOGICA EXTRA SUAVE', 'UNIDAD', 1.35, 120, 100, b'0'),
(61, 3, 5, 'CEPILLO DENTAL FLEX ADULTO', 'CAJA X 2 UNIDADES', 4.70, 150, 100, b'0'),
(62, 3, 5, 'CEPILLO ADVANTAGE-60 CONTROL', 'UNIDAD', 4.60, 200, 100, b'0'),
(63, 3, 6, 'CEPILLO MASTER ADULTO', 'UNIDAD', 1.30, 150, 100, b'0'),
(64, 3, 6, 'JABON DOVE BLANCO', 'UNIDAD X 100 GR', 2.00, 7500, 5000, b'0'),
(65, 3, 6, 'JABON ROSAS Y LIMON BLANCO', 'UNIDAD X 105 GR', 0.50, 7000, 5000, b'0'),
(66, 3, 6, 'JABON ROSAS Y LIMON ROSADO', 'UNIDAD X 105 GR', 0.50, 4900, 5000, b'0'),
(67, 3, 6, 'PASTA DENTAL A/S ULTRA MENTA', 'TUBO 75 ML', 2.20, 1200, 1000, b'0'),
(68, 3, 5, 'PASTA DENTAL KOLYNOS SUPER BLANCO', 'TUBO 75 ML', 1.40, 1000, 1000, b'0'),
(69, 3, 6, 'PASTA DENTAL ULTRA FRESCA GEL', 'TUBO 75 ML', 2.90, 950, 1000, b'0'),
(70, 3, 6, 'PASTA DENTAL CLOSE UP ANTISARRO', 'TUBO 75 ML', 2.80, 1300, 1000, b'0'),
(71, 3, 6, 'PASTA DENTAL CLOSE UP VERDE', 'TUBO 75 ML', 2.80, 1350, 1000, b'0'),
(72, 3, 5, 'PASTA DENTAL KOLYNOS KIDS', 'TUBO 39 ML', 2.80, 750, 500, b'0'),
(73, 3, 6, 'PASTA DENTAL CLOSE UP MICRO PARTICULAS', 'TUBO 90 GR', 1.30, 1200, 1000, b'0'),
(74, 3, 7, 'P.H. BLANCO SUAVE (ROJA)', 'PAQUETE X 4 UNIDADES', 1.10, 750, 500, b'0'),
(75, 3, 7, 'P.H. BLANCO SUAVE DOBLE HOJA (AZUL)', 'PAQUETE X 4 UNIDADES', 2.70, 800, 500, b'0'),
(76, 3, 5, 'P.H. BLANCO ROLL KLEENEX', 'PAQUETE X 2 UNIDADES', 0.80, 1200, 1000, b'0'),
(77, 3, 5, 'P.H. BLANCO ROLL KLEENEX', 'PAQUETE X 12 UNIDADES', 3.50, 350, 250, b'0'),
(78, 3, 7, 'P.H. ELITE DOBLE HOJA', 'PAQUETE X 4 UNIDADES', 2.15, 1200, 500, b'0'),
(79, 3, 7, 'P.H. ELITE BLANCO EXTRA', 'PAQUETE X 4 UNIDADES', 1.65, 1000, 500, b'0'),
(80, 3, 5, 'P.H. SANIT', 'PAQUETE X 4 UNIDADES', 1.80, 1300, 500, b'0'),
(81, 3, 7, 'P.H. ELITE BLANCO EXTRA', 'PAQUETE x 12 UNIDADES', 5.05, 300, 250, b'0'),
(82, 3, 5, 'SHAMPOO HERBAL CABELLO SECO/DAÑ/TEÑ', 'FRASCO 355 ML', 7.90, 300, 200, b'0'),
(83, 3, 5, 'SHAMPOO HERBAL CABELLO NORMAL', 'FRASCO 355 ML', 7.90, 250, 200, b'0'),
(84, 3, 6, 'SHAMPOO ALBERTO VO5 CABELLO NORMAL', 'FRASCO 15 ONZAS', 5.50, 350, 200, b'0'),
(85, 3, 5, 'SHAMPOO HERBAL CABELLO FINO', 'FRASCO 355 ML', 7.90, 150, 200, b'0'),
(86, 3, 6, 'SHAMPOO ALBERTO VO5 JOJOBA', 'FRASCO 15 ONZAS', 5.50, 200, 200, b'0'),
(87, 3, 5, 'SHAMPOO HERBAL CABELLO GRASO', 'FRASCO 355 ML', 6.90, 350, 200, b'0'),
(88, 3, 6, 'SHAMPOO SEDAL CERAMIDAS 2 EN 1', 'FRASCO 315 ML', 5.90, 200, 200, b'0'),
(89, 3, 6, 'SHAMPOO PANTENE CABELLO NORMAL', 'FRASCO 400 ML', 10.90, 30, 200, b'0'),
(90, 3, 6, 'SHAMPOO SEDAL DUO', 'FRASCO 315 ML', 5.90, 450, 200, b'0'),
(91, 3, 6, 'SHAMPOO PANTENE CABELLO GRASO', 'FRASCO 400 ML', 10.90, 300, 200, b'0'),
(92, 4, 1, 'CREMA DE LECHE LAIVE', 'ENVASE 160 GR', 2.00, 250, 250, b'0'),
(93, 4, 13, 'CREMA DE LECHE DUPRE', 'ENVASE 236 CC', 2.10, 340, 230, b'0'),
(94, 4, 2, 'CREMA DE LECHE NESTLE', 'ENVASE 100 GR', 1.80, 250, 250, b'0'),
(95, 4, 13, 'YOGURT GLORIA FRESA', 'ENVASE 1 LT', 2.00, 450, 240, b'0'),
(96, 4, 13, 'YOGURT YOLEIT FRESA', 'ENVASE 1 LT', 1.50, 340, 250, b'0'),
(97, 4, 1, 'YOGURT LAIVE FRESA', 'ENVASE 1 LT', 2.00, 350, 250, b'0'),
(98, 4, 1, 'CREAM CHESSE LAIVE', 'POTE 227 GR', 3.00, 700, 250, b'0'),
(99, 4, 1, 'CREMA DE QUESO LAIVE', 'POTE 100 GR', 3.00, 255, 250, b'0'),
(100, 4, 2, 'QUESO CREMA MILKITO', 'POTE 270 GR', 2.00, 255, 250, b'0'),
(101, 4, 1, 'MANTEQUILLA LAIVE C/SAL', 'PAQUETE 0.5 LB', 0.50, 250, 250, b'0'),
(102, 4, 1, 'MANTEQUILLA LAIVE', 'PAQUETE 114 GR', 0.50, 275, 250, b'0'),
(103, 4, 2, 'MANTEQUILLA FERM C/SAL', 'PAQUETE 227 GR', 0.50, 250, 250, b'0'),
(104, 4, 2, 'MANTEQUILLA DANESSA', 'PAQUETE 100 GR', 1.50, 550, 250, b'0'),
(105, 4, 2, 'MARGARINA ASTRA', 'PAQUETE 230 GR', 0.50, 450, 250, b'0'),
(106, 4, 2, 'DORINA CLASICA', 'POTE 225 GR', 0.50, 550, 250, b'0'),
(107, 4, 13, 'LECHE CULTIVADA YOLEIT VAINILLA', 'ENVASE 1 LT', 5.00, 450, 250, b'0'),
(108, 4, 13, 'LECHE CULTIVADA MILKITO FRESA', 'ENVASE 1 LT', 6.00, 450, 250, b'0'),
(109, 5, 8, 'INCA KOLA DIET DESCARTABLE', 'BOTELLA 1.5 LT', 2.56, 486, 300, b'0'),
(110, 5, 8, 'INCA KOLA DESCARTABLE', 'BOTELLA 1.5 LT', 2.56, 562, 380, b'0'),
(111, 5, 8, 'INCA KOLA DIET', 'BOTELLA 500 ML', 1.36, 562, 380, b'0'),
(112, 5, 8, 'INCA KOLA PLASTIFORMA DESCARTABLE', 'BOTELLA 500 ML', 1.36, 658, 450, b'0'),
(113, 5, 9, 'SPRITE DESCARTABLE', 'BOTELLA 2 LT', 2.80, 256, 175, b'0'),
(114, 5, 9, 'SPRITE CONTOUR', 'BOTELLA 500 ML', 1.36, 320, 220, b'0'),
(115, 5, 9, 'SPRITE DESCARTABLE', 'BOTELLA 1.5 LT', 2.40, 261, 175, b'0'),
(116, 5, 9, 'SPRITE RETORNABLE', 'BOTELLA 2 LT', 2.40, 325, 220, b'0'),
(117, 5, 9, 'TRIPLE DIET NO RETORNABLE', 'BOTELLA 1.5 LT', 2.04, 412, 280, b'0'),
(118, 5, 9, '7 UP DESCARTABLE', 'BOTELLA 1.5 LT', 2.24, 389, 265, b'0'),
(119, 5, 10, 'WHISKY JOHNNIE WALKER ETIQUETA ROJA', 'BOTELLA 750 ML', 12.56, 105, 75, b'0'),
(120, 5, 10, 'WHISKY JOHNNIE WALKER ETIQUETA NEGRA', 'BOTELA 750 ML', 23.12, 120, 80, b'0'),
(121, 5, 10, 'WHISKY SOMETHING SPECIAL', 'BOTELLA 750 ML', 13.76, 98, 65, b'0'),
(122, 5, 10, 'WHISKY CHIVAS REGAL', 'BOTELLA 750 ML', 24.40, 110, 75, b'0'),
(123, 5, 10, 'WHISKY YE MONKS', 'BOTELLA 750 ML', 10.00, 106, 70, b'0'),
(124, 6, 6, 'DETERGENTE C/BLANQUEADOR ARIEL', 'BOLSA 225 GR', 2.00, 5000, 3400, b'0'),
(125, 6, 6, 'DETERGENTE LIMON ARIEL', 'BOLSA ECOLOGICA 250 GR', 2.00, 5000, 3400, b'0'),
(126, 6, 5, 'DETERGENTE LIMON ECOLOGICO MAGIA BLANCA', 'BOLSA ECOLOGICA 250 GR', 1.48, 5000, 3400, b'0'),
(127, 6, 5, 'DETERGENTE PODER LIMON ACE', 'BOLSA ECOLOGICA 250 GR', 1.80, 5000, 3400, b'0'),
(128, 6, 6, 'DETERGENTE LIMON ARIEL', 'BOLSA 1 KG', 7.56, 3500, 2380, b'0'),
(129, 6, 6, 'DETERGENTE LIMON ARIEL', 'BOLSA 500 GR', 3.76, 2600, 1700, b'0'),
(130, 6, 5, 'DETERGENTE LIMON INVICTO', 'BOLSA 225 GR', 1.20, 5800, 3950, b'0'),
(131, 6, 6, 'DETERGENTE C/BLANQUEADOR ARIEL', 'BOLSA 900 GR', 7.56, 3480, 2370, b'0'),
(132, 6, 5, 'DETERGENTE LIMON OPAL', 'BOLSA ECOLOGICA 250 GR', 1.40, 5000, 3400, b'0'),
(133, 6, 11, 'PASTILLAS VAPE VERDE', 'CAJA X 20 UNIDADES', 11.76, 680, 465, b'0'),
(134, 6, 5, 'INSECTICIDA CUCARACHAS Y HORMIGAS', 'ENVASE 440 CC', 11.60, 120, 85, b'0'),
(135, 6, 11, 'INSECTICIDA MATA POLILLAS RAID', 'ENVASE 440 CC', 11.60, 260, 175, b'0'),
(136, 6, 11, 'INSECTICIDA MATA CUCARACHAS RAID', 'ENVASE 630 CC', 17.04, 430, 290, b'0'),
(137, 6, 5, 'INSECTICIDA CASA Y JARDIN BAYERN', 'ENVASE 400 CC', 10.64, 430, 290, b'0'),
(138, 6, 11, 'INSECTICIDA CASA Y JARDIN RAID', 'ENVASE 440 CC', 11.60, 256, 175, b'0');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedor`
--

CREATE TABLE `proveedor` (
  `IdProveedor` int(11) NOT NULL,
  `Nombre` varchar(40) NOT NULL,
  `Representante` varchar(30) DEFAULT NULL,
  `Direccion` varchar(60) DEFAULT NULL,
  `Ciudad` varchar(15) DEFAULT NULL,
  `Departamento` varchar(15) DEFAULT NULL,
  `CodigoPostal` varchar(15) DEFAULT NULL,
  `Telefono` varchar(15) DEFAULT NULL,
  `Fax` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proveedor`
--

INSERT INTO `proveedor` (`IdProveedor`, `Nombre`, `Representante`, `Direccion`, `Ciudad`, `Departamento`, `CodigoPostal`, `Telefono`, `Fax`) VALUES
(1, 'LACTEOS DEL CENTRO', 'AREVALO SANCHIZ, WALTER', 'LIBERTAD 345 URB. EL PINO', 'HUANCAYO', 'JUNIN', NULL, NULL, NULL),
(2, 'DISTRIBUIDORA ALEMANA', 'SCHULTZ SORIA, JACOBO', 'AV. SAN VICENTE 1276 ATE-VITARTE', 'LIMA', 'LIMA', NULL, NULL, NULL),
(3, 'EMBUTIDOS EL GORDITO', 'GORDILLO BARRIGA, SANCHO', 'AV. VENEZUELA 5434 BELLAVISTA', 'CALLAO', 'LIMA', NULL, NULL, NULL),
(4, 'DISTRIBUIDORA NANDO', 'ALVARADO VERTIZ, FERNANDO', 'LOS CONDORES 345 PARQUE INDUSTRIAL EL ALAMO', 'CALLAO', 'LIMA', NULL, NULL, NULL),
(5, 'DISTRIBUIDORA ALBRICIAS', 'ALEGRE PINTADO, ALICIA', 'LEONCIO PRADO 625 MAGDALENA', 'LIMA', 'LIMA', NULL, NULL, NULL),
(6, 'DISTRIBUIDORA DEL HOGAR', 'SORIANO OLAECHEA, VICTOR', 'SAN MARTIN 1187 SMP', 'LIMA', 'LIMA', NULL, NULL, NULL),
(7, 'PAPELERA PACHACAMAC', 'QUIROGA QUIROZ, ESTHER', 'LOTIZACION INDUSTRIAL MZA. H LOTE 34', 'CAÑETE', 'LIMA', NULL, NULL, NULL),
(8, 'DISTRIBUIDORA SAN ANTONIO', 'SANTOS VELA, ARTURO', 'AV. DEL PACIFICO 5634 SAN JUAN', 'LIMA', 'LIMA', NULL, NULL, NULL),
(9, 'EMBOTELLADORA LA PREFERIDA', 'DEL PINO ALARCON, URSULA', 'HEROES DEL CENEPA 342 CERCADO', 'TRUJILLO', 'LA LIBERTAD', NULL, NULL, NULL),
(10, 'DROGUERIA MAHAN', 'MARTICORENA MEJIA, JUAN', 'AV. CIRCUNVALACION 625 ZONA INDUSTRIAL', 'AREQUIPA', 'AREQUIPA', NULL, NULL, NULL),
(11, 'QUIMICA DEL NORTE', 'CHAVEZ VICTORINO, VICTOR', 'JOSE CARLOS MARIATEGUI 473 CERCADO', 'CHICLAYO', 'LAMBAYEQUE', NULL, NULL, NULL),
(12, 'FABRICA DE EMBUTIDOS DON VICO', 'VICENTE ALIAGA, VICTORINO', 'AV. VENEZUELA 5521 BELLAVISTA', 'CALLAO', 'LIMA', NULL, NULL, NULL),
(13, 'LECHERIAS SAN VICENTE', 'MALCA UBIDIA, JOSEFINA', 'PROLONGACION ARICA 1734 CERCADO', 'LIMA', 'LIMA', NULL, NULL, NULL),
(14, 'GOLOSINAS Y ANTOJOS', 'ZAVALA ZEGARRA, CLAUDIA', 'AV. CIRCUNVALACION 755 ZONA INDUSTRIAL', 'AREQUIPA', 'AREQUIPA', NULL, NULL, NULL),
(15, 'DISTRIBUIDORA DE GOLOSINAS FENIX', 'FELICES ARSENIO, JOSE', 'JR. RECUAY 347 BREÑA', 'LIMA', 'LIMA', NULL, NULL, NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`IdCategoria`),
  ADD UNIQUE KEY `Categoria` (`Categoria`);

--
-- Indices de la tabla `guia`
--
ALTER TABLE `guia`
  ADD PRIMARY KEY (`IdGuia`),
  ADD KEY `IdLocal` (`IdLocal`);

--
-- Indices de la tabla `guia_detalle`
--
ALTER TABLE `guia_detalle`
  ADD PRIMARY KEY (`IdGuia`,`IdProducto`),
  ADD KEY `IdProducto` (`IdProducto`);

--
-- Indices de la tabla `local`
--
ALTER TABLE `local`
  ADD PRIMARY KEY (`IdLocal`);

--
-- Indices de la tabla `orden`
--
ALTER TABLE `orden`
  ADD PRIMARY KEY (`IdOrden`);

--
-- Indices de la tabla `orden_detalle`
--
ALTER TABLE `orden_detalle`
  ADD PRIMARY KEY (`IdOrden`,`IdProducto`),
  ADD KEY `IdProducto` (`IdProducto`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`IdProducto`),
  ADD UNIQUE KEY `Nombre` (`Nombre`,`UnidadMedida`),
  ADD KEY `IdProveedor` (`IdProveedor`),
  ADD KEY `IdCategoria` (`IdCategoria`);

--
-- Indices de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD PRIMARY KEY (`IdProveedor`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `IdCategoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `producto`
--
ALTER TABLE `producto`
  MODIFY `IdProducto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=139;

--
-- AUTO_INCREMENT de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  MODIFY `IdProveedor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `guia`
--
ALTER TABLE `guia`
  ADD CONSTRAINT `guia_ibfk_1` FOREIGN KEY (`IdLocal`) REFERENCES `local` (`IdLocal`);

--
-- Filtros para la tabla `guia_detalle`
--
ALTER TABLE `guia_detalle`
  ADD CONSTRAINT `guia_detalle_ibfk_1` FOREIGN KEY (`IdGuia`) REFERENCES `guia` (`IdGuia`),
  ADD CONSTRAINT `guia_detalle_ibfk_2` FOREIGN KEY (`IdProducto`) REFERENCES `producto` (`IdProducto`);

--
-- Filtros para la tabla `orden_detalle`
--
ALTER TABLE `orden_detalle`
  ADD CONSTRAINT `orden_detalle_ibfk_1` FOREIGN KEY (`IdOrden`) REFERENCES `orden` (`IdOrden`),
  ADD CONSTRAINT `orden_detalle_ibfk_2` FOREIGN KEY (`IdProducto`) REFERENCES `producto` (`IdProducto`);

--
-- Filtros para la tabla `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`IdProveedor`) REFERENCES `proveedor` (`IdProveedor`),
  ADD CONSTRAINT `producto_ibfk_2` FOREIGN KEY (`IdCategoria`) REFERENCES `categoria` (`IdCategoria`);
--
-- Base de datos: `biblioteca`
--
CREATE DATABASE IF NOT EXISTS `biblioteca` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `biblioteca`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `libros`
--

CREATE TABLE `libros` (
  `id` int(11) NOT NULL,
  `titulo` varchar(120) NOT NULL,
  `autor` varchar(100) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `libros`
--

INSERT INTO `libros` (`id`, `titulo`, `autor`, `stock`) VALUES
(1, 'Python básico', 'Ana Torres', 4),
(2, 'Bases de Datos', 'Luis Pérez', 3),
(3, 'Desarrollo Web', 'Carlos Rojas', 3),
(4, 'Libro de prueba', 'Autor de prueba', 3),
(5, 'Clean Code', 'Robert C. Martin', 5),
(6, 'Clean Code', 'Nuriel Ramiro Cabrera Carvajal', 5),
(7, '100 años de soledad', 'Nuriel Cabrera', 0),
(8, 'Programación 1', 'Nuriel Ramiro Cabrera Carvajal', 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `prestamos`
--

CREATE TABLE `prestamos` (
  `id` int(11) NOT NULL,
  `libro_id` int(11) NOT NULL,
  `estudiante` varchar(100) NOT NULL,
  `fecha_prestamo` datetime DEFAULT current_timestamp(),
  `estado` enum('pendiente','devuelto') DEFAULT 'pendiente',
  `fecha_devolucion` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `prestamos`
--

INSERT INTO `prestamos` (`id`, `libro_id`, `estudiante`, `fecha_prestamo`, `estado`, `fecha_devolucion`) VALUES
(1, 1, 'Nuriel Cabrera', '2026-11-28 22:23:47', 'pendiente', NULL),
(2, 3, 'Nuriel Cabrera', '2026-11-28 22:24:02', 'pendiente', NULL),
(3, 7, 'Nuriel Cabrera', '2026-11-28 22:25:05', 'pendiente', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `rol` varchar(20) NOT NULL DEFAULT 'operador',
  `activo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id_usuario`, `username`, `password_hash`, `rol`, `activo`) VALUES
(1, 'admin', 'scrypt:32768:8:1$Pgu863tF1HV5ho5C$de34a5c9ca812e28056b293fa2bea1265e76294b6f746e54c4d17a0ffde2b0bc10dc6eb0718b584a2e8cd3fc31f3ee5763ade4454fd41807ca3b44de957c7b68', 'admin', 1),
(4, 'operador1', 'scrypt:32768:8:1$uXAFyYu3EKn0k0fF$44570b46bedee1711fe6ee81220819bd5e4faa288e05fC9075aca75225b930888f1e02078dcad17b369845f15f5d725f84ac5166f628a632e722c16792fd27373d532', 'operador', 1),
(5, 'operador1CabreraNuriel', 'scrypt:32768:8:1$wSnxPVAZaNVFpJja$b8bf465c26d6ae3254d2fdf4756f061c6c95ce6a5e18d3f5196dc55615a1dd8ae1652ad9fa6f9213a5e1e1d162a3aadda74bc03d117af74eda3d9d6ac4cb58a8', 'operador', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `libros`
--
ALTER TABLE `libros`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `prestamos`
--
ALTER TABLE `prestamos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `libro_id` (`libro_id`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `libros`
--
ALTER TABLE `libros`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `prestamos`
--
ALTER TABLE `prestamos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `prestamos`
--
ALTER TABLE `prestamos`
  ADD CONSTRAINT `prestamos_ibfk_1` FOREIGN KEY (`libro_id`) REFERENCES `libros` (`id`);
--
-- Base de datos: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Saved export templates';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Recently accessed tables';

--
-- Volcado de datos para la tabla `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"biblioteca\",\"table\":\"usuario\"},{\"db\":\"almacen\",\"table\":\"PRODUCTO\"},{\"db\":\"almacen\",\"table\":\"PROVEEDOR\"},{\"db\":\"almacen\",\"table\":\"CATEGORIA\"}]');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Volcado de datos para la tabla `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2026-12-01 02:45:26', '{\"Console\\/Mode\":\"collapse\",\"lang\":\"es\"}');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Users and their assignments to user groups';

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indices de la tabla `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indices de la tabla `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indices de la tabla `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indices de la tabla `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indices de la tabla `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indices de la tabla `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indices de la tabla `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indices de la tabla `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indices de la tabla `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indices de la tabla `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indices de la tabla `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indices de la tabla `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indices de la tabla `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indices de la tabla `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indices de la tabla `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indices de la tabla `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indices de la tabla `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Base de datos: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
