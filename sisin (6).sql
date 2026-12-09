-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 09-12-2026 a las 05:37:22
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `sisin`
--

DELIMITER $$
--
-- Procedimientos
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_bien` (IN `p_id` BIGINT, IN `p_sala_id` BIGINT, IN `p_grupo_id` BIGINT, IN `p_cbi` VARCHAR(10), IN `p_tipo_id` BIGINT, IN `p_descripcion` VARCHAR(100), IN `p_marca_id` BIGINT, IN `p_modelo_id` BIGINT, IN `p_serie_medida` VARCHAR(100), IN `p_estado_id` BIGINT, IN `p_otras_especificaciones` VARCHAR(100), IN `p_user_id` BIGINT)   BEGIN
    UPDATE bienes
    SET sala_id = p_sala_id,
        grupo_id = p_grupo_id,
        cbi = UPPER(TRIM(p_cbi)),
        tipo_id = p_tipo_id,
        descripcion = UPPER(TRIM(p_descripcion)),
        marca_id = p_marca_id,
        modelo_id = p_modelo_id,
        serie_medida = UPPER(TRIM(p_serie_medida)),
        estado_id = p_estado_id,
        otras_especificaciones = UPPER(TRIM(p_otras_especificaciones)),
        updated_by = p_user_id,
        updated_at = NOW()
    WHERE id = p_id AND deleted_at IS NULL;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_estado` (IN `p_id` BIGINT, IN `p_nombre` VARCHAR(60), IN `p_user_id` BIGINT)   BEGIN
    UPDATE estados 
    SET nombre = UPPER(TRIM(p_nombre)), updated_by = p_user_id, updated_at = NOW()
    WHERE id = p_id AND deleted_at IS NULL;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_grupo` (IN `p_id` BIGINT, IN `p_nombre` VARCHAR(60), IN `p_programa_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    UPDATE grupos 
    SET nombre = UPPER(TRIM(p_nombre)), programa_estudio_id = p_programa_id, updated_by = p_user_id, updated_at = NOW()
    WHERE id = p_id AND deleted_at IS NULL;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_marca` (IN `p_id` BIGINT, IN `p_nombre` VARCHAR(60), IN `p_programa_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    UPDATE marcas 
    SET nombre = UPPER(TRIM(p_nombre)), programa_estudio_id = p_programa_id, updated_by = p_user_id, updated_at = NOW()
    WHERE id = p_id AND deleted_at IS NULL;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_modelo` (IN `p_id` BIGINT, IN `p_nombre` VARCHAR(60), IN `p_programa_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    UPDATE modelos 
    SET nombre = UPPER(TRIM(p_nombre)), programa_estudio_id = p_programa_id, updated_by = p_user_id, updated_at = NOW()
    WHERE id = p_id AND deleted_at IS NULL;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_sala` (IN `p_id` BIGINT, IN `p_nombre` VARCHAR(60), IN `p_observacion` VARCHAR(200), IN `p_programa_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    UPDATE salas 
    SET nombre = UPPER(TRIM(p_nombre)),
        observacion = p_observacion,
        programa_estudio_id = p_programa_id,
        updated_by = p_user_id,
        updated_at = NOW()
    WHERE id = p_id AND deleted_at IS NULL;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_tipo` (IN `p_id` BIGINT, IN `p_nombre` VARCHAR(60), IN `p_programa_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    UPDATE tipos 
    SET nombre = UPPER(TRIM(p_nombre)), programa_estudio_id = p_programa_id, updated_by = p_user_id, updated_at = NOW()
    WHERE id = p_id AND deleted_at IS NULL;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_desactivar_bien` (IN `p_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    UPDATE bienes 
    SET estado_id = 6, -- ID 6 = INACTIVO
        updated_by = p_user_id,
        updated_at = NOW()
    WHERE id = p_id AND deleted_at IS NULL;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_estado` (IN `p_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    UPDATE estados SET deleted_at = NOW(), updated_by = p_user_id WHERE id = p_id;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_grupo` (IN `p_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    UPDATE grupos SET deleted_at = NOW(), updated_by = p_user_id WHERE id = p_id;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_marca` (IN `p_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    UPDATE marcas SET deleted_at = NOW(), updated_by = p_user_id WHERE id = p_id;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_modelo` (IN `p_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    UPDATE modelos SET deleted_at = NOW(), updated_by = p_user_id WHERE id = p_id;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_sala` (IN `p_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    UPDATE salas SET deleted_at = NOW(), updated_by = p_user_id WHERE id = p_id;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_tipo` (IN `p_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    UPDATE tipos SET deleted_at = NOW(), updated_by = p_user_id WHERE id = p_id;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_guardar_bien` (IN `p_sala_id` BIGINT, IN `p_grupo_id` BIGINT, IN `p_cbi` VARCHAR(10), IN `p_tipo_id` BIGINT, IN `p_descripcion` VARCHAR(100), IN `p_marca_id` BIGINT, IN `p_modelo_id` BIGINT, IN `p_serie_medida` VARCHAR(100), IN `p_estado_id` BIGINT, IN `p_otras_especificaciones` VARCHAR(100), IN `p_user_id` BIGINT)   BEGIN
    INSERT INTO bienes (
        sala_id, grupo_id, cbi, tipo_id, descripcion, 
        marca_id, modelo_id, serie_medida, estado_id, 
        otras_especificaciones, created_by, created_at, updated_at
    ) VALUES (
        p_sala_id, p_grupo_id, UPPER(TRIM(p_cbi)), p_tipo_id, UPPER(TRIM(p_descripcion)), 
        p_marca_id, p_modelo_id, UPPER(TRIM(p_serie_medida)), p_estado_id, 
        UPPER(TRIM(p_otras_especificaciones)), p_user_id, NOW(), NOW()
    );
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_guardar_estado` (IN `p_nombre` VARCHAR(60), IN `p_user_id` BIGINT)   BEGIN
    INSERT INTO estados (nombre, created_by, created_at, updated_at)
    VALUES (UPPER(TRIM(p_nombre)), p_user_id, NOW(), NOW());
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_guardar_grupo` (IN `p_nombre` VARCHAR(60), IN `p_programa_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    INSERT INTO grupos (nombre, programa_estudio_id, created_by, created_at, updated_at)
    VALUES (UPPER(TRIM(p_nombre)), p_programa_id, p_user_id, NOW(), NOW());
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_guardar_marca` (IN `p_nombre` VARCHAR(60), IN `p_programa_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    INSERT INTO marcas (nombre, programa_estudio_id, created_by, created_at, updated_at)
    VALUES (UPPER(TRIM(p_nombre)), p_programa_id, p_user_id, NOW(), NOW());
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_guardar_modelo` (IN `p_nombre` VARCHAR(60), IN `p_programa_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    INSERT INTO modelos (nombre, programa_estudio_id, created_by, created_at, updated_at)
    VALUES (UPPER(TRIM(p_nombre)), p_programa_id, p_user_id, NOW(), NOW());
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_guardar_sala` (IN `p_nombre` VARCHAR(60), IN `p_observacion` VARCHAR(200), IN `p_programa_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    INSERT INTO salas (nombre, observacion, programa_estudio_id, created_by, created_at, updated_at)
    VALUES (UPPER(TRIM(p_nombre)), p_observacion, p_programa_id, p_user_id, NOW(), NOW());
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_guardar_tipo` (IN `p_nombre` VARCHAR(60), IN `p_programa_id` BIGINT, IN `p_user_id` BIGINT)   BEGIN
    INSERT INTO tipos (nombre, programa_estudio_id, created_by, created_at, updated_at)
    VALUES (UPPER(TRIM(p_nombre)), p_programa_id, p_user_id, NOW(), NOW());
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_guardar_usuario` (IN `p_username` VARCHAR(100), IN `p_password` VARCHAR(255), IN `p_tipo_usuario` VARCHAR(20), IN `p_institucion_id` BIGINT, IN `p_programa_estudio_id` BIGINT, IN `p_created_by` BIGINT)   BEGIN
    DECLARE v_usuario_id BIGINT;

    -- Registrar usuario con su institucion asignada
    INSERT INTO usuarios (username, password, tipo_usuario, institucion_id, activo, created_by, created_at, updated_at)
    VALUES (p_username, p_password, p_tipo_usuario, p_institucion_id, 1, p_created_by, NOW(), NOW());

    SET v_usuario_id = LAST_INSERT_ID();

    -- Registrar el programa de estudio de esa institucion
    IF p_programa_estudio_id IS NOT NULL THEN
        INSERT INTO usuario_programa_estudio (usuario_id, programa_estudio_id, acceso, created_by, created_at, updated_at)
        VALUES (v_usuario_id, p_programa_estudio_id, 1, p_created_by, NOW(), NOW());
    END IF;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_listar_bienes` (IN `p_programa_estudio_id` BIGINT, IN `p_institucion_id` BIGINT, IN `p_es_superadmin` TINYINT)   BEGIN
    SELECT 
        b.id,
        b.cbi,
        b.descripcion,
        b.serie_medida,
        b.otras_especificaciones,
        b.sala_id,
        s.nombre AS sala_nombre,
        s.programa_estudio_id,
        pe.nombre AS programa_estudio_nombre,
        i.nombre AS institucion_nombre,
        b.grupo_id,
        g.nombre AS grupo_nombre,
        b.tipo_id,
        t.nombre AS tipo_nombre,
        b.marca_id,
        m.nombre AS marca_nombre,
        b.modelo_id,
        mo.nombre AS modelo_nombre,
        b.estado_id,
        e.nombre AS estado_nombre,
        b.created_at,
        b.updated_at
    FROM bienes b
    INNER JOIN salas s ON b.sala_id = s.id
    INNER JOIN programas_estudio pe ON s.programa_estudio_id = pe.id
    INNER JOIN instituciones i ON pe.institucion_id = i.id
    INNER JOIN grupos g ON b.grupo_id = g.id
    INNER JOIN tipos t ON b.tipo_id = t.id
    INNER JOIN estados e ON b.estado_id = e.id
    LEFT JOIN marcas m ON b.marca_id = m.id
    LEFT JOIN modelos mo ON b.modelo_id = mo.id
    WHERE b.deleted_at IS NULL
      AND (
          -- Si es superadmin global ve todo; si filtró institución ve esa institución; si es usuario normal ve solo su programa
          (p_es_superadmin = 1 AND (p_institucion_id IS NULL OR pe.institucion_id = p_institucion_id))
          OR (p_es_superadmin = 0 AND s.programa_estudio_id = p_programa_estudio_id)
      )
    ORDER BY b.id DESC;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_listar_estados` ()   BEGIN
    SELECT id, nombre FROM estados WHERE deleted_at IS NULL ORDER BY nombre ASC;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_listar_grupos` (IN `p_programa_estudio_id` BIGINT, IN `p_es_superadmin` TINYINT)   BEGIN
    IF p_es_superadmin = 1 THEN
        SELECT 
            g.id,
            g.nombre,
            g.programa_estudio_id,
            pe.nombre AS programa_estudio,
            pe.nombre AS programa_estudio_nombre,
            g.created_at,
            g.updated_at,
            DATE_FORMAT(g.created_at, '%d/%m/%Y %H:%i') AS fecha_creacion,
            DATE_FORMAT(g.updated_at, '%d/%m/%Y %H:%i') AS fecha_modificacion
        FROM grupos g
        INNER JOIN programas_estudio pe ON g.programa_estudio_id = pe.id
        WHERE g.deleted_at IS NULL
        ORDER BY g.nombre ASC;
    ELSE
        SELECT 
            g.id,
            g.nombre,
            g.programa_estudio_id,
            pe.nombre AS programa_estudio,
            pe.nombre AS programa_estudio_nombre,
            g.created_at,
            g.updated_at,
            DATE_FORMAT(g.created_at, '%d/%m/%Y %H:%i') AS fecha_creacion,
            DATE_FORMAT(g.updated_at, '%d/%m/%Y %H:%i') AS fecha_modificacion
        FROM grupos g
        INNER JOIN programas_estudio pe ON g.programa_estudio_id = pe.id
        WHERE g.programa_estudio_id = p_programa_estudio_id
          AND g.deleted_at IS NULL
        ORDER BY g.nombre ASC;
    END IF;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_listar_marcas` (IN `p_programa_id` BIGINT)   BEGIN
    SELECT m.*, pe.nombre AS programa_estudio_nombre
    FROM marcas m
    LEFT JOIN programas_estudio pe ON pe.id = m.programa_estudio_id
    WHERE m.deleted_at IS NULL
      AND (p_programa_id IS NULL OR m.programa_estudio_id = p_programa_id)
    ORDER BY m.nombre ASC;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_listar_modelos` (IN `p_programa_id` BIGINT)   BEGIN
    SELECT mo.*, pe.nombre AS programa_estudio_nombre
    FROM modelos mo
    LEFT JOIN programas_estudio pe ON pe.id = mo.programa_estudio_id
    WHERE mo.deleted_at IS NULL
      AND (p_programa_id IS NULL OR mo.programa_estudio_id = p_programa_id)
    ORDER BY mo.nombre ASC;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_listar_salas` (IN `p_programa_id` BIGINT)   BEGIN
    SELECT s.*, pe.nombre AS programa_estudio_nombre
    FROM salas s
    LEFT JOIN programas_estudio pe ON pe.id = s.programa_estudio_id
    WHERE s.deleted_at IS NULL
      AND (p_programa_id IS NULL OR s.programa_estudio_id = p_programa_id)
    ORDER BY s.nombre ASC;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_listar_tipos` (IN `p_programa_id` BIGINT)   BEGIN
    SELECT t.*, pe.nombre AS programa_estudio_nombre
    FROM tipos t
    LEFT JOIN programas_estudio pe ON pe.id = t.programa_estudio_id
    WHERE t.deleted_at IS NULL
      AND (p_programa_id IS NULL OR t.programa_estudio_id = p_programa_id)
    ORDER BY t.nombre ASC;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `bienes`
--

CREATE TABLE `bienes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sala_id` bigint(20) UNSIGNED NOT NULL,
  `grupo_id` bigint(20) UNSIGNED NOT NULL,
  `cbi` varchar(10) NOT NULL,
  `codigo_patrimonial` varchar(30) DEFAULT NULL,
  `tipo_id` bigint(20) UNSIGNED NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `marca_id` bigint(20) UNSIGNED DEFAULT NULL,
  `modelo_id` bigint(20) UNSIGNED DEFAULT NULL,
  `serie_medida` varchar(100) DEFAULT NULL,
  `estado_id` bigint(20) UNSIGNED NOT NULL,
  `otras_especificaciones` varchar(100) DEFAULT NULL,
  `prestado` tinyint(1) NOT NULL DEFAULT 0,
  `prestado_por` varchar(100) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `bienes`
--

INSERT INTO `bienes` (`id`, `sala_id`, `grupo_id`, `cbi`, `codigo_patrimonial`, `tipo_id`, `descripcion`, `marca_id`, `modelo_id`, `serie_medida`, `estado_id`, `otras_especificaciones`, `prestado`, `prestado_por`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 115, 130, '266474', '53772', 115, 'CASE', 74, 266, 'MXL80215S2', 2, 'INTEL CORE I7-7700 @ 3.60GHZ | 16 GB RAM (2X8GB DDR4 @ 2400MHZ) | HDD 1 TB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(2, 115, 130, '266428', '53709', 115, 'MONITOR', 74, 267, 'CNK75019PK/23.8\"', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(3, 115, 130, '266471', '53742', 115, 'TECLADO', 74, 268, 'BEXLOALA971UY', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(4, 115, 130, 'SCED4E1847', NULL, 115, 'MOUSE', 74, 269, 'FCMHHOAKZA1ITF', 2, 'OPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(5, 115, 131, '266519', '53820', 115, 'MODULO COMP.', NULL, NULL, '1.20X0.71X0.71 ALTO(PARA 2 PC)', 3, 'MADERA/MELAMINA', 0, NULL, 14, 14, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(6, 115, 131, '266475', '53773', 115, 'CASE', 74, 266, 'MXL8021076', 2, 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(7, 115, 131, '709890', NULL, 115, 'MONITOR', 74, 270, 'CNC8170RTY', 2, 'PANTALLA LED 20.7\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(8, 115, 131, '705708', NULL, 115, 'TECLADO', 74, 271, NULL, 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(9, 115, 131, 'SC8C44F8BF', NULL, 115, 'MOUSE', 74, 272, NULL, 2, 'OPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(10, 115, 132, '266476', '53775', 115, 'CASE', 74, 266, 'MXL8020YK8', 2, 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(11, 115, 132, '266434', '53730', 115, 'MONITOR', 74, 267, 'CNK75019PD', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(12, 115, 132, '266462', '53754', 115, 'TECLADO', 74, 273, 'BEXJL0BV8993XR', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(13, 115, 132, 'SCA0596E9E', NULL, 115, 'MOUSE', 74, 272, 'FCMHHA0A67991G9', 2, 'OPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(14, 115, 133, '266520', '53821', 115, 'MODULO COMP.', NULL, NULL, '1.23X0.60 X0.75ALTO(PARA 2 PC)', 3, 'MADERA/MELAMINA', 0, NULL, 14, 14, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(15, 115, 133, '266477', '53774', 115, 'CASE', 74, 266, 'MXL802161H', 2, 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(16, 115, 133, '266315', '09401', 115, 'MONITOR', 74, 274, '3CQ5353CJZ', 2, 'PANTALLA LED 23.6\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(17, 115, 133, '266459', '53738', 115, 'TECLADO', 74, 273, 'BEXJL0BV8993TA', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(18, 115, 133, 'SC296B635D', NULL, 115, 'MOUSE', 74, 272, 'FCMHH0AKZA1J69', 2, 'OPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(19, 115, 134, '266478', '53777', 115, 'CASE', 74, 266, 'MXL802164C', 2, 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(20, 115, 134, '266432', '53724', 115, 'MONITOR', 74, 267, 'CNK7241VVX', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(21, 115, 134, '265862', '53402', 115, 'TECLADO', 74, 273, 'BEXJL0B5Y861IJ', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(22, 115, 134, 'SCFBC74D67', NULL, 115, 'MOUSE', 74, 272, 'FCMHHOA199CMR8', 2, 'OPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(23, 115, 135, '266521', '53822', 115, 'MODULO COMP.', NULL, NULL, '1.23X0.60 X0.75ALTO(PARA 2 PC)', 3, 'MADERA/MELAMINA', 0, NULL, 14, 14, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(24, 115, 135, '266479', '53776', 115, 'CASE', 74, 266, 'MXL8020YK3', 2, 'CORE I7-7700 / 24GB RAM / HDD 1TB SEAGATE', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(25, 115, 135, '266443', '53707', 115, 'MONITOR', 74, 267, 'CNK75019P5', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(26, 115, 135, '705722', NULL, 115, 'TECLADO', 74, 273, NULL, 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(27, 115, 135, 'SC455A3FB4', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-LO300-97P-00X1', 2, 'OPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(28, 115, 136, '266486', '53771', 115, 'CASE', 74, 266, 'MXL80215KW', 2, 'CORE I7-7700 / 8GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(29, 115, 136, '266438', '53727', 115, 'MONITOR', 74, 267, 'CNK7241V1Z', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(30, 115, 136, '266455', '53753', 115, 'TECLADO', 74, 273, NULL, 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(31, 115, 136, 'SC158A2F40', NULL, 115, 'MOUSE', 74, 272, NULL, 2, 'OPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(32, 115, 136, '266526', '53812', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA/MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(33, 115, 137, '266487', '53770', 115, 'CASE', 74, 266, 'MXL8021614', 2, 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(34, 115, 137, '266440', '53713', 115, 'MONITOR', 74, 267, 'CNK7241VTN', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(35, 115, 137, '266454', '53752', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BVB993VU', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(36, 115, 137, 'SC20E62400', NULL, 115, 'MOUSE', 74, 272, 'CT: FCMHH0AKZA01SA', 2, 'OPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(37, 115, 137, '265839', '9369', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA/MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(38, 115, 138, '266484', '53782', 115, 'CASE', 74, 266, 'MXL8021613', 2, 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(39, 115, 138, 'SC4A4009EC', NULL, 115, 'MONITOR', 187, 276, 'VK277829', 2, 'PANTALLA LED 19.5\" / VGA / MTM 60DF-AAR1-WW', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(40, 115, 138, '266466', '53759', 115, 'TECLADO', 74, 271, 'CT: BEXJL0ALA9722H', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(41, 115, 138, 'SCED0BE64E', NULL, 115, 'MOUSE', 74, 272, NULL, 2, 'OPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(42, 115, 138, '266527', '53813', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA/MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(43, 115, 139, '266485', '53783', 115, 'CASE', 74, 266, 'MXL802105P', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(44, 115, 139, '266419', '53735', 115, 'MONITOR', 74, 267, 'CNK7501N2G', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(45, 115, 139, '266458', '53739', 115, 'TECLADO', 74, 273, 'BEXJL0BVB993T3', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(46, 115, 139, 'SCE92AD679', NULL, 115, 'MOUSE', 74, 272, 'FCMHHOAKZA0IK5', 2, 'OPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(47, 115, 139, '265835', '09373', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA/MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(48, 115, 140, '266482', '53781', 115, 'CASE', 74, 266, 'MXL80210CH', 2, 'CORE I7-7700 / 16GB RAM / HDD 1TB SEAGATE', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(49, 115, 140, '266441', '53712', 115, 'MONITOR', 74, 267, 'CNK7150R2M', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(50, 115, 140, 'SC6C5B6E2B', NULL, 115, 'TECLADO', 74, 273, 'BEXJLOBSYB44BK', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(51, 115, 140, 'SC1E6729C7', NULL, 115, 'MOUSE', 74, 272, 'FCMHHOA6799I8Z', 2, 'OPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(52, 115, 140, '265837', '09371', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA/MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(53, 115, 141, '266483', '53780', 115, 'CASE', 74, 266, 'MXL80215PL', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(54, 115, 141, '266423', '53721', 115, 'MONITOR', 74, 267, 'CNK75019PN', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(55, 115, 141, '266468', '53757', 115, 'TECLADO', 74, 271, 'BEXJLOALA971T', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(56, 115, 141, 'SC4CB50CEB', NULL, 115, 'MOUSE', 74, 272, 'FCMHHOAKZA00N6', 2, 'OPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(57, 115, 141, '266534', '53805', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA/MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(58, 115, 142, '266501', '53794', 115, 'CASE', 74, 266, 'MXL802162F', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(59, 115, 142, '266424', '53717', 115, 'MONITOR', 74, 267, 'CNK7501N2V', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(60, 115, 142, '266453', '53746', 115, 'TECLADO', 74, 273, 'BEXJL0BV8993W6', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(61, 115, 142, 'SC872FAD40', NULL, 115, 'MOUSE', 74, 272, 'FCMHHOAKZA0375', 2, 'OPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(62, 115, 143, '265849', '09335', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA/MELAMINA', 0, NULL, 14, 14, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(63, 115, 143, '266500', '53795', 115, 'CASE', 74, 266, 'MXL80210C8', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(64, 115, 143, '266421', '53732', 115, 'MONITOR', 74, 267, 'CNK7501N1V', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(65, 115, 143, '266449', '53764', 115, 'TECLADO', 74, 273, 'BEXJL0BV8993SZ', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(66, 115, 143, 'SC887069F0', NULL, 115, 'MOUSE', 74, 272, 'FCMHHOAKZA032V', 2, 'OPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(67, 115, 144, '266488', '53769', 115, 'CASE', 74, 266, 'MXL802161J', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(68, 115, 144, '266430', '53714', 115, 'MONITOR', 74, 267, 'CNK75019PP', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(69, 115, 144, '705674', NULL, 115, 'TECLADO', 74, 273, 'CT: BEXJL0B5YB448U', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(70, 115, 144, 'SCBB03E19E', NULL, 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZ924Z3', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(71, 115, 144, '266540', '53797', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(72, 115, 145, '266481', '53779', 115, 'CASE', 74, 266, 'MXL80215LF', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(73, 115, 145, '266425', '53716', 115, 'MONITOR', 74, 267, 'CNK7501N2Q', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(74, 115, 145, '266467', '53758', 115, 'TECLADO', 74, 271, 'CT: BEXJL0ALA970TU', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(75, 115, 145, 'SCA48FA245', NULL, 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZA00M3', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(76, 115, 145, '266535', '53810', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(77, 115, 146, '266490', '53784', 115, 'CASE', 74, 266, 'MXL80215QJ', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(78, 115, 146, '266431', '53715', 115, 'MONITOR', 74, 267, 'CNK7501N2K', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(79, 115, 146, '266448', '53765', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BVB9942N', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(80, 115, 146, 'SC6468578B', NULL, 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZA1IS5', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(81, 115, 146, '266544', '53799', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(82, 115, 147, '266491', '53785', 115, 'CASE', 74, 266, 'MXL80215R3', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(83, 115, 147, '266422', '53723', 115, 'MONITOR', 74, 267, 'CNK7501N2Z', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(84, 115, 147, '266444', '53749', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV89940R', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(85, 115, 147, 'SC4306C3F1', NULL, 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZA0GGD', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(86, 115, 147, '266541', '53802', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(87, 115, 151, '266492', '53787', 115, 'CASE', 74, 266, 'MXL8020Y5J', 2, 'CORE I7-7700 / 16GB RAM / HDD 1TB WD BLUE', 0, NULL, 14, 14, '2026-12-09 03:00:10', '2026-12-09 03:00:11', NULL),
(88, 115, 148, '265860', '53705', 115, 'MONITOR', 74, 267, 'CNK71405NB', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(89, 115, 148, '266446', '53748', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV899425', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(90, 115, 148, 'SCFAE86118', NULL, 115, 'MOUSE', 74, 272, NULL, 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(91, 115, 148, '266531', '53807', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(92, 115, 149, '266493', '53786', 115, 'CASE', 74, 266, 'MXL8021098', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:10', '2026-12-09 03:00:10', NULL),
(93, 115, 149, '266433', '53725', 115, 'MONITOR', 74, 267, 'CNK7241VTW', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(94, 115, 149, '266447', '53750', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV89942K', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(95, 115, 149, 'SCBA5E4DAC', NULL, 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZA1J4U', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(96, 115, 149, '266533', '53806', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(97, 115, 150, '266480', '53778', 115, 'CASE', 74, 266, 'MXL80215NY', 2, 'CORE I7-7700 / 8GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(98, 115, 150, '266418', '53734', 115, 'MONITOR', 74, 267, 'CNK75019P5', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(99, 115, 150, '266460', '53745', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV8993TE', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(100, 115, 150, 'SC9E9BD270', NULL, 115, 'MOUSE', 74, 272, 'CT: FCMHHOA679916Z', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(101, 115, 150, '266522', NULL, 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(102, 115, 151, '266416', '53718', 115, 'MONITOR', 74, 267, 'CNK7501N1F', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(103, 115, 151, '266465', '53760', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BCP977YY', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(104, 115, 151, 'SCF20C0B24', NULL, 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZA1J41', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(105, 115, 151, '266543', '53798', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(106, 115, 152, '266489', '53768', 115, 'CASE', 74, 266, 'MXL8021057', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(107, 115, 152, '266420', '53733', 115, 'MONITOR', 74, 267, 'CNK7501N11', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(108, 115, 152, '266456', '53763', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV8933SX', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(109, 115, 152, 'SC4E6841FB', NULL, 115, 'MOUSE', 74, 272, 'CT: FCMHHOA6799182', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(110, 115, 152, '266528', NULL, 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(111, 115, 153, '266494', '53789', 115, 'CASE', 74, 266, 'MXL8021620', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(112, 115, 153, '266435', '53731', 115, 'MONITOR', 74, 267, 'CNK7501N18', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(113, 115, 153, '266464', '53761', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV8993LG', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(114, 115, 153, 'SC810086D1', NULL, 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZA11UR', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(115, 115, 153, '266529', '53815', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(116, 115, 154, '266498', '53793', 115, 'CASE', 74, 266, 'MXL802163D', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(117, 115, 154, '266439', '53726', 115, 'MONITOR', 74, 267, 'CNK7241VVM', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(118, 115, 154, '266461', '53744', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV8993SV', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(119, 115, 154, 'SC62C2A8A9', NULL, 115, 'MOUSE', 74, 272, NULL, 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(120, 115, 154, '266536', '53811', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(121, 115, 155, '266499', '53792', 115, 'CASE', 74, 266, 'MXL802109L', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(122, 115, 155, '266437', '53728', 115, 'MONITOR', 74, 267, 'CNK75019PB', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(123, 115, 155, '266457', '53762', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV8993ZZ', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(124, 115, 155, 'SC8139D73B', NULL, 115, 'MOUSE', 74, 272, 'CT: FCMHHOA6799188', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(125, 115, 155, '266538', '53803', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(126, 115, 156, '266502', '53767', 115, 'CASE', 74, 266, 'MXL8020YLG', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(127, 115, 156, 'SC84FAA1BF', NULL, 115, 'MONITOR', 187, 277, 'V124803', 2, 'LCD LED', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(128, 115, 156, '266451', '53740', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV8993ND', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(129, 115, 156, 'SC23E747E4', NULL, 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZA1J6F', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(130, 115, 156, '266539', '53796', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(131, 115, 157, '266503', '53766', 115, 'CASE', 74, 266, 'MXL802163Y', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(132, 115, 157, '266155', '16863', 115, 'MONITOR', 74, 267, 'CNK7190YGK', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(133, 115, 157, '705716', NULL, 115, 'TECLADO', 74, 278, 'CN-0C639N-71616-488-082R-A00', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(134, 115, 157, 'SCBA6F8EE4', NULL, 115, 'MOUSE', 74, 272, 'CT: FCMHH0CQW9LABP', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(135, 115, 157, '266545', '53800', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(136, 115, 158, '266497', '53791', 115, 'CASE', 74, 266, 'MXL80210BL', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(137, 115, 158, '266417', '53719', 115, 'MONITOR', 74, 267, 'CNK75019PW', 2, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(138, 115, 158, '266445', '53751', 115, 'TECLADO', 74, 271, 'CT: BEXJL0BV89940B', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(139, 115, 158, 'SC74855889', NULL, 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZA0OLP', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(140, 115, 158, '266542', '57042', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(141, 115, 159, '266496', '53790', 115, 'CASE', 74, 266, 'MXL80215LC', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(142, 115, 159, 'SC0D42E50C', NULL, 115, 'MONITOR', 74, 270, 'CNC8222CGV', 2, 'PANTALLA LED 20.7\"', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(143, 115, 159, '266463', '53755', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV8993ZO', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(144, 115, 159, 'SC81C3687F', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-LQ300-970-01TP', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(145, 115, 159, '266537', '53804', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(146, 115, 128, '266590', NULL, 115, 'PIZARRA ACRILICA', NULL, NULL, '2.40MTX1.20MT X 0.3CM ALTO', 3, 'MARCO DE ALUMINIO BLANCO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(147, 115, 128, '266584', NULL, 115, 'EQUIPO DE SONIDO', 188, 279, 'MHC-GT22', 3, 'NEGRO / CON USB Y CD CON 3 PARLANTES', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(148, 115, 128, '267782', NULL, 115, 'EXTINTOR', NULL, NULL, 'S/M', 3, '6 KG', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(149, 115, 128, '266595', NULL, 115, 'SWITCH', 189, 280, NULL, 2, '24 PUERTOS', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(150, 115, 128, '266596', NULL, 115, 'SWITCH', 190, 281, 'F38G386000129', 2, '24 PUERTOS + 2', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(151, 115, 128, 'SCD534B51F', NULL, 115, 'PATCH PANEL', 191, NULL, 'S/M', 3, 'DE 48 SALIDAS', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(152, 115, 128, '266597', NULL, 115, 'GABINETE DE METAL', 192, NULL, '1.80MT X 1.10MT X 0.45CM FONDO', 3, 'BEIGE / GRIS CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(153, 115, 128, '267826', NULL, 115, 'ESCRITORIO  DE MADERA', NULL, NULL, '1MT X 0.50CM X 0.75 ALTO', 2, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(154, 115, 128, '265815', NULL, 115, 'SILLA METALICA TAPIZADA', NULL, NULL, 'SILLA DOCENTE', 3, 'NEGRO / TAPIZADO DAÑADO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(155, 115, 128, '266586', NULL, 115, 'LUZ DE EMERGENCIA', 193, 282, 'S/M', 4, 'BEIGE / BLANCO INOPERATIVO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(156, 115, 128, '266589', NULL, 115, 'VENTILADOR ELECTRICO AEREO', 194, NULL, 'S/M', 3, 'BLANCO / METALICO. 3 PALETAS', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(157, 115, 128, '401603', NULL, 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220123', 3, 'COLOR GRIS DE 8 TOMAS DE SALIDA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(158, 115, 128, '401572', NULL, 115, 'ESTABILIZADOR', 196, 283, 'ENPCG1200II0606220140', 3, 'COLOR NEGRO DE 8 TOMAS DE SALIDA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(159, 115, 128, '401474', NULL, 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220310', 3, 'COLOR GRIS DE 8 TOMAS DE SALIDA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(160, 115, 128, '401565', NULL, 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220284', 3, 'COLOR GRIS DE 8 TOMAS DE SALIDA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(161, 105, 128, '266511', '462252151750', 115, 'ESTABILIZADOR', 197, NULL, 'NO VISIBLE', 3, '8 TOMAS', 0, NULL, 14, 14, '2026-12-09 03:00:11', '2026-12-09 03:00:14', NULL),
(162, 115, 128, '266514', NULL, 115, 'ESTABILIZADOR', 196, 284, '11312696702', 3, 'COLOR NEGRO DE 8 TOMAS DE SALIDA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(163, 105, 128, '266381', '462252150331', 115, 'ESTABILIZADOR', 196, 284, 'NO VISIBLE', 4, '8 TOMAS', 0, NULL, 14, 14, '2026-12-09 03:00:11', '2026-12-09 03:00:14', NULL),
(164, 115, 128, '266379', NULL, 115, 'ESTABILIZADOR', 197, NULL, NULL, 3, 'COLOR NEGRO DE 8 TOMAS DE SALIDA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(165, 115, 128, '266508', NULL, 115, 'ESTABILIZADOR', 198, 285, '08423802001623FNR', 3, 'COLOR NEGRO DE 8 TOMAS DE SALIDA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(166, 115, 128, '401415', NULL, 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220251', 3, 'COLOR GRIS DE 8 TOMAS DE SALIDA', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(167, 115, 128, '266554', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(168, 115, 128, '266556', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(169, 115, 128, '266547', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(170, 115, 128, '266570', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(171, 115, 128, '266388', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(172, 115, 128, '264961', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(173, 115, 128, '264980', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(174, 115, 128, '266558', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(175, 115, 128, '266555', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(176, 115, 128, '265813', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(177, 115, 128, '265806', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(178, 115, 128, '266546', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(179, 115, 128, '266400', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(180, 115, 128, '266562', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(181, 115, 128, '266565', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(182, 115, 128, '264024', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(183, 115, 128, '266549', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(184, 115, 128, '266394', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(185, 115, 128, '266566', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(186, 115, 128, '265149', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(187, 115, 128, '265146', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(188, 115, 128, '266209', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(189, 115, 128, '264028', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(190, 115, 128, 'SC607942CF', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43917 MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(191, 115, 128, '266389', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(192, 115, 128, '266398', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(193, 115, 128, '261648', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(194, 115, 128, '266552', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(195, 115, 128, '265159', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:11', '2026-12-09 03:00:11', NULL),
(196, 115, 128, '266560', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(197, 115, 128, '266567', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(198, 115, 128, '264525', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'NEGRO / GRIS OSCURO', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(199, 115, 128, '305958', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(200, 115, 128, '264878', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(201, 115, 128, '265803', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(202, 115, 128, '266572', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(203, 115, 128, '266384', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(204, 115, 128, '265809', NULL, 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(205, 115, 128, '265822', NULL, 115, 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'MADERA MARRÓN / CON COMPARTIMIENTOS', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(206, 115, 128, '265836', NULL, 115, 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'MADERA MARRÓN / CON COMPARTIMIENTOS', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(207, 115, 128, '265831', NULL, 115, 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'MADERA MARRÓN / CON COMPARTIMIENTOS', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(208, 115, 128, '265830', NULL, 115, 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'MADERA MARRÓN / CON COMPARTIMIENTOS', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(209, 115, 128, '265823', NULL, 115, 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'MADERA MARRÓN / CON COMPARTIMIENTOS', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(210, 116, 130, '299584', '73407', 115, 'CPU', 31, 51, 'B6CHSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(211, 116, 130, '263072', '73324', 115, 'MONITOR', 74, 267, 'CNK75019PW', 1, 'PANTALLA LED 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(212, 116, 130, '299585', '73408', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-97R-00DK-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(213, 116, 130, 'SC0B9AC5D2', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-LO300-970-044G', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(214, 116, 130, '265829', '55081', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO PARA 1 PC', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(215, 116, 131, '299582', '73409', 115, 'CPU', 31, 51, 'B5KGSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(216, 116, 131, '299292', '73433', 115, 'MONITOR', 74, 287, '1CR9330K01', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(217, 116, 131, '299583', '64317', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-97R-00DK-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(218, 116, 131, 'SCFFE3369A', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-LO300-970-037F', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(219, 116, 131, '265827', '55079', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(220, 117, 132, '299580', '73411', 115, 'CPU', 74, 300, '2UA7471Z1J', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 14, 14, '2026-12-09 03:00:12', '2026-12-09 03:00:13', NULL),
(221, 117, 132, '299291', '73434', 115, 'MONITOR', 74, 301, 'CNK73317JT', 2, 'PANTALLA LCD 24\"', 0, NULL, 14, 14, '2026-12-09 03:00:12', '2026-12-09 03:00:13', NULL),
(222, 117, 132, '299581', '74442', 115, 'TECLADO', 74, 302, 'BEXJLOALA97172', 2, 'CONEXIÓN USB', 0, NULL, 14, 14, '2026-12-09 03:00:12', '2026-12-09 03:00:13', NULL),
(223, 116, 132, 'SC3AA06B32', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-970-02SU', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(224, 116, 132, '265825', '55076', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(225, 116, 133, '299558', '73395', 115, 'CPU', 31, 51, 'B68HSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(226, 116, 133, '299281', '73429', 115, 'MONITOR', 74, 287, '1CR9330KD8', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(227, 116, 133, '299561', '73398', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-999-14K9-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(228, 116, 133, 'SCBB7E8D5B', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-97N-01R5', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(229, 116, 133, '265824', '55077', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(230, 116, 134, '299560', '73397', 115, 'CPU', 31, 51, 'B58MSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(231, 116, 134, '299299', '9398', 115, 'MONITOR', 74, 287, '1CR9330JY3', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(232, 116, 134, '299593', '68490', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-999-1512-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(233, 116, 134, 'SC1FBA2768', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-LO300-98A-0RTJ', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(234, 116, 134, '705703', NULL, 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(235, 116, 135, '299568', '73377', 115, 'CPU', 31, 51, 'B6HLSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(236, 116, 135, '299285', '73442', 115, 'MONITOR', 74, 287, '1CR9330KPF', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(237, 116, 135, '299579', '73414', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-LO300-94Q-03NF-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(238, 116, 135, 'SCE6CA8311', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-LO300-97P-0NTO', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(239, 116, 135, '265848', '74457', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(240, 116, 136, '299614', '73415', 115, 'CPU', 31, 51, 'B5MMSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(241, 116, 136, '299296', '73426', 115, 'MONITOR', 74, 287, '1CR9330JZ4', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(242, 116, 136, '299615', '39688', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-94Q-00IS-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(243, 116, 136, 'SCA8FDFC45', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-LO300-970-04VL', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(244, 116, 136, '265820', '55085', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(245, 116, 137, '299616', '73417', 115, 'CPU', 31, 51, 'B6QMSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(246, 116, 137, '299298', '73354', 115, 'MONITOR', 74, 287, '1CR9330JYF', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(247, 116, 137, '266452', '58119', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV8993OI', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(248, 116, 137, 'SCFB981406', NULL, 115, 'MOUSE', 74, 288, 'CT: FCMHH0C9295DQD', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(249, 116, 137, '265821', '55084', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(250, 116, 138, '299574', '9424', 115, 'CPU', 31, 51, 'B59KSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(251, 116, 138, '299287', '9416', 115, 'MONITOR', 74, 287, '1CR9330JY7', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(252, 116, 138, '299575', '33660', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-999-15BJ-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(253, 116, 138, 'SCF7425DD0', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-98A-0S9N', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(254, 116, 138, '265819', '9392', 115, 'MODULO COMP', NULL, NULL, '79 CM X 95 CM X 50 CM ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(255, 116, 139, '299570', '73387', 115, 'CPU', 31, 51, 'B68DSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(256, 116, 139, '705668', NULL, 115, 'MONITOR', 187, 289, 'SVK276722', 1, 'PANTALLA LED', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(257, 116, 139, '299571', '73391', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-94Q-004D-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(258, 116, 139, 'SCB9CFA070', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-97P-0NT8', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(259, 116, 139, '266525', '77037', 115, 'MODULO COMP', NULL, NULL, '79 CM X 95 CM X 50 CM ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(260, 116, 140, '299572', '73386', 115, 'CPU', 31, 51, 'B5PGSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(261, 116, 140, '299293', '73432', 115, 'MONITOR', 74, 287, '1CR9330LBK', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(262, 116, 140, '299573', '73389', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-94Q-001P-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(263, 116, 140, 'SCB9579C53', NULL, 115, 'MOUSE', 74, 288, 'CT: FCMHH0COW9L2YG', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(264, 116, 140, '266530', '77042', 115, 'MODULO COMP', NULL, NULL, '79 CM X 95 CM X 50 CM ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(265, 116, 141, '299578', '73413', 115, 'CPU', 31, 51, 'B67JSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(266, 116, 141, '299290', '73435', 115, 'MONITOR', 74, 287, '1CR9330K6F', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(267, 116, 141, '299559', '63870', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-999-15HY-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(268, 116, 141, 'SC5C57648E', NULL, 115, 'MOUSE', 199, 290, 'X821908-017', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(269, 116, 141, '266532', '77043', 115, 'MODULO COMP', NULL, NULL, '79 CM X 95 CM X 50 CM ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(270, 116, 142, '299576', '73388', 115, 'CPU', 31, 51, 'B5GPSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(271, 116, 142, '299289', '73438', 115, 'MONITOR', 74, 287, '1CR9330KC8', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(272, 116, 142, '299567', '73404', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-985-05U7-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(273, 116, 142, 'SC37658EE4', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-970-02IX', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(274, 116, 142, '265816', '74451', 115, 'MODULO COMP', NULL, NULL, '80 CM X 42 CM X 77 CM ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(275, 116, 143, '299592', '73419', 115, 'CPU', 31, 51, 'B6CHSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(276, 116, 143, '299294', '73428', 115, 'MONITOR', 74, 287, '1CR9330JYZ', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(277, 116, 143, '299587', '63861', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-94Q-00IU-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL);
INSERT INTO `bienes` (`id`, `sala_id`, `grupo_id`, `cbi`, `codigo_patrimonial`, `tipo_id`, `descripcion`, `marca_id`, `modelo_id`, `serie_medida`, `estado_id`, `otras_especificaciones`, `prestado`, `prestado_por`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(278, 116, 143, 'SC2AEA5177', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-970-0139', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(279, 116, 143, '265817', '74452', 115, 'MODULO COMP', NULL, NULL, '80 CM X 42 CM X 77 CM ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(280, 116, 144, '299588', '73421', 115, 'CPU', 31, 51, 'B6TJSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(281, 116, 144, '299295', '73427', 115, 'MONITOR', 74, 287, '1CR9330K79', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(282, 116, 144, '299589', '68496', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-94Q-00HV-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(283, 116, 144, 'SC5DA3F3BE', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-970-04VT', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(284, 116, 144, '265826', '74443', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(285, 116, 145, '299590', '73423', 115, 'CPU', 31, 51, 'B6SHSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(286, 116, 145, '299280', '73430', 115, 'MONITOR', 74, 287, '1CR9330KN2', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(287, 116, 145, '299617', '73418', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-97R-02UO-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(288, 116, 145, 'SC0BE99463', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-98A-0TJ9', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(289, 116, 145, '265828', '63234', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(290, 116, 146, '299586', '73405', 115, 'CPU', 31, 51, 'B5JPSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(291, 116, 146, '299297', '73425', 115, 'MONITOR', 74, 287, '1CR9330KML', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(292, 116, 146, '299563', '68488', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-94Q-00JC-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(293, 116, 146, 'SC73D42E00', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-97P-0NTT', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(294, 116, 147, '705709', NULL, 115, 'MODULO COMP', NULL, NULL, '1.20 M X 0.68 M X 0.76 M ALTO (PARA 2 PCS)', 3, 'MADERA / MELAMINA', 0, NULL, 14, 14, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(295, 116, 147, '299564', '73401', 115, 'CPU', 31, 51, 'B5BDSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(296, 116, 147, '299283', '73437', 115, 'MONITOR', 74, 287, '1CR9330JYV', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(297, 116, 147, '299577', '63863', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-97R-01MW-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(298, 116, 147, 'SCF162B98F', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-970-02ND', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(299, 116, 148, '299566', '73403', 115, 'CPU', 31, 51, 'B55KSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:12', '2026-12-09 03:00:12', NULL),
(300, 116, 148, '299284', '73441', 115, 'MONITOR LED', 74, 287, '1CR9330KN5', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(301, 116, 148, '299569', '68474', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-999-14K3-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(302, 116, 148, 'SC58F7AAA8', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-98A-0RTS', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(303, 116, 148, '265834', '74436', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(304, 116, 149, '299562', '73399', 115, 'CPU', 31, 51, 'B5JFSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(305, 116, 149, '299282', '73436', 115, 'MONITOR', 74, 287, '1CR9330K7W', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(306, 116, 149, '299565', '68478', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-94Q-03NN-A03', 1, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(307, 116, 149, 'SC367B1C81', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-97P-0NTG', 1, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(308, 116, 149, '265838', '74431', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(309, 116, 129, 'SC77BA83ED', '63189', 115, 'ESTABILIZADORES', 197, 291, NULL, 3, 'INV: 44728 COLOR NEGRO DE 8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(310, 116, 129, 'SCFB6B386D', '63188', 115, 'ESTABILIZADORES', 197, 291, NULL, 3, 'INV: 44841 COLOR NEGRO DE 8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(311, 116, 129, 'SC8BD18631', '57723', 115, 'ESTABILIZADORES', 197, 291, NULL, 3, 'INV: 44822 COLOR NEGRO DE 8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(312, 116, 129, 'SC346D8953', '40140', 115, 'ESTABILIZADORES', 195, 283, 'ENPCG1200II0606220224', 3, 'INV: 26949 COLOR GRIS DE 8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(313, 116, 129, 'SCCC76AD11', '40153', 115, 'ESTABILIZADORES', 195, 283, 'ENPCG1200II0606220298', 3, 'INV: 27803 COLOR GRIS DE 8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(314, 116, 129, 'SC37767013', '40155', 115, 'ESTABILIZADORES', 195, 283, 'ENPCG1200II0606220190', 3, 'INV: 44867 COLOR GRIS DE 8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(315, 116, 129, 'SC64CA697F', '40147', 115, 'ESTABILIZADORES', 195, 283, 'ENPCG1200II0606220239', 3, 'INV: 43871 COLOR GRIS DE 8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(316, 116, 129, 'SCD832A2D7', '77174', 115, 'ESTABILIZADORES', 196, 292, '11202363327', 3, 'INV: 43910 COLOR NEGRO DE 4 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(317, 116, 129, 'SC980E0645', '462252151535', 115, 'ESTABILIZADORES', 198, 293, '2KA7471HP4', 3, 'INV: 44731 COLOR NEGRO DE 6 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(318, 116, 129, 'SCD6423CCD', '462252151534', 115, 'ESTABILIZADORES', 197, 291, '94103473', 3, 'INV: 44841 COLOR NEGRO DE 6 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(319, 116, 129, 'SC0D54ABEE', '501604', 115, 'CAMARA DE VIDEO', 200, NULL, NULL, 3, 'INV: 44876 CAMARA TIPO DOMO COLOR BLANCO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(320, 116, 129, 'SC2EC3142C', '501605', 115, 'CAMARA DE VIDEO', 200, NULL, NULL, 3, 'INV: 44880 CAMARA TIPO DOMO COLOR BLANCO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(321, 116, 129, 'SCE66718F3', '265851', 115, 'LUZ DE EMERGENCIA', 193, 282, NULL, 4, 'INV: 44879 LUZ DE EMERGENCIA 2 FAROS LED COLOR BEIGE - INOPERATIVO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(322, 116, 129, 'SC349EC3A8', '265855', 115, 'GABINETE DE METAL', 201, 294, '0.60 X0.74 X 1.19 ,0.5 DIV,02,1/2', 2, 'INV: 44881 GABINETE METALICO RACK COLOR NEGRO CON PUERTAS DE VIDRIO Y RUEDAS', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(323, 116, 129, 'SCFB54E062', '265858', 115, 'SERVIDOR', 31, 295, 'GT7DB-6DRMD-92M9Q-QXF6T', 4, 'INV: 44882 SERVIDOR DE RACK COLOR NEGRO- WINDOWS SERVER 2008 R2 STD', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(324, 116, 129, 'SCE0D6F6A1', '265857', 115, 'SWITCH', 201, 296, '11144900268', 3, 'INV: 44883 SWITCH DE RED 24 PUERTOS + 2 PUERTOS GIGABIT ETHERNET COLOR NEGRO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(325, 116, 129, 'SC74DF4CE4', '265856', 115, 'SWITCH', 190, 297, 'RZG23I3000599', 2, 'INV: 44884 24 PUERTOS', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(326, 116, 129, 'SC48D17919', '30673', 115, 'RACK PARA PROYECTOR', NULL, NULL, NULL, 2, 'INV: 44878 SOPORTE METALICO TELESCOPICO DE TECHO PARA PROYECTOR COLOR NEGRO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(327, 116, 129, 'SCB02AD445', '26589', 115, 'EXTINTOR', NULL, 298, NULL, 2, 'INV: 43487 EXTINTOR POLVO QUIMICO SECO (PQS) CAPACIDAD 06 KG COLOR ROJO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(328, 116, 129, 'SC3D22A5FC', '265843', 115, 'PIZARRA INTERACTIVA', 202, 299, '1.60CM X 1.20CM', 3, 'INV: 44781 PIZARRA INTERACTIVA ACRILICA CON MARCO GRIS Y BANDEJA PORTAMARCADORES', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(329, 116, 129, 'SCA525992E', '265842', 115, 'PIZARRA ACRILICA', NULL, NULL, '2.40CM X 1.20CM', 3, 'INV: 44782 PIZARRA ACRILICA PARA PLUMON MARCO DE ALUMINIO PARA PARED', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(330, 116, 129, 'SC830E24EE', '265845', 115, 'VENTILADOR  DE TECHO', 194, NULL, NULL, 3, 'INV: 44877 VENTILADOR DE TECHO DE 3 PALETAS METALICAS COLOR BLANCO CON SOPORTE Y TAPA DE CANOPY', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(331, 116, 129, 'SC75B76615', '266576', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 59939 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(332, 116, 129, 'SC986F7AC6', '266574', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44742 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(333, 116, 129, 'SCA17F264A', '266557', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44730 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(334, 116, 129, 'SC3B12FE1F', '263697', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 4, 'INV: 43876 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(335, 116, 129, 'SC1BE36445', '266390', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43830 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(336, 116, 129, 'SC8B3EE10E', '266399', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 28186 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(337, 116, 129, 'SC635C0D8E', '266571', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44717 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(338, 116, 129, 'SC2119CD32', '266577', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43807 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(339, 116, 129, 'SCEC572204', '265808', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43497 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(340, 116, 129, 'SC98E83BFC', '266386', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44729 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(341, 116, 129, 'SCED158658', '306793', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43486 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(342, 116, 129, 'SC182B3FE9', '266383', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 37679 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(343, 116, 129, 'SCE784CE6A', '265169', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 45490 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(344, 116, 129, 'SC03BED0DD', '266581', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43821 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(345, 116, 129, 'SC84C65849', '265802', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44796 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(346, 116, 129, 'SC042F530B', '262010', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44806 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(347, 116, 129, 'SC7571EE5A', '266550', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 46195 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(348, 116, 129, 'SC46176DB6', '265805', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44807 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(349, 116, 129, 'SC36FDE8E2', '266569', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43943 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(350, 116, 129, 'SC9880C2F3', '265807', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44777 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(351, 116, 129, 'SCF96286A2', '706107', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 59941 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(352, 116, 129, 'SC9F27D4DA', '265812', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43907 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(353, 116, 129, 'SCFCCCDA71', '266579', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44709 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(354, 116, 129, 'SC87946ADE', '266563', 115, 'SILLA FIJA DE MADERA-', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43888 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(355, 116, 129, 'SCC0506B8F', '266561', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44865 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(356, 116, 129, 'SC18378D61', '266385', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44885 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(357, 116, 129, 'SC95E66BE3', '265804', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 4, 'INV: 44718 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(358, 116, 129, 'SC9BD76F33', '266393', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43905 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(359, 116, 129, 'SC54454C9C', '705666', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43801 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(360, 116, 129, 'SC045DCA51', '266578', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44866 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(361, 116, 129, 'SC975F1EDE', '266582', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43891 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(362, 116, 129, 'SC44948200', '263235', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43935 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(363, 116, 129, 'SC0D0E263B', '266580', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44773 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(364, 116, 129, 'SCD3676659', '266396', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43811 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(365, 116, 129, 'SC33E668BE', '266575', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44761 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(366, 116, 129, 'SC19687683', '266559', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43914 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(367, 116, 129, 'SC56AE3F11', '306734', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44824 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(368, 116, 129, 'SC97B108C6', '265810', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43924 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(369, 116, 129, 'SC0459F2AB', '266014', 115, 'MESA DE MADERA', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'INV: 43846 MESA PARA COMPUTADORA CON PORTATECLADO Y BANDEJA INFERIOR PARA CPU', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(370, 116, 129, 'SCD4CBD50C', '265833', 115, 'MESA DE MADERA', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'INV: 44737 MESA PARA COMPUTADORA CON PORTATECLADO Y BANDEJA INFERIOR PARA CPU', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(371, 116, 129, 'SC9485EA05', '265832', 115, 'MESA DE MADERA', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'INV: 44739 MESA PARA COMPUTADORA CON PORTATECLADO Y BANDEJA INFERIOR PARA CPU', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(372, 116, 129, 'SC5C97A41D', '266524', 115, 'MESA DE MADERA', NULL, NULL, '0.79X0.50 X0.75 ALTO(PARA 1 PC)', 3, 'INV: 43827 MESA PARA COMPUTADORA CON PORTATECLADO Y COMPARTIMENTOS/REPISAS LATERALES', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(373, 116, 129, 'SCD33FDE5F', '265847', 115, 'MESA DE MADERA', NULL, NULL, '0.85X0.45 X0.75 ALTO(PARA 1 PC)', 3, 'INV: 44821 MESA PARA COMPUTADORA CON PORTATECLADO Y COMPARTIMENTOS/REPISAS LATERALES', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(374, 116, 129, 'SC3C1F86AB', '267536', 115, 'MESA DE MADERA', NULL, NULL, '124X0.70 X0.78 ALTO(PARA 2 PC)', 3, 'INV: 44760 MESA PARA COMPUTADORA CON CAJONERA', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(375, 116, 129, 'SC94944633', '266523', 115, 'MESA DE MADERA', NULL, NULL, '0.79X0.51 X0.75 ALTO(PARA 1 PC)', 3, 'INV: 43816 MESA PARA COMPUTADORA CON PORTATECLADO Y COMPARTIMENTOS/REPISAS LATERALES', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(376, 116, 129, 'SC68087FD2', '263081', 115, 'MESA DE MADERA', NULL, NULL, '0.60X0.50 X0.74 ALTO', 3, 'INV: 44808 MESA DE TRABAJO DE MADERA (USO PARA PROYECTOR)', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(377, 117, 130, '266345', '9420', 115, 'CPU', 74, 300, 'MXL5521GTL', 2, 'INTEL CORE I7-4790 / RAM 16GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(378, 117, 130, '705804', NULL, 115, 'MONITOR', 74, 301, 'CNK7370D90', 2, 'PANTALLA LED 24\"\"', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(379, 117, 130, '266470', '53743', 115, 'TECLADO', 74, NULL, 'BEXJLOALA97172', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(380, 117, 130, 'SCF760A69F', NULL, 115, 'MOUSE', 74, NULL, 'FCMHHOAKZA0ISG', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(381, 117, 131, '705713', NULL, 115, 'CPU', 74, 300, '2UA7481JQX', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(382, 117, 131, '705669', NULL, 115, 'MONITOR', 74, 301, 'CNK73317JN', 2, 'PANTALLA LED 24\"\"', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(383, 117, 131, '299591', '33662', 115, 'TECLADO', 31, NULL, 'CN-0FP2NV-L0300-985-0414-A03', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(384, 117, 131, 'SC1FBF2AC9', NULL, 115, 'MOUSE', 203, NULL, NULL, 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(385, 117, 132, 'SC19773D4E', NULL, 115, 'MOUSE', 74, NULL, 'FCMHHOAKZA0ISG', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(386, 117, 133, '264681', '53390', 115, 'CPU', 74, 300, 'MJ033YP7', 2, 'INTEL CORE I5-4690 / RAM 16GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(387, 117, 133, 'SC52C0E8C4', NULL, 115, 'MONITOR', 204, 303, 'THU182660914', 2, 'MODELO VS15138', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(388, 117, 133, '705719', NULL, 115, 'TECLADO', 74, NULL, 'BEXJL0BCP86CKT', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(389, 117, 133, 'SCB65F658D', NULL, 115, 'MOUSE', 40, NULL, 'PID:HS425HB', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(390, 117, 134, '701978', NULL, 115, 'CPU', 74, 300, NULL, 2, 'INTEL CORE I7-3770 / RAM 16GB / HDD 500GB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(391, 117, 134, 'SCCF775024', NULL, 115, 'MONITOR', 74, 270, 'CNC8222DFN', 2, 'PANTALLA LCD 20.7\"', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(392, 117, 134, 'SC291FAF2B', NULL, 115, 'TECLADO', 74, NULL, 'BEXJL0B5T645C1', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(393, 117, 134, 'SC280108D6', NULL, 115, 'MOUSE', 40, 304, '2350AP01RS78', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(394, 117, 135, '705711', NULL, 115, 'CPU', 74, 300, '2UA7471HK6', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(395, 117, 135, '705670', NULL, 115, 'MONITOR', 74, 301, 'CNK73317MP', 2, 'PANTALLA LCD 24\"', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(396, 117, 135, 'SC8D405F90', NULL, 115, 'TECLADO', 74, NULL, 'BEXJL0BCP86CK9', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(397, 117, 135, 'SC3034C6CD', NULL, 115, 'MOUSE', 74, NULL, 'FCMHFOAHD8BHR8', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(398, 117, 136, '705714', NULL, 115, 'CPU', 74, 300, '2UA7471Z14', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(399, 117, 136, '709884', NULL, 115, 'MONITOR', 204, 303, 'THU182660932', 2, 'MODELO VS15138', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(400, 117, 136, 'SCFE90E935', NULL, 115, 'TECLADO', 74, NULL, 'BEXJLOALA8436L', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(401, 117, 136, 'SC2670E5F3', NULL, 115, 'MOUSE', 74, NULL, 'FCMHHOA6792R8V', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(402, 117, 137, '802960', NULL, 115, 'CPU', 187, NULL, 'MJ04PKYT', 2, 'INTEL CORE I7-6700 / RAM 8GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(403, 117, 137, '705718', NULL, 115, 'MONITOR', 74, 301, 'CNK7220V0K', 2, 'PANTALLA LCD 24\"', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(404, 117, 137, '266450', '53741', 115, 'TECLADO', 74, 302, 'BEXJL0BV993VV', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:13', '2026-12-09 03:00:13', NULL),
(405, 117, 137, 'SC1EE82464', NULL, 115, 'MOUSE', 74, NULL, NULL, 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(406, 117, 138, '705704', NULL, 115, 'CPU', 74, 300, '2UA7471HGN', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(407, 117, 138, '705715', NULL, 115, 'MONITOR', 74, 301, 'CNK73317F2', 2, 'PANTALLA LCD 24\"', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(408, 117, 138, '266365', '33666', 115, 'TECLADO', 74, NULL, 'BDMHE0CPSCL45', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(409, 117, 138, 'SCF289CB05', NULL, 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-970-014D', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(410, 117, 139, '802959', NULL, 115, 'CPU', 187, NULL, 'MJ04PL05', 2, 'INTEL CORE I7-6700 / RAM 8GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(411, 117, 139, '261721', '54029', 115, 'MONITOR', 74, 305, 'CNC332PFQH', 2, 'PANTALLA LED 20\"', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(412, 117, 139, 'SCE7CDAEAB', NULL, 115, 'TECLADO', 74, NULL, 'BEXJLOALA880KG', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(413, 117, 139, 'SC532A6D5E', NULL, 115, 'MOUSE', 31, NULL, 'CN-09RRC7-48721-31G-0047', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(414, 117, 140, '705717', NULL, 115, 'CPU', 74, 300, '2UA7471HMX', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(415, 117, 140, '705710', NULL, 115, 'MONITOR', 74, 301, 'CNK7320Y1D', 2, 'PANTALLA LCD 24\"', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(416, 117, 140, '266473', '53736', 115, 'TECLADO', 74, NULL, 'BEXJLOALA970CW', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(417, 117, 140, 'SC862D6A6B', NULL, 115, 'MOUSE', 74, NULL, 'FCMHHOAKZA135J', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(418, 117, 141, '266344', '9423', 115, 'CPU', 74, 300, 'MXL5521GW5', 2, 'INTEL CORE I7-4790 / RAM 16GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(419, 117, 141, '705705', NULL, 115, 'MONITOR', 74, 301, 'CNK73317KL', 2, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(420, 117, 141, '705673', NULL, 115, 'TECLADO', 31, 278, 'CN-0C839M-71616-48B-0923-A00', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(421, 117, 141, 'SC77E9D84C', NULL, 115, 'MOUSE', 74, 288, NULL, 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(422, 117, 142, '705672', NULL, 115, 'CPU', 74, 300, '2UA7471H6Y', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(423, 117, 142, '705712', NULL, 115, 'MONITOR', 74, 301, 'CNK73317RG', 2, 'PANTALLA LCD 24\"', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(424, 117, 142, '266366', '33667', 115, 'TECLADO', 74, NULL, 'BDMHE0CCP9CL5T', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(425, 117, 142, 'SC81178E0D', NULL, 115, 'MOUSE', 40, 304, '2025HS04P6R8', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(426, 117, 143, '705671', NULL, 115, 'CPU', 74, 300, '2UA7471Z32', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(427, 117, 143, '705781', NULL, 115, 'MONITOR', 74, 301, 'CNK73317WS', 2, 'PANTALLA LCD 24\"', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(428, 117, 143, '266472', '53737', 115, 'TECLADO', 74, NULL, 'BEXJLOALA97227', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(429, 117, 143, 'SC1F121BE5', NULL, 115, 'MOUSE', 74, 272, 'FCMHHOA67990IC', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(430, 117, 144, 'SC235FBE9A', NULL, 115, 'CPU', 74, 300, '2UA7471H7P', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(431, 117, 144, 'SC86ABA858', NULL, 115, 'MONITOR', 74, 301, 'CNK73317PS', 2, 'PANTALLA LCD 23.8\"', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(432, 117, 144, '705677', NULL, 115, 'TECLADO', 74, NULL, 'BEXJL0ALA842UI', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(433, 117, 144, 'SCB0F40339', NULL, 115, 'MOUSE', NULL, NULL, NULL, 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(434, 117, 145, 'SCEAB8552A', NULL, 115, 'CPU', 74, 300, 'MXL4361LY7', 2, 'INTEL CORE I5-4590 / RAM 4GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(435, 117, 145, 'SC792E8307', NULL, 115, 'TECLADO', 74, 302, 'BEXJL0BV8832OQ', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(436, 117, 145, 'SC33AF178E', NULL, 115, 'MOUSE', 199, 306, '01706-523-7336745-31535', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(437, 117, 146, 'SCAC5B3D69', NULL, 115, 'CPU', 74, NULL, '2UA5152FJX', 2, 'INTEL CORE I5-4570 / RAM 8GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(438, 117, 146, 'SCB3073D71', NULL, 115, 'TECLADO', 74, NULL, 'BEXJL0ALA880IQ', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(439, 117, 146, 'SCC2A0CD1E', NULL, 115, 'MOUSE', 205, NULL, '34D97248214014', 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(440, 117, 147, 'SC6D8D7314', NULL, 115, 'CPU', 74, 300, '2UA7471Z2X', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(441, 117, 147, 'SC5FC6BB5B', NULL, 115, 'MONITOR', 74, 301, 'CNK73317DX', 2, 'INV: 44835 PANTALLA LCD 24\"', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(442, 117, 147, '705706', NULL, 115, 'TECLADO', 74, NULL, 'BEXJL0BCP9273X', 2, 'CONEXIÓN USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(443, 117, 147, 'SC394A96C9', NULL, 115, 'MOUSE', NULL, NULL, NULL, 2, 'ÓPTICO USB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(444, 117, 148, '705818', NULL, 115, 'CPU', 74, 300, '2UA7481JQD', 2, 'INTEL XEON / RAM 16GB / HDD 1TB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(445, 117, 129, 'SC2BD7EF6A', '17937', 115, 'PIZARRA ACRÍLICA', NULL, NULL, NULL, 2, 'INV: 27400 BLANCA / MARCO DE ALUMINIO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(446, 117, 129, 'SCC6405F3A', NULL, 115, 'SILLA DOCENTE', NULL, NULL, NULL, 2, 'INV: 44013 TAPIZADO EN CUERINA NEGRA / GIRATORIA', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(447, 117, 129, 'SC3A82596A', '18565', 115, 'MESA / ESCRITORIO DOCENTE', NULL, NULL, NULL, 2, 'INV: 44917 MELAMINA COLOR MADERA Y BASE NEGRA', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(448, 105, 66, '265867', '746406601041', 115, 'CASILLERO METAL', NULL, NULL, '1.80CM X0.90CM X0.45 FONDO', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(449, 105, 66, '265868', '746406600186', 115, 'CASILLERO METAL', NULL, NULL, '1.80CM X0.90CM X0.45 FONDO', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(450, 105, 66, '266583', '746428980266', 115, 'GABINETE DE METAL DE 12 LOCKERS', NULL, NULL, '1.80 MT X 1.10 MT X 0.45CM FONDO', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(451, 105, 66, '265850', '746428980133', 115, 'GABINETE DE METAL DE 12 LOCKERS', NULL, NULL, '1.80 MT X 1.10 MT X 0.45CM FONDO', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(452, 105, 66, '266035', '882225251087', 115, 'EXTINTOR', 206, NULL, 'COLOR ROJO', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(453, 105, 66, '265874', '746473050890', 115, 'PIZARRA ACRILICA', NULL, NULL, '2.42 MT X 1.24 MT', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(454, 105, 66, '265892', '746450680357', 115, 'MESA PEQUEÑA BASE METÁLICA', NULL, NULL, '0.60CM X 0.45CM  0.43CM ALTO', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(455, 105, 66, '265871', '952278340249', 115, 'PROYECTOR MULTIMEDIA', 207, 307, '536L', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(456, 105, 66, '601702', NULL, 115, 'PROYECTOR MULTIMEDIA', 208, 308, 'BYK45S0523090171', 2, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(457, 105, 66, '265869', '952278340319', 115, 'PROYECTOR MULTIMEDIA', 207, 309, '297L', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(458, 105, 66, '306765', '740805000316', 115, 'LAPTOP', 209, 310, 'ZB251380Q', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(459, 105, 66, '297524', '740805000440', 115, 'LAPTOP', 31, 311, '6JSZQT2', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(460, 105, 66, '403245', '740805000837', 115, 'LAPTOP', 74, 312, '5CD219FTZ1', 1, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(461, 105, 66, '263118', NULL, 115, 'TELEVISOR MONITOR', 210, 313, 'K9499CA002881', 2, 'INOPERTIVO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(462, 105, 66, '266139', '952285830028', 115, 'TELEVISOR MONITOR', 210, 314, 'W669BJA000159', 2, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(463, 105, 66, '265865', '746460170006', 115, 'MODULO DE MADERA', NULL, NULL, '0.73CM X0.64CM X0.45 FONDO', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(464, 105, 66, '265863', '33716', 115, 'MUEBLE MELAMINA EN L', NULL, NULL, '1.51MT X 1.51MT X 0.50 X 0.76 ALTO', 3, 'BLANCO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(465, 105, 66, '265873', '746441520269', 115, 'MUEBLE LIBRERO NEGRO', NULL, NULL, '2MT X 0.93CM X 0.35 FONDO', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(466, 105, 66, '265888', '746459830420', 115, 'MUEBLE DE CÓMPUTO', NULL, NULL, '1.93 ALTO X 1.20 X 0.60 FONDO', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(467, 105, 66, '265876', '746405920202', 115, 'MUEBLE DE MADERA -LIBRERO', NULL, NULL, '1.20 ALTO X 0.89 X 0.49 FONDO', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(468, 105, 66, '265875', '882225251087', 115, 'MUEBLE DE MADERA', NULL, NULL, '1.14 ALTO X 0.88 X 0.40 FONDO', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(469, 105, 66, '265901', '672295040068', 115, 'ASPIRADOR -SOPLADOR', 211, 315, NULL, 2, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(470, 105, 66, '265628', '672295040065', 115, 'SOPLADOR DE AIRE', 212, 316, NULL, 2, 'OPERATIVO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(471, 105, 66, '265629', '672295040066', 115, 'SOPLADOR DE AIRE', 212, 317, NULL, 2, 'OPERATIVO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(472, 105, 66, '265627', '672295040064', 115, 'SOPLADOR DE AIRE', 212, 318, NULL, 2, 'OPERATIVO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(473, 105, 66, '265630', '672295040067', 115, 'SOPLADOR DE AIRE', 212, 319, NULL, 2, 'OPERATIVO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(474, 105, 66, '403516', '54014', 115, 'CPU', NULL, NULL, '1CZ230057P', 2, 'INTEL CORE I7-10700 / RAM 8GB + 17GB / HDD 1TB + SSD 256GB', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(475, 105, 66, '403088', '32379', 115, 'MONITOR', 187, 320, 'VNA83DB1', 2, 'NEGRO / 23.8\" / MTM: 62AE-KAR2-WW', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(476, 105, 66, 'SCFAAA5A24', NULL, 115, 'TECLADO', 31, 278, 'CN-0C639M-71616-48B-0639N', 2, 'NEGRO / USB / DP/N 0C639N', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(477, 105, 66, 'SCFB6CF676', NULL, 115, 'MOUSE', 74, NULL, 'TCMHHOCOQW87136', 2, 'NEGRO / USB / P/N: 672662-001', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(478, 105, 66, '266323', '740881871213', 115, 'MONITOR', 31, 321, '2C32PJU', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(479, 105, 66, 'SC34D18597', NULL, 115, 'MOUSE', NULL, NULL, NULL, 2, 'USO CON LA LAPTOP', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(480, 105, 66, '297855', '742223580375', 115, 'IMPRESORA', 207, 322, 'X4DW097316', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(481, 105, 66, '266378', NULL, 115, 'ESTABILIZADOR', 195, 283, '0311', 1, '8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(482, 105, 66, '266518', '462252151547', 115, 'ESTABILIZADOR', NULL, NULL, 'PXA250231', 1, '8 TOMAS', 0, NULL, 14, 14, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(483, 105, 66, '401560', '462252153108', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220225', 1, '8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(484, 105, 66, '401487', '462252153035', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220193', 1, '8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(485, 105, 66, '401511', '462252153059', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220293', 1, '8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(486, 105, 66, '401541', '462252153089', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220102', 1, '8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(487, 105, 66, '266371', NULL, 115, 'ESTABILIZADOR', 195, 283, NULL, 1, '8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(488, 105, 66, '266513', '462252153035', 115, 'ESTABILIZADOR', 213, NULL, '94103471', 1, '8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(489, 105, 66, '705701', NULL, 115, 'ESTABILIZADOR', 195, 325, NULL, 3, NULL, 0, NULL, 14, 14, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(490, 105, 66, '401414', '462252153017', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220267', 1, '8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(491, 105, 66, '401594', '462252153142', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220311', 1, '8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(492, 105, 66, '401573', '462252153121', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220163', 1, '8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(493, 105, 66, '401567', '462252153115', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220134', 1, '8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(494, 105, 66, '265878', '74648187F066', 115, 'SILLA DE BASE METALICA BASE', NULL, 323, 'TELA', 3, '8 TOMAS', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(495, 105, 66, '267823', '746411180253', 115, 'SILLA TRIPLE BASE METÁLICA', NULL, NULL, 'AZUL', 3, 'CON 3 ASIENTOS', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(496, 105, 66, '265864', '746483906641', 115, 'SILLA GIRATORIA', NULL, NULL, 'AZUL', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(497, 105, 66, '265881', '746483901271', 115, 'SILLA GIRATORIA', NULL, NULL, 'FORRADA DE TELA AZUL', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(498, 105, 66, '265883', '746483901273', 115, 'SILLA GIRATORIA', NULL, NULL, 'ROJO', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(499, 105, 66, '265885', '746483901295', 115, 'SILLA GIRATORIA', NULL, NULL, 'NEGRA', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(500, 105, 66, 'SCE3337F5B', NULL, 115, 'GALLARDERTE', NULL, NULL, '2 MT DE ALTO', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(501, 105, 66, 'SC04B91ABA', NULL, 115, 'EXTENSIÓN', 214, NULL, '2.5 MT', 3, 'CABLE VULCANIZADO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(502, 105, 66, 'SCA92B116D', NULL, 115, 'EXTENSIÓN', 214, NULL, '5 MT', 3, 'CABLE VULCANIZADO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(503, 105, 66, 'SCEF55D98D', NULL, 115, 'EXTENSIÓN', 214, NULL, '2.50 MT', 3, 'CABLE VULCANIZADO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(504, 105, 66, 'SC33282223', NULL, 115, 'EXTENSIÓN', 214, NULL, '5 MT', 2, 'CABLE VULCANIZADO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(505, 105, 66, 'SC99CF5CA2', NULL, 115, 'EXTENSIÓN AMARILLA', 214, NULL, '5 MT', 2, 'NO FUNCIONA', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(506, 105, 66, '266587', '746473050252', 115, 'PIZARRA ELECTRONICA', 215, 324, '1,60X1,30', 3, NULL, 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(507, 106, 66, '705702', NULL, 115, 'SILLA TAPIZADA DE METAL PARA DOCENTE', NULL, NULL, NULL, 3, 'NEGRO', 0, NULL, 14, 14, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(508, 105, 66, '601796', NULL, 115, 'SILLA GIRATORIA DE METAL', NULL, NULL, NULL, 3, 'NEGRO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(509, 105, 66, '306697', NULL, 115, 'SILLA GIRATORIA DE METAL', NULL, NULL, NULL, 3, 'AZUL', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(510, 105, 66, '705699', NULL, 115, 'SILLA FIJA DE METAL', NULL, NULL, NULL, 3, 'TAPIZ MARROQUI SIN BRAZOS (NEGRO)', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(511, 106, 66, '801310', NULL, 115, 'MESA DE MADERA PARA DOCENTE CON 3 CAJONES', NULL, NULL, NULL, 2, 'MARRÓN / NEGRO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(512, 106, 66, '262014', '18052', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(513, 106, 66, '258261', '8930', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(514, 106, 66, '258257', '17920', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(515, 106, 66, '258250', '17898', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(516, 106, 66, '258253', '17929', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(517, 106, 66, '261872', '17899', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(518, 106, 66, '262045', '18079', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(519, 106, 66, '258234', '17930', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(520, 106, 66, '305835', '8931', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(521, 106, 66, '260199', '18060', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:14', '2026-12-09 03:00:14', NULL),
(522, 106, 66, '305834', '17911', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(523, 106, 66, '264228', '8872', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(524, 106, 66, '258232', '18124', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(525, 106, 66, '264867', '17910', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(526, 106, 66, '261893', '8874', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(527, 106, 66, '261882', '8907', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(528, 106, 66, '258256', '17926', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(529, 106, 66, '260189', '18121', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(530, 106, 66, '261861', '8909', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(531, 106, 66, '262034', '18074', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL);
INSERT INTO `bienes` (`id`, `sala_id`, `grupo_id`, `cbi`, `codigo_patrimonial`, `tipo_id`, `descripcion`, `marca_id`, `modelo_id`, `serie_medida`, `estado_id`, `otras_especificaciones`, `prestado`, `prestado_por`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(532, 106, 66, '264226', '8915', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(533, 106, 66, '261870', '8912', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(534, 106, 66, '258247', '17909', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(535, 106, 66, '261958', '9319', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(536, 106, 66, '258252', '8941', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(537, 106, 66, '261876', '17893', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(538, 106, 66, 'SC5C231823', '18040', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'INV: 44857 PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(539, 106, 66, '261889', '8910', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(540, 106, 66, '261628', '8923', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(541, 106, 66, '258264', '8938', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(542, 106, 66, '258262', '17916', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(543, 106, 66, '261887', '8934', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(544, 106, 66, '258266', '8921', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(545, 106, 66, '264405', '17919', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(546, 118, 66, '264411', '8948', 115, 'ESCRITORIO PARA DOCENTE DE MELAMINA', NULL, NULL, NULL, 3, 'NEGRO/MADERA', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(547, 118, 66, '264412', '8949', 115, 'SILLA APILABLE DE METAL TAPIZADA', NULL, NULL, NULL, 3, 'NEGRO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(548, 118, 66, '305888', '8945', 115, 'PIZARRA ACRÍLICA PARA PLUMÓN CON MARCO DE ALUMINIO', NULL, NULL, NULL, 3, 'BLANCO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(549, 118, 66, '705723', NULL, 115, 'PIZARRA ACRÍLICA PARA PLUMÓN CON MARCO DE ALUMINIO', NULL, NULL, NULL, 3, 'BLANCO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(550, 118, 66, '261622', '18116', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(551, 118, 66, '260187', '18070', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(552, 118, 66, '261625', '8914', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(553, 118, 66, '261635', '8922', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(554, 118, 66, '258245', '8942', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(555, 118, 66, '262041', '9324', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(556, 118, 66, '705920', '18071', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(557, 118, 66, '261886', '8918', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(558, 118, 66, '262081', '18105', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(559, 118, 66, '705724', NULL, 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(560, 118, 66, '258240', '18128', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(561, 118, 66, '261005', '6763', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(562, 118, 66, '261878', '8927', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(563, 118, 66, '261674', '8940', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(564, 118, 66, '261869', '8918', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(565, 118, 66, '260183', '18102', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(566, 118, 66, '305911', '18061', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(567, 118, 66, '261007', '8905', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(568, 118, 66, '264230', '8936', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(569, 118, 66, '258246', '17901', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(570, 118, 66, 'S/CBI', '17923', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(571, 118, 66, '264854', '17907', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(572, 118, 66, '261890', '8932', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(573, 118, 66, '258263', '17922', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(574, 118, 66, '261881', '8928', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(575, 118, 66, '261899', '18097', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(576, 118, 66, '261900', '17924', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(577, 118, 66, '258251', '17894', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(578, 118, 66, '261885', '8908', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(579, 118, 66, '265411', '17366', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(580, 118, 66, '264243', '17917', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(581, 118, 66, '261888', '18115', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(582, 118, 66, '218735', '79748', 115, 'CARPETA DE METAL UNIPERSONAL CON BRAZO DE MADERA', NULL, NULL, NULL, 3, 'CREMA/MADERA', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(583, 118, 66, '223311', '79711', 115, 'CARPETA DE METAL UNIPERSONAL CON BRAZO DE MADERA', NULL, NULL, NULL, 3, 'CREMA/MADERA', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(584, 118, 66, '219963', '78439', 115, 'CARPETA DE METAL UNIPERSONAL CON BRAZO DE MADERA', NULL, NULL, NULL, 3, 'CREMA/MADERA', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(585, 118, 66, '219948', '78200', 115, 'CARPETA DE METAL UNIPERSONAL CON BRAZO DE MADERA', NULL, NULL, NULL, 3, 'CREMA/MADERA', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(586, 118, 66, '219924', '78432', 115, 'CARPETA DE METAL UNIPERSONAL CON BRAZO DE MADERA', NULL, NULL, NULL, 3, 'CREMA/MADERA', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(587, 118, 66, '223161', '77969', 115, 'CARPETA DE METAL UNIPERSONAL CON BRAZO DE MADERA', NULL, NULL, NULL, 3, 'CREMA/MADERA', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(588, 118, 66, '219973', '78865', 115, 'CARPETA DE METAL UNIPERSONAL CON BRAZO DE MADERA', NULL, NULL, NULL, 3, 'CREMA/MADERA', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(589, 118, 66, '222549', '78157', 115, 'CARPETA DE METAL UNIPERSONAL CON BRAZO DE MADERA', NULL, NULL, NULL, 3, 'CREMA/MADERA', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(590, 118, 66, '305889', '8947', 115, 'SOPORTE METÁLICO PARA PROYECTOR MULTIMEDIA', NULL, NULL, NULL, 3, 'NEGRO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(591, 107, 66, '262013', '9223', 115, 'MESA DE MADERA PARA DOCENTE', NULL, NULL, NULL, 2, 'NEGRO / MADERA', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(592, 107, 66, '261987', '9224', 115, 'SILLA TAPIZADA PARA DOCENTE', NULL, NULL, NULL, 2, 'NEGRO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(593, 107, 66, '705735', NULL, 115, 'PIZARRA ACRÍLICA BLANCA', NULL, NULL, NULL, 2, 'BLANCO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(594, 107, 66, '705736', NULL, 115, 'PIZARRA ACRÍLICA BLANCA', NULL, NULL, NULL, 2, 'BLANCO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(595, 107, 66, '262005', '9247', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(596, 107, 66, '260837', '9248', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(597, 107, 66, '258244', '8929', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(598, 107, 66, '260833', '9263', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(599, 107, 66, '260848', '9232', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(600, 107, 66, '260843', '9246', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(601, 107, 66, '260827', '9264', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(602, 107, 66, '264248', '16815', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(603, 107, 66, '260826', '9262', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(604, 107, 66, '260840', '9253', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(605, 107, 66, '264809', '9468', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(606, 107, 66, '265022', '9249', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(607, 107, 66, '260829', '9256', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(608, 107, 66, '264213', '16840', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(609, 107, 66, '264841', '16852', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(610, 107, 66, '260828', '9231', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(611, 107, 66, '260838', '9255', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(612, 107, 66, '258271', '18028', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(613, 107, 66, '264247', '8876', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(614, 107, 66, '262004', '9252', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(615, 107, 66, '260841', '9235', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(616, 107, 66, '264814', '16810', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(617, 107, 66, '264224', '16847', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(618, 107, 66, '305926', '53616', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(619, 107, 66, '262002', '9261', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(620, 107, 66, '262007', '9245', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(621, 107, 66, '265009', '9233', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(622, 107, 66, '262009', '9243', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(623, 107, 66, '264820', '16820', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(624, 107, 66, '260192', '17895', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(625, 107, 66, '260839', '9236', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(626, 107, 66, '260920', '9250', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(627, 107, 66, '264830', '17237', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(628, 107, 66, '260842', '9244', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(629, 107, 66, '265034', '9473', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(630, 107, 66, '260835', '9234', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 14, NULL, '2026-12-09 03:00:15', '2026-12-09 03:00:15', NULL),
(631, 83, 41, '44441', '777777', 35, 'PIZARRA', 73, 44, '1234', 5, NULL, 0, NULL, 18, 18, '2026-12-09 03:09:16', '2026-12-09 03:17:27', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `bien_codigos_inventario`
--

CREATE TABLE `bien_codigos_inventario` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `bien_id` bigint(20) UNSIGNED NOT NULL,
  `anio` year(4) NOT NULL,
  `codigo_inventario` varchar(30) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `bien_codigos_inventario`
--

INSERT INTO `bien_codigos_inventario` (`id`, `bien_id`, `anio`, `codigo_inventario`, `created_at`, `updated_at`) VALUES
(1, 1, '2025', '43775', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(2, 1, '2024', '27744', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(3, 1, '2023', '38822', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(4, 2, '2025', '43847', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(5, 2, '2024', '26605', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(6, 2, '2023', '38806', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(7, 3, '2025', '43925', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(8, 3, '2024', '27781', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(9, 3, '2023', '38788', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(10, 5, '2025', '43776', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(11, 5, '2024', '28833', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(12, 5, '2023', '39665', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(13, 6, '2025', '43774', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(14, 6, '2024', '27745', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(15, 6, '2023', '38823', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(16, 8, '2025', '44779', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(17, 10, '2025', '43786', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(18, 10, '2024', '27752', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(19, 10, '2023', '38825', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(20, 11, '2025', '43881', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(21, 11, '2024', '27736', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(22, 11, '2023', '38800', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(23, 12, '2025', '43889', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(24, 12, '2024', '27795', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(25, 12, '2023', '38782', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(26, 14, '2025', '43787', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(27, 15, '2025', '43785', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(28, 15, '2024', '27753', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(29, 15, '2023', '38824', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(30, 16, '2025', '44810', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(31, 16, '2024', '26897', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(32, 16, '2023', '39486', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(33, 17, '2025', '43933', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(34, 17, '2024', '27770', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(35, 17, '2023', '38776', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(36, 19, '2025', '43793', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(37, 19, '2024', '27760', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(38, 19, '2023', '38826', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(39, 20, '2025', '43813', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(40, 20, '2024', '27725', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(41, 20, '2023', '38812', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(42, 21, '2025', '43815', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(43, 21, '2024', '27784', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(44, 21, '2023', '37812', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(45, 23, '2025', '43800', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(46, 23, '2024', '28835', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(47, 23, '2023', '39667', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(48, 24, '2025', '43794', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(49, 24, '2024', '27761', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(50, 24, '2023', '38827', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(51, 25, '2025', '43930', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(52, 25, '2024', '27713', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(53, 25, '2023', '38792', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(54, 26, '2025', '44836', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(55, 28, '2025', '43838', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(56, 28, '2024', '27738', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(57, 28, '2023', '38835', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(58, 29, '2025', '43897', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(59, 29, '2024', '27737', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(60, 29, '2023', '38798', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(61, 30, '2025', '43820', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(62, 30, '2024', '27785', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(63, 30, '2023', '38770', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(64, 32, '2025', '43843', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(65, 32, '2024', '27814', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(66, 32, '2023', '39675', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(67, 33, '2025', '43842', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(68, 33, '2024', '27739', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(69, 33, '2023', '38834', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(70, 34, '2025', '43919', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(71, 34, '2024', '27721', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(72, 34, '2023', '38795', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(73, 35, '2025', '43922', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(74, 35, '2024', '27780', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(75, 35, '2023', '38789', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(76, 37, '2025', '43481', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(77, 37, '2024', '26955', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(78, 37, '2023', '37800', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(79, 38, '2025', '43828', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(80, 38, '2024', '27746', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(81, 38, '2023', '38833', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(82, 40, '2025', '43901', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(83, 40, '2024', '27796', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(84, 40, '2023', '38784', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(85, 42, '2025', '43832', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(86, 42, '2024', '28816', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(87, 42, '2023', '39672', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(88, 43, '2025', '43831', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(89, 43, '2024', '27747', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(90, 43, '2023', '38832', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(91, 44, '2025', '43790', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(92, 44, '2024', '27731', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(93, 44, '2023', '38817', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(94, 45, '2025', '43873', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(95, 45, '2024', '27786', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(96, 45, '2023', '38781', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(97, 47, '2025', '44706', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(98, 47, '2024', '26959', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(99, 47, '2023', '37796', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(100, 48, '2025', '43814', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(101, 48, '2024', '27754', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(102, 48, '2023', '38831', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(103, 49, '2025', '43918', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(104, 49, '2024', '27722', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(105, 49, '2023', '38794', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(106, 52, '2025', '43495', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(107, 52, '2024', '26957', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(108, 52, '2023', '37798', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(109, 53, '2025', '43819', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(110, 53, '2024', '27755', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(111, 53, '2023', '38830', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(112, 54, '2025', '43781', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(113, 54, '2024', '27723', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(114, 54, '2023', '38819', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(115, 55, '2025', '43915', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(116, 55, '2024', '27789', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(117, 55, '2023', '38786', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(118, 57, '2025', '43868', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(119, 57, '2024', '28818', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(120, 57, '2023', '39678', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(121, 58, '2025', '43926', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(122, 58, '2024', '27751', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(123, 58, '2023', '38849', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(124, 59, '2025', '43824', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(125, 59, '2024', '27717', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(126, 59, '2023', '38810', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(127, 60, '2025', '43834', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(128, 60, '2024', '27777', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(129, 60, '2023', '38772', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(130, 62, '2025', '44719', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(131, 62, '2024', '26982', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(132, 62, '2023', '37780', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(133, 63, '2025', '43923', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(134, 63, '2024', '27750', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(135, 63, '2023', '38848', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(136, 64, '2025', '43803', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(137, 64, '2024', '27734', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(138, 64, '2023', '38814', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(139, 65, '2025', '43795', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(140, 65, '2024', '27791', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(141, 65, '2023', '38766', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(142, 67, '2025', '43852', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(143, 67, '2024', '27740', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(144, 67, '2023', '38837', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(145, 68, '2025', '43858', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(146, 68, '2024', '27720', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(147, 68, '2023', '38804', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(148, 69, '2025', '44725', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(149, 71, '2025', '43928', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(150, 71, '2024', '28820', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(151, 71, '2023', '39709', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(152, 72, '2025', '43809', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(153, 72, '2024', '27763', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(154, 72, '2023', '38828', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(155, 73, '2025', '43825', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(156, 73, '2024', '27718', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(157, 73, '2023', '38811', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(158, 74, '2025', '43903', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(159, 74, '2024', '27797', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(160, 74, '2023', '38785', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(161, 76, '2025', '43861', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(162, 76, '2024', '28817', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(163, 76, '2023', '39679', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(164, 77, '2025', '43863', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(165, 77, '2024', '27748', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(166, 77, '2023', '38838', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(167, 78, '2025', '43859', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(168, 78, '2024', '27719', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(169, 78, '2023', '38805', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(170, 79, '2025', '43796', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(171, 79, '2024', '27790', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(172, 79, '2023', '38767', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(173, 81, '2025', '43900', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(174, 81, '2024', '28832', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(175, 81, '2023', '39706', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(176, 82, '2025', '43866', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(177, 82, '2024', '27749', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(178, 82, '2023', '38839', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(179, 83, '2025', '43812', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(180, 83, '2024', '27726', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(181, 83, '2023', '38813', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(182, 84, '2025', '43773', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(183, 84, '2024', '27774', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(184, 84, '2023', '38763', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(185, 86, '2025', '43921', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(186, 86, '2024', '28819', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(187, 86, '2023', '39710', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(188, 87, '2025', '43874', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(189, 87, '2024', '27757', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(190, 87, '2023', '38841', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(191, 88, '2025', '43870', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(192, 88, '2024', '27727', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(193, 88, '2023', '38802', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(194, 89, '2025', '43772', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(195, 89, '2024', '27775', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(196, 89, '2023', '38762', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(197, 91, '2025', '43892', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(198, 91, '2024', '28830', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(199, 91, '2023', '39704', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(200, 92, '2025', '43878', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(201, 92, '2024', '27756', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(202, 92, '2023', '38840', '2026-12-09 08:00:10', '2026-12-09 08:00:10'),
(203, 93, '2025', '43869', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(204, 93, '2024', '27728', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(205, 93, '2023', '38803', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(206, 94, '2025', '43783', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(207, 94, '2024', '27782', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(208, 94, '2023', '38765', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(209, 96, '2025', '43880', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(210, 96, '2024', '28823', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(211, 96, '2023', '39702', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(212, 97, '2025', '43804', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(213, 97, '2024', '27762', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(214, 97, '2023', '38829', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(215, 98, '2025', '43791', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(216, 98, '2024', '27732', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(217, 98, '2023', '38816', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(218, 99, '2025', '43862', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(219, 99, '2024', '27778', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(220, 99, '2023', '38779', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(221, 101, '2025', '43806', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(222, 101, '2024', '28827', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(223, 101, '2023', '39668', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(224, 102, '2025', '43770', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(225, 102, '2024', '27716', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(226, 102, '2023', '38820', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(227, 103, '2025', '43912', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(228, 103, '2024', '27788', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(229, 103, '2023', '38787', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(230, 105, '2024', '28821', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(231, 105, '2023', '39708', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(232, 106, '2025', '43855', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(233, 106, '2024', '27743', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(234, 106, '2023', '38836', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(235, 107, '2025', '43802', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(236, 107, '2024', '27733', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(237, 107, '2023', '38815', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(238, 108, '2025', '43805', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(239, 108, '2024', '27792', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(240, 108, '2023', '38768', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(241, 110, '2025', '43822', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(242, 110, '2024', '28825', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(243, 110, '2023', '39671', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(244, 111, '2025', '43886', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(245, 111, '2024', '27764', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(246, 111, '2023', '38842', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(247, 112, '2025', '43882', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(248, 112, '2024', '27735', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(249, 112, '2023', '38801', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(250, 113, '2025', '43885', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(251, 113, '2024', '27794', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(252, 113, '2023', '38783', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(253, 115, '2024', '28828', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(254, 115, '2023', '39669', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(255, 116, '2025', '43913', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(256, 116, '2024', '27758', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(257, 116, '2023', '38847', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(258, 117, '2025', '43909', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(259, 117, '2024', '27729', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(260, 117, '2023', '38796', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(261, 118, '2025', '43865', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(262, 118, '2024', '27779', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(263, 118, '2023', '38778', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(264, 120, '2025', '43850', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(265, 120, '2024', '27815', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(266, 120, '2023', '39676', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(267, 121, '2025', '43916', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(268, 121, '2024', '27759', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(269, 121, '2023', '38846', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(270, 122, '2025', '43908', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(271, 122, '2024', '27730', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(272, 122, '2023', '38797', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(273, 123, '2025', '43808', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(274, 123, '2024', '27793', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(275, 123, '2023', '38769', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(276, 125, '2025', '43932', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(277, 125, '2024', '27817', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(278, 125, '2023', '39712', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(279, 126, '2025', '43934', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(280, 126, '2024', '27741', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(281, 126, '2023', '39651', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(282, 128, '2025', '43841', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(283, 128, '2024', '27769', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(284, 128, '2023', '38775', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(285, 130, '2025', '43940', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(286, 130, '2024', '27818', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(287, 130, '2023', '39711', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(288, 131, '2025', '43937', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(289, 131, '2024', '27742', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(290, 131, '2023', '38850', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(291, 132, '2025', '43835', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(292, 132, '2024', '26604', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(293, 132, '2023', '38808', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(294, 133, '2025', '44830', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(295, 135, '2025', '43899', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(296, 135, '2024', '28831', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(297, 135, '2023', '39705', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(298, 136, '2025', '43904', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(299, 136, '2024', '27767', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(300, 136, '2023', '38845', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(301, 137, '2025', '43771', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(302, 137, '2024', '27715', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(303, 137, '2023', '38821', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(304, 138, '2025', '43784', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(305, 138, '2024', '27783', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(306, 138, '2023', '38764', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(307, 140, '2025', '43911', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(308, 140, '2024', '28822', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(309, 140, '2023', '39707', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(310, 141, '2025', '43902', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(311, 141, '2024', '27766', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(312, 141, '2023', '38844', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(313, 143, '2025', '43877', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(314, 143, '2024', '27787', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(315, 143, '2023', '38780', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(316, 145, '2025', '43857', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(317, 145, '2024', '27816', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(318, 145, '2023', '39677', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(319, 146, '2025', '43948', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(320, 146, '2024', '28877', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(321, 146, '2023', '39685', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(322, 147, '2025', '43941', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(323, 147, '2024', '28876', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(324, 147, '2023', '39683', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(325, 148, '2025', '43949', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(326, 148, '2024', '46255', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(327, 149, '2025', '43894', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(328, 149, '2024', '28880', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(329, 149, '2023', '39755', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(330, 150, '2025', '43895', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(331, 150, '2024', '28881', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(332, 150, '2023', '39756', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(333, 152, '2025', '43893', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(334, 152, '2024', '28879', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(335, 152, '2023', '39721', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(336, 153, '2025', '43945', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(337, 153, '2024', '28836', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(338, 153, '2023', '39690', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(339, 154, '2025', '44783', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(340, 154, '2023', '37781', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(341, 155, '2025', '43946', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(342, 155, '2024', '28878', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(343, 155, '2023', '39688', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(344, 156, '2025', '43947', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(345, 156, '2024', '28882', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(346, 156, '2023', '39722', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(347, 157, '2025', '44753', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(348, 157, '2024', '26947', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(349, 157, '2023', '37805', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(350, 158, '2025', '44819', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(351, 158, '2024', '26945', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(352, 158, '2023', '37811', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(353, 159, '2025', '43483', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(354, 159, '2024', '26951', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(355, 159, '2023', '37801', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(356, 160, '2025', '43777', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(357, 160, '2024', '46231', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(358, 160, '2023', '40977', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(359, 161, '2025', '44012', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(360, 161, '2024', '27842', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(361, 161, '2023', '38271', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(362, 162, '2025', '43823', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(363, 162, '2023', '38265', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(364, 163, '2025', '43960', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(365, 163, '2024', '45021', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(366, 163, '2023', '38270', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(367, 164, '2025', '44746', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(368, 164, '2024', '28615', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(369, 164, '2023', '38275', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(370, 165, '2025', '44731', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(371, 165, '2024', '28621', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(372, 165, '2023', '38279', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(373, 166, '2025', '43898', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(374, 166, '2024', '27809', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(375, 166, '2023', '39655', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(376, 167, '2025', '43906', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(377, 167, '2024', '28856', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(378, 167, '2023', '40924', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(379, 168, '2025', '43867', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(380, 168, '2023', '37674', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(381, 169, '2025', '44823', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(382, 169, '2024', '26998', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(383, 169, '2023', '37682', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(384, 170, '2025', '43485', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(385, 170, '2024', '28189', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(386, 170, '2023', '37690', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(387, 171, '2025', '43853', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(388, 171, '2024', '28842', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(389, 171, '2023', '38406', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(390, 172, '2025', '43788', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(391, 172, '2024', '28970', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(392, 172, '2023', '43009', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(393, 173, '2025', '44818', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(394, 173, '2024', '26999', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(395, 173, '2023', '38693', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(396, 174, '2025', '44817', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(397, 174, '2024', '26987', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(398, 174, '2023', '37687', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(399, 175, '2025', '44795', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(400, 175, '2024', '26992', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(401, 175, '2023', '37665', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(402, 176, '2025', '44839', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(403, 176, '2023', '37673', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(404, 177, '2025', '43797', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(405, 177, '2024', '28862', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(406, 177, '2023', '38412', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(407, 178, '2025', '44840', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(408, 178, '2024', '28187', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(409, 178, '2023', '37686', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(410, 179, '2025', '59940', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(411, 179, '2024', '27002', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(412, 179, '2023', '39694', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(413, 180, '2025', '43840', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(414, 180, '2024', '28850', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(415, 180, '2023', '38414', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(416, 181, '2025', '43939', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(417, 181, '2024', '28860', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(418, 181, '2023', '38402', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(419, 182, '2024', '26996', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(420, 183, '2025', '43789', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(421, 183, '2024', '28845', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(422, 183, '2023', '38404', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(423, 184, '2025', '43887', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(424, 184, '2024', '28841', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(425, 184, '2023', '38408', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(426, 185, '2025', '43799', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(427, 185, '2024', '28846', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(428, 186, '2025', '43498', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(429, 186, '2024', '28190', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(430, 186, '2023', '42696', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(431, 187, '2025', '44708', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(432, 187, '2024', '28192', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(433, 187, '2023', '37669', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(434, 188, '2025', '43875', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(435, 188, '2024', '28863', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(436, 188, '2023', '41084', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(437, 189, '2025', '43927', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(438, 189, '2024', '28872', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(439, 189, '2023', '41083', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(440, 190, '2025', '43917', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(441, 190, '2024', '28855', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(442, 190, '2023', '39692', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(443, 191, '2025', '43778', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(444, 192, '2025', '43817', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(445, 192, '2024', '28848', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(446, 192, '2023', '38398', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(447, 193, '2025', '43484', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(448, 193, '2024', '28191', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(449, 193, '2023', '40349', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(450, 194, '2025', '43833', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(451, 194, '2024', '28861', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(452, 194, '2023', '39698', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(453, 195, '2025', '44784', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(454, 195, '2024', '27396', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(455, 195, '2023', '37670', '2026-12-09 08:00:11', '2026-12-09 08:00:11'),
(456, 196, '2025', '43879', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(457, 196, '2024', '28840', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(458, 196, '2023', '38405', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(459, 197, '2025', '43864', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(460, 197, '2024', '28864', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(461, 197, '2023', '40350', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(462, 198, '2025', '44325', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(463, 198, '2024', '45792', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(464, 198, '2023', '40831', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(465, 199, '2025', '44740', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(466, 199, '2024', '28859', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(467, 199, '2023', '39281', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(468, 200, '2025', '43779', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(469, 200, '2023', '39757', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(470, 201, '2025', '44772', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(471, 201, '2023', '37678', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(472, 202, '2025', '44744', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(473, 202, '2024', '26986', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(474, 202, '2023', '38407', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(475, 203, '2025', '44743', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(476, 203, '2023', '37769', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(477, 204, '2025', '43856', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(478, 204, '2024', '28843', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(479, 204, '2023', '38401', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(480, 205, '2025', '44792', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(481, 205, '2023', '37777', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(482, 206, '2025', '43492', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(483, 206, '2024', '26958', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(484, 206, '2023', '37797', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(485, 207, '2025', '44726', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(486, 207, '2024', '26965', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(487, 207, '2023', '37788', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(488, 208, '2025', '44727', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(489, 208, '2024', '26964', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(490, 208, '2023', '37789', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(491, 209, '2025', '44793', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(492, 209, '2024', '26972', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(493, 209, '2023', '37778', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(494, 210, '2025', '44766', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(495, 210, '2024', '26909', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(496, 210, '2023', '39475', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(497, 211, '2025', '43848', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(498, 211, '2024', '26606', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(499, 211, '2023', '38807', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(500, 212, '2025', '44767', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(501, 212, '2024', '26931', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(502, 212, '2023', '37827', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(503, 214, '2025', '44768', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(504, 214, '2024', '26967', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(505, 214, '2023', '37786', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(506, 215, '2025', '44763', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(507, 215, '2024', '26910', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(508, 215, '2023', '39476', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(509, 216, '2025', '44771', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(510, 216, '2024', '26888', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(511, 216, '2023', '39470', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(512, 217, '2025', '44764', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(513, 217, '2024', '26932', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(514, 217, '2023', '37828', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(515, 219, '2025', '44864', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(516, 219, '2024', '26968', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(517, 219, '2023', '37784', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(518, 220, '2025', '44862', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(519, 220, '2024', '26908', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(520, 220, '2023', '39477', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(521, 221, '2025', '44861', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(522, 221, '2024', '26889', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(523, 221, '2023', '39468', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(524, 222, '2025', '44863', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(525, 222, '2024', '26933', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(526, 222, '2023', '37826', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(527, 224, '2025', '44868', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(528, 224, '2024', '26971', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(529, 224, '2023', '37783', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(530, 225, '2025', '43478', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(531, 225, '2024', '26920', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(532, 226, '2025', '43475', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(533, 226, '2024', '26877', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(534, 226, '2023', '39463', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(535, 227, '2025', '43479', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(536, 227, '2024', '26921', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(537, 227, '2023', '37821', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(538, 229, '2025', '44873', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(539, 229, '2023', '37782', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(540, 230, '2025', '43477', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(541, 230, '2024', '26919', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(542, 230, '2023', '39492', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(543, 231, '2025', '44790', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(544, 231, '2024', '26894', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(545, 231, '2023', '39490', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(546, 232, '2025', '44791', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(547, 232, '2024', '26938', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(548, 232, '2023', '37817', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(549, 234, '2025', '44816', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(550, 235, '2025', '44702', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(551, 235, '2024', '26915', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(552, 235, '2023', '39495', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(553, 236, '2025', '43500', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(554, 236, '2024', '26881', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(555, 236, '2023', '39459', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(556, 237, '2025', '44775', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(557, 237, '2024', '26934', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(558, 237, '2023', '37825', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(559, 239, '2025', '44815', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(560, 239, '2024', '26963', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(561, 239, '2023', '37791', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(562, 240, '2025', '44798', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(563, 240, '2024', '26904', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(564, 240, '2023', '39499', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(565, 241, '2025', '44787', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(566, 241, '2024', '26893', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(567, 241, '2023', '39489', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(568, 242, '2025', '44800', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(569, 242, '2024', '26940', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(570, 242, '2023', '37815', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(571, 244, '2025', '44804', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(572, 244, '2024', '26975', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(573, 244, '2023', '37776', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(574, 245, '2025', '44786', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(575, 245, '2024', '26903', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(576, 246, '2025', '44799', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(577, 246, '2024', '26895', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(578, 246, '2023', '39484', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(579, 247, '2025', '43829', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(580, 247, '2024', '27776', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(581, 247, '2023', '47404', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(582, 249, '2025', '44805', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(583, 249, '2024', '26974', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(584, 249, '2023', '37775', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(585, 250, '2025', '44870', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(586, 250, '2024', '26906', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(587, 250, '2023', '39480', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(588, 251, '2025', '44710', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(589, 251, '2024', '26883', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(590, 251, '2023', '39457', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(591, 252, '2025', '44869', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(592, 252, '2024', '26936', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(593, 252, '2023', '37820', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(594, 254, '2025', '44820', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(595, 254, '2024', '26978', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(596, 254, '2023', '37790', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(597, 255, '2025', '44712', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(598, 255, '2024', '26914', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(599, 255, '2023', '39498', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(600, 256, '2025', '44711', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(601, 257, '2025', '44716', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(602, 257, '2024', '26928', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(603, 257, '2023', '39452', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(604, 259, '2024', '27813', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(605, 260, '2025', '44713', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(606, 260, '2024', '26913', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(607, 260, '2023', '39497', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(608, 261, '2025', '44770', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(609, 261, '2024', '26887', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(610, 261, '2023', '39469', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(611, 262, '2025', '44715', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(612, 262, '2024', '26927', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(613, 262, '2023', '39451', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(614, 264, '2025', '43884', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(615, 264, '2024', '28829', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(616, 264, '2023', '39703', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(617, 265, '2025', '44774', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(618, 265, '2024', '26907', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(619, 265, '2023', '39478', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(620, 266, '2025', '44778', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(621, 266, '2024', '26890', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(622, 266, '2023', '39467', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(623, 267, '2025', '43480', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(624, 267, '2024', '26922', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(625, 267, '2023', '37822', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(626, 269, '2025', '43872', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(627, 269, '2024', '28824', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(628, 269, '2023', '39680', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(629, 270, '2025', '44872', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(630, 270, '2024', '26905', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(631, 270, '2023', '39479', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(632, 271, '2025', '44874', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(633, 271, '2024', '26891', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(634, 271, '2023', '39466', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(635, 272, '2025', '44705', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(636, 272, '2024', '26926', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(637, 272, '2023', '37830', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(638, 274, '2025', '44837', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(639, 274, '2024', '26976', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(640, 274, '2023', '37774', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(641, 275, '2025', '44789', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(642, 275, '2024', '26901', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(643, 275, '2023', '39513', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(644, 276, '2025', '44759', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(645, 276, '2024', '26885', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(646, 276, '2023', '39472', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(647, 277, '2025', '44755', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(648, 277, '2024', '26930', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(649, 277, '2023', '39453', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(650, 279, '2025', '44838', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(651, 279, '2024', '26977', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(652, 279, '2023', '37773', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(653, 280, '2025', '44757', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(654, 280, '2024', '26911', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(655, 280, '2023', '39473', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(656, 281, '2025', '44758', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(657, 281, '2024', '26886', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(658, 281, '2023', '39471', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(659, 282, '2025', '44754', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(660, 282, '2024', '26929', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(661, 282, '2023', '39454', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(662, 284, '2025', '44776', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(663, 284, '2024', '26969', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(664, 284, '2023', '37785', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(665, 285, '2025', '44801', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(666, 285, '2024', '26902', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(667, 285, '2023', '39512', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(668, 286, '2025', '43476', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(669, 286, '2024', '26878', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(670, 286, '2023', '39464', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(671, 287, '2025', '44803', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(672, 287, '2024', '26939', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(673, 287, '2023', '39513', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(674, 289, '2025', '44765', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(675, 289, '2024', '26966', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(676, 289, '2023', '37787', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(677, 290, '2025', '44756', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(678, 290, '2024', '26912', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(679, 290, '2023', '39474', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(680, 291, '2025', '44802', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(681, 291, '2024', '26896', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(682, 291, '2023', '39483', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(683, 292, '2025', '43494', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(684, 292, '2024', '26924', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(685, 292, '2023', '37823', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(686, 294, '2025', '44748', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(687, 295, '2025', '43491', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(688, 295, '2024', '26917', '2026-12-09 08:00:12', '2026-12-09 08:00:12');
INSERT INTO `bien_codigos_inventario` (`id`, `bien_id`, `anio`, `codigo_inventario`, `created_at`, `updated_at`) VALUES
(689, 295, '2023', '39493', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(690, 296, '2025', '43488', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(691, 296, '2024', '26879', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(692, 296, '2023', '39461', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(693, 297, '2025', '44871', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(694, 297, '2024', '26935', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(695, 297, '2023', '37819', '2026-12-09 08:00:12', '2026-12-09 08:00:12'),
(696, 299, '2025', '44701', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(697, 299, '2024', '26916', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(698, 299, '2023', '39496', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(699, 300, '2025', '43499', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(700, 300, '2024', '26882', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(701, 300, '2023', '39460', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(702, 301, '2025', '44703', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(703, 301, '2024', '26925', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(704, 301, '2023', '37829', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(705, 303, '2025', '44704', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(706, 303, '2024', '26960', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(707, 303, '2023', '37795', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(708, 304, '2025', '43490', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(709, 304, '2024', '26918', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(710, 304, '2023', '39494', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(711, 305, '2025', '43489', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(712, 305, '2024', '26880', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(713, 305, '2023', '39462', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(714, 306, '2025', '43493', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(715, 306, '2024', '26923', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(716, 306, '2023', '37824', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(717, 308, '2025', '43482', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(718, 308, '2024', '26956', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(719, 308, '2023', '37799', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(720, 309, '2025', '44728', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(721, 309, '2024', '26946', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(722, 309, '2023', '38268', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(723, 310, '2025', '44841', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(724, 310, '2024', '28616', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(725, 310, '2023', '38272', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(726, 311, '2025', '44822', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(727, 311, '2023', '38266', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(728, 312, '2024', '26949', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(729, 312, '2023', '37807', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(730, 313, '2024', '27803', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(731, 313, '2023', '39661', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(732, 314, '2025', '44867', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(733, 314, '2024', '26950', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(734, 314, '2023', '37808', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(735, 315, '2025', '43871', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(736, 315, '2024', '27807', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(737, 315, '2023', '39657', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(738, 316, '2025', '43910', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(739, 316, '2024', '28620', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(740, 316, '2023', '38264', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(741, 317, '2025', '44731', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(742, 317, '2024', '28621', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(743, 317, '2023', '38279', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(744, 318, '2025', '44841', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(745, 318, '2024', '28616', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(746, 318, '2023', '38272', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(747, 319, '2025', '44876', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(748, 319, '2024', '28199', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(749, 319, '2023', '501604', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(750, 320, '2025', '44880', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(751, 320, '2024', '28196', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(752, 320, '2023', '501605', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(753, 321, '2025', '44879', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(754, 321, '2024', '28195', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(755, 321, '2023', '39506', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(756, 322, '2025', '44881', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(757, 322, '2024', '28194', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(758, 322, '2023', '39501', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(759, 323, '2025', '44882', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(760, 323, '2024', '28201', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(761, 323, '2023', '395509', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(762, 324, '2025', '44883', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(763, 324, '2024', '28202', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(764, 324, '2023', '39510', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(765, 325, '2025', '44884', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(766, 325, '2024', '28203', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(767, 325, '2023', '39511', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(768, 326, '2025', '44878', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(769, 326, '2024', '28204', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(770, 326, '2023', '39504', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(771, 327, '2025', '43487', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(772, 327, '2024', '26803', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(773, 327, '2023', '37653', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(774, 328, '2025', '44781', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(775, 328, '2024', '28198', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(776, 328, '2023', '39503', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(777, 329, '2025', '44782', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(778, 329, '2024', '28197', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(779, 329, '2023', '39502', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(780, 330, '2025', '44877', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(781, 330, '2024', '28205', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(782, 330, '2023', '39505', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(783, 331, '2025', '59939', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(784, 331, '2024', '28868', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(785, 331, '2023', '39684', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(786, 332, '2025', '44742', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(787, 332, '2024', '27001', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(788, 332, '2023', '37668', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(789, 333, '2025', '44730', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(790, 333, '2024', '28869', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(791, 333, '2023', '38694', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(792, 334, '2025', '43876', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(793, 334, '2024', '26984', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(794, 334, '2023', '37684', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(795, 335, '2025', '43830', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(796, 335, '2024', '28374', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(797, 335, '2023', '38400', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(798, 336, '2024', '28186', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(799, 336, '2023', '38399', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(800, 337, '2025', '44717', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(801, 337, '2024', '26989', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(802, 337, '2023', '37676', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(803, 338, '2025', '43807', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(804, 338, '2024', '28867', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(805, 338, '2023', '39691', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(806, 339, '2025', '43497', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(807, 339, '2024', '26994', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(808, 339, '2023', '37689', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(809, 340, '2025', '44729', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(810, 340, '2024', '27005', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(811, 340, '2023', '40353', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(812, 341, '2025', '43486', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(813, 341, '2024', '28852', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(814, 341, '2023', '38413', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(815, 342, '2023', '37679', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(816, 343, '2025', '45490', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(817, 343, '2024', '29362', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(818, 343, '2023', '39269', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(819, 344, '2025', '43821', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(820, 344, '2024', '28865', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(821, 344, '2023', '38396', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(822, 345, '2025', '44796', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(823, 345, '2024', '26995', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(824, 345, '2023', '37770', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(825, 346, '2025', '44806', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(826, 346, '2024', '28844', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(827, 347, '2025', '46195', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(828, 347, '2024', '29794', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(829, 347, '2023', '40925', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(830, 348, '2025', '44807', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(831, 348, '2024', '26988', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(832, 348, '2023', '37664', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(833, 349, '2025', '43943', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(834, 349, '2024', '28847', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(835, 349, '2023', '38403', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(836, 350, '2025', '44777', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(837, 350, '2024', '27006', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(838, 350, '2023', '38698', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(839, 351, '2025', '59941', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(840, 351, '2024', '28873', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(841, 352, '2025', '43907', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(842, 352, '2024', '28838', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(843, 352, '2023', '39697', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(844, 353, '2025', '44709', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(845, 353, '2024', '26997', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(846, 353, '2023', '37666', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(847, 354, '2025', '43888', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(848, 354, '2024', '27399', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(849, 354, '2023', '37768', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(850, 355, '2025', '44865', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(851, 355, '2024', '26991', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(852, 355, '2023', '37767', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(853, 356, '2025', '44885', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(854, 356, '2024', '27008', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(855, 356, '2023', '37672', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(856, 357, '2025', '44718', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(857, 357, '2024', '27003', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(858, 357, '2023', '37681', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(859, 358, '2025', '43905', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(860, 358, '2024', '28854', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(861, 358, '2023', '39699', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(862, 359, '2025', '43801', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(863, 360, '2025', '44866', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(864, 360, '2024', '27000', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(865, 360, '2023', '37683', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(866, 361, '2025', '43891', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(867, 361, '2024', '28849', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(868, 361, '2023', '38395', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(869, 362, '2025', '43935', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(870, 362, '2024', '28871', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(871, 362, '2023', '41680', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(872, 363, '2025', '44773', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(873, 363, '2024', '26990', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(874, 363, '2023', '37671', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(875, 364, '2025', '43811', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(876, 364, '2024', '28858', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(877, 364, '2023', '38409', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(878, 365, '2025', '44761', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(879, 365, '2024', '27007', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(880, 365, '2023', '37007', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(881, 366, '2025', '43914', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(882, 366, '2024', '28870', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(883, 367, '2025', '44824', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(884, 367, '2024', '28851', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(885, 367, '2023', '37688', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(886, 368, '2025', '43924', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(887, 368, '2024', '28857', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(888, 368, '2023', '38397', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(889, 369, '2025', '43846', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(890, 369, '2024', '26980', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(891, 369, '2023', '37772', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(892, 370, '2025', '44737', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(893, 370, '2024', '26962', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(894, 370, '2023', '37794', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(895, 371, '2025', '44739', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(896, 371, '2024', '26961', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(897, 371, '2023', '37793', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(898, 372, '2025', '43827', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(899, 372, '2024', '28815', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(900, 372, '2023', '39673', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(901, 373, '2025', '44821', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(902, 373, '2024', '26979', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(903, 373, '2023', '37771', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(904, 374, '2025', '44760', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(905, 374, '2024', '46762', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(906, 374, '2023', '41835', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(907, 375, '2025', '43816', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(908, 375, '2024', '28826', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(909, 375, '2023', '39670', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(910, 376, '2025', '44808', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(911, 376, '2024', '26983', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(912, 376, '2023', '37779', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(913, 377, '2025', '44809', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(914, 377, '2024', '26900', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(915, 377, '2023', '39481', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(916, 378, '2025', '45828', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(917, 379, '2025', '43854', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(918, 379, '2024', '27771', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(919, 379, '2023', '38777', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(920, 381, '2025', '44752', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(921, 382, '2025', '44720', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(922, 383, '2023', '37818', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(923, 386, '2025', '46061', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(924, 386, '2024', '28814', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(925, 386, '2023', '41868', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(926, 388, '2025', '44833', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(927, 390, '2025', '46212', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(928, 394, '2025', '44750', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(929, 395, '2025', '44721', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(930, 398, '2025', '44828', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(931, 403, '2025', '44832', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(932, 404, '2025', '43839', '2026-12-09 08:00:13', '2026-12-09 08:00:13'),
(933, 404, '2024', '27768', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(934, 404, '2023', '38774', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(935, 406, '2025', '44825', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(936, 407, '2025', '44829', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(937, 408, '2025', '44811', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(938, 408, '2024', '26942', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(939, 408, '2023', '37813', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(940, 411, '2025', '45822', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(941, 411, '2024', '29477', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(942, 411, '2023', '42195', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(943, 414, '2025', '44831', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(944, 415, '2025', '44749', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(945, 416, '2025', '43936', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(946, 416, '2024', '27773', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(947, 416, '2023', '38790', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(948, 418, '2025', '44812', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(949, 418, '2024', '26899', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(950, 418, '2023', '39482', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(951, 419, '2025', '44826', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(952, 420, '2025', '44724', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(953, 422, '2025', '44723', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(954, 423, '2025', '44751', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(955, 424, '2025', '44814', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(956, 424, '2024', '26941', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(957, 424, '2023', '37814', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(958, 426, '2025', '44722', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(959, 427, '2025', '46165', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(960, 428, '2025', '43851', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(961, 428, '2024', '27772', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(962, 428, '2023', '38791', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(963, 432, '2025', '44738', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(964, 441, '2025', '44835', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(965, 442, '2025', '44827', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(966, 444, '2025', '46180', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(967, 445, '2024', '27400', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(968, 445, '2023', '38711', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(969, 446, '2025', '44013', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(970, 447, '2025', '44917', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(971, 447, '2024', '27404', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(972, 447, '2023', '38714', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(973, 448, '2025', '43952', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(974, 448, '2024', '26801', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(975, 448, '2023', '37631', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(976, 449, '2025', '43953', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(977, 449, '2024', '26802', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(978, 449, '2023', '37633', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(979, 450, '2025', '43951', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(980, 450, '2024', '26800', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(981, 450, '2023', '37632', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(982, 451, '2025', '43982', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(983, 451, '2024', '27825', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(984, 451, '2023', '37654', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(985, 452, '2025', '44001', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(986, 452, '2024', '29779', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(987, 453, '2025', '43981', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(988, 453, '2024', '27829', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(989, 453, '2023', '37655', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(990, 454, '2025', '43995', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(991, 454, '2024', '27856', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(992, 454, '2023', '37652', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(993, 455, '2025', '43967', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(994, 455, '2024', '27848', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(995, 455, '2023', '37650', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(996, 456, '2025', '43968', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(997, 456, '2024', '27849', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(998, 457, '2025', '43963', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(999, 457, '2024', '27847', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1000, 457, '2023', '37649', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1001, 458, '2025', '43976', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1002, 458, '2024', '27846', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1003, 458, '2023', '37640', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1004, 459, '2025', '43965', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1005, 459, '2024', '27845', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1006, 459, '2023', '37639', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1007, 460, '2025', '43962', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1008, 460, '2024', '27831', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1009, 460, '2023', '37667', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1010, 461, '2024', '27822', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1011, 461, '2023', '37628', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1012, 462, '2025', '43996', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1013, 462, '2024', '26804', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1014, 462, '2023', '37645', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1015, 463, '2025', '43998', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1016, 463, '2024', '27857', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1017, 463, '2023', '37625', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1018, 464, '2025', '43994', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1019, 464, '2024', '27854', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1020, 464, '2023', '37623', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1021, 465, '2025', '43985', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1022, 465, '2024', '26806', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1023, 465, '2023', '37646', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1024, 466, '2025', '43983', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1025, 466, '2024', '27821', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1026, 466, '2023', '37634', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1027, 467, '2025', '43999', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1028, 467, '2024', '27860', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1029, 467, '2023', '37648', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1030, 468, '2025', '44000', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1031, 468, '2024', '27861', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1032, 468, '2023', '37630', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1033, 469, '2025', '43972', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1034, 469, '2024', '27835', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1035, 469, '2023', '37658', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1036, 470, '2025', '43964', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1037, 470, '2024', '27838', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1038, 470, '2023', '37662', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1039, 471, '2025', '43970', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1040, 471, '2024', '27836', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1041, 471, '2023', '37660', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1042, 472, '2025', '43969', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1043, 472, '2024', '27837', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1044, 472, '2023', '37661', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1045, 473, '2025', '43971', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1046, 473, '2024', '27839', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1047, 473, '2023', '37659', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1048, 474, '2025', '43993', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1049, 474, '2024', '27853', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1050, 474, '2023', '37619', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1051, 475, '2025', '43991', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1052, 475, '2024', '27850', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1053, 475, '2023', '37620', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1054, 478, '2025', '44004', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1055, 478, '2024', '27819', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1056, 478, '2023', '39456', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1057, 480, '2025', '43992', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1058, 480, '2024', '27852', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1059, 480, '2023', '37622', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1060, 481, '2025', '44010', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1061, 481, '2024', '28617', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1062, 481, '2023', '38267', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1063, 482, '2025', '43975', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1064, 482, '2024', '28618', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1065, 483, '2025', '43955', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1066, 483, '2024', '28748', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1067, 484, '2025', '43956', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1068, 484, '2024', '28755', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1069, 485, '2025', '43958', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1070, 485, '2024', '28754', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1071, 486, '2025', '43959', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1072, 486, '2024', '28750', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1073, 487, '2025', '43961', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1074, 488, '2025', '43956', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1075, 488, '2024', '27843', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1076, 489, '2025', '43978', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1077, 490, '2025', '44006', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1078, 490, '2024', '27799', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1079, 491, '2025', '44007', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1080, 491, '2024', '78878', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1081, 492, '2025', '44008', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1082, 492, '2024', '27808', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1083, 493, '2025', '44009', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1084, 493, '2024', '27806', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1085, 494, '2025', '43989', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1086, 494, '2024', '27828', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1087, 494, '2023', '37644', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1088, 495, '2025', '43987', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1089, 495, '2024', '27833', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1090, 495, '2023', '37624', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1091, 496, '2025', '43984', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1092, 496, '2024', '27832', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1093, 496, '2023', '37636', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1094, 497, '2025', '44002', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1095, 497, '2024', '27826', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1096, 497, '2023', '37643', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1097, 498, '2025', '43980', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1098, 498, '2024', '27827', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1099, 498, '2023', '37637', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1100, 499, '2025', '43990', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1101, 499, '2024', '27824', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1102, 499, '2023', '37638', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1103, 506, '2025', '43986', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1104, 506, '2024', '26805', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1105, 506, '2023', '39687', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1106, 507, '2025', '43979', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1107, 508, '2025', '43988', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1108, 509, '2025', '44003', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1109, 509, '2024', '27855', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1110, 510, '2025', '44013', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1111, 512, '2025', '45035', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1112, 512, '2024', '29053', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1113, 512, '2023', '39522', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1114, 513, '2025', '44852', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1115, 513, '2024', '27378', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1116, 513, '2023', '38665', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1117, 514, '2025', '44905', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1118, 514, '2024', '27383', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1119, 514, '2023', '38666', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1120, 515, '2025', '44859', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1121, 515, '2024', '27385', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1122, 515, '2023', '38679', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1123, 516, '2025', '45037', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1124, 516, '2024', '28386', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1125, 516, '2023', '39093', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1126, 517, '2025', '45006', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1127, 517, '2024', '28373', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1128, 517, '2023', '38686', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1129, 518, '2025', '45019', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1130, 518, '2024', '28378', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1131, 518, '2023', '39084', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1132, 519, '2025', '44893', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1133, 519, '2024', '27363', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1134, 519, '2023', '38681', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1135, 520, '2025', '44903', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1136, 520, '2024', '27357', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1137, 520, '2023', '39078', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1138, 521, '2025', '45027', '2026-12-09 08:00:14', '2026-12-09 08:00:14'),
(1139, 521, '2024', '28359', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1140, 521, '2023', '39069', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1141, 522, '2025', '45033', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1142, 522, '2024', '28369', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1143, 522, '2023', '38651', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1144, 523, '2025', '45011', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1145, 523, '2024', '28379', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1146, 523, '2023', '39059', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1147, 524, '2025', '44902', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1148, 524, '2024', '27369', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1149, 524, '2023', '39544', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1150, 525, '2025', '44912', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1151, 525, '2024', '27376', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1152, 525, '2023', '38662', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1153, 526, '2025', '44910', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1154, 526, '2024', '27358', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1155, 526, '2023', '39534', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1156, 527, '2025', '45018', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1157, 527, '2024', '28363', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1158, 527, '2023', '39070', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1159, 528, '2025', '44890', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1160, 528, '2024', '27392', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1161, 528, '2023', '38682', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1162, 529, '2025', '44855', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1163, 529, '2024', '28360', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1164, 529, '2023', '39067', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1165, 530, '2025', '45029', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1166, 530, '2024', '28357', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1167, 530, '2023', '39085', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1168, 531, '2025', '44851', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1169, 531, '2024', '27360', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1170, 531, '2023', '39089', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1171, 532, '2025', '44914', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1172, 532, '2024', '27380', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1173, 532, '2023', '38655', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1174, 533, '2025', '44901', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1175, 533, '2024', '27389', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1176, 533, '2023', '38661', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1177, 534, '2025', '44854', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1178, 534, '2024', '27372', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1179, 534, '2023', '38652', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1180, 535, '2025', '45031', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1181, 535, '2024', '28380', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1182, 535, '2023', '39518', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1183, 536, '2025', '44897', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1184, 536, '2024', '27382', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1185, 536, '2023', '38685', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1186, 537, '2025', '44853', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1187, 537, '2024', '27390', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1188, 537, '2023', '38680', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1189, 538, '2025', '44857', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1190, 538, '2024', '27375', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1191, 538, '2023', '39529', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1192, 539, '2025', '46707', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1193, 539, '2024', '28375', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1194, 539, '2023', '39076', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1195, 540, '2025', '44856', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1196, 540, '2024', '27379', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1197, 540, '2023', '38660', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1198, 541, '2025', '44900', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1199, 541, '2024', '27386', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1200, 541, '2023', '38671', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1201, 542, '2025', '44886', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1202, 542, '2024', '27364', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1203, 542, '2023', '38674', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1204, 543, '2025', '44858', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1205, 543, '2024', '27362', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1206, 543, '2023', '38675', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1207, 544, '2025', '44887', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1208, 544, '2024', '27388', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1209, 544, '2023', '39067', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1210, 545, '2025', '44898', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1211, 545, '2024', '27384', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1212, 545, '2023', '38657', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1213, 546, '2025', '43699', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1214, 546, '2024', '28391', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1215, 546, '2023', '39097', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1216, 547, '2025', '43700', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1217, 547, '2024', '28392', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1218, 547, '2023', '39098', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1219, 548, '2025', '45001', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1220, 548, '2024', '28388', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1221, 548, '2023', '39096', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1222, 549, '2025', '45002', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1223, 549, '2024', '28389', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1224, 550, '2025', '45040', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1225, 550, '2024', '28348', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1226, 550, '2023', '39543', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1227, 551, '2025', '45017', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1228, 551, '2024', '28362', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1229, 551, '2023', '39065', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1230, 552, '2025', '45004', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1231, 552, '2024', '28374', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1232, 552, '2023', '39061', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1233, 553, '2025', '45022', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1234, 553, '2024', '28370', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1235, 553, '2023', '39086', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1236, 554, '2025', '45012', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1237, 554, '2024', '28376', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1238, 554, '2023', '39058', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1239, 555, '2025', '45020', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1240, 555, '2024', '28356', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1241, 555, '2023', '40104', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1242, 556, '2025', '46699', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1243, 556, '2024', '29621', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1244, 556, '2023', '39068', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1245, 557, '2025', '44911', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1246, 557, '2024', '27359', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1247, 557, '2023', '38697', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1248, 558, '2025', '45009', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1249, 558, '2024', '28365', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1250, 558, '2023', '39083', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1251, 559, '2025', '45028', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1252, 560, '2025', '46709', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1253, 560, '2024', '29633', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1254, 560, '2023', '39532', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1255, 561, '2025', '45008', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1256, 561, '2024', '29055', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1257, 561, '2023', '39586', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1258, 562, '2025', '44913', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1259, 562, '2024', '27361', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1260, 562, '2023', '39542', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1261, 563, '2025', '45024', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1262, 563, '2024', '28355', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1263, 563, '2023', '39071', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1264, 564, '2025', '45014', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1265, 564, '2024', '27381', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1266, 564, '2023', '38696', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1267, 565, '2025', '45025', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1268, 565, '2024', '28377', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1269, 565, '2023', '39066', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1270, 566, '2025', '44072', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1271, 566, '2024', '29103', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1272, 566, '2023', '38954', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1273, 567, '2025', '45003', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1274, 567, '2024', '28385', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1275, 567, '2023', '39094', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1276, 568, '2025', '44909', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1277, 568, '2024', '27365', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1278, 568, '2023', '38656', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1279, 569, '2025', '45010', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1280, 569, '2024', '27394', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1281, 569, '2023', '38683', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1282, 570, '2025', '45129', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1283, 570, '2024', '28349', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1284, 570, '2023', '39075', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1285, 571, '2025', '45015', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1286, 571, '2024', '28372', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1287, 571, '2023', '39077', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1288, 572, '2025', '44904', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1289, 572, '2024', '27368', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1290, 572, '2023', '38689', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1291, 573, '2025', '44891', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1292, 573, '2024', '27393', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1293, 573, '2023', '38653', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1294, 574, '2025', '45030', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1295, 574, '2024', '28358', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1296, 574, '2023', '39056', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1297, 575, '2025', '45026', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1298, 575, '2024', '28381', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1299, 575, '2023', '39072', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1300, 576, '2025', '44906', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1301, 576, '2024', '27367', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1302, 576, '2023', '38688', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1303, 577, '2025', '45036', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1304, 577, '2024', '28366', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1305, 577, '2023', '39064', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1306, 578, '2025', '45032', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1307, 578, '2024', '28353', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1308, 578, '2023', '39090', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1309, 579, '2025', '45039', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1310, 579, '2024', '28384', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1311, 579, '2023', '39082', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1312, 580, '2025', '45005', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1313, 580, '2024', '28361', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1314, 580, '2023', '38664', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1315, 581, '2025', '45023', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1316, 581, '2024', '28367', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1317, 581, '2023', '39057', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1318, 582, '2025', '46048', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1319, 582, '2024', '61770', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1320, 582, '2023', '75315', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1321, 583, '2025', '46363', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1322, 583, '2024', '61745', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1323, 583, '2023', '62582', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1324, 584, '2025', '46350', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1325, 584, '2024', '62373', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1326, 584, '2023', '64122', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1327, 585, '2025', '45532', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1328, 585, '2024', '61767', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1329, 585, '2023', '75324', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1330, 586, '2025', '46318', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1331, 586, '2024', '61750', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1332, 586, '2023', '75317', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1333, 587, '2025', '46310', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1334, 587, '2024', '61749', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1335, 587, '2023', '75308', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1336, 588, '2025', '46349', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1337, 588, '2024', '62372', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1338, 588, '2023', '64128', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1339, 589, '2025', '46315', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1340, 589, '2024', '61763', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1341, 589, '2023', '64529', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1342, 590, '2025', '45041', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1343, 590, '2024', '28390', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1344, 590, '2023', '39099', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1345, 591, '2025', '44229', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1346, 591, '2024', '27353', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1347, 591, '2023', '38759', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1348, 592, '2025', '44230', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1349, 592, '2024', '27354', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1350, 592, '2023', '38758', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1351, 593, '2025', '44206', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1352, 594, '2025', '44207', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1353, 595, '2025', '44226', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1354, 595, '2024', '27336', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1355, 595, '2023', '38754', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1356, 596, '2025', '44215', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1357, 596, '2024', '27340', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1358, 596, '2023', '38735', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1359, 597, '2025', '44895', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1360, 597, '2024', '27370', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1361, 597, '2023', '38673', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1362, 598, '2025', '44213', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1363, 598, '2024', '27351', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1364, 598, '2023', '38741', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1365, 599, '2025', '44219', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1366, 599, '2024', '27328', '2026-12-09 08:00:15', '2026-12-09 08:00:15');
INSERT INTO `bien_codigos_inventario` (`id`, `bien_id`, `anio`, `codigo_inventario`, `created_at`, `updated_at`) VALUES
(1367, 599, '2023', '38724', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1368, 600, '2025', '44225', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1369, 600, '2024', '27317', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1370, 600, '2023', '38733', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1371, 601, '2025', '44223', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1372, 601, '2024', '27339', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1373, 601, '2023', '38753', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1374, 602, '2025', '44227', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1375, 602, '2024', '28673', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1376, 602, '2023', '39328', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1377, 603, '2025', '44198', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1378, 603, '2024', '27323', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1379, 603, '2023', '38744', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1380, 604, '2025', '44201', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1381, 604, '2024', '27338', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1382, 604, '2023', '38739', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1383, 605, '2025', '44217', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1384, 605, '2024', '29640', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1385, 605, '2023', '39356', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1386, 606, '2025', '44202', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1387, 606, '2024', '27341', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1388, 606, '2023', '38746', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1389, 607, '2025', '44204', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1390, 607, '2024', '27329', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1391, 607, '2023', '38738', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1392, 608, '2025', '46321', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1393, 608, '2024', '28627', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1394, 608, '2023', '39885', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1395, 609, '2025', '44907', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1396, 609, '2024', '29650', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1397, 609, '2023', '39895', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1398, 610, '2025', '44197', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1399, 610, '2024', '27345', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1400, 610, '2023', '39222', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1401, 611, '2025', '44216', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1402, 611, '2024', '27322', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1403, 611, '2023', '38727', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1404, 612, '2025', '44894', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1405, 612, '2024', '27395', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1406, 612, '2023', '39073', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1407, 613, '2025', '45013', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1408, 613, '2024', '29038', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1409, 613, '2023', '38905', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1410, 614, '2025', '44222', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1411, 614, '2024', '27344', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1412, 614, '2023', '38730', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1413, 615, '2025', '44214', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1414, 615, '2024', '27321', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1415, 615, '2023', '38728', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1416, 616, '2025', '46322', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1417, 616, '2024', '28637', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1418, 616, '2023', '39879', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1419, 617, '2025', '44218', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1420, 617, '2024', '27334', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1421, 617, '2023', '39517', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1422, 618, '2025', '44209', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1423, 618, '2024', '27315', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1424, 618, '2023', '38748', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1425, 619, '2025', '44208', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1426, 619, '2024', '27332', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1427, 619, '2023', '38749', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1428, 620, '2025', '44194', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1429, 620, '2024', '27319', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1430, 620, '2023', '38751', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1431, 621, '2025', '44221', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1432, 621, '2024', '27326', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1433, 621, '2023', '38750', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1434, 622, '2025', '44195', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1435, 622, '2024', '27348', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1436, 622, '2023', '38756', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1437, 623, '2025', '44193', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1438, 623, '2024', '27333', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1439, 623, '2023', '38737', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1440, 624, '2025', '44860', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1441, 624, '2024', '27377', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1442, 624, '2023', '38658', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1443, 625, '2025', '44224', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1444, 625, '2024', '27347', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1445, 625, '2023', '38725', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1446, 626, '2025', '44205', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1447, 626, '2024', '27318', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1448, 626, '2023', '38726', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1449, 627, '2025', '44199', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1450, 627, '2024', '27343', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1451, 627, '2023', '40859', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1452, 628, '2025', '44203', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1453, 628, '2024', '27330', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1454, 628, '2023', '38740', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1455, 629, '2025', '44220', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1456, 629, '2024', '27324', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1457, 629, '2023', '38757', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1458, 630, '2025', '44196', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1459, 630, '2024', '27331', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1460, 630, '2023', '38729', '2026-12-09 08:00:15', '2026-12-09 08:00:15'),
(1462, 631, '2026', '1547', '2026-12-09 08:17:27', '2026-12-09 08:17:27');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estados`
--

CREATE TABLE `estados` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `estados`
--

INSERT INTO `estados` (`id`, `nombre`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'NUEVO', NULL, NULL, '2026-10-01 04:53:41', '2026-10-01 04:53:41', NULL),
(2, 'BUENO', NULL, NULL, '2026-10-01 04:53:41', '2026-10-01 04:53:41', NULL),
(3, 'REGULAR', NULL, NULL, '2026-10-01 04:53:41', '2026-10-01 04:53:41', NULL),
(4, 'MALO', NULL, NULL, '2026-10-01 04:53:41', '2026-10-01 04:53:41', NULL),
(5, 'ACTIVO', 1, 1, '2026-11-19 02:38:34', '2026-11-19 06:02:50', NULL),
(6, 'INACTIVO', 1, NULL, '2026-11-19 02:38:45', '2026-11-19 02:38:45', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `grupos`
--

CREATE TABLE `grupos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `programa_estudio_id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `grupos`
--

INSERT INTO `grupos` (`id`, `programa_estudio_id`, `nombre`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(13, 14, 'PC-1', 10, NULL, '2026-11-19 06:18:52', '2026-11-19 06:18:52', NULL),
(14, 14, 'PC-2', 10, NULL, '2026-11-19 06:19:04', '2026-11-19 06:19:04', NULL),
(17, 14, 'COMPUTADORAS', 1, NULL, '2026-11-19 06:21:59', '2026-11-19 06:21:59', NULL),
(18, 17, 'PC-01', 11, NULL, '2026-11-19 07:08:21', '2026-11-19 07:08:21', NULL),
(19, 17, 'EQUIPOS DE AUDIO Y SONIDO', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(20, 17, 'CAMARAS Y VIDEO', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(21, 17, 'ILUMINACION DE ESTUDIO', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(22, 17, 'ESTACIONES DE EDICION', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(23, 17, 'EQUIPOS DE COMPUTO', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(24, 17, 'MOBILIARIO DE ESTUDIO', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(25, 17, 'REDES Y TRANSMISION', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(26, 17, 'PERIFERICOS MULTIMEDIA', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(27, 17, 'PROYECCION Y PANTALLAS', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(28, 17, 'ACCESORIOS FOTOGRAFICOS', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(29, 14, 'MOBILIARIO DE AULA', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(30, 14, 'MOBILIARIO DE OFICINA', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(31, 14, 'EQUIPOS INFORMATICOS', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(32, 14, 'IMPRESION Y ESCANEO', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(33, 14, 'CLIMATIZACION', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(34, 14, 'AUDIOVISUALES DE AULA', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(35, 14, 'ARCHIVADORES Y ESTANTES', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(36, 14, 'COMUNICACIONES', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(37, 14, 'ENERGIA Y RESPALDO', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(38, 14, 'SEGURIDAD Y CONTROL', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(39, 18, 'SERVIDORES Y NETWORKING', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(40, 18, 'ESTACIONES DE PROGRAMACION', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(41, 19, 'EQUIPAMIENTO DE OFICINA', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(42, 19, 'MOBILIARIO ADMINISTRATIVO', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(43, 20, 'DIAGNOSTICO Y ESCANEO VEHICULAR', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(44, 20, 'HERRAMIENTAS MECATRONICAS', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(45, 21, 'COMPUTO CONTABLE', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(46, 21, 'ARCHIVO DOCUMENTARIO', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(47, 22, 'TABLEROS Y MEDICION ELECTRICA', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(48, 23, 'MAQUINARIA METALMECANICA', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(49, 18, 'PC01', 1, NULL, '2026-11-22 23:23:50', '2026-11-22 23:23:50', NULL),
(50, 18, 'PC03', 15, NULL, '2026-11-23 01:07:17', '2026-11-23 01:07:17', NULL),
(61, 26, 'EQUIPOS DE COMPUTO', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(62, 26, 'SEGURIDAD ELECTRONICA', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(63, 26, 'MOBILIARIO ESCOLAR Y OFICINA', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(64, 26, 'AUDIO Y PROYECCION', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(65, 26, 'EQUIPOS DE LABORATORIO', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(66, 18, 'GENERAL', 14, NULL, '2026-12-09 01:14:16', '2026-12-09 01:14:16', NULL),
(67, 18, 'PC02', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(68, 18, 'PC04', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(69, 18, 'PC05', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(70, 18, 'PC06', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(71, 18, 'PC07', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(72, 18, 'PC08', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(73, 18, 'PC09', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(74, 18, 'PC10', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(75, 18, 'PC11', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(76, 18, 'PC12', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(77, 18, 'PC13', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(78, 18, 'PC14', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(79, 18, 'PC15', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(80, 18, 'PC16', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(81, 18, 'PC17', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(82, 18, 'PC18', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(83, 18, 'PC19', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(84, 18, 'PC20', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(85, 18, 'MUEBLES Y OTROS BIENES', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(118, 18, 'PC21', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(119, 18, 'PC22', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(120, 18, 'PC23', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(121, 18, 'PC24', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(122, 18, 'PC25', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(123, 18, 'PC26', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(124, 18, 'PC27', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(125, 18, 'PC28', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(126, 18, 'PC29', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(127, 18, 'PC30', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(128, 18, 'OTROS  EQUIPOS', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(129, 18, 'MUEBLES Y BIENES DIVERSOS', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(130, 18, 'PC 01', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(131, 18, 'PC 02', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(132, 18, 'PC 03', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(133, 18, 'PC 04', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(134, 18, 'PC 05', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(135, 18, 'PC 06', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(136, 18, 'PC 07', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(137, 18, 'PC 08', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(138, 18, 'PC 09', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(139, 18, 'PC 10', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(140, 18, 'PC 11', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(141, 18, 'PC 12', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(142, 18, 'PC 13', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(143, 18, 'PC 14', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(144, 18, 'PC 15', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(145, 18, 'PC 16', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(146, 18, 'PC 17', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(147, 18, 'PC 18', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(148, 18, 'PC 19', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(149, 18, 'PC 20', 14, NULL, '2026-12-09 08:00:10', '2026-12-09 08:00:10', NULL),
(150, 18, 'PC 21', 14, NULL, '2026-12-09 08:00:11', '2026-12-09 08:00:11', NULL),
(151, 18, 'PC 22', 14, NULL, '2026-12-09 08:00:11', '2026-12-09 08:00:11', NULL),
(152, 18, 'PC 23', 14, NULL, '2026-12-09 08:00:11', '2026-12-09 08:00:11', NULL),
(153, 18, 'PC 24', 14, NULL, '2026-12-09 08:00:11', '2026-12-09 08:00:11', NULL),
(154, 18, 'PC 25', 14, NULL, '2026-12-09 08:00:11', '2026-12-09 08:00:11', NULL),
(155, 18, 'PC 26', 14, NULL, '2026-12-09 08:00:11', '2026-12-09 08:00:11', NULL),
(156, 18, 'PC 27', 14, NULL, '2026-12-09 08:00:11', '2026-12-09 08:00:11', NULL),
(157, 18, 'PC 28', 14, NULL, '2026-12-09 08:00:11', '2026-12-09 08:00:11', NULL),
(158, 18, 'PC 29', 14, NULL, '2026-12-09 08:00:11', '2026-12-09 08:00:11', NULL),
(159, 18, 'PC 30', 14, NULL, '2026-12-09 08:00:11', '2026-12-09 08:00:11', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `instituciones`
--

CREATE TABLE `instituciones` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ruc` char(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `tipo` varchar(20) NOT NULL DEFAULT 'INSTITUTO',
  `direccion` varchar(150) DEFAULT NULL,
  `encabezado` varchar(120) DEFAULT NULL,
  `logo_ruta` varchar(200) DEFAULT NULL,
  `mostrar_logo_drelm` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `instituciones`
--

INSERT INTO `instituciones` (`id`, `ruc`, `nombre`, `tipo`, `direccion`, `encabezado`, `logo_ruta`, `mostrar_logo_drelm`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, '11111111111', 'IESTP JULIO C. TELLO', 'INSTITUTO', 'Villa El Salvador', NULL, NULL, 1, NULL, 1, '2026-10-01 04:53:41', '2026-11-21 04:33:49', '2026-11-21 04:33:49'),
(2, '20279889208', 'PRISMA', 'COLEGIO', 'Villa EL Salvador 15834', 'I.E.P|PRISMA', 'logos/lqwmzijpDplUTP8l8pqObeIuM0xjuShXrA89yDsL.png', 1, 1, 1, '2026-11-12 19:34:43', '2026-12-01 03:32:10', NULL),
(5, '33333333333', 'JUAN PABLO', 'INSTITUTO', 'por alla', NULL, NULL, 0, 1, NULL, '2026-11-18 09:33:13', '2026-11-18 09:33:13', NULL),
(8, '20517637859', 'IESTP \"LURÍN\"', 'INSTITUTO', 'AA.HH. Villa Alejandro Mz. K Lote 15-16 1era Etapa, Lurín, Perú', NULL, NULL, 0, 1, 1, '2026-11-19 11:14:17', '2026-11-19 11:59:42', NULL),
(9, '20330611023', 'IESTP JULIO C.TELLO', 'INSTITUTO', 'Bolivar n° 100, Villa EL Salvador 15834', 'I.E.S.T.P|JULIO CESAR|TELLO', 'logos/RIXatL0vxOrSfLsCun1yaRCBg4gaR0DMADfclZzR.jpg', 1, 1, 1, '2026-11-21 04:29:26', '2026-12-09 09:30:09', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventarios`
--

CREATE TABLE `inventarios` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `programa_estudio_id` bigint(20) UNSIGNED NOT NULL,
  `serie` char(4) NOT NULL,
  `numero` varchar(8) NOT NULL,
  `sala_id` bigint(20) UNSIGNED NOT NULL,
  `nombre_sala` varchar(60) NOT NULL,
  `coordinador_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nombre_coordinador` varchar(100) DEFAULT NULL,
  `asistente_t1_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nombre_asistente_t1` varchar(100) DEFAULT NULL,
  `asistente_t2_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nombre_asistente_t2` varchar(100) DEFAULT NULL,
  `fecha_entrega` date DEFAULT NULL,
  `observacion` varchar(500) DEFAULT NULL,
  `estado_inventario` enum('ABIERTO','CERRADO','ANULADO') NOT NULL DEFAULT 'ABIERTO',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `inventarios`
--

INSERT INTO `inventarios` (`id`, `programa_estudio_id`, `serie`, `numero`, `sala_id`, `nombre_sala`, `coordinador_id`, `nombre_coordinador`, `asistente_t1_id`, `nombre_asistente_t1`, `asistente_t2_id`, `nombre_asistente_t2`, `fecha_entrega`, `observacion`, `estado_inventario`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 18, '2026', '1', 115, 'LABORATORIO DE CÓMPUTO NRO 01', 10, 'BRAVO PEDRO', 9, 'SANCHEZ TEO', 8, 'DELGADO HERRERA EDUARDO ANDRES', '2026-12-11', NULL, 'CERRADO', 14, 14, '2026-12-09 08:00:39', '2026-12-09 08:00:44', NULL),
(2, 19, '2026', '1', 83, 'AULA DE AUDITORIA FINANCIERA', 11, 'MENDOZA RIOS CARLOS ALBERTO', 12, 'PAREDES SALAZAR LUCIA FERNANDA', 13, 'TORRES VILLANUEVA DIEGO ARMANDO', '2026-12-18', NULL, 'CERRADO', 18, 18, '2026-12-09 08:10:01', '2026-12-09 08:10:06', NULL),
(3, 19, '2026', '2', 83, 'AULA DE AUDITORIA FINANCIERA', 11, 'MENDOZA RIOS CARLOS ALBERTO', 12, 'PAREDES SALAZAR LUCIA FERNANDA', 13, 'TORRES VILLANUEVA DIEGO ARMANDO', '2026-12-12', NULL, 'CERRADO', 18, 18, '2026-12-09 08:11:39', '2026-12-09 08:11:46', NULL),
(4, 19, '2026', '3', 83, 'AULA DE AUDITORIA FINANCIERA', 11, 'MENDOZA RIOS CARLOS ALBERTO', 12, 'PAREDES SALAZAR LUCIA FERNANDA', 13, 'TORRES VILLANUEVA DIEGO ARMANDO', '2026-12-22', NULL, 'CERRADO', 18, 18, '2026-12-09 08:16:45', '2026-12-09 08:16:49', NULL),
(5, 19, '2026', '4', 83, 'AULA DE AUDITORIA FINANCIERA', 11, 'MENDOZA RIOS CARLOS ALBERTO', 12, 'PAREDES SALAZAR LUCIA FERNANDA', 13, 'TORRES VILLANUEVA DIEGO ARMANDO', '2026-12-04', NULL, 'CERRADO', 18, 18, '2026-12-09 08:20:50', '2026-12-09 08:20:55', NULL),
(6, 19, '2026', '5', 83, 'AULA DE AUDITORIA FINANCIERA', 11, 'MENDOZA RIOS CARLOS ALBERTO', 12, 'PAREDES SALAZAR LUCIA FERNANDA', 13, 'TORRES VILLANUEVA DIEGO ARMANDO', '2026-12-04', NULL, 'CERRADO', 1, 1, '2026-12-09 09:26:00', '2026-12-09 09:26:00', NULL),
(7, 19, '2026', '6', 83, 'AULA DE AUDITORIA FINANCIERA', 11, 'MENDOZA RIOS CARLOS ALBERTO', 12, 'PAREDES SALAZAR LUCIA FERNANDA', 13, 'TORRES VILLANUEVA DIEGO ARMANDO', '2026-12-11', NULL, 'ABIERTO', 1, NULL, '2026-12-09 09:30:27', '2026-12-09 09:30:27', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_detalles`
--

CREATE TABLE `inventario_detalles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `inventario_id` bigint(20) UNSIGNED NOT NULL,
  `bien_id` bigint(20) UNSIGNED NOT NULL,
  `grupo_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nombre_grupo` varchar(60) DEFAULT NULL,
  `nro_drelm` varchar(10) DEFAULT NULL,
  `cbi` varchar(10) NOT NULL,
  `tipo_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nombre_tipo` varchar(60) DEFAULT NULL,
  `descripcion` varchar(100) NOT NULL,
  `marca_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nombre_marca` varchar(60) DEFAULT NULL,
  `modelo_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nombre_modelo` varchar(60) DEFAULT NULL,
  `serie_medida` varchar(100) DEFAULT NULL,
  `estado_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nombre_estado` varchar(60) DEFAULT NULL,
  `otras_especificaciones` varchar(100) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `inventario_detalles`
--

INSERT INTO `inventario_detalles` (`id`, `inventario_id`, `bien_id`, `grupo_id`, `nombre_grupo`, `nro_drelm`, `cbi`, `tipo_id`, `nombre_tipo`, `descripcion`, `marca_id`, `nombre_marca`, `modelo_id`, `nombre_modelo`, `serie_medida`, `estado_id`, `nombre_estado`, `otras_especificaciones`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 130, 'PC 01', NULL, '266474', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80215S2', 2, 'BUENO', 'INTEL CORE I7-7700 @ 3.60GHZ | 16 GB RAM (2X8GB DDR4 @ 2400MHZ) | HDD 1 TB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(2, 1, 2, 130, 'PC 01', NULL, '266428', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK75019PK/23.8\"', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(3, 1, 3, 130, 'PC 01', NULL, '266471', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 268, 'KU-1156', 'BEXLOALA971UY', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(4, 1, 4, 130, 'PC 01', NULL, 'SCED4E1847', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 269, 'M-U0010-O', 'FCMHHOAKZA1ITF', 2, 'BUENO', 'OPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(5, 1, 5, 131, 'PC 02', NULL, '266519', 115, 'EQUIPO / MOBILIARIO', 'MODULO COMP.', NULL, NULL, NULL, NULL, '1.20X0.71X0.71 ALTO(PARA 2 PC)', 3, 'REGULAR', 'MADERA/MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(6, 1, 6, 131, 'PC 02', NULL, '266475', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8021076', 2, 'BUENO', 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(7, 1, 7, 131, 'PC 02', NULL, '709890', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 270, 'V214A', 'CNC8170RTY', 2, 'BUENO', 'PANTALLA LED 20.7\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(8, 1, 8, 131, 'PC 02', NULL, '705708', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 271, 'KBAR211', NULL, 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(9, 1, 9, 131, 'PC 02', NULL, 'SC8C44F8BF', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', NULL, 2, 'BUENO', 'OPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(10, 1, 10, 132, 'PC 03', NULL, '266476', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8020YK8', 2, 'BUENO', 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(11, 1, 11, 132, 'PC 03', NULL, '266434', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK75019PD', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(12, 1, 12, 132, 'PC 03', NULL, '266462', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'BEXJL0BV8993XR', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(13, 1, 13, 132, 'PC 03', NULL, 'SCA0596E9E', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'FCMHHA0A67991G9', 2, 'BUENO', 'OPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(14, 1, 14, 133, 'PC 04', NULL, '266520', 115, 'EQUIPO / MOBILIARIO', 'MODULO COMP.', NULL, NULL, NULL, NULL, '1.23X0.60 X0.75ALTO(PARA 2 PC)', 3, 'REGULAR', 'MADERA/MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(15, 1, 15, 133, 'PC 04', NULL, '266477', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL802161H', 2, 'BUENO', 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(16, 1, 16, 133, 'PC 04', NULL, '266315', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 274, 'HP V241P', '3CQ5353CJZ', 2, 'BUENO', 'PANTALLA LED 23.6\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(17, 1, 17, 133, 'PC 04', NULL, '266459', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'BEXJL0BV8993TA', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(18, 1, 18, 133, 'PC 04', NULL, 'SC296B635D', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'FCMHH0AKZA1J69', 2, 'BUENO', 'OPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(19, 1, 19, 134, 'PC 05', NULL, '266478', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL802164C', 2, 'BUENO', 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(20, 1, 20, 134, 'PC 05', NULL, '266432', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7241VVX', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(21, 1, 21, 134, 'PC 05', NULL, '265862', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'BEXJL0B5Y861IJ', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(22, 1, 22, 134, 'PC 05', NULL, 'SCFBC74D67', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'FCMHHOA199CMR8', 2, 'BUENO', 'OPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(23, 1, 23, 135, 'PC 06', NULL, '266521', 115, 'EQUIPO / MOBILIARIO', 'MODULO COMP.', NULL, NULL, NULL, NULL, '1.23X0.60 X0.75ALTO(PARA 2 PC)', 3, 'REGULAR', 'MADERA/MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(24, 1, 24, 135, 'PC 06', NULL, '266479', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8020YK3', 2, 'BUENO', 'CORE I7-7700 / 24GB RAM / HDD 1TB SEAGATE', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(25, 1, 25, 135, 'PC 06', NULL, '266443', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK75019P5', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(26, 1, 26, 135, 'PC 06', NULL, '705722', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', NULL, 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(27, 1, 27, 135, 'PC 06', NULL, 'SC455A3FB4', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 31, 'DELL', 275, 'MS116T1', 'CN-0PRDV9-LO300-97P-00X1', 2, 'BUENO', 'OPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(28, 1, 28, 136, 'PC 07', NULL, '266486', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80215KW', 2, 'BUENO', 'CORE I7-7700 / 8GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(29, 1, 29, 136, 'PC 07', NULL, '266438', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7241V1Z', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(30, 1, 30, 136, 'PC 07', NULL, '266455', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', NULL, 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(31, 1, 31, 136, 'PC 07', NULL, 'SC158A2F40', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', NULL, 2, 'BUENO', 'OPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(32, 1, 32, 136, 'PC 07', NULL, '266526', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA/MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(33, 1, 33, 137, 'PC 08', NULL, '266487', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8021614', 2, 'BUENO', 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(34, 1, 34, 137, 'PC 08', NULL, '266440', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7241VTN', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(35, 1, 35, 137, 'PC 08', NULL, '266454', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BVB993VU', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(36, 1, 36, 137, 'PC 08', NULL, 'SC20E62400', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHH0AKZA01SA', 2, 'BUENO', 'OPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(37, 1, 37, 137, 'PC 08', NULL, '265839', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA/MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(38, 1, 38, 138, 'PC 09', NULL, '266484', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8021613', 2, 'BUENO', 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(39, 1, 39, 138, 'PC 09', NULL, 'SC4A4009EC', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 187, 'LENOVO', 276, 'E2054A / 60DF-AAR1-WW', 'VK277829', 2, 'BUENO', 'PANTALLA LED 19.5\" / VGA / MTM 60DF-AAR1-WW', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(40, 1, 40, 138, 'PC 09', NULL, '266466', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 271, 'KBAR211', 'CT: BEXJL0ALA9722H', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(41, 1, 41, 138, 'PC 09', NULL, 'SCED0BE64E', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', NULL, 2, 'BUENO', 'OPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(42, 1, 42, 138, 'PC 09', NULL, '266527', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA/MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(43, 1, 43, 139, 'PC 10', NULL, '266485', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL802105P', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(44, 1, 44, 139, 'PC 10', NULL, '266419', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N2G', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(45, 1, 45, 139, 'PC 10', NULL, '266458', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'BEXJL0BVB993T3', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(46, 1, 46, 139, 'PC 10', NULL, 'SCE92AD679', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'FCMHHOAKZA0IK5', 2, 'BUENO', 'OPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(47, 1, 47, 139, 'PC 10', NULL, '265835', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA/MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(48, 1, 48, 140, 'PC 11', NULL, '266482', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80210CH', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / HDD 1TB SEAGATE', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(49, 1, 49, 140, 'PC 11', NULL, '266441', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7150R2M', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(50, 1, 50, 140, 'PC 11', NULL, 'SC6C5B6E2B', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'BEXJLOBSYB44BK', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(51, 1, 51, 140, 'PC 11', NULL, 'SC1E6729C7', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'FCMHHOA6799I8Z', 2, 'BUENO', 'OPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(52, 1, 52, 140, 'PC 11', NULL, '265837', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA/MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(53, 1, 53, 141, 'PC 12', NULL, '266483', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80215PL', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(54, 1, 54, 141, 'PC 12', NULL, '266423', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK75019PN', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(55, 1, 55, 141, 'PC 12', NULL, '266468', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 271, 'KBAR211', 'BEXJLOALA971T', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(56, 1, 56, 141, 'PC 12', NULL, 'SC4CB50CEB', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'FCMHHOAKZA00N6', 2, 'BUENO', 'OPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(57, 1, 57, 141, 'PC 12', NULL, '266534', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA/MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(58, 1, 58, 142, 'PC 13', NULL, '266501', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL802162F', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(59, 1, 59, 142, 'PC 13', NULL, '266424', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N2V', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(60, 1, 60, 142, 'PC 13', NULL, '266453', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'BEXJL0BV8993W6', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(61, 1, 61, 142, 'PC 13', NULL, 'SC872FAD40', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'FCMHHOAKZA0375', 2, 'BUENO', 'OPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(62, 1, 62, 143, 'PC 14', NULL, '265849', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA/MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(63, 1, 63, 143, 'PC 14', NULL, '266500', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80210C8', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(64, 1, 64, 143, 'PC 14', NULL, '266421', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N1V', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(65, 1, 65, 143, 'PC 14', NULL, '266449', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'BEXJL0BV8993SZ', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(66, 1, 66, 143, 'PC 14', NULL, 'SC887069F0', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'FCMHHOAKZA032V', 2, 'BUENO', 'OPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(67, 1, 67, 144, 'PC 15', NULL, '266488', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL802161J', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(68, 1, 68, 144, 'PC 15', NULL, '266430', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK75019PP', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(69, 1, 69, 144, 'PC 15', NULL, '705674', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0B5YB448U', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(70, 1, 70, 144, 'PC 15', NULL, 'SCBB03E19E', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZ924Z3', 2, 'BUENO', 'ÓPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(71, 1, 71, 144, 'PC 15', NULL, '266540', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(72, 1, 72, 145, 'PC 16', NULL, '266481', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80215LF', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(73, 1, 73, 145, 'PC 16', NULL, '266425', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N2Q', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(74, 1, 74, 145, 'PC 16', NULL, '266467', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 271, 'KBAR211', 'CT: BEXJL0ALA970TU', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(75, 1, 75, 145, 'PC 16', NULL, 'SCA48FA245', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZA00M3', 2, 'BUENO', 'ÓPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(76, 1, 76, 145, 'PC 16', NULL, '266535', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(77, 1, 77, 146, 'PC 17', NULL, '266490', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80215QJ', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(78, 1, 78, 146, 'PC 17', NULL, '266431', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N2K', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(79, 1, 79, 146, 'PC 17', NULL, '266448', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BVB9942N', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(80, 1, 80, 146, 'PC 17', NULL, 'SC6468578B', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZA1IS5', 2, 'BUENO', 'ÓPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(81, 1, 81, 146, 'PC 17', NULL, '266544', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(82, 1, 82, 147, 'PC 18', NULL, '266491', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80215R3', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(83, 1, 83, 147, 'PC 18', NULL, '266422', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N2Z', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(84, 1, 84, 147, 'PC 18', NULL, '266444', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV89940R', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(85, 1, 85, 147, 'PC 18', NULL, 'SC4306C3F1', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZA0GGD', 2, 'BUENO', 'ÓPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(86, 1, 86, 147, 'PC 18', NULL, '266541', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(87, 1, 87, 151, 'PC 22', NULL, '266492', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8020Y5J', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / HDD 1TB WD BLUE', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(88, 1, 88, 148, 'PC 19', NULL, '265860', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK71405NB', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(89, 1, 89, 148, 'PC 19', NULL, '266446', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV899425', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(90, 1, 90, 148, 'PC 19', NULL, 'SCFAE86118', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', NULL, 2, 'BUENO', 'ÓPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(91, 1, 91, 148, 'PC 19', NULL, '266531', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(92, 1, 92, 149, 'PC 20', NULL, '266493', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8021098', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(93, 1, 93, 149, 'PC 20', NULL, '266433', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7241VTW', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(94, 1, 94, 149, 'PC 20', NULL, '266447', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV89942K', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(95, 1, 95, 149, 'PC 20', NULL, 'SCBA5E4DAC', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZA1J4U', 2, 'BUENO', 'ÓPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(96, 1, 96, 149, 'PC 20', NULL, '266533', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(97, 1, 97, 150, 'PC 21', NULL, '266480', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80215NY', 2, 'BUENO', 'CORE I7-7700 / 8GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(98, 1, 98, 150, 'PC 21', NULL, '266418', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK75019P5', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(99, 1, 99, 150, 'PC 21', NULL, '266460', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV8993TE', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(100, 1, 100, 150, 'PC 21', NULL, 'SC9E9BD270', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOA679916Z', 2, 'BUENO', 'ÓPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(101, 1, 101, 150, 'PC 21', NULL, '266522', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(102, 1, 102, 151, 'PC 22', NULL, '266416', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N1F', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(103, 1, 103, 151, 'PC 22', NULL, '266465', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BCP977YY', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(104, 1, 104, 151, 'PC 22', NULL, 'SCF20C0B24', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZA1J41', 2, 'BUENO', 'ÓPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(105, 1, 105, 151, 'PC 22', NULL, '266543', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(106, 1, 106, 152, 'PC 23', NULL, '266489', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8021057', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(107, 1, 107, 152, 'PC 23', NULL, '266420', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N11', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(108, 1, 108, 152, 'PC 23', NULL, '266456', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV8933SX', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(109, 1, 109, 152, 'PC 23', NULL, 'SC4E6841FB', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOA6799182', 2, 'BUENO', 'ÓPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(110, 1, 110, 152, 'PC 23', NULL, '266528', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(111, 1, 111, 153, 'PC 24', NULL, '266494', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8021620', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(112, 1, 112, 153, 'PC 24', NULL, '266435', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N18', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(113, 1, 113, 153, 'PC 24', NULL, '266464', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV8993LG', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(114, 1, 114, 153, 'PC 24', NULL, 'SC810086D1', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZA11UR', 2, 'BUENO', 'ÓPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(115, 1, 115, 153, 'PC 24', NULL, '266529', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(116, 1, 116, 154, 'PC 25', NULL, '266498', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL802163D', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(117, 1, 117, 154, 'PC 25', NULL, '266439', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7241VVM', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(118, 1, 118, 154, 'PC 25', NULL, '266461', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV8993SV', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(119, 1, 119, 154, 'PC 25', NULL, 'SC62C2A8A9', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', NULL, 2, 'BUENO', 'ÓPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(120, 1, 120, 154, 'PC 25', NULL, '266536', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(121, 1, 121, 155, 'PC 26', NULL, '266499', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL802109L', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(122, 1, 122, 155, 'PC 26', NULL, '266437', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK75019PB', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(123, 1, 123, 155, 'PC 26', NULL, '266457', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV8993ZZ', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(124, 1, 124, 155, 'PC 26', NULL, 'SC8139D73B', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOA6799188', 2, 'BUENO', 'ÓPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(125, 1, 125, 155, 'PC 26', NULL, '266538', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(126, 1, 126, 156, 'PC 27', NULL, '266502', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8020YLG', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(127, 1, 127, 156, 'PC 27', NULL, 'SC84FAA1BF', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 187, 'LENOVO', 277, 'LT1953 WIDE / 1453-HB1', 'V124803', 2, 'BUENO', 'LCD LED', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(128, 1, 128, 156, 'PC 27', NULL, '266451', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV8993ND', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(129, 1, 129, 156, 'PC 27', NULL, 'SC23E747E4', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZA1J6F', 2, 'BUENO', 'ÓPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(130, 1, 130, 156, 'PC 27', NULL, '266539', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(131, 1, 131, 157, 'PC 28', NULL, '266503', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL802163Y', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(132, 1, 132, 157, 'PC 28', NULL, '266155', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7190YGK', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(133, 1, 133, 157, 'PC 28', NULL, '705716', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 278, 'KB212-B', 'CN-0C639N-71616-488-082R-A00', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(134, 1, 134, 157, 'PC 28', NULL, 'SCBA6F8EE4', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHH0CQW9LABP', 2, 'BUENO', 'ÓPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(135, 1, 135, 157, 'PC 28', NULL, '266545', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(136, 1, 136, 158, 'PC 29', NULL, '266497', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80210BL', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(137, 1, 137, 158, 'PC 29', NULL, '266417', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK75019PW', 2, 'BUENO', 'PANTALLA LED 23.8\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(138, 1, 138, 158, 'PC 29', NULL, '266445', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 271, 'KBAR211', 'CT: BEXJL0BV89940B', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(139, 1, 139, 158, 'PC 29', NULL, 'SC74855889', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZA0OLP', 2, 'BUENO', 'ÓPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(140, 1, 140, 158, 'PC 29', NULL, '266542', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(141, 1, 141, 159, 'PC 30', NULL, '266496', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80215LC', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(142, 1, 142, 159, 'PC 30', NULL, 'SC0D42E50C', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 270, 'V214A', 'CNC8222CGV', 2, 'BUENO', 'PANTALLA LED 20.7\"', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(143, 1, 143, 159, 'PC 30', NULL, '266463', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV8993ZO', 2, 'BUENO', 'CONEXIÓN USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(144, 1, 144, 159, 'PC 30', NULL, 'SC81C3687F', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 31, 'DELL', 275, 'MS116T1', 'CN-0PRDV9-LQ300-970-01TP', 2, 'BUENO', 'ÓPTICO USB', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(145, 1, 145, 159, 'PC 30', NULL, '266537', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(146, 1, 146, 128, 'OTROS  EQUIPOS', NULL, '266590', 115, 'EQUIPO / MOBILIARIO', 'PIZARRA ACRILICA', NULL, NULL, NULL, NULL, '2.40MTX1.20MT X 0.3CM ALTO', 3, 'REGULAR', 'MARCO DE ALUMINIO BLANCO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(147, 1, 147, 128, 'OTROS  EQUIPOS', NULL, '266584', 115, 'EQUIPO / MOBILIARIO', 'EQUIPO DE SONIDO', 188, 'SONY', 279, 'GENEZI', 'MHC-GT22', 3, 'REGULAR', 'NEGRO / CON USB Y CD CON 3 PARLANTES', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(148, 1, 148, 128, 'OTROS  EQUIPOS', NULL, '267782', 115, 'EQUIPO / MOBILIARIO', 'EXTINTOR', NULL, NULL, NULL, NULL, 'S/M', 3, 'REGULAR', '6 KG', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(149, 1, 149, 128, 'OTROS  EQUIPOS', NULL, '266595', 115, 'EQUIPO / MOBILIARIO', 'SWITCH', 189, 'TP-LINK', 280, 'TL-SG1024D', NULL, 2, 'BUENO', '24 PUERTOS', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(150, 1, 150, 128, 'OTROS  EQUIPOS', NULL, '266596', 115, 'EQUIPO / MOBILIARIO', 'SWITCH', 190, 'D-LINK', 281, 'DES-1026G', 'F38G386000129', 2, 'BUENO', '24 PUERTOS + 2', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(151, 1, 151, 128, 'OTROS  EQUIPOS', NULL, 'SCD534B51F', 115, 'EQUIPO / MOBILIARIO', 'PATCH PANEL', 191, 'DIXON', NULL, NULL, 'S/M', 3, 'REGULAR', 'DE 48 SALIDAS', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(152, 1, 152, 128, 'OTROS  EQUIPOS', NULL, '266597', 115, 'EQUIPO / MOBILIARIO', 'GABINETE DE METAL', 192, 'FORTE PE', NULL, NULL, '1.80MT X 1.10MT X 0.45CM FONDO', 3, 'REGULAR', 'BEIGE / GRIS CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(153, 1, 153, 128, 'OTROS  EQUIPOS', NULL, '267826', 115, 'EQUIPO / MOBILIARIO', 'ESCRITORIO  DE MADERA', NULL, NULL, NULL, NULL, '1MT X 0.50CM X 0.75 ALTO', 2, 'BUENO', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(154, 1, 154, 128, 'OTROS  EQUIPOS', NULL, '265815', 115, 'EQUIPO / MOBILIARIO', 'SILLA METALICA TAPIZADA', NULL, NULL, NULL, NULL, 'SILLA DOCENTE', 3, 'REGULAR', 'NEGRO / TAPIZADO DAÑADO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(155, 1, 155, 128, 'OTROS  EQUIPOS', NULL, '266586', 115, 'EQUIPO / MOBILIARIO', 'LUZ DE EMERGENCIA', 193, 'OPALUX', 282, '9101.220LED', 'S/M', 4, 'MALO', 'BEIGE / BLANCO INOPERATIVO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(156, 1, 156, 128, 'OTROS  EQUIPOS', NULL, '266589', 115, 'EQUIPO / MOBILIARIO', 'VENTILADOR ELECTRICO AEREO', 194, 'MEDITERRANEO', NULL, NULL, 'S/M', 3, 'REGULAR', 'BLANCO / METALICO. 3 PALETAS', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(157, 1, 157, 128, 'OTROS  EQUIPOS', NULL, '401603', 115, 'EQUIPO / MOBILIARIO', 'ESTABILIZADOR', 195, 'ENERGIT', 283, 'EN-PCG1200II', 'ENPCG1200II0606220123', 3, 'REGULAR', 'COLOR GRIS DE 8 TOMAS DE SALIDA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(158, 1, 158, 128, 'OTROS  EQUIPOS', NULL, '401572', 115, 'EQUIPO / MOBILIARIO', 'ESTABILIZADOR', 196, 'FORZA', 283, 'EN-PCG1200II', 'ENPCG1200II0606220140', 3, 'REGULAR', 'COLOR NEGRO DE 8 TOMAS DE SALIDA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(159, 1, 159, 128, 'OTROS  EQUIPOS', NULL, '401474', 115, 'EQUIPO / MOBILIARIO', 'ESTABILIZADOR', 195, 'ENERGIT', 283, 'EN-PCG1200II', 'ENPCG1200II0606220310', 3, 'REGULAR', 'COLOR GRIS DE 8 TOMAS DE SALIDA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(160, 1, 160, 128, 'OTROS  EQUIPOS', NULL, '401565', 115, 'EQUIPO / MOBILIARIO', 'ESTABILIZADOR', 195, 'ENERGIT', 283, 'EN-PCG1200II', 'ENPCG1200II0606220284', 3, 'REGULAR', 'COLOR GRIS DE 8 TOMAS DE SALIDA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(161, 1, 162, 128, 'OTROS  EQUIPOS', NULL, '266514', 115, 'EQUIPO / MOBILIARIO', 'ESTABILIZADOR', 196, 'FORZA', 284, 'FVR-1221B', '11312696702', 3, 'REGULAR', 'COLOR NEGRO DE 8 TOMAS DE SALIDA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(162, 1, 164, 128, 'OTROS  EQUIPOS', NULL, '266379', 115, 'EQUIPO / MOBILIARIO', 'ESTABILIZADOR', 197, 'STABY LINE', NULL, NULL, NULL, 3, 'REGULAR', 'COLOR NEGRO DE 8 TOMAS DE SALIDA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(163, 1, 165, 128, 'OTROS  EQUIPOS', NULL, '266508', 115, 'EQUIPO / MOBILIARIO', 'ESTABILIZADOR', 198, 'OMEGA', 285, '4A50B (PCG 1000)', '08423802001623FNR', 3, 'REGULAR', 'COLOR NEGRO DE 8 TOMAS DE SALIDA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(164, 1, 166, 128, 'OTROS  EQUIPOS', NULL, '401415', 115, 'EQUIPO / MOBILIARIO', 'ESTABILIZADOR', 195, 'ENERGIT', 283, 'EN-PCG1200II', 'ENPCG1200II0606220251', 3, 'REGULAR', 'COLOR GRIS DE 8 TOMAS DE SALIDA', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(165, 1, 167, 128, 'OTROS  EQUIPOS', NULL, '266554', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(166, 1, 168, 128, 'OTROS  EQUIPOS', NULL, '266556', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(167, 1, 169, 128, 'OTROS  EQUIPOS', NULL, '266547', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(168, 1, 170, 128, 'OTROS  EQUIPOS', NULL, '266570', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(169, 1, 171, 128, 'OTROS  EQUIPOS', NULL, '266388', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(170, 1, 172, 128, 'OTROS  EQUIPOS', NULL, '264961', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(171, 1, 173, 128, 'OTROS  EQUIPOS', NULL, '264980', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(172, 1, 174, 128, 'OTROS  EQUIPOS', NULL, '266558', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(173, 1, 175, 128, 'OTROS  EQUIPOS', NULL, '266555', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(174, 1, 176, 128, 'OTROS  EQUIPOS', NULL, '265813', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(175, 1, 177, 128, 'OTROS  EQUIPOS', NULL, '265806', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(176, 1, 178, 128, 'OTROS  EQUIPOS', NULL, '266546', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(177, 1, 179, 128, 'OTROS  EQUIPOS', NULL, '266400', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(178, 1, 180, 128, 'OTROS  EQUIPOS', NULL, '266562', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(179, 1, 181, 128, 'OTROS  EQUIPOS', NULL, '266565', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(180, 1, 182, 128, 'OTROS  EQUIPOS', NULL, '264024', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(181, 1, 183, 128, 'OTROS  EQUIPOS', NULL, '266549', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(182, 1, 184, 128, 'OTROS  EQUIPOS', NULL, '266394', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(183, 1, 185, 128, 'OTROS  EQUIPOS', NULL, '266566', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(184, 1, 186, 128, 'OTROS  EQUIPOS', NULL, '265149', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(185, 1, 187, 128, 'OTROS  EQUIPOS', NULL, '265146', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(186, 1, 188, 128, 'OTROS  EQUIPOS', NULL, '266209', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(187, 1, 189, 128, 'OTROS  EQUIPOS', NULL, '264028', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(188, 1, 190, 128, 'OTROS  EQUIPOS', NULL, 'SC607942CF', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'INV: 43917 MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(189, 1, 191, 128, 'OTROS  EQUIPOS', NULL, '266389', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(190, 1, 192, 128, 'OTROS  EQUIPOS', NULL, '266398', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(191, 1, 193, 128, 'OTROS  EQUIPOS', NULL, '261648', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(192, 1, 194, 128, 'OTROS  EQUIPOS', NULL, '266552', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(193, 1, 195, 128, 'OTROS  EQUIPOS', NULL, '265159', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(194, 1, 196, 128, 'OTROS  EQUIPOS', NULL, '266560', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(195, 1, 197, 128, 'OTROS  EQUIPOS', NULL, '266567', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(196, 1, 198, 128, 'OTROS  EQUIPOS', NULL, '264525', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'NEGRO / GRIS OSCURO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(197, 1, 199, 128, 'OTROS  EQUIPOS', NULL, '305958', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(198, 1, 200, 128, 'OTROS  EQUIPOS', NULL, '264878', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(199, 1, 201, 128, 'OTROS  EQUIPOS', NULL, '265803', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(200, 1, 202, 128, 'OTROS  EQUIPOS', NULL, '266572', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(201, 1, 203, 128, 'OTROS  EQUIPOS', NULL, '266384', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(202, 1, 204, 128, 'OTROS  EQUIPOS', NULL, '265809', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(203, 1, 205, 128, 'OTROS  EQUIPOS', NULL, '265822', 115, 'EQUIPO / MOBILIARIO', 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'REGULAR', 'MADERA MARRÓN / CON COMPARTIMIENTOS', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(204, 1, 206, 128, 'OTROS  EQUIPOS', NULL, '265836', 115, 'EQUIPO / MOBILIARIO', 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'REGULAR', 'MADERA MARRÓN / CON COMPARTIMIENTOS', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(205, 1, 207, 128, 'OTROS  EQUIPOS', NULL, '265831', 115, 'EQUIPO / MOBILIARIO', 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'REGULAR', 'MADERA MARRÓN / CON COMPARTIMIENTOS', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(206, 1, 208, 128, 'OTROS  EQUIPOS', NULL, '265830', 115, 'EQUIPO / MOBILIARIO', 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'REGULAR', 'MADERA MARRÓN / CON COMPARTIMIENTOS', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(207, 1, 209, 128, 'OTROS  EQUIPOS', NULL, '265823', 115, 'EQUIPO / MOBILIARIO', 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'REGULAR', 'MADERA MARRÓN / CON COMPARTIMIENTOS', 14, NULL, '2026-12-09 08:00:39', '2026-12-09 08:00:39', NULL),
(208, 2, 631, 41, 'EQUIPAMIENTO DE OFICINA', NULL, '44441', 35, 'FOTOCOPIADORA DE ALTO RENDIMIENTO', 'PIZARRA', 73, 'CASIO', 44, '22MK430H-B', '1234', 5, 'ACTIVO', NULL, 18, NULL, '2026-12-09 08:10:01', '2026-12-09 08:10:01', NULL),
(209, 3, 631, 41, 'EQUIPAMIENTO DE OFICINA', NULL, '44441', 35, 'FOTOCOPIADORA DE ALTO RENDIMIENTO', 'PIZARRA', 73, 'CASIO', 44, '22MK430H-B', '1234', 5, 'ACTIVO', NULL, 18, NULL, '2026-12-09 08:11:39', '2026-12-09 08:11:39', NULL),
(210, 4, 631, 41, 'EQUIPAMIENTO DE OFICINA', NULL, '44441', 35, 'FOTOCOPIADORA DE ALTO RENDIMIENTO', 'PIZARRA', 73, 'CASIO', 44, '22MK430H-B', '1234', 5, 'ACTIVO', NULL, 18, NULL, '2026-12-09 08:16:45', '2026-12-09 08:16:45', NULL),
(211, 5, 631, 41, 'EQUIPAMIENTO DE OFICINA', NULL, '44441', 35, 'FOTOCOPIADORA DE ALTO RENDIMIENTO', 'PIZARRA', 73, 'CASIO', 44, '22MK430H-B', '1234', 5, 'ACTIVO', NULL, 18, NULL, '2026-12-09 08:20:50', '2026-12-09 08:20:50', NULL),
(212, 6, 631, 41, 'EQUIPAMIENTO DE OFICINA', NULL, '44441', 35, 'FOTOCOPIADORA DE ALTO RENDIMIENTO', 'PIZARRA', 73, 'CASIO', 44, '22MK430H-B', '1234', 5, 'ACTIVO', NULL, 1, NULL, '2026-12-09 09:26:00', '2026-12-09 09:26:00', NULL);
INSERT INTO `inventario_detalles` (`id`, `inventario_id`, `bien_id`, `grupo_id`, `nombre_grupo`, `nro_drelm`, `cbi`, `tipo_id`, `nombre_tipo`, `descripcion`, `marca_id`, `nombre_marca`, `modelo_id`, `nombre_modelo`, `serie_medida`, `estado_id`, `nombre_estado`, `otras_especificaciones`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(213, 7, 631, 41, 'EQUIPAMIENTO DE OFICINA', NULL, '44441', 35, 'FOTOCOPIADORA DE ALTO RENDIMIENTO', 'PIZARRA', 73, 'CASIO', 44, '22MK430H-B', '1234', 5, 'ACTIVO', NULL, 1, NULL, '2026-12-09 09:30:28', '2026-12-09 09:30:28', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `marcas`
--

CREATE TABLE `marcas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `programa_estudio_id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `marcas`
--

INSERT INTO `marcas` (`id`, `programa_estudio_id`, `nombre`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(9, 17, 'ACER', 1, NULL, '2026-11-19 06:48:33', '2026-11-19 06:48:33', NULL),
(10, 17, 'SONY', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(11, 17, 'CANON', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(12, 17, 'SHURE', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(13, 17, 'BEHRINGER', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(14, 17, 'DELL', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(15, 17, 'APPLE', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(16, 17, 'LOGITECH', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(17, 17, 'EPSON', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(18, 17, 'RODE', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(19, 17, 'GODOX', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(20, 14, 'HP', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(21, 14, 'LENOVO', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(22, 14, 'EPSON', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(23, 14, 'BROTHER', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(24, 14, 'SAMSUNG', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(25, 14, 'LG', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(26, 14, 'APC', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(27, 14, 'FORZA', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(28, 14, 'ASUS', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(29, 14, 'VIEWSONIC', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(30, 18, 'CISCO', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(31, 18, 'DELL', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(32, 19, 'RICOH', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(33, 19, 'HP', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(34, 20, 'LAUNCH', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(35, 20, 'BOSCH', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(36, 21, 'LENOVO', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(37, 21, 'CASIO', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(38, 22, 'FLUKE', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(39, 23, 'MAKITA', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(40, 18, 'LOGITECH', 15, NULL, '2026-11-23 01:04:36', '2026-11-23 01:04:36', NULL),
(59, 26, 'HP', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(60, 26, 'DELL', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(61, 26, 'DAHUA', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(62, 26, 'EPSON', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(63, 26, 'RICOH', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(64, 26, 'LABOMED', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(65, 26, 'LG', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(66, 26, 'JBL', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(67, 26, 'BEHRINGER', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(68, 19, 'LENOVO', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(69, 19, 'LG', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(70, 19, 'EPSON', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(71, 19, 'FORZA', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(72, 19, 'VIEWSONIC', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(73, 19, 'CASIO', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(74, 18, 'HP', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(187, 18, 'LENOVO', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(188, 18, 'SONY', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(189, 18, 'TP-LINK', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(190, 18, 'D-LINK', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(191, 18, 'DIXON', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(192, 18, 'FORTE PE', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(193, 18, 'OPALUX', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(194, 18, 'MEDITERRANEO', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(195, 18, 'ENERGIT', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(196, 18, 'FORZA', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(197, 18, 'STABY LINE', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(198, 18, 'OMEGA', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(199, 18, 'MICROSOFT', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(200, 18, 'DAHUA', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(201, 18, 'SATRA', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(202, 18, 'SMART BOARD', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(203, 18, 'HOCHI', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(204, 18, 'VIEWSONIC', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(205, 18, 'GENIUS', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(206, 18, 'VALSPROTEXSG', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(207, 18, 'EPSON', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(208, 18, 'VYINTEK', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(209, 18, 'TOSHIBA', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(210, 18, 'AOC', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(211, 18, 'BLOWER', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(212, 18, 'POWERMAR', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(213, 18, 'AVR', 17, NULL, '2026-12-09 02:23:28', '2026-12-09 02:23:28', NULL),
(214, 18, 'BTICINO', 17, NULL, '2026-12-09 02:23:28', '2026-12-09 02:23:28', NULL),
(215, 18, 'SMARTBOARD', 17, NULL, '2026-12-09 02:23:28', '2026-12-09 02:23:28', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_01_01_000001_create_usuarios_table', 1),
(5, '2026_01_01_000002_create_personal_table', 1),
(6, '2026_01_01_000003_create_instituciones_table', 1),
(7, '2026_01_01_000004_create_programas_estudio_table', 1),
(8, '2026_01_01_000005_create_usuario_programa_estudio_table', 1),
(9, '2026_01_01_000006_create_catalogos_tables', 1),
(10, '2026_01_01_000007_create_salas_table', 1),
(11, '2026_01_01_000008_create_bienes_table', 1),
(12, '2026_01_01_000009_create_inventarios_table', 1),
(13, '2026_01_01_000010_create_inventario_detalles_table', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `modelos`
--

CREATE TABLE `modelos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `programa_estudio_id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `modelos`
--

INSERT INTO `modelos` (`id`, `programa_estudio_id`, `nombre`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(7, 17, 'PRODESK', 11, NULL, '2026-11-19 07:06:05', '2026-11-19 07:06:05', NULL),
(8, 17, 'ALPHA A7 IV', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(9, 17, 'EOS R6 MARK II', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(10, 17, 'SM7B', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(11, 17, 'XENYX Q802USB', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(12, 17, 'PRECISION 3660', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(13, 17, 'MAC STUDIO M2', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(14, 17, 'MX MASTER 3S', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(15, 17, 'POWERLITE E20', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(16, 17, 'NT1-A', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(17, 17, 'SL60W LED', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(18, 14, 'PRODESK 400 G9', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(19, 14, 'THINKPAD E15', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(20, 14, 'ECOTANK L3250', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(21, 14, 'DCP-T520W', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(22, 14, 'ODYSSEY F24T35', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(23, 14, '24MK430H-B', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(24, 14, 'BACK-UPS BV1000', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(25, 14, 'FVR-1202', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(26, 14, 'EXPERTBOOK B1', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(27, 14, 'PA503S', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(28, 18, 'CATALYST 2960-X', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(29, 18, 'OPTIPLEX 7010', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(30, 19, 'IM C2000', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(31, 19, 'LASERJET PRO M404DN', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(32, 20, 'X431 PRO5', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(33, 20, 'FSA 500', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(34, 21, 'THINKCENTRE M70S', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(35, 21, 'HR-170RC', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(36, 22, 'FLUKE 87V', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(37, 23, 'GA9020', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(38, 18, 'LOGITECH', 15, 17, '2026-11-23 00:57:59', '2026-12-08 20:46:02', '2026-12-08 20:46:14'),
(39, 18, 'LOGITIK', 15, 17, '2026-11-23 00:58:03', '2026-11-23 00:58:03', '2026-12-08 20:46:16'),
(40, 18, 'LOGITIK', 15, 17, '2026-11-23 00:58:04', '2026-11-23 00:58:04', '2026-12-08 20:46:19'),
(41, 18, 'LOGITIK', 15, 17, '2026-11-23 00:58:13', '2026-11-23 00:58:13', '2026-12-08 20:46:20'),
(42, 18, 'LOGITIK', 15, 17, '2026-11-23 00:58:35', '2026-11-23 00:58:35', '2026-12-08 20:46:23'),
(43, 19, 'THINKCENTRE M70S', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(44, 19, '22MK430H-B', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(45, 19, 'ECOTANK L3250', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(46, 19, 'POWERLITE E20', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(47, 19, 'FVR-1202', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(48, 19, 'THINKPAD E15', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(49, 19, 'PA503S', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(50, 19, 'HR-170RC', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(51, 18, 'OPTIPLEX 3070', 14, NULL, '2026-12-09 01:15:37', '2026-12-09 01:15:37', NULL),
(266, 18, 'HP PRODESK 600 G3 SFF', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(267, 18, 'HP V244H', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(268, 18, 'KU-1156', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(269, 18, 'M-U0010-O', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(270, 18, 'V214A', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(271, 18, 'KBAR211', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(272, 18, 'MOFYUO', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(273, 18, 'KU-1469', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(274, 18, 'HP V241P', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(275, 18, 'MS116T1', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(276, 18, 'E2054A / 60DF-AAR1-WW', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(277, 18, 'LT1953 WIDE / 1453-HB1', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(278, 18, 'KB212-B', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(279, 18, 'GENEZI', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(280, 18, 'TL-SG1024D', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(281, 18, 'DES-1026G', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(282, 18, '9101.220LED', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(283, 18, 'EN-PCG1200II', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(284, 18, 'FVR-1221B', 17, NULL, '2026-12-09 02:23:26', '2026-12-09 02:23:26', NULL),
(285, 18, '4A50B (PCG 1000)', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(286, 18, 'KB-216T', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(287, 18, 'HP N246V', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(288, 18, 'SM-2022', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(289, 18, 'E2054A', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(290, 18, 'MODEL 1113', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(291, 18, 'SOLIDO', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(292, 18, 'FVR-1002', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(293, 18, 'ILEGIBLE', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(294, 18, 'DEL SERVIDOR', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(295, 18, 'POWEREDGE R720', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(296, 18, 'SA-F124G2', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(297, 18, 'DGS-1024D', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(298, 18, 'PQS 6KG', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(299, 18, 'SB680-R2', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(300, 18, 'Z240 SFF WORKSTATION', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(301, 18, 'Z24I', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(302, 18, 'KU-1460', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(303, 18, 'VG2039M-LED', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(304, 18, 'M90', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(305, 18, 'LV2011', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(306, 18, 'BASIC OPTICAL MOUSE V2.0', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(307, 18, 'H553A', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(308, 18, 'K45 SMART VERSION', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(309, 18, 'H312A', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(310, 18, 'SATELITE C655-S5547', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(311, 18, 'LATITUDE 3500', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(312, 18, 'PROBOOK 450-G8', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(313, 18, 'L24H828', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(314, 18, 'L42H831', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(315, 18, 'Q1F-3.5', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(316, 18, 'PT2202', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(317, 18, 'PT2203', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(318, 18, 'PT2204', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(319, 18, 'PT2205', 17, NULL, '2026-12-09 02:23:28', '2026-12-09 02:23:28', NULL),
(320, 18, 'THINKVISION S24E-20', 17, NULL, '2026-12-09 02:23:28', '2026-12-09 02:23:28', NULL),
(321, 18, 'E17S13', 17, NULL, '2026-12-09 02:23:28', '2026-12-09 02:23:28', NULL),
(322, 18, 'L4160', 17, NULL, '2026-12-09 02:23:28', '2026-12-09 02:23:28', NULL),
(323, 18, 'NEGRA', 17, NULL, '2026-12-09 02:23:28', '2026-12-09 02:23:28', NULL),
(324, 18, 'SB-680', 17, NULL, '2026-12-09 02:23:28', '2026-12-09 02:23:28', NULL),
(325, 18, 'EN-PCG-1200II', 17, NULL, '2026-12-09 02:23:28', '2026-12-09 02:23:28', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personal`
--

CREATE TABLE `personal` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `apellidos` varchar(60) NOT NULL,
  `nombres` varchar(60) NOT NULL,
  `dni` char(8) NOT NULL,
  `celular` varchar(30) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `direccion` varchar(150) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `personal`
--

INSERT INTO `personal` (`id`, `apellidos`, `nombres`, `dni`, `celular`, `email`, `direccion`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(2, 'VEGA', 'JOSE', '12345456', '954982930', 'script_t1@dsitello.ed.pe', 'AV. VILAUTA NRO. SN SANTA RITA (FRENTE AL CEMENTERIO PARQUE DEL RECUERDO) TACNA - TACNA - CALANA', 1, NULL, '2026-11-12 18:58:53', '2026-11-12 18:58:53', NULL),
(3, 'QUISPE', 'TEO', '54195159', '948994325', 'teo@gmail.com', 'su casa', 1, NULL, '2026-11-12 19:18:47', '2026-11-12 19:18:47', NULL),
(4, 'VASQUEZ', 'SERGIO', '12345678', '987654321', 'sergio123@gmail.com', 'por alla', 6, NULL, '2026-11-18 09:35:23', '2026-11-18 09:35:23', NULL),
(5, 'CHAVEZ CONTRERAS', 'ROMULO', '77777777', '902607118', 'romulito@gmail.com', 'jr las fresias 271', NULL, NULL, '2026-11-19 08:49:16', '2026-11-19 08:49:16', NULL),
(7, 'CHAVEZ', 'MATIAS', '61139756', '902607118', 'matias@gmail.com', 'mz h lt', 6, NULL, '2026-11-19 11:31:04', '2026-11-19 11:31:04', NULL),
(8, 'DELGADO HERRERA', 'EDUARDO ANDRES', '88888888', '444444444', 'Eduardo@gmail.com', 'Wa', 14, 14, '2026-11-23 04:58:06', '2026-12-09 04:51:42', NULL),
(9, 'SANCHEZ', 'TEO', '48917284', '912347164', 'teo@gmail.com', 'su casa ps chismoso', 14, NULL, '2026-11-24 18:33:55', '2026-11-24 18:33:55', NULL),
(10, 'BRAVO', 'PEDRO', '61241241', '932452785', 'pedrobravo@gmail.com', 'ahi ps', 14, NULL, '2026-11-24 18:35:35', '2026-11-24 18:35:35', NULL),
(11, 'MENDOZA RIOS', 'CARLOS ALBERTO', '71001001', '987101001', 'coord.admin@tello.edu.pe', 'VILLA EL SALVADOR', 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(12, 'PAREDES SALAZAR', 'LUCIA FERNANDA', '71001002', '987101002', 'asist1.admin@tello.edu.pe', 'VILLA EL SALVADOR', 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(13, 'TORRES VILLANUEVA', 'DIEGO ARMANDO', '71001003', '987101003', 'asist2.admin@tello.edu.pe', 'VILLA EL SALVADOR', 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(14, 'HUAMAN CASTILLO', 'JORGE LUIS', '71001004', '987101004', 'coord.mecatronica@tello.edu.pe', 'VILLA EL SALVADOR', 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(15, 'RAMIREZ CORDOVA', 'KEVIN ALEXANDER', '71001005', '987101005', 'asist1.mecatronica@tello.edu.pe', 'VILLA EL SALVADOR', 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(16, 'FLORES GUTIERREZ', 'ROSA MARIA', '71001006', '987101006', 'asist2.mecatronica@tello.edu.pe', 'VILLA EL SALVADOR', 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(17, 'SOTO FERNANDEZ', 'PATRICIA ELENA', '71001007', '987101007', 'coord.contabilidad@tello.edu.pe', 'VILLA EL SALVADOR', 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(18, 'ROJAS MEDINA', 'ANDREA VALERIA', '71001008', '987101008', 'asist1.contabilidad@tello.edu.pe', 'VILLA EL SALVADOR', 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(19, 'DIAZ PALOMINO', 'MIGUEL ANGEL', '71001009', '987101009', 'asist2.contabilidad@tello.edu.pe', 'VILLA EL SALVADOR', 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(20, 'VARGAS MORALES', 'HECTOR MANUEL', '71001010', '987101010', 'coord.electricidad@tello.edu.pe', 'VILLA EL SALVADOR', 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(21, 'CASTRO NAVARRO', 'BRYAN JOSUE', '71001011', '987101011', 'asist1.electricidad@tello.edu.pe', 'VILLA EL SALVADOR', 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(22, 'SILVA HERRERA', 'CARMEN JULIA', '71001012', '987101012', 'asist2.electricidad@tello.edu.pe', 'VILLA EL SALVADOR', 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(23, 'CAMPOS ORTIZ', 'RICARDO ANTONIO', '71001013', '987101013', 'coord.mecanica@tello.edu.pe', 'VILLA EL SALVADOR', 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(24, 'GOMEZ REYES', 'JOSE FERNANDO', '71001014', '987101014', 'asist1.mecanica@tello.edu.pe', 'VILLA EL SALVADOR', 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(25, 'ALVAREZ DELGADO', 'SOFIA BEATRIZ', '71001015', '987101015', 'asist2.mecanica@tello.edu.pe', 'VILLA EL SALVADOR', 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personal_programa_estudio`
--

CREATE TABLE `personal_programa_estudio` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `personal_id` bigint(20) UNSIGNED NOT NULL,
  `programa_estudio_id` bigint(20) UNSIGNED NOT NULL,
  `cargo` varchar(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `personal_programa_estudio`
--

INSERT INTO `personal_programa_estudio` (`id`, `personal_id`, `programa_estudio_id`, `cargo`, `created_at`, `updated_at`) VALUES
(5, 4, 14, 'ASISTENTE', '2026-11-19 11:17:36', '2026-11-19 11:17:36'),
(7, 7, 17, 'ASISTENTE', '2026-11-19 11:31:04', '2026-11-19 11:31:04'),
(8, 5, 14, 'COORDINADOR', '2026-11-19 11:32:49', '2026-11-19 11:32:49'),
(15, 12, 19, 'ASISTENTE', '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(16, 13, 19, 'ASISTENTE', '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(17, 14, 20, 'COORDINADOR', '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(18, 15, 20, 'ASISTENTE', '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(19, 16, 20, 'ASISTENTE', '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(20, 17, 21, 'COORDINADOR', '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(21, 18, 21, 'ASISTENTE', '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(22, 19, 21, 'ASISTENTE', '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(23, 20, 22, 'COORDINADOR', '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(24, 21, 22, 'ASISTENTE', '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(25, 22, 22, 'ASISTENTE', '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(26, 23, 23, 'COORDINADOR', '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(27, 24, 23, 'ASISTENTE', '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(28, 25, 23, 'ASISTENTE', '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(31, 10, 18, 'COORDINADOR', '2026-12-09 01:16:53', '2026-12-09 01:16:53'),
(33, 9, 18, 'ASISTENTE', '2026-12-09 04:58:29', '2026-12-09 04:58:29'),
(34, 8, 18, 'ASISTENTE', '2026-12-09 04:59:06', '2026-12-09 04:59:06'),
(36, 11, 19, 'COORDINADOR', '2026-12-09 08:08:33', '2026-12-09 08:08:33');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `programas_estudio`
--

CREATE TABLE `programas_estudio` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `institucion_id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `abreviatura` varchar(30) DEFAULT NULL,
  `coordinador_id` bigint(20) UNSIGNED DEFAULT NULL,
  `asistente_t1_id` bigint(20) UNSIGNED DEFAULT NULL,
  `asistente_t2_id` bigint(20) UNSIGNED DEFAULT NULL,
  `observacion` varchar(150) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `programas_estudio`
--

INSERT INTO `programas_estudio` (`id`, `institucion_id`, `nombre`, `abreviatura`, `coordinador_id`, `asistente_t1_id`, `asistente_t2_id`, `observacion`, `activo`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(14, 8, 'ADMINISTRACION', 'ADMIN', 5, NULL, NULL, NULL, 1, 10, NULL, '2026-11-19 11:16:26', '2026-11-19 11:32:49', NULL),
(17, 5, 'COMUNICACION', 'COM', NULL, NULL, NULL, NULL, 1, 6, NULL, '2026-11-19 11:30:34', '2026-11-19 11:30:34', NULL),
(18, 9, 'DESARROLLO DE SISTEMAS DE INFORMACION', 'DSI', 10, 9, 8, NULL, 1, 14, 14, '2026-11-21 04:30:09', '2026-12-09 04:59:06', NULL),
(19, 9, 'ASISTENTE ADMINISTRATIVO', 'ADMIN', 11, 12, 13, NULL, 1, 14, 14, '2026-11-21 04:30:28', '2026-12-09 08:08:33', NULL),
(20, 9, 'MECATRONICA AUTOMOTRIZ', 'MECATRONICA', 14, 15, 16, NULL, 1, 14, 14, '2026-11-21 04:30:52', '2026-11-24 07:41:09', NULL),
(21, 9, 'CONTABILIDAD', 'CONTA', 17, 18, 19, NULL, 1, 14, 14, '2026-11-21 04:31:13', '2026-11-24 07:41:09', NULL),
(22, 9, 'ELECTRICIDAD INDUSTRIAL', NULL, 20, 21, 22, NULL, 1, 14, 14, '2026-11-21 04:31:39', '2026-11-24 07:41:09', NULL),
(23, 9, 'MECANICA DE PRODUCCION', NULL, 23, 24, 25, NULL, 1, 14, 14, '2026-11-21 04:32:07', '2026-11-24 07:41:09', NULL),
(26, 2, 'INVENTARIO GENERAL 2026', 'INV2026', NULL, NULL, NULL, NULL, 1, 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(27, 9, 'SIN PROGRAMA DE ESTIDO', 'SPE', NULL, NULL, NULL, NULL, 1, 14, NULL, '2026-12-02 04:28:57', '2026-12-02 04:28:57', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `salas`
--

CREATE TABLE `salas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `programa_estudio_id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `observacion` varchar(200) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `salas`
--

INSERT INTO `salas` (`id`, `programa_estudio_id`, `nombre`, `observacion`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(31, 14, 'AULA 204', NULL, 1, NULL, '2026-11-19 06:36:43', '2026-11-19 06:36:43', NULL),
(32, 17, 'AULA DE COMPUTACION N° 1', NULL, 11, NULL, '2026-11-19 07:06:29', '2026-11-19 07:06:29', NULL),
(33, 17, 'ESTUDIO DE RADIO Y PODCAST', 'Pabellón A - 1er Piso', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(34, 17, 'SET DE TELEVISION Y PRENSA', 'Pabellón A - 2do Piso', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(35, 17, 'LABORATORIO DE EDICION AUDIOVISUAL', 'Pabellón B - Aula 102', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(36, 17, 'SALA DE REDACCION DIGITAL', 'Pabellón B - Aula 104', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(37, 17, 'ESTUDIO DE FOTOGRAFIA E ILUMINACION', 'Pabellón C - Aula 201', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(38, 17, 'CABINA DE LOCUCION Y SONIDO', 'Pabellón A - Cabina 1', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(39, 17, 'AULA MULTIMEDIA 101', 'Pabellón C - 1er Piso', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(40, 17, 'AULA MULTIMEDIA 102', 'Pabellón C - 1er Piso', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(41, 17, 'ALMACEN DE EQUIPOS AUDIOVISUALES', 'Sótano - Módulo 2', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(42, 17, 'SALA DE PROYECCIONES Y ANALISIS', 'Pabellón B - 2do Piso', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(43, 14, 'AULA 101 - ADMINISTRACION', 'Pabellón Principal - 1er Piso', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(44, 14, 'AULA 102 - ADMINISTRACION', 'Pabellón Principal - 1er Piso', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(45, 14, 'LABORATORIO DE GESTION EMPRESARIAL', 'Pabellón B - 2do Piso', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(46, 14, 'SALA DE SIMULACION FINANCIERA', 'Pabellón B - 2do Piso', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(47, 14, 'COORDINACION ACADEMICA ADMIN', 'Pabellón Administrativo', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(48, 14, 'SALA DE DOCENTES ADMINISTRACION', 'Pabellón Administrativo', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(49, 14, 'AUDITORIO DE CONFERENCIAS', 'Bloque Central', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(50, 14, 'SALA DE REUNIONES Y PROYECTOS', 'Pabellón B - 1er Piso', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(51, 14, 'ARCHIVO Y TRAMITE DOCUMENTARIO', 'Pabellón Administrativo', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(52, 14, 'ALMACEN DE OFICINA', 'Bloque de Servicios', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(53, 18, 'LABORATORIO 01', 'Pabellón DSI - 1er Piso', 14, 17, '2026-11-21 22:23:56', '2026-12-08 20:16:29', '2026-12-08 21:41:04'),
(54, 18, 'LABORATORIO DE REDES Y SERVIDORES', 'Pabellón DSI - 2do Piso', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(55, 19, 'TALLER DE GESTION SECRETARIAL', 'Pabellón Administrativo - Aula 105', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(56, 19, 'SALA DE OFIMATICA EJECUTIVA', 'Pabellón Administrativo - Aula 106', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(57, 20, 'TALLER DE DIAGNOSTICO AUTOMOTRIZ', 'Nave Industrial 1', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(58, 20, 'LABORATORIO DE ELECTRONICA VEHICULAR', 'Nave Industrial 1 - Módulo B', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(59, 21, 'LABORATORIO CONTABLE Y TRIBUTARIO', 'Pabellón Contabilidad - Aula 201', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(60, 21, 'AULA DE AUDITORIA FINANCIERA', 'Pabellón Contabilidad - Aula 202', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(61, 22, 'TALLER DE INSTALACIONES ELECTRICAS', 'Nave Industrial 2', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(62, 23, 'TALLER DE TORNO Y FRESADORA', 'Nave Industrial 3', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(63, 18, 'LABORATORIO 03', NULL, 15, 17, '2026-11-23 01:10:21', '2026-12-08 20:16:12', '2026-12-08 21:41:09'),
(76, 26, 'LABORATORIO DE COMPUTO', 'Equipos informáticos', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(77, 26, 'AULAS ACADEMICAS', 'Mobiliario escolar', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(78, 26, 'OFICINA ADMINISTRATIVA', 'Administración y dirección', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(79, 26, 'LABORATORIO DE CIENCIAS', 'Equipamiento de ciencias', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(80, 26, 'AUDITORIO Y AUDIOVISUALES', 'Equipos de sonido y proyección', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(81, 26, 'CENTRAL DE SEGURIDAD', 'Videovigilancia CCTV', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(82, 19, 'LABORATORIO CONTABLE Y TRIBUTARIO', NULL, 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(83, 19, 'AULA DE AUDITORIA FINANCIERA', NULL, 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(84, 27, 'TÓPICO', NULL, 14, NULL, '2026-12-01 23:29:25', '2026-12-01 23:29:25', NULL),
(85, 18, 'LABORATORIO 02', NULL, 14, 17, '2026-12-08 20:13:58', '2026-12-08 20:13:58', '2026-12-08 21:41:06'),
(102, 18, 'LABORATORIO DE CÓMPUTO NRO 01', NULL, 17, 17, '2026-12-09 02:23:26', '2026-12-09 02:23:26', '2026-12-08 21:26:23'),
(103, 18, 'LABORATORIO DE CÓMPUTO NRO 02', NULL, 17, 17, '2026-12-09 02:23:27', '2026-12-09 02:23:27', '2026-12-08 21:26:27'),
(104, 18, 'LABORATORIO DE CÓMPUTO NRO 03', NULL, 17, 17, '2026-12-09 02:23:27', '2026-12-09 02:23:27', '2026-12-08 21:26:33'),
(105, 18, 'OFICINA DEL AREA ACADÉMICA DE COMPUTACIÓN E INFORMÁTICA', NULL, 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL),
(106, 18, 'MODULO NRO 01', NULL, 17, NULL, '2026-12-09 02:23:28', '2026-12-09 02:23:28', NULL),
(107, 18, 'MODULO NRO 03', NULL, 17, NULL, '2026-12-09 02:23:28', '2026-12-09 02:23:28', NULL),
(115, 18, 'LABORATORIO DE CÓMPUTO NRO 01', NULL, 17, NULL, '2026-12-09 02:40:49', '2026-12-09 02:40:49', NULL),
(116, 18, 'LABORATORIO DE CÓMPUTO NRO 02', NULL, 17, NULL, '2026-12-09 02:40:49', '2026-12-09 02:40:49', NULL),
(117, 18, 'LABORATORIO DE CÓMPUTO NRO 03', NULL, 17, NULL, '2026-12-09 02:40:50', '2026-12-09 02:40:50', NULL),
(118, 18, 'MODULO NRO 02', NULL, 17, NULL, '2026-12-09 02:40:50', '2026-12-09 02:40:50', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('zBytCO7MUP0kQXliBdnWC2DRF5b9YontktOrCOKJ', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoiMzNGQzhCREJSSjBsVG1ZUGl5QWkzTkVaenkxdVhMRjR0SzFROUdHcSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hbG1hY2VuL2ludmVudGFyaW9zLzcvZXhwb3J0YXItZXhjZWwiO3M6NToicm91dGUiO3M6MjY6ImludmVudGFyaW9zLmV4cG9ydGFyLmV4Y2VsIjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2NDoiNDg1ZTQ0ZWRjMmM0NThlZGQ4NmVjMTllNDAwMTNmMzg2ZDRmODAxY2RhZGU2M2E4NWM2NDQ2ZDYyZThkZTBjYiI7czoxOToicHJvZ3JhbWFfZXN0dWRpb19pZCI7aToxNDt9', 1796790638);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipos`
--

CREATE TABLE `tipos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `programa_estudio_id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `tipos`
--

INSERT INTO `tipos` (`id`, `programa_estudio_id`, `nombre`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(9, 14, 'TECLADO', 10, NULL, '2026-11-19 06:21:02', '2026-11-19 06:21:02', NULL),
(10, 14, 'MONITOR', 10, NULL, '2026-11-19 06:21:10', '2026-11-19 06:21:10', NULL),
(12, 17, 'GABINETE', 11, NULL, '2026-11-19 07:06:45', '2026-11-19 07:06:45', NULL),
(13, 17, 'CAMARA DE VIDEO 4K', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(14, 17, 'MICROFONO CONDENSADOR', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(15, 17, 'CONSOLA MEZCLADORA', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(16, 17, 'PANEL LED DE ESTUDIO', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(17, 17, 'TRIPODE PROFESIONAL', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(18, 17, 'ESTACION DE TRABAJO PC', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(19, 17, 'MONITOR DE REFERENCIA', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(20, 17, 'AUDIFONOS DE MONITOREO', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(21, 17, 'GRABADORA DIGITAL', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(22, 17, 'PROYECTOR MULTIMEDIA', 6, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(23, 14, 'COMPUTADORA DE ESCRITORIO', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(24, 14, 'LAPTOP EJECUTIVA', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(25, 14, 'IMPRESORA MULTIFUNCIONAL', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(26, 14, 'ESCRITORIO DE MELAMINA', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(27, 14, 'SILLA ERGONOMICA', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(28, 14, 'CARPETA UNIPERSONAL', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(29, 14, 'PIZARRA ACRILICA', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(30, 14, 'ESTANTE METALICO', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(31, 14, 'ESTABILIZADOR DE VOLTAJE', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(32, 14, 'ECRAN RETRACTIL', 10, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(33, 18, 'SWITCH ADMINISTRABLE 24P', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(34, 18, 'WORKSTATION DESARROLLO', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(35, 19, 'FOTOCOPIADORA DE ALTO RENDIMIENTO', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(36, 19, 'MODULO DE RECEPCION', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(37, 20, 'ESCANER AUTOMOTRIZ OBD2', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(38, 20, 'OSCILOSCOPIO AUTOMOTRIZ', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(39, 21, 'TERMINAL CONTABLE PC', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(40, 21, 'CALCULADORA IMPRESORA', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(41, 22, 'MULTIMETRO DIGITAL INDUSTRIAL', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(42, 23, 'TORNO PARALELO', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(91, 26, 'CPU ENSAMBLADO', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(92, 26, 'LAPTOP', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(93, 26, 'MONITOR 17 PULGADAS', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(94, 26, 'JUEGO CAMARAS SEGURIDAD', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(95, 26, 'DVR PARA CAMARA', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(96, 26, 'MESA DE MADERA', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(97, 26, 'SILLA PEQUENA', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(98, 26, 'ESTANTE GRANDE', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(99, 26, 'ESTANTE PEQUENO', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(100, 26, 'CARPETA BIPERSONAL', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(101, 26, 'PUPITRE', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(102, 26, 'SILLA GRANDE', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(103, 26, 'ESCRITORIO DE MELAMINE', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(104, 26, 'ESCRITORIO DE MADERA', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(105, 26, 'PROYECTOR', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(106, 26, 'FOTOCOPIADORA', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(107, 26, 'IMPRESORA', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(108, 26, 'MICROSCOPIO', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(109, 26, 'JUEGO LABORATORIO CIENCIAS', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(110, 26, 'ARCHIVERO DE METAL', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(111, 26, 'CASILLERO DE METAL', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(112, 26, 'TELEVISOR', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(113, 26, 'EQUIPO SONIDO PROFESIONAL', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(114, 26, 'EQUIPO SONIDO PORTATIL', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(115, 18, 'EQUIPO / MOBILIARIO', 14, NULL, '2026-12-09 01:14:16', '2026-12-09 01:14:16', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `personal_id` bigint(20) UNSIGNED DEFAULT NULL,
  `institucion_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tipo_usuario` enum('ADMINISTRADOR','ADMIN_INSTITUCION','COORDINADOR','ASISTENTE','DOCENTE') NOT NULL DEFAULT 'DOCENTE',
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `username`, `password`, `personal_id`, `institucion_id`, `tipo_usuario`, `activo`, `remember_token`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'ADMIN', '$2y$12$oc4wT.3PH/lemn7potgj0ewIEspD/f0jHGsI8sIBULRhivghpgZoC', NULL, NULL, 'ADMINISTRADOR', 1, NULL, NULL, NULL, '2026-10-01 04:53:41', '2026-10-14 09:26:20', NULL),
(4, 'Prisma@gmail.com', '$2y$12$1RkA.22/kOmjwMWlfyBlruNMSmwyEhSVP.0Rdr6l4zWWPskLTs9Dm', NULL, 2, 'ADMIN_INSTITUCION', 1, NULL, 1, 1, '2026-11-18 20:04:11', '2026-12-01 03:29:16', NULL),
(6, 'juanp@gmail.com', '$2y$12$bAUnJ4AkjvSFzkwvi9A5euw7OZVNEk00UGPAJrqvtbLbryv2YWxH2', NULL, 5, 'ADMIN_INSTITUCION', 1, NULL, 1, 1, '2026-11-18 09:33:14', '2026-11-19 11:29:53', NULL),
(7, 'sergio123@gmail.com', '$2y$12$iu7cVPgrmKyKLiXVBXYrBu.XUwnrm0gpUviPfpXDmw2TCOi27JYNG', 4, 5, 'ASISTENTE', 1, NULL, 6, NULL, '2026-11-18 09:39:53', '2026-11-18 09:39:53', NULL),
(10, 'lurin123@gmail.com', '$2y$12$UMYQR1etBl0u/F5tmfjPIeTzQRqyXkYWKh4G58keA4tuQVL16sBkW', NULL, 8, 'ADMIN_INSTITUCION', 1, NULL, 1, 1, '2026-11-19 11:14:17', '2026-11-19 12:08:10', NULL),
(11, 'matias', '$2y$12$RMccRg7cDIm9mSK.mOYv2ObX5dPXXd4Fgkqn2zW5dTeQlyPl2yNAW', 7, 5, 'ADMIN_INSTITUCION', 1, NULL, 6, 1, '2026-11-19 11:31:38', '2026-11-19 12:05:26', NULL),
(12, 'romulo', '$2y$12$XHGi0ra3cvQtO84wCcsF6OfSI4WPh.PoBI1g4lzttEehlyMu807GK', 5, 8, 'COORDINADOR', 1, NULL, 10, NULL, '2026-11-19 11:33:17', '2026-11-19 11:33:17', NULL),
(14, 'Tello@gmail.com', '$2y$12$90TQWfGxNkKhzaAHUkaugOebIjXn7ekYVk2c3lvLjZtutCxyXCG2W', NULL, 9, 'ADMIN_INSTITUCION', 1, NULL, 1, NULL, '2026-11-21 04:29:26', '2026-11-21 04:29:26', NULL),
(15, 'Eduardo@gmail.com', '$2y$12$az9juP3D9QXYIBEQ1dtcWuzsFis6EpH23/IHK2v91ysCWhKiVKBba', 8, 9, 'ASISTENTE', 1, NULL, 14, 14, '2026-11-23 04:58:06', '2026-12-09 04:51:42', NULL),
(16, 'teo@gmail.com', '$2y$12$MBAdO3Xgn2H03sM2IFaq1eCiQYuYYal3TpWBo2ZqEaFRYlOBjm4su', 9, 9, 'ASISTENTE', 1, NULL, 14, 14, '2026-11-24 18:33:55', '2026-12-02 03:39:40', NULL),
(17, 'pedrobravo@gmail.com', '$2y$12$CQXl0IXbvyJSqpHXOAlNx.MdZJBcTN5lNwpfgill/Thzil5C82R/u', 10, 9, 'COORDINADOR', 1, NULL, 14, 14, '2026-11-24 18:35:36', '2026-12-09 01:16:53', NULL),
(18, 'coord.admin@tello.edu.pe', '$2y$12$0a1whVQLG6UnI36zTgGoN.PIqfKapRabP/wj905mDMDaSQNUIq50q', 11, 9, 'COORDINADOR', 1, NULL, 14, 14, '2026-11-24 07:41:09', '2026-12-09 08:08:33', NULL),
(19, 'asist1.admin@tello.edu.pe', '$2y$12$Iz/uPJ.NTvP264uSOaEOsOQjR/flonGMszSwc5Ck2/SyV.6F8OIe6', 12, 9, 'ASISTENTE', 1, NULL, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(20, 'asist2.admin@tello.edu.pe', '$2y$12$Iz/uPJ.NTvP264uSOaEOsOQjR/flonGMszSwc5Ck2/SyV.6F8OIe6', 13, 9, 'ASISTENTE', 1, NULL, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(21, 'coord.mecatronica@tello.edu.pe', '$2y$12$Iz/uPJ.NTvP264uSOaEOsOQjR/flonGMszSwc5Ck2/SyV.6F8OIe6', 14, 9, 'COORDINADOR', 1, NULL, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(22, 'asist1.mecatronica@tello.edu.pe', '$2y$12$Iz/uPJ.NTvP264uSOaEOsOQjR/flonGMszSwc5Ck2/SyV.6F8OIe6', 15, 9, 'ASISTENTE', 1, NULL, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(23, 'asist2.mecatronica@tello.edu.pe', '$2y$12$Iz/uPJ.NTvP264uSOaEOsOQjR/flonGMszSwc5Ck2/SyV.6F8OIe6', 16, 9, 'ASISTENTE', 1, NULL, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(24, 'coord.contabilidad@tello.edu.pe', '$2y$12$Iz/uPJ.NTvP264uSOaEOsOQjR/flonGMszSwc5Ck2/SyV.6F8OIe6', 17, 9, 'COORDINADOR', 1, NULL, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(25, 'asist1.contabilidad@tello.edu.pe', '$2y$12$Iz/uPJ.NTvP264uSOaEOsOQjR/flonGMszSwc5Ck2/SyV.6F8OIe6', 18, 9, 'ASISTENTE', 1, NULL, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(26, 'asist2.contabilidad@tello.edu.pe', '$2y$12$Iz/uPJ.NTvP264uSOaEOsOQjR/flonGMszSwc5Ck2/SyV.6F8OIe6', 19, 9, 'ASISTENTE', 1, NULL, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(27, 'coord.electricidad@tello.edu.pe', '$2y$12$Iz/uPJ.NTvP264uSOaEOsOQjR/flonGMszSwc5Ck2/SyV.6F8OIe6', 20, 9, 'COORDINADOR', 1, NULL, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(28, 'asist1.electricidad@tello.edu.pe', '$2y$12$Iz/uPJ.NTvP264uSOaEOsOQjR/flonGMszSwc5Ck2/SyV.6F8OIe6', 21, 9, 'ASISTENTE', 1, NULL, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(29, 'asist2.electricidad@tello.edu.pe', '$2y$12$Iz/uPJ.NTvP264uSOaEOsOQjR/flonGMszSwc5Ck2/SyV.6F8OIe6', 22, 9, 'ASISTENTE', 1, NULL, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(30, 'coord.mecanica@tello.edu.pe', '$2y$12$Iz/uPJ.NTvP264uSOaEOsOQjR/flonGMszSwc5Ck2/SyV.6F8OIe6', 23, 9, 'COORDINADOR', 1, NULL, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(31, 'asist1.mecanica@tello.edu.pe', '$2y$12$Iz/uPJ.NTvP264uSOaEOsOQjR/flonGMszSwc5Ck2/SyV.6F8OIe6', 24, 9, 'ASISTENTE', 1, NULL, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
(32, 'asist2.mecanica@tello.edu.pe', '$2y$12$Iz/uPJ.NTvP264uSOaEOsOQjR/flonGMszSwc5Ck2/SyV.6F8OIe6', 25, 9, 'ASISTENTE', 1, NULL, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_programa_estudio`
--

CREATE TABLE `usuario_programa_estudio` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `usuario_id` bigint(20) UNSIGNED NOT NULL,
  `programa_estudio_id` bigint(20) UNSIGNED NOT NULL,
  `acceso` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuario_programa_estudio`
--

INSERT INTO `usuario_programa_estudio` (`id`, `usuario_id`, `programa_estudio_id`, `acceso`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(18, 11, 17, 1, NULL, NULL, '2026-11-19 11:31:38', '2026-11-19 12:05:26'),
(19, 12, 14, 1, NULL, NULL, '2026-11-19 11:33:17', '2026-11-19 11:33:17'),
(20, 15, 18, 1, NULL, NULL, '2026-11-23 04:58:06', '2026-12-09 04:59:06'),
(21, 16, 18, 1, NULL, NULL, '2026-11-24 18:33:55', '2026-12-09 04:58:29'),
(22, 17, 18, 1, NULL, NULL, '2026-11-24 18:35:36', '2026-12-09 01:16:53'),
(23, 18, 19, 1, 14, NULL, '2026-11-24 07:41:09', '2026-12-09 08:08:33'),
(24, 19, 19, 1, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(25, 20, 19, 1, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(26, 21, 20, 1, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(27, 22, 20, 1, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(28, 23, 20, 1, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(29, 24, 21, 1, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(30, 25, 21, 1, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(31, 26, 21, 1, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(32, 27, 22, 1, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(33, 28, 22, 1, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(34, 29, 22, 1, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(35, 30, 23, 1, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(36, 31, 23, 1, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
(37, 32, 23, 1, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `bienes`
--
ALTER TABLE `bienes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `bienes_cbi_unique` (`cbi`),
  ADD KEY `bienes_sala_id_foreign` (`sala_id`),
  ADD KEY `bienes_grupo_id_foreign` (`grupo_id`),
  ADD KEY `bienes_tipo_id_foreign` (`tipo_id`),
  ADD KEY `bienes_marca_id_foreign` (`marca_id`),
  ADD KEY `bienes_modelo_id_foreign` (`modelo_id`),
  ADD KEY `bienes_estado_id_foreign` (`estado_id`),
  ADD KEY `bienes_created_by_foreign` (`created_by`),
  ADD KEY `bienes_updated_by_foreign` (`updated_by`);

--
-- Indices de la tabla `bien_codigos_inventario`
--
ALTER TABLE `bien_codigos_inventario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_bien_anio` (`bien_id`,`anio`);

--
-- Indices de la tabla `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indices de la tabla `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indices de la tabla `estados`
--
ALTER TABLE `estados`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `estados_nombre_unique` (`nombre`),
  ADD KEY `estados_created_by_foreign` (`created_by`),
  ADD KEY `estados_updated_by_foreign` (`updated_by`);

--
-- Indices de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indices de la tabla `grupos`
--
ALTER TABLE `grupos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `grupos_programa_estudio_id_foreign` (`programa_estudio_id`),
  ADD KEY `grupos_created_by_foreign` (`created_by`),
  ADD KEY `grupos_updated_by_foreign` (`updated_by`);

--
-- Indices de la tabla `instituciones`
--
ALTER TABLE `instituciones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `instituciones_ruc_unique` (`ruc`),
  ADD KEY `instituciones_created_by_foreign` (`created_by`),
  ADD KEY `instituciones_updated_by_foreign` (`updated_by`);

--
-- Indices de la tabla `inventarios`
--
ALTER TABLE `inventarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `inventarios_programa_estudio_id_serie_numero_unique` (`programa_estudio_id`,`serie`,`numero`),
  ADD KEY `inventarios_sala_id_foreign` (`sala_id`),
  ADD KEY `inventarios_coordinador_id_foreign` (`coordinador_id`),
  ADD KEY `inventarios_asistente_t1_id_foreign` (`asistente_t1_id`),
  ADD KEY `inventarios_asistente_t2_id_foreign` (`asistente_t2_id`),
  ADD KEY `inventarios_created_by_foreign` (`created_by`),
  ADD KEY `inventarios_updated_by_foreign` (`updated_by`);

--
-- Indices de la tabla `inventario_detalles`
--
ALTER TABLE `inventario_detalles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `inventario_detalles_inventario_id_bien_id_unique` (`inventario_id`,`bien_id`),
  ADD KEY `inventario_detalles_bien_id_foreign` (`bien_id`),
  ADD KEY `inventario_detalles_grupo_id_foreign` (`grupo_id`),
  ADD KEY `inventario_detalles_tipo_id_foreign` (`tipo_id`),
  ADD KEY `inventario_detalles_marca_id_foreign` (`marca_id`),
  ADD KEY `inventario_detalles_modelo_id_foreign` (`modelo_id`),
  ADD KEY `inventario_detalles_estado_id_foreign` (`estado_id`),
  ADD KEY `inventario_detalles_created_by_foreign` (`created_by`),
  ADD KEY `inventario_detalles_updated_by_foreign` (`updated_by`);

--
-- Indices de la tabla `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indices de la tabla `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `marcas`
--
ALTER TABLE `marcas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `marcas_programa_estudio_id_foreign` (`programa_estudio_id`),
  ADD KEY `marcas_created_by_foreign` (`created_by`),
  ADD KEY `marcas_updated_by_foreign` (`updated_by`);

--
-- Indices de la tabla `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `modelos`
--
ALTER TABLE `modelos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `modelos_programa_estudio_id_foreign` (`programa_estudio_id`),
  ADD KEY `modelos_created_by_foreign` (`created_by`),
  ADD KEY `modelos_updated_by_foreign` (`updated_by`);

--
-- Indices de la tabla `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indices de la tabla `personal`
--
ALTER TABLE `personal`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_dni_unique` (`dni`),
  ADD KEY `personal_created_by_foreign` (`created_by`),
  ADD KEY `personal_updated_by_foreign` (`updated_by`);

--
-- Indices de la tabla `personal_programa_estudio`
--
ALTER TABLE `personal_programa_estudio`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_programa_cargo_unique` (`personal_id`,`programa_estudio_id`,`cargo`),
  ADD KEY `ppe_programa_fk` (`programa_estudio_id`);

--
-- Indices de la tabla `programas_estudio`
--
ALTER TABLE `programas_estudio`
  ADD PRIMARY KEY (`id`),
  ADD KEY `programas_estudio_institucion_id_foreign` (`institucion_id`),
  ADD KEY `programas_estudio_coordinador_id_foreign` (`coordinador_id`),
  ADD KEY `programas_estudio_asistente_t1_id_foreign` (`asistente_t1_id`),
  ADD KEY `programas_estudio_asistente_t2_id_foreign` (`asistente_t2_id`),
  ADD KEY `programas_estudio_created_by_foreign` (`created_by`),
  ADD KEY `programas_estudio_updated_by_foreign` (`updated_by`);

--
-- Indices de la tabla `salas`
--
ALTER TABLE `salas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `salas_programa_estudio_id_foreign` (`programa_estudio_id`),
  ADD KEY `salas_created_by_foreign` (`created_by`),
  ADD KEY `salas_updated_by_foreign` (`updated_by`);

--
-- Indices de la tabla `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indices de la tabla `tipos`
--
ALTER TABLE `tipos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tipos_programa_estudio_id_foreign` (`programa_estudio_id`),
  ADD KEY `tipos_created_by_foreign` (`created_by`),
  ADD KEY `tipos_updated_by_foreign` (`updated_by`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usuarios_username_unique` (`username`),
  ADD KEY `usuarios_created_by_foreign` (`created_by`),
  ADD KEY `usuarios_updated_by_foreign` (`updated_by`),
  ADD KEY `usuarios_personal_id_foreign` (`personal_id`),
  ADD KEY `usuarios_institucion_id_foreign` (`institucion_id`);

--
-- Indices de la tabla `usuario_programa_estudio`
--
ALTER TABLE `usuario_programa_estudio`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usuario_programa_estudio_usuario_id_programa_estudio_id_unique` (`usuario_id`,`programa_estudio_id`),
  ADD KEY `usuario_programa_estudio_programa_estudio_id_foreign` (`programa_estudio_id`),
  ADD KEY `usuario_programa_estudio_created_by_foreign` (`created_by`),
  ADD KEY `usuario_programa_estudio_updated_by_foreign` (`updated_by`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `bienes`
--
ALTER TABLE `bienes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=632;

--
-- AUTO_INCREMENT de la tabla `bien_codigos_inventario`
--
ALTER TABLE `bien_codigos_inventario`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1463;

--
-- AUTO_INCREMENT de la tabla `estados`
--
ALTER TABLE `estados`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `grupos`
--
ALTER TABLE `grupos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=160;

--
-- AUTO_INCREMENT de la tabla `instituciones`
--
ALTER TABLE `instituciones`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `inventarios`
--
ALTER TABLE `inventarios`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `inventario_detalles`
--
ALTER TABLE `inventario_detalles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=214;

--
-- AUTO_INCREMENT de la tabla `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `marcas`
--
ALTER TABLE `marcas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=216;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `modelos`
--
ALTER TABLE `modelos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=326;

--
-- AUTO_INCREMENT de la tabla `personal`
--
ALTER TABLE `personal`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `personal_programa_estudio`
--
ALTER TABLE `personal_programa_estudio`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `programas_estudio`
--
ALTER TABLE `programas_estudio`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT de la tabla `salas`
--
ALTER TABLE `salas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=119;

--
-- AUTO_INCREMENT de la tabla `tipos`
--
ALTER TABLE `tipos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=116;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de la tabla `usuario_programa_estudio`
--
ALTER TABLE `usuario_programa_estudio`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `bienes`
--
ALTER TABLE `bienes`
  ADD CONSTRAINT `bienes_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `bienes_estado_id_foreign` FOREIGN KEY (`estado_id`) REFERENCES `estados` (`id`),
  ADD CONSTRAINT `bienes_grupo_id_foreign` FOREIGN KEY (`grupo_id`) REFERENCES `grupos` (`id`),
  ADD CONSTRAINT `bienes_marca_id_foreign` FOREIGN KEY (`marca_id`) REFERENCES `marcas` (`id`),
  ADD CONSTRAINT `bienes_modelo_id_foreign` FOREIGN KEY (`modelo_id`) REFERENCES `modelos` (`id`),
  ADD CONSTRAINT `bienes_sala_id_foreign` FOREIGN KEY (`sala_id`) REFERENCES `salas` (`id`),
  ADD CONSTRAINT `bienes_tipo_id_foreign` FOREIGN KEY (`tipo_id`) REFERENCES `tipos` (`id`),
  ADD CONSTRAINT `bienes_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `bien_codigos_inventario`
--
ALTER TABLE `bien_codigos_inventario`
  ADD CONSTRAINT `fk_bien_codigos_bien` FOREIGN KEY (`bien_id`) REFERENCES `bienes` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `estados`
--
ALTER TABLE `estados`
  ADD CONSTRAINT `estados_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `estados_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `grupos`
--
ALTER TABLE `grupos`
  ADD CONSTRAINT `grupos_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `grupos_programa_estudio_id_foreign` FOREIGN KEY (`programa_estudio_id`) REFERENCES `programas_estudio` (`id`),
  ADD CONSTRAINT `grupos_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `instituciones`
--
ALTER TABLE `instituciones`
  ADD CONSTRAINT `instituciones_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `instituciones_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `inventarios`
--
ALTER TABLE `inventarios`
  ADD CONSTRAINT `inventarios_asistente_t1_id_foreign` FOREIGN KEY (`asistente_t1_id`) REFERENCES `personal` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `inventarios_asistente_t2_id_foreign` FOREIGN KEY (`asistente_t2_id`) REFERENCES `personal` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `inventarios_coordinador_id_foreign` FOREIGN KEY (`coordinador_id`) REFERENCES `personal` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `inventarios_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `inventarios_programa_estudio_id_foreign` FOREIGN KEY (`programa_estudio_id`) REFERENCES `programas_estudio` (`id`),
  ADD CONSTRAINT `inventarios_sala_id_foreign` FOREIGN KEY (`sala_id`) REFERENCES `salas` (`id`),
  ADD CONSTRAINT `inventarios_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `inventario_detalles`
--
ALTER TABLE `inventario_detalles`
  ADD CONSTRAINT `inventario_detalles_bien_id_foreign` FOREIGN KEY (`bien_id`) REFERENCES `bienes` (`id`),
  ADD CONSTRAINT `inventario_detalles_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `inventario_detalles_estado_id_foreign` FOREIGN KEY (`estado_id`) REFERENCES `estados` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `inventario_detalles_grupo_id_foreign` FOREIGN KEY (`grupo_id`) REFERENCES `grupos` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `inventario_detalles_inventario_id_foreign` FOREIGN KEY (`inventario_id`) REFERENCES `inventarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `inventario_detalles_marca_id_foreign` FOREIGN KEY (`marca_id`) REFERENCES `marcas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `inventario_detalles_modelo_id_foreign` FOREIGN KEY (`modelo_id`) REFERENCES `modelos` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `inventario_detalles_tipo_id_foreign` FOREIGN KEY (`tipo_id`) REFERENCES `tipos` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `inventario_detalles_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `marcas`
--
ALTER TABLE `marcas`
  ADD CONSTRAINT `marcas_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `marcas_programa_estudio_id_foreign` FOREIGN KEY (`programa_estudio_id`) REFERENCES `programas_estudio` (`id`),
  ADD CONSTRAINT `marcas_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `modelos`
--
ALTER TABLE `modelos`
  ADD CONSTRAINT `modelos_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `modelos_programa_estudio_id_foreign` FOREIGN KEY (`programa_estudio_id`) REFERENCES `programas_estudio` (`id`),
  ADD CONSTRAINT `modelos_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `personal`
--
ALTER TABLE `personal`
  ADD CONSTRAINT `personal_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `personal_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `personal_programa_estudio`
--
ALTER TABLE `personal_programa_estudio`
  ADD CONSTRAINT `ppe_personal_fk` FOREIGN KEY (`personal_id`) REFERENCES `personal` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ppe_programa_fk` FOREIGN KEY (`programa_estudio_id`) REFERENCES `programas_estudio` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `programas_estudio`
--
ALTER TABLE `programas_estudio`
  ADD CONSTRAINT `programas_estudio_asistente_t1_id_foreign` FOREIGN KEY (`asistente_t1_id`) REFERENCES `personal` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `programas_estudio_asistente_t2_id_foreign` FOREIGN KEY (`asistente_t2_id`) REFERENCES `personal` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `programas_estudio_coordinador_id_foreign` FOREIGN KEY (`coordinador_id`) REFERENCES `personal` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `programas_estudio_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `programas_estudio_institucion_id_foreign` FOREIGN KEY (`institucion_id`) REFERENCES `instituciones` (`id`),
  ADD CONSTRAINT `programas_estudio_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `salas`
--
ALTER TABLE `salas`
  ADD CONSTRAINT `salas_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `salas_programa_estudio_id_foreign` FOREIGN KEY (`programa_estudio_id`) REFERENCES `programas_estudio` (`id`),
  ADD CONSTRAINT `salas_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `tipos`
--
ALTER TABLE `tipos`
  ADD CONSTRAINT `tipos_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tipos_programa_estudio_id_foreign` FOREIGN KEY (`programa_estudio_id`) REFERENCES `programas_estudio` (`id`),
  ADD CONSTRAINT `tipos_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `usuarios_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `usuarios_institucion_id_foreign` FOREIGN KEY (`institucion_id`) REFERENCES `instituciones` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `usuarios_personal_id_foreign` FOREIGN KEY (`personal_id`) REFERENCES `personal` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `usuarios_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `usuario_programa_estudio`
--
ALTER TABLE `usuario_programa_estudio`
  ADD CONSTRAINT `usuario_programa_estudio_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `usuario_programa_estudio_programa_estudio_id_foreign` FOREIGN KEY (`programa_estudio_id`) REFERENCES `programas_estudio` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `usuario_programa_estudio_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `usuario_programa_estudio_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
