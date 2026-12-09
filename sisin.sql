-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 09-12-2026 a las 01:06:36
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

INSERT INTO `bienes` (`id`, `sala_id`, `grupo_id`, `cbi`, `tipo_id`, `descripcion`, `marca_id`, `modelo_id`, `serie_medida`, `estado_id`, `otras_especificaciones`, `prestado`, `prestado_por`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1089, 115, 49, '266474', 115, 'CASE', 74, 266, 'MXL80215S2', 2, 'INTEL CORE I7-7700 @ 3.60GHZ | 16 GB RAM (2X8GB DDR4 @ 2400MHZ) | HDD 1 TB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1090, 115, 49, '266428', 115, 'MONITOR', 74, 267, 'CNK75019PK/23.8\"', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1091, 115, 49, '266471', 115, 'TECLADO', 74, 268, 'BEXLOALA971UY', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1092, 115, 49, 'SCCA70CAA7', 115, 'MOUSE', 74, 269, 'FCMHHOAKZA1ITF', 2, 'OPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1093, 115, 67, '266519', 115, 'MODULO COMP.', NULL, NULL, '1.20X0.71X0.71 ALTO(PARA 2 PC)', 3, 'MADERA/MELAMINA', 0, NULL, 17, 17, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1094, 115, 67, '266475', 115, 'CASE', 74, 266, 'MXL8021076', 2, 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1095, 115, 67, '709890', 115, 'MONITOR', 74, 270, 'CNC8170RTY', 2, 'PANTALLA LED 20.7\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1096, 115, 67, '705708', 115, 'TECLADO', 74, 271, NULL, 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1097, 115, 67, 'SC593C2BDF', 115, 'MOUSE', 74, 272, NULL, 2, 'OPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1098, 115, 50, '266476', 115, 'CASE', 74, 266, 'MXL8020YK8', 2, 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1099, 115, 50, '266434', 115, 'MONITOR', 74, 267, 'CNK75019PD', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1100, 115, 50, '266462', 115, 'TECLADO', 74, 273, 'BEXJL0BV8993XR', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1101, 115, 50, 'SCDCD67233', 115, 'MOUSE', 74, 272, 'FCMHHA0A67991G9', 2, 'OPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1102, 115, 68, '266520', 115, 'MODULO COMP.', NULL, NULL, '1.23X0.60 X0.75ALTO(PARA 2 PC)', 3, 'MADERA/MELAMINA', 0, NULL, 17, 17, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1103, 115, 68, '266477', 115, 'CASE', 74, 266, 'MXL802161H', 2, 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1104, 115, 68, '266315', 115, 'MONITOR', 74, 274, '3CQ5353CJZ', 2, 'PANTALLA LED 23.6\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1105, 115, 68, '266459', 115, 'TECLADO', 74, 273, 'BEXJL0BV8993TA', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1106, 115, 68, 'SC2F19D842', 115, 'MOUSE', 74, 272, 'FCMHH0AKZA1J69', 2, 'OPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1107, 115, 69, '266478', 115, 'CASE', 74, 266, 'MXL802164C', 2, 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1108, 115, 69, '266432', 115, 'MONITOR', 74, 267, 'CNK7241VVX', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1109, 115, 69, '265862', 115, 'TECLADO', 74, 273, 'BEXJL0B5Y861IJ', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1110, 115, 69, 'SC24AD4FC1', 115, 'MOUSE', 74, 272, 'FCMHHOA199CMR8', 2, 'OPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1111, 115, 70, '266521', 115, 'MODULO COMP.', NULL, NULL, '1.23X0.60 X0.75ALTO(PARA 2 PC)', 3, 'MADERA/MELAMINA', 0, NULL, 17, 17, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1112, 115, 70, '266479', 115, 'CASE', 74, 266, 'MXL8020YK3', 2, 'CORE I7-7700 / 24GB RAM / HDD 1TB SEAGATE', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1113, 115, 70, '266443', 115, 'MONITOR', 74, 267, 'CNK75019P5', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1114, 115, 70, '705722', 115, 'TECLADO', 74, 273, NULL, 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1115, 115, 70, 'SC5092C00E', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-LO300-97P-00X1', 2, 'OPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1116, 115, 71, '266486', 115, 'CASE', 74, 266, 'MXL80215KW', 2, 'CORE I7-7700 / 8GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1117, 115, 71, '266438', 115, 'MONITOR', 74, 267, 'CNK7241V1Z', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1118, 115, 71, '266455', 115, 'TECLADO', 74, 273, NULL, 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1119, 115, 71, 'SC4228ABDF', 115, 'MOUSE', 74, 272, NULL, 2, 'OPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1120, 115, 71, '266526', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA/MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1121, 115, 72, '266487', 115, 'CASE', 74, 266, 'MXL8021614', 2, 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1122, 115, 72, '266440', 115, 'MONITOR', 74, 267, 'CNK7241VTN', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1123, 115, 72, '266454', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BVB993VU', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1124, 115, 72, 'SCBDF816FF', 115, 'MOUSE', 74, 272, 'CT: FCMHH0AKZA01SA', 2, 'OPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1125, 115, 72, '265839', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA/MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1126, 115, 73, '266484', 115, 'CASE', 74, 266, 'MXL8021613', 2, 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1127, 115, 73, 'SC8A0E294F', 115, 'MONITOR', 187, 276, 'VK277829', 2, 'PANTALLA LED 19.5\" / VGA / MTM 60DF-AAR1-WW', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1128, 115, 73, '266466', 115, 'TECLADO', 74, 271, 'CT: BEXJL0ALA9722H', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1129, 115, 73, 'SC2F063DF2', 115, 'MOUSE', 74, 272, NULL, 2, 'OPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1130, 115, 73, '266527', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA/MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1131, 115, 74, '266485', 115, 'CASE', 74, 266, 'MXL802105P', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1132, 115, 74, '266419', 115, 'MONITOR', 74, 267, 'CNK7501N2G', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1133, 115, 74, '266458', 115, 'TECLADO', 74, 273, 'BEXJL0BVB993T3', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1134, 115, 74, 'SCD4DF53DD', 115, 'MOUSE', 74, 272, 'FCMHHOAKZA0IK5', 2, 'OPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1135, 115, 74, '265835', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA/MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1136, 115, 75, '266482', 115, 'CASE', 74, 266, 'MXL80210CH', 2, 'CORE I7-7700 / 16GB RAM / HDD 1TB SEAGATE', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1137, 115, 75, '266441', 115, 'MONITOR', 74, 267, 'CNK7150R2M', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1138, 115, 75, 'SCCECDD605', 115, 'TECLADO', 74, 273, 'BEXJLOBSYB44BK', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1139, 115, 75, 'SC5C7958BE', 115, 'MOUSE', 74, 272, 'FCMHHOA6799I8Z', 2, 'OPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1140, 115, 75, '265837', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA/MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1141, 115, 76, '266483', 115, 'CASE', 74, 266, 'MXL80215PL', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1142, 115, 76, '266423', 115, 'MONITOR', 74, 267, 'CNK75019PN', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1143, 115, 76, '266468', 115, 'TECLADO', 74, 271, 'BEXJLOALA971T', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1144, 115, 76, 'SC6D567002', 115, 'MOUSE', 74, 272, 'FCMHHOAKZA00N6', 2, 'OPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1145, 115, 76, '266534', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA/MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1146, 115, 77, '266501', 115, 'CASE', 74, 266, 'MXL802162F', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1147, 115, 77, '266424', 115, 'MONITOR', 74, 267, 'CNK7501N2V', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1148, 115, 77, '266453', 115, 'TECLADO', 74, 273, 'BEXJL0BV8993W6', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1149, 115, 77, 'SC26698E5D', 115, 'MOUSE', 74, 272, 'FCMHHOAKZA0375', 2, 'OPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1150, 115, 78, '265849', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA/MELAMINA', 0, NULL, 17, 17, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1151, 115, 78, '266500', 115, 'CASE', 74, 266, 'MXL80210C8', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1152, 115, 78, '266421', 115, 'MONITOR', 74, 267, 'CNK7501N1V', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1153, 115, 78, '266449', 115, 'TECLADO', 74, 273, 'BEXJL0BV8993SZ', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1154, 115, 78, 'SC04EF73C9', 115, 'MOUSE', 74, 272, 'FCMHHOAKZA032V', 2, 'OPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1155, 115, 79, '266488', 115, 'CASE', 74, 266, 'MXL802161J', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1156, 115, 79, '266430', 115, 'MONITOR', 74, 267, 'CNK75019PP', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1157, 115, 79, '705674', 115, 'TECLADO', 74, 273, 'CT: BEXJL0B5YB448U', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1158, 115, 79, 'SC61D87407', 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZ924Z3', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1159, 115, 79, '266540', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1160, 115, 80, '266481', 115, 'CASE', 74, 266, 'MXL80215LF', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1161, 115, 80, '266425', 115, 'MONITOR', 74, 267, 'CNK7501N2Q', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1162, 115, 80, '266467', 115, 'TECLADO', 74, 271, 'CT: BEXJL0ALA970TU', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1163, 115, 80, 'SC7A6D7139', 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZA00M3', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1164, 115, 80, '266535', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1165, 115, 81, '266490', 115, 'CASE', 74, 266, 'MXL80215QJ', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1166, 115, 81, '266431', 115, 'MONITOR', 74, 267, 'CNK7501N2K', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1167, 115, 81, '266448', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BVB9942N', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1168, 115, 81, 'SC29BE1736', 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZA1IS5', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1169, 115, 81, '266544', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1170, 115, 82, '266491', 115, 'CASE', 74, 266, 'MXL80215R3', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1171, 115, 82, '266422', 115, 'MONITOR', 74, 267, 'CNK7501N2Z', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1172, 115, 82, '266444', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV89940R', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1173, 115, 82, 'SC09E8213E', 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZA0GGD', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1174, 115, 82, '266541', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1175, 115, 119, '266492', 115, 'CASE', 74, 266, 'MXL8020Y5J', 2, 'CORE I7-7700 / 16GB RAM / HDD 1TB WD BLUE', 0, NULL, 17, 17, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1176, 115, 83, '265860', 115, 'MONITOR', 74, 267, 'CNK71405NB', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1177, 115, 83, '266446', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV899425', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1178, 115, 83, 'SC5857313D', 115, 'MOUSE', 74, 272, NULL, 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1179, 115, 83, '266531', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1180, 115, 84, '266493', 115, 'CASE', 74, 266, 'MXL8021098', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1181, 115, 84, '266433', 115, 'MONITOR', 74, 267, 'CNK7241VTW', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1182, 115, 84, '266447', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV89942K', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1183, 115, 84, 'SC9C661266', 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZA1J4U', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1184, 115, 84, '266533', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1185, 115, 118, '266480', 115, 'CASE', 74, 266, 'MXL80215NY', 2, 'CORE I7-7700 / 8GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1186, 115, 118, '266418', 115, 'MONITOR', 74, 267, 'CNK75019P5', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1187, 115, 118, '266460', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV8993TE', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1188, 115, 118, 'SCB40AE849', 115, 'MOUSE', 74, 272, 'CT: FCMHHOA679916Z', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1189, 115, 118, '266522', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1190, 115, 119, '266416', 115, 'MONITOR', 74, 267, 'CNK7501N1F', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1191, 115, 119, '266465', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BCP977YY', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1192, 115, 119, 'SC8458333D', 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZA1J41', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1193, 115, 119, '266543', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1194, 115, 120, '266489', 115, 'CASE', 74, 266, 'MXL8021057', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1195, 115, 120, '266420', 115, 'MONITOR', 74, 267, 'CNK7501N11', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1196, 115, 120, '266456', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV8933SX', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1197, 115, 120, 'SC43A38671', 115, 'MOUSE', 74, 272, 'CT: FCMHHOA6799182', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1198, 115, 120, '266528', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1199, 115, 121, '266494', 115, 'CASE', 74, 266, 'MXL8021620', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1200, 115, 121, '266435', 115, 'MONITOR', 74, 267, 'CNK7501N18', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1201, 115, 121, '266464', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV8993LG', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1202, 115, 121, 'SCB27304CE', 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZA11UR', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1203, 115, 121, '266529', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1204, 115, 122, '266498', 115, 'CASE', 74, 266, 'MXL802163D', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1205, 115, 122, '266439', 115, 'MONITOR', 74, 267, 'CNK7241VVM', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1206, 115, 122, '266461', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV8993SV', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1207, 115, 122, 'SC254A31E6', 115, 'MOUSE', 74, 272, NULL, 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1208, 115, 122, '266536', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1209, 115, 123, '266499', 115, 'CASE', 74, 266, 'MXL802109L', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1210, 115, 123, '266437', 115, 'MONITOR', 74, 267, 'CNK75019PB', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1211, 115, 123, '266457', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV8993ZZ', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1212, 115, 123, 'SCDD10C2DC', 115, 'MOUSE', 74, 272, 'CT: FCMHHOA6799188', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1213, 115, 123, '266538', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1214, 115, 124, '266502', 115, 'CASE', 74, 266, 'MXL8020YLG', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1215, 115, 124, 'SCC31E1BE0', 115, 'MONITOR', 187, 277, 'V124803', 2, 'LCD LED', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1216, 115, 124, '266451', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV8993ND', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1217, 115, 124, 'SC1217F492', 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZA1J6F', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1218, 115, 124, '266539', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1219, 115, 125, '266503', 115, 'CASE', 74, 266, 'MXL802163Y', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1220, 115, 125, '266155', 115, 'MONITOR', 74, 267, 'CNK7190YGK', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1221, 115, 125, '705716', 115, 'TECLADO', 74, 278, 'CN-0C639N-71616-488-082R-A00', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1222, 115, 125, 'SC15DD4A3E', 115, 'MOUSE', 74, 272, 'CT: FCMHH0CQW9LABP', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1223, 115, 125, '266545', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1224, 115, 126, '266497', 115, 'CASE', 74, 266, 'MXL80210BL', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1225, 115, 126, '266417', 115, 'MONITOR', 74, 267, 'CNK75019PW', 2, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1226, 115, 126, '266445', 115, 'TECLADO', 74, 271, 'CT: BEXJL0BV89940B', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1227, 115, 126, 'SC23C6306A', 115, 'MOUSE', 74, 272, 'CT: FCMHHOAKZA0OLP', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1228, 115, 126, '266542', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1229, 115, 127, '266496', 115, 'CASE', 74, 266, 'MXL80215LC', 2, 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1230, 115, 127, 'SC561BF62A', 115, 'MONITOR', 74, 270, 'CNC8222CGV', 2, 'PANTALLA LED 20.7\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1231, 115, 127, '266463', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV8993ZO', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1232, 115, 127, 'SCDB89F339', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-LQ300-970-01TP', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1233, 115, 127, '266537', 115, 'MODULO  COMP.', NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1234, 115, 128, '266590', 115, 'PIZARRA ACRILICA', NULL, NULL, '2.40MTX1.20MT X 0.3CM ALTO', 3, 'MARCO DE ALUMINIO BLANCO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1235, 115, 128, '266584', 115, 'EQUIPO DE SONIDO', 188, 279, 'MHC-GT22', 3, 'NEGRO / CON USB Y CD CON 3 PARLANTES', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1236, 115, 128, '267782', 115, 'EXTINTOR', NULL, NULL, 'S/M', 3, '6 KG', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1237, 115, 128, '266595', 115, 'SWITCH', 189, 280, NULL, 2, '24 PUERTOS', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1238, 115, 128, '266596', 115, 'SWITCH', 190, 281, 'F38G386000129', 2, '24 PUERTOS + 2', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1239, 115, 128, 'SCF298EA6C', 115, 'PATCH PANEL', 191, NULL, 'S/M', 3, 'DE 48 SALIDAS', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1240, 115, 128, '266597', 115, 'GABINETE DE METAL', 192, NULL, '1.80MT X 1.10MT X 0.45CM FONDO', 3, 'BEIGE / GRIS CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1241, 115, 128, '267826', 115, 'ESCRITORIO  DE MADERA', NULL, NULL, '1MT X 0.50CM X 0.75 ALTO', 2, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1242, 115, 128, '265815', 115, 'SILLA METALICA TAPIZADA', NULL, NULL, 'SILLA DOCENTE', 3, 'NEGRO / TAPIZADO DAÑADO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1243, 115, 128, '266586', 115, 'LUZ DE EMERGENCIA', 193, 282, 'S/M', 4, 'BEIGE / BLANCO INOPERATIVO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1244, 115, 128, '266589', 115, 'VENTILADOR ELECTRICO AEREO', 194, NULL, 'S/M', 3, 'BLANCO / METALICO. 3 PALETAS', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1245, 115, 128, '401603', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220123', 3, 'COLOR GRIS DE 8 TOMAS DE SALIDA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1246, 115, 128, '401572', 115, 'ESTABILIZADOR', 196, 283, 'ENPCG1200II0606220140', 3, 'COLOR NEGRO DE 8 TOMAS DE SALIDA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1247, 115, 128, '401474', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220310', 3, 'COLOR GRIS DE 8 TOMAS DE SALIDA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1248, 115, 128, '401565', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220284', 3, 'COLOR GRIS DE 8 TOMAS DE SALIDA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1249, 105, 128, '266511', 115, 'ESTABILIZADOR', 197, NULL, 'NO VISIBLE', 3, '8 TOMAS', 0, NULL, 17, 17, '2026-12-08 21:40:49', '2026-12-08 21:40:50', NULL),
(1250, 115, 128, '266514', 115, 'ESTABILIZADOR', 196, 284, '11312696702', 3, 'COLOR NEGRO DE 8 TOMAS DE SALIDA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1251, 105, 128, '266381', 115, 'ESTABILIZADOR', 196, 284, 'NO VISIBLE', 4, '8 TOMAS', 0, NULL, 17, 17, '2026-12-08 21:40:49', '2026-12-08 21:40:50', NULL),
(1252, 115, 128, '266379', 115, 'ESTABILIZADOR', 197, NULL, NULL, 3, 'COLOR NEGRO DE 8 TOMAS DE SALIDA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1253, 115, 128, '266508', 115, 'ESTABILIZADOR', 198, 285, '08423802001623FNR', 3, 'COLOR NEGRO DE 8 TOMAS DE SALIDA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1254, 115, 128, '401415', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220251', 3, 'COLOR GRIS DE 8 TOMAS DE SALIDA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1255, 115, 128, '266554', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1256, 115, 128, '266556', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1257, 115, 128, '266547', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1258, 115, 128, '266570', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1259, 115, 128, '266388', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1260, 115, 128, '264961', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1261, 115, 128, '264980', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1262, 115, 128, '266558', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1263, 115, 128, '266555', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1264, 115, 128, '265813', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1265, 115, 128, '265806', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1266, 115, 128, '266546', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1267, 115, 128, '266400', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1268, 115, 128, '266562', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1269, 115, 128, '266565', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1270, 115, 128, '264024', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1271, 115, 128, '266549', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1272, 115, 128, '266394', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1273, 115, 128, '266566', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1274, 115, 128, '265149', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1275, 115, 128, '265146', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1276, 115, 128, '266209', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1277, 115, 128, '264028', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1278, 115, 128, 'SC607942CF', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43917 MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1279, 115, 128, '266389', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1280, 115, 128, '266398', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1281, 115, 128, '261648', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1282, 115, 128, '266552', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1283, 115, 128, '265159', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1284, 115, 128, '266560', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1285, 115, 128, '266567', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1286, 115, 128, '264525', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'NEGRO / GRIS OSCURO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1287, 115, 128, '305958', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1288, 115, 128, '264878', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1289, 115, 128, '265803', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1290, 115, 128, '266572', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1291, 115, 128, '266384', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1292, 115, 128, '265809', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'MARRON CLARO', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1293, 115, 128, '265822', 115, 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'MADERA MARRÓN / CON COMPARTIMIENTOS', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1294, 115, 128, '265836', 115, 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'MADERA MARRÓN / CON COMPARTIMIENTOS', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1295, 115, 128, '265831', 115, 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'MADERA MARRÓN / CON COMPARTIMIENTOS', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1296, 115, 128, '265830', 115, 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'MADERA MARRÓN / CON COMPARTIMIENTOS', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1297, 115, 128, '265823', 115, 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'MADERA MARRÓN / CON COMPARTIMIENTOS', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1298, 116, 49, '299584', 115, 'CPU', 31, 51, 'B6CHSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1299, 116, 49, '263072', 115, 'MONITOR', 74, 267, 'CNK75019PW', 1, 'PANTALLA LED 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1300, 116, 49, '299585', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-97R-00DK-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1301, 116, 49, 'SC5F723EDE', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-LO300-970-044G', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1302, 116, 49, '265829', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO PARA 1 PC', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1303, 116, 67, '299582', 115, 'CPU', 31, 51, 'B5KGSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1304, 116, 67, '299292', 115, 'MONITOR', 74, 287, '1CR9330K01', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1305, 116, 67, '299583', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-97R-00DK-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1306, 116, 67, 'SC39430B27', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-LO300-970-037F', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1307, 116, 67, '265827', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1308, 117, 50, '299580', 115, 'CPU', 74, 300, '2UA7471Z1J', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 17, 17, '2026-12-08 21:40:49', '2026-12-08 21:40:50', NULL),
(1309, 117, 50, '299291', 115, 'MONITOR', 74, 301, 'CNK73317JT', 2, 'PANTALLA LCD 24\"', 0, NULL, 17, 17, '2026-12-08 21:40:49', '2026-12-08 21:40:50', NULL),
(1310, 117, 50, '299581', 115, 'TECLADO', 74, 302, 'BEXJLOALA97172', 2, 'CONEXIÓN USB', 0, NULL, 17, 17, '2026-12-08 21:40:49', '2026-12-08 21:40:50', NULL),
(1311, 116, 50, 'SC333E08E2', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-970-02SU', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1312, 116, 50, '265825', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1313, 116, 68, '299558', 115, 'CPU', 31, 51, 'B68HSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1314, 116, 68, '299281', 115, 'MONITOR', 74, 287, '1CR9330KD8', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1315, 116, 68, '299561', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-999-14K9-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1316, 116, 68, 'SCA9150773', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-97N-01R5', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1317, 116, 68, '265824', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1318, 116, 69, '299560', 115, 'CPU', 31, 51, 'B58MSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1319, 116, 69, '299299', 115, 'MONITOR', 74, 287, '1CR9330JY3', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1320, 116, 69, '299593', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-999-1512-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1321, 116, 69, 'SCDF4E03F3', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-LO300-98A-0RTJ', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1322, 116, 69, '705703', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1323, 116, 70, '299568', 115, 'CPU', 31, 51, 'B6HLSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1324, 116, 70, '299285', 115, 'MONITOR', 74, 287, '1CR9330KPF', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1325, 116, 70, '299579', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-LO300-94Q-03NF-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1326, 116, 70, 'SC588994C5', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-LO300-97P-0NTO', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1327, 116, 70, '265848', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1328, 116, 71, '299614', 115, 'CPU', 31, 51, 'B5MMSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1329, 116, 71, '299296', 115, 'MONITOR', 74, 287, '1CR9330JZ4', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1330, 116, 71, '299615', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-94Q-00IS-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1331, 116, 71, 'SCEF98D8B0', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-LO300-970-04VL', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1332, 116, 71, '265820', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1333, 116, 72, '299616', 115, 'CPU', 31, 51, 'B6QMSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1334, 116, 72, '299298', 115, 'MONITOR', 74, 287, '1CR9330JYF', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1335, 116, 72, '266452', 115, 'TECLADO', 74, 273, 'CT: BEXJL0BV8993OI', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1336, 116, 72, 'SC63197053', 115, 'MOUSE', 74, 288, 'CT: FCMHH0C9295DQD', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1337, 116, 72, '265821', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1338, 116, 73, '299574', 115, 'CPU', 31, 51, 'B59KSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:49', '2026-12-08 21:40:49', NULL),
(1339, 116, 73, '299287', 115, 'MONITOR', 74, 287, '1CR9330JY7', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1340, 116, 73, '299575', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-999-15BJ-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1341, 116, 73, 'SCD58C0407', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-98A-0S9N', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1342, 116, 73, '265819', 115, 'MODULO COMP', NULL, NULL, '79 CM X 95 CM X 50 CM ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1343, 116, 74, '299570', 115, 'CPU', 31, 51, 'B68DSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1344, 116, 74, '705668', 115, 'MONITOR', 187, 289, 'SVK276722', 1, 'PANTALLA LED', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1345, 116, 74, '299571', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-94Q-004D-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1346, 116, 74, 'SCD8083F75', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-97P-0NT8', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1347, 116, 74, '266525', 115, 'MODULO COMP', NULL, NULL, '79 CM X 95 CM X 50 CM ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1348, 116, 75, '299572', 115, 'CPU', 31, 51, 'B5PGSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1349, 116, 75, '299293', 115, 'MONITOR', 74, 287, '1CR9330LBK', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1350, 116, 75, '299573', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-94Q-001P-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1351, 116, 75, 'SC37982663', 115, 'MOUSE', 74, 288, 'CT: FCMHH0COW9L2YG', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1352, 116, 75, '266530', 115, 'MODULO COMP', NULL, NULL, '79 CM X 95 CM X 50 CM ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1353, 116, 76, '299578', 115, 'CPU', 31, 51, 'B67JSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1354, 116, 76, '299290', 115, 'MONITOR', 74, 287, '1CR9330K6F', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1355, 116, 76, '299559', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-999-15HY-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1356, 116, 76, 'SC8A63A236', 115, 'MOUSE', 199, 290, 'X821908-017', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1357, 116, 76, '266532', 115, 'MODULO COMP', NULL, NULL, '79 CM X 95 CM X 50 CM ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1358, 116, 77, '299576', 115, 'CPU', 31, 51, 'B5GPSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1359, 116, 77, '299289', 115, 'MONITOR', 74, 287, '1CR9330KC8', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1360, 116, 77, '299567', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-985-05U7-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1361, 116, 77, 'SC6B5CDA6C', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-970-02IX', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1362, 116, 77, '265816', 115, 'MODULO COMP', NULL, NULL, '80 CM X 42 CM X 77 CM ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1363, 116, 78, '299592', 115, 'CPU', 31, 51, 'B6CHSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1364, 116, 78, '299294', 115, 'MONITOR', 74, 287, '1CR9330JYZ', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1365, 116, 78, '299587', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-94Q-00IU-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1366, 116, 78, 'SCA6581C54', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-970-0139', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1367, 116, 78, '265817', 115, 'MODULO COMP', NULL, NULL, '80 CM X 42 CM X 77 CM ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1368, 116, 79, '299588', 115, 'CPU', 31, 51, 'B6TJSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1369, 116, 79, '299295', 115, 'MONITOR', 74, 287, '1CR9330K79', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1370, 116, 79, '299589', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-94Q-00HV-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1371, 116, 79, 'SC416B8E3E', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-970-04VT', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1372, 116, 79, '265826', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1373, 116, 80, '299590', 115, 'CPU', 31, 51, 'B6SHSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1374, 116, 80, '299280', 115, 'MONITOR', 74, 287, '1CR9330KN2', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1375, 116, 80, '299617', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-97R-02UO-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1376, 116, 80, 'SC9A6FFDD0', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-98A-0TJ9', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL);
INSERT INTO `bienes` (`id`, `sala_id`, `grupo_id`, `cbi`, `tipo_id`, `descripcion`, `marca_id`, `modelo_id`, `serie_medida`, `estado_id`, `otras_especificaciones`, `prestado`, `prestado_por`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1377, 116, 80, '265828', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1378, 116, 81, '299586', 115, 'CPU', 31, 51, 'B5JPSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1379, 116, 81, '299297', 115, 'MONITOR', 74, 287, '1CR9330KML', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1380, 116, 81, '299563', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-94Q-00JC-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1381, 116, 81, 'SC6CF94FC8', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-97P-0NTT', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1382, 116, 82, '705709', 115, 'MODULO COMP', NULL, NULL, '1.20 M X 0.68 M X 0.76 M ALTO (PARA 2 PCS)', 3, 'MADERA / MELAMINA', 0, NULL, 17, 17, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1383, 116, 82, '299564', 115, 'CPU', 31, 51, 'B5BDSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1384, 116, 82, '299283', 115, 'MONITOR', 74, 287, '1CR9330JYV', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1385, 116, 82, '299577', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-97R-01MW-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1386, 116, 82, 'SCBBF8BF52', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-970-02ND', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1387, 116, 83, '299566', 115, 'CPU', 31, 51, 'B55KSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1388, 116, 83, '299284', 115, 'MONITOR LED', 74, 287, '1CR9330KN5', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1389, 116, 83, '299569', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-999-14K3-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1390, 116, 83, 'SC0BE1C0B6', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-98A-0RTS', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1391, 116, 83, '265834', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1392, 116, 84, '299562', 115, 'CPU', 31, 51, 'B5JFSZ2', 1, 'CORE I7-8700 3.20GHZ, 16GB RAM, SSD 512GB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1393, 116, 84, '299282', 115, 'MONITOR', 74, 287, '1CR9330K7W', 1, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1394, 116, 84, '299565', 115, 'TECLADO', 31, 286, 'CN-0F2JV2-L0300-94Q-03NN-A03', 1, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1395, 116, 84, 'SC7BA3DD71', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-97P-0NTG', 1, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1396, 116, 84, '265838', 115, 'MODULO COMP', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'MADERA / MELAMINA', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1397, 116, 129, 'SC77BA83ED', 115, 'ESTABILIZADORES', 197, 291, NULL, 3, 'INV: 44728 COLOR NEGRO DE 8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1398, 116, 129, 'SCFB6B386D', 115, 'ESTABILIZADORES', 197, 291, NULL, 3, 'INV: 44841 COLOR NEGRO DE 8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1399, 116, 129, 'SC8BD18631', 115, 'ESTABILIZADORES', 197, 291, NULL, 3, 'INV: 44822 COLOR NEGRO DE 8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1400, 116, 129, 'SC0BA7428A', 115, 'ESTABILIZADORES', 195, 283, 'ENPCG1200II0606220224', 3, 'COLOR GRIS DE 8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1401, 116, 129, 'SCFCFB7927', 115, 'ESTABILIZADORES', 195, 283, 'ENPCG1200II0606220298', 3, 'COLOR GRIS DE 8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1402, 116, 129, 'SC37767013', 115, 'ESTABILIZADORES', 195, 283, 'ENPCG1200II0606220190', 3, 'INV: 44867 COLOR GRIS DE 8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1403, 116, 129, 'SC64CA697F', 115, 'ESTABILIZADORES', 195, 283, 'ENPCG1200II0606220239', 3, 'INV: 43871 COLOR GRIS DE 8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1404, 116, 129, 'SCD832A2D7', 115, 'ESTABILIZADORES', 196, 292, '11202363327', 3, 'INV: 43910 COLOR NEGRO DE 4 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1405, 116, 129, 'SC980E0645', 115, 'ESTABILIZADORES', 198, 293, '2KA7471HP4', 3, 'INV: 44731 COLOR NEGRO DE 6 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1406, 116, 129, 'SCD6423CCD', 115, 'ESTABILIZADORES', 197, 291, '94103473', 3, 'INV: 44841 COLOR NEGRO DE 6 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1407, 116, 129, 'SC0D54ABEE', 115, 'CAMARA DE VIDEO', 200, NULL, NULL, 3, 'INV: 44876 CAMARA TIPO DOMO COLOR BLANCO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1408, 116, 129, 'SC2EC3142C', 115, 'CAMARA DE VIDEO', 200, NULL, NULL, 3, 'INV: 44880 CAMARA TIPO DOMO COLOR BLANCO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1409, 116, 129, 'SCE66718F3', 115, 'LUZ DE EMERGENCIA', 193, 282, NULL, 4, 'INV: 44879 LUZ DE EMERGENCIA 2 FAROS LED COLOR BEIGE - INOPERATIVO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1410, 116, 129, 'SC349EC3A8', 115, 'GABINETE DE METAL', 201, 294, '0.60 X0.74 X 1.19 ,0.5 DIV,02,1/2', 2, 'INV: 44881 GABINETE METALICO RACK COLOR NEGRO CON PUERTAS DE VIDRIO Y RUEDAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1411, 116, 129, 'SCFB54E062', 115, 'SERVIDOR', 31, 295, 'GT7DB-6DRMD-92M9Q-QXF6T', 4, 'INV: 44882 SERVIDOR DE RACK COLOR NEGRO- WINDOWS SERVER 2008 R2 STD', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1412, 116, 129, 'SCE0D6F6A1', 115, 'SWITCH', 201, 296, '11144900268', 3, 'INV: 44883 SWITCH DE RED 24 PUERTOS + 2 PUERTOS GIGABIT ETHERNET COLOR NEGRO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1413, 116, 129, 'SC74DF4CE4', 115, 'SWITCH', 190, 297, 'RZG23I3000599', 2, 'INV: 44884 24 PUERTOS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1414, 116, 129, 'SC48D17919', 115, 'RACK PARA PROYECTOR', NULL, NULL, NULL, 2, 'INV: 44878 SOPORTE METALICO TELESCOPICO DE TECHO PARA PROYECTOR COLOR NEGRO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1415, 116, 129, 'SCB02AD445', 115, 'EXTINTOR', NULL, 298, NULL, 2, 'INV: 43487 EXTINTOR POLVO QUIMICO SECO (PQS) CAPACIDAD 06 KG COLOR ROJO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1416, 116, 129, 'SC3D22A5FC', 115, 'PIZARRA INTERACTIVA', 202, 299, '1.60CM X 1.20CM', 3, 'INV: 44781 PIZARRA INTERACTIVA ACRILICA CON MARCO GRIS Y BANDEJA PORTAMARCADORES', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1417, 116, 129, 'SCA525992E', 115, 'PIZARRA ACRILICA', NULL, NULL, '2.40CM X 1.20CM', 3, 'INV: 44782 PIZARRA ACRILICA PARA PLUMON MARCO DE ALUMINIO PARA PARED', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1418, 116, 129, 'SC830E24EE', 115, 'VENTILADOR  DE TECHO', 194, NULL, NULL, 3, 'INV: 44877 VENTILADOR DE TECHO DE 3 PALETAS METALICAS COLOR BLANCO CON SOPORTE Y TAPA DE CANOPY', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1419, 116, 129, 'SC75B76615', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 59939 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1420, 116, 129, 'SC986F7AC6', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44742 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1421, 116, 129, 'SCA17F264A', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44730 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1422, 116, 129, 'SC3B12FE1F', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 4, 'INV: 43876 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1423, 116, 129, 'SC1BE36445', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43830 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1424, 116, 129, 'SCD0CB57C7', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1425, 116, 129, 'SC635C0D8E', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44717 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1426, 116, 129, 'SC2119CD32', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43807 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1427, 116, 129, 'SCEC572204', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43497 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1428, 116, 129, 'SC98E83BFC', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44729 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1429, 116, 129, 'SCED158658', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43486 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1430, 116, 129, 'SC27A5E160', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1431, 116, 129, 'SCE784CE6A', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 45490 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1432, 116, 129, 'SC03BED0DD', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43821 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1433, 116, 129, 'SC84C65849', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44796 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1434, 116, 129, 'SC042F530B', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44806 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1435, 116, 129, 'SC7571EE5A', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 46195 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1436, 116, 129, 'SC46176DB6', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44807 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1437, 116, 129, 'SC36FDE8E2', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43943 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1438, 116, 129, 'SC9880C2F3', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44777 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1439, 116, 129, 'SCF96286A2', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 59941 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1440, 116, 129, 'SC9F27D4DA', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43907 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1441, 116, 129, 'SCFCCCDA71', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44709 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1442, 116, 129, 'SC87946ADE', 115, 'SILLA FIJA DE MADERA-', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43888 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1443, 116, 129, 'SCC0506B8F', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44865 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1444, 116, 129, 'SC18378D61', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44885 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1445, 116, 129, 'SC95E66BE3', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 4, 'INV: 44718 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1446, 116, 129, 'SC9BD76F33', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43905 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1447, 116, 129, 'SC54454C9C', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43801 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1448, 116, 129, 'SC045DCA51', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44866 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1449, 116, 129, 'SC975F1EDE', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43891 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1450, 116, 129, 'SC44948200', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43935 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1451, 116, 129, 'SC0D0E263B', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44773 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1452, 116, 129, 'SCD3676659', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43811 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1453, 116, 129, 'SC33E668BE', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44761 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1454, 116, 129, 'SC19687683', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43914 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1455, 116, 129, 'SC56AE3F11', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 44824 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1456, 116, 129, 'SC97B108C6', 115, 'SILLA FIJA DE MADERA', NULL, NULL, 'BASE DE MADERA', 3, 'INV: 43924 SILLA CON ESTRUCTURA METALICA NEGRA Y ASIENTO/RESPALDO DE MADERA COLOR MARRON/CEREZO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1457, 116, 129, 'SC0459F2AB', 115, 'MESA DE MADERA', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'INV: 43846 MESA PARA COMPUTADORA CON PORTATECLADO Y BANDEJA INFERIOR PARA CPU', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1458, 116, 129, 'SCD4CBD50C', 115, 'MESA DE MADERA', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'INV: 44737 MESA PARA COMPUTADORA CON PORTATECLADO Y BANDEJA INFERIOR PARA CPU', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1459, 116, 129, 'SC9485EA05', 115, 'MESA DE MADERA', NULL, NULL, '0.51X0.45 X0.76 ALTO(PARA 1 PC)', 3, 'INV: 44739 MESA PARA COMPUTADORA CON PORTATECLADO Y BANDEJA INFERIOR PARA CPU', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1460, 116, 129, 'SC5C97A41D', 115, 'MESA DE MADERA', NULL, NULL, '0.79X0.50 X0.75 ALTO(PARA 1 PC)', 3, 'INV: 43827 MESA PARA COMPUTADORA CON PORTATECLADO Y COMPARTIMENTOS/REPISAS LATERALES', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1461, 116, 129, 'SCD33FDE5F', 115, 'MESA DE MADERA', NULL, NULL, '0.85X0.45 X0.75 ALTO(PARA 1 PC)', 3, 'INV: 44821 MESA PARA COMPUTADORA CON PORTATECLADO Y COMPARTIMENTOS/REPISAS LATERALES', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1462, 116, 129, 'SC3C1F86AB', 115, 'MESA DE MADERA', NULL, NULL, '124X0.70 X0.78 ALTO(PARA 2 PC)', 3, 'INV: 44760 MESA PARA COMPUTADORA CON CAJONERA', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1463, 116, 129, 'SC94944633', 115, 'MESA DE MADERA', NULL, NULL, '0.79X0.51 X0.75 ALTO(PARA 1 PC)', 3, 'INV: 43816 MESA PARA COMPUTADORA CON PORTATECLADO Y COMPARTIMENTOS/REPISAS LATERALES', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1464, 116, 129, 'SC68087FD2', 115, 'MESA DE MADERA', NULL, NULL, '0.60X0.50 X0.74 ALTO', 3, 'INV: 44808 MESA DE TRABAJO DE MADERA (USO PARA PROYECTOR)', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1465, 117, 49, '266345', 115, 'CPU', 74, 300, 'MXL5521GTL', 2, 'INTEL CORE I7-4790 / RAM 16GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1466, 117, 49, '705804', 115, 'MONITOR', 74, 301, 'CNK7370D90', 2, 'PANTALLA LED 24\"\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1467, 117, 49, '266470', 115, 'TECLADO', 74, NULL, 'BEXJLOALA97172', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1468, 117, 49, 'SC79A5AF05', 115, 'MOUSE', 74, NULL, 'FCMHHOAKZA0ISG', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1469, 117, 67, '705713', 115, 'CPU', 74, 300, '2UA7481JQX', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1470, 117, 67, '705669', 115, 'MONITOR', 74, 301, 'CNK73317JN', 2, 'PANTALLA LED 24\"\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1471, 117, 67, '299591', 115, 'TECLADO', 31, NULL, 'CN-0FP2NV-L0300-985-0414-A03', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1472, 117, 67, 'SC6630856C', 115, 'MOUSE', 203, NULL, NULL, 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1473, 117, 50, 'SC350A843E', 115, 'MOUSE', 74, NULL, 'FCMHHOAKZA0ISG', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1474, 117, 68, '264681', 115, 'CPU', 74, 300, 'MJ033YP7', 2, 'INTEL CORE I5-4690 / RAM 16GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1475, 117, 68, 'SC7722673A', 115, 'MONITOR', 204, 303, 'THU182660914', 2, 'MODELO VS15138', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1476, 117, 68, '705719', 115, 'TECLADO', 74, NULL, 'BEXJL0BCP86CKT', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1477, 117, 68, 'SC5698BEA1', 115, 'MOUSE', 40, NULL, 'PID:HS425HB', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1478, 117, 69, '701978', 115, 'CPU', 74, 300, NULL, 2, 'INTEL CORE I7-3770 / RAM 16GB / HDD 500GB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1479, 117, 69, 'SC56BBF88B', 115, 'MONITOR', 74, 270, 'CNC8222DFN', 2, 'PANTALLA LCD 20.7\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1480, 117, 69, 'SC8FBFAD87', 115, 'TECLADO', 74, NULL, 'BEXJL0B5T645C1', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1481, 117, 69, 'SC56A8B30B', 115, 'MOUSE', 40, 304, '2350AP01RS78', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1482, 117, 70, '705711', 115, 'CPU', 74, 300, '2UA7471HK6', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1483, 117, 70, '705670', 115, 'MONITOR', 74, 301, 'CNK73317MP', 2, 'PANTALLA LCD 24\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1484, 117, 70, 'SC1D4FA922', 115, 'TECLADO', 74, NULL, 'BEXJL0BCP86CK9', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1485, 117, 70, 'SC0EC61969', 115, 'MOUSE', 74, NULL, 'FCMHFOAHD8BHR8', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1486, 117, 71, '705714', 115, 'CPU', 74, 300, '2UA7471Z14', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1487, 117, 71, '709884', 115, 'MONITOR', 204, 303, 'THU182660932', 2, 'MODELO VS15138', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1488, 117, 71, 'SCD79EFA2B', 115, 'TECLADO', 74, NULL, 'BEXJLOALA8436L', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1489, 117, 71, 'SC8A626ED3', 115, 'MOUSE', 74, NULL, 'FCMHHOA6792R8V', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1490, 117, 72, '802960', 115, 'CPU', 187, NULL, 'MJ04PKYT', 2, 'INTEL CORE I7-6700 / RAM 8GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1491, 117, 72, '705718', 115, 'MONITOR', 74, 301, 'CNK7220V0K', 2, 'PANTALLA LCD 24\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1492, 117, 72, '266450', 115, 'TECLADO', 74, 302, 'BEXJL0BV993VV', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1493, 117, 72, 'SC811DB015', 115, 'MOUSE', 74, NULL, NULL, 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1494, 117, 73, '705704', 115, 'CPU', 74, 300, '2UA7471HGN', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1495, 117, 73, '705715', 115, 'MONITOR', 74, 301, 'CNK73317F2', 2, 'PANTALLA LCD 24\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1496, 117, 73, '266365', 115, 'TECLADO', 74, NULL, 'BDMHE0CPSCL45', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1497, 117, 73, 'SC452FA9FE', 115, 'MOUSE', 31, 275, 'CN-0PRDV9-L0300-970-014D', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1498, 117, 74, '802959', 115, 'CPU', 187, NULL, 'MJ04PL05', 2, 'INTEL CORE I7-6700 / RAM 8GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1499, 117, 74, '261721', 115, 'MONITOR', 74, 305, 'CNC332PFQH', 2, 'PANTALLA LED 20\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1500, 117, 74, 'SC4F4B65C6', 115, 'TECLADO', 74, NULL, 'BEXJLOALA880KG', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1501, 117, 74, 'SCCBFF5697', 115, 'MOUSE', 31, NULL, 'CN-09RRC7-48721-31G-0047', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1502, 117, 75, '705717', 115, 'CPU', 74, 300, '2UA7471HMX', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1503, 117, 75, '705710', 115, 'MONITOR', 74, 301, 'CNK7320Y1D', 2, 'PANTALLA LCD 24\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1504, 117, 75, '266473', 115, 'TECLADO', 74, NULL, 'BEXJLOALA970CW', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1505, 117, 75, 'SCB7F6D327', 115, 'MOUSE', 74, NULL, 'FCMHHOAKZA135J', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1506, 117, 76, '266344', 115, 'CPU', 74, 300, 'MXL5521GW5', 2, 'INTEL CORE I7-4790 / RAM 16GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1507, 117, 76, '705705', 115, 'MONITOR', 74, 301, 'CNK73317KL', 2, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1508, 117, 76, '705673', 115, 'TECLADO', 31, 278, 'CN-0C839M-71616-48B-0923-A00', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1509, 117, 76, 'SCB08E7C0D', 115, 'MOUSE', 74, 288, NULL, 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1510, 117, 77, '705672', 115, 'CPU', 74, 300, '2UA7471H6Y', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1511, 117, 77, '705712', 115, 'MONITOR', 74, 301, 'CNK73317RG', 2, 'PANTALLA LCD 24\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1512, 117, 77, '266366', 115, 'TECLADO', 74, NULL, 'BDMHE0CCP9CL5T', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1513, 117, 77, 'SC7CB71BB8', 115, 'MOUSE', 40, 304, '2025HS04P6R8', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1514, 117, 78, '705671', 115, 'CPU', 74, 300, '2UA7471Z32', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1515, 117, 78, '705781', 115, 'MONITOR', 74, 301, 'CNK73317WS', 2, 'PANTALLA LCD 24\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1516, 117, 78, '266472', 115, 'TECLADO', 74, NULL, 'BEXJLOALA97227', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1517, 117, 78, 'SCBDAEA412', 115, 'MOUSE', 74, 272, 'FCMHHOA67990IC', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1518, 117, 79, 'SC9E1923DE', 115, 'CPU', 74, 300, '2UA7471H7P', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1519, 117, 79, 'SCBE9C01E4', 115, 'MONITOR', 74, 301, 'CNK73317PS', 2, 'PANTALLA LCD 23.8\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1520, 117, 79, '705677', 115, 'TECLADO', 74, NULL, 'BEXJL0ALA842UI', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1521, 117, 79, 'SCFF7F739D', 115, 'MOUSE', NULL, NULL, NULL, 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1522, 117, 80, 'SCCCDDD28B', 115, 'CPU', 74, 300, 'MXL4361LY7', 2, 'INTEL CORE I5-4590 / RAM 4GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1523, 117, 80, 'SC5C514920', 115, 'TECLADO', 74, 302, 'BEXJL0BV8832OQ', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1524, 117, 80, 'SC08771AE0', 115, 'MOUSE', 199, 306, '01706-523-7336745-31535', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1525, 117, 81, 'SCF9C3C36D', 115, 'CPU', 74, NULL, '2UA5152FJX', 2, 'INTEL CORE I5-4570 / RAM 8GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1526, 117, 81, 'SC5526FB8E', 115, 'TECLADO', 74, NULL, 'BEXJL0ALA880IQ', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1527, 117, 81, 'SCCCD7F4C7', 115, 'MOUSE', 205, NULL, '34D97248214014', 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1528, 117, 82, 'SC6BEA9425', 115, 'CPU', 74, 300, '2UA7471Z2X', 2, 'INTEL XEON E3-1270 V6 / RAM 16GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1529, 117, 82, 'SCFB31113E', 115, 'MONITOR', 74, 301, 'CNK73317DX', 2, 'PANTALLA LCD 24\"', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1530, 117, 82, '705706', 115, 'TECLADO', 74, NULL, 'BEXJL0BCP9273X', 2, 'CONEXIÓN USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1531, 117, 82, 'SC459664D7', 115, 'MOUSE', NULL, NULL, NULL, 2, 'ÓPTICO USB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1532, 117, 83, '705818', 115, 'CPU', 74, 300, '2UA7481JQD', 2, 'INTEL XEON / RAM 16GB / HDD 1TB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1533, 117, 129, 'SC9AE17F4A', 115, 'PIZARRA ACRÍLICA', NULL, NULL, 'MEDIR', 2, 'INV: 0449... BLANCA / MARCO DE ALUMINIO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1534, 117, 129, 'SCC6405F3A', 115, 'SILLA DOCENTE', NULL, NULL, 'MEDIR', 2, 'INV: 44013 TAPIZADO EN CUERINA NEGRA / GIRATORIA', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1535, 117, 129, 'SC3A82596A', 115, 'MESA / ESCRITORIO DOCENTE', NULL, NULL, 'MEDIR', 2, 'INV: 44917 MELAMINA COLOR MADERA Y BASE NEGRA', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1536, 105, 66, '265867', 115, 'CASILLERO METAL', NULL, NULL, '1.80CM X0.90CM X0.45 FONDO', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1537, 105, 66, '265868', 115, 'CASILLERO METAL', NULL, NULL, '1.80CM X0.90CM X0.45 FONDO', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1538, 105, 66, '266583', 115, 'GABINETE DE METAL DE 12 LOCKERS', NULL, NULL, '1.80 MT X 1.10 MT X 0.45CM FONDO', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1539, 105, 66, '265850', 115, 'GABINETE DE METAL DE 12 LOCKERS', NULL, NULL, '1.80 MT X 1.10 MT X 0.45CM FONDO', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1540, 105, 66, '266035', 115, 'EXTINTOR', 206, NULL, 'COLOR ROJO', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1541, 105, 66, '265874', 115, 'PIZARRA ACRILICA', NULL, NULL, '2.42 MT X 1.24 MT', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1542, 105, 66, '265892', 115, 'MESA PEQUEÑA BASE METÁLICA', NULL, NULL, '0.60CM X 0.45CM  0.43CM ALTO', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1543, 105, 66, '265871', 115, 'PROYECTOR MULTIMEDIA', 207, 307, '536L', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1544, 105, 66, '601702', 115, 'PROYECTOR MULTIMEDIA', 208, 308, 'BYK45S0523090171', 2, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1545, 105, 66, '265869', 115, 'PROYECTOR MULTIMEDIA', 207, 309, '297L', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1546, 105, 66, '306765', 115, 'LAPTOP', 209, 310, 'ZB251380Q', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1547, 105, 66, '297524', 115, 'LAPTOP', 31, 311, '6JSZQT2', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1548, 105, 66, '403245', 115, 'LAPTOP', 74, 312, '5CD219FTZ1', 1, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1549, 105, 66, '263118', 115, 'TELEVISOR MONITOR', 210, 313, 'K9499CA002881', 2, 'INOPERTIVO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1550, 105, 66, '266139', 115, 'TELEVISOR MONITOR', 210, 314, 'W669BJA000159', 2, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1551, 105, 66, '265865', 115, 'MODULO DE MADERA', NULL, NULL, '0.73CM X0.64CM X0.45 FONDO', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1552, 105, 66, '265863', 115, 'MUEBLE MELAMINA EN L', NULL, NULL, '1.51MT X 1.51MT X 0.50 X 0.76 ALTO', 3, 'BLANCO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1553, 105, 66, '265873', 115, 'MUEBLE LIBRERO NEGRO', NULL, NULL, '2MT X 0.93CM X 0.35 FONDO', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1554, 105, 66, '265888', 115, 'MUEBLE DE CÓMPUTO', NULL, NULL, '1.93 ALTO X 1.20 X 0.60 FONDO', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1555, 105, 66, '265876', 115, 'MUEBLE DE MADERA -LIBRERO', NULL, NULL, '1.20 ALTO X 0.89 X 0.49 FONDO', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1556, 105, 66, '265875', 115, 'MUEBLE DE MADERA', NULL, NULL, '1.14 ALTO X 0.88 X 0.40 FONDO', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1557, 105, 66, '265901', 115, 'ASPIRADOR -SOPLADOR', 211, 315, NULL, 2, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1558, 105, 66, '265628', 115, 'SOPLADOR DE AIRE', 212, 316, NULL, 2, 'OPERATIVO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1559, 105, 66, '265629', 115, 'SOPLADOR DE AIRE', 212, 317, NULL, 2, 'OPERATIVO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1560, 105, 66, '265627', 115, 'SOPLADOR DE AIRE', 212, 318, NULL, 2, 'OPERATIVO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1561, 105, 66, '265630', 115, 'SOPLADOR DE AIRE', 212, 319, NULL, 2, 'OPERATIVO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1562, 105, 66, '403516', 115, 'CPU', NULL, NULL, '1CZ230057P', 2, 'INTEL CORE I7-10700 / RAM 8GB + 17GB / HDD 1TB + SSD 256GB', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1563, 105, 66, '403088', 115, 'MONITOR', 187, 320, 'VNA83DB1', 2, 'NEGRO / 23.8\" / MTM: 62AE-KAR2-WW', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1564, 105, 66, 'S/E', 115, 'MOUSE', 74, NULL, 'TCMHHOCOQW87136', 2, 'NEGRO / USB / P/N: 672662-001', 0, NULL, 17, 17, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1565, 105, 66, '266323', 115, 'MONITOR', 31, 321, '2C32PJU', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1566, 105, 66, 'SCE0F1B870', 115, 'MOUSE', NULL, NULL, NULL, 2, 'USO CON LA LAPTOP', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1567, 105, 66, '297855', 115, 'IMPRESORA', 207, 322, 'X4DW097316', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1568, 105, 66, '266378', 115, 'ESTABILIZADOR', 195, 283, '0311', 1, '8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1569, 105, 66, '266518', 115, 'ESTABILIZADOR', NULL, NULL, 'PXA250231', 1, '8 TOMAS', 0, NULL, 17, 17, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1570, 105, 66, '401560', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220225', 1, '8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1571, 105, 66, '401487', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220193', 1, '8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1572, 105, 66, '401511', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220293', 1, '8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1573, 105, 66, '401541', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220102', 1, '8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1574, 105, 66, '266371', 115, 'ESTABILIZADOR', 195, 283, NULL, 1, '8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1575, 105, 66, '266513', 115, 'ESTABILIZADOR', 213, NULL, '94103471', 1, '8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1576, 105, 66, '705701', 115, 'ESTABILIZADOR', 195, 325, NULL, 3, NULL, 0, NULL, 17, 17, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1577, 105, 66, '401414', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220267', 1, '8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1578, 105, 66, '401594', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220311', 1, '8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1579, 105, 66, '401573', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220163', 1, '8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1580, 105, 66, '401567', 115, 'ESTABILIZADOR', 195, 283, 'ENPCG1200II0606220134', 1, '8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1581, 105, 66, '265878', 115, 'SILLA DE BASE METALICA BASE', NULL, 323, 'TELA', 3, '8 TOMAS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1582, 105, 66, '267823', 115, 'SILLA TRIPLE BASE METÁLICA', NULL, NULL, 'AZUL', 3, 'CON 3 ASIENTOS', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1583, 105, 66, '265864', 115, 'SILLA GIRATORIA', NULL, NULL, 'AZUL', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1584, 105, 66, '265881', 115, 'SILLA GIRATORIA', NULL, NULL, 'FORRADA DE TELA AZUL', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1585, 105, 66, '265883', 115, 'SILLA GIRATORIA', NULL, NULL, 'ROJO', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1586, 105, 66, '265885', 115, 'SILLA GIRATORIA', NULL, NULL, 'NEGRA', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1587, 105, 66, 'SC8443C142', 115, 'GALLARDERTE', NULL, NULL, '2 MT DE ALTO', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1588, 105, 66, 'SC095EF3B2', 115, 'EXTENSIÓN', 214, NULL, '2.5 MT', 3, 'CABLE VULCANIZADO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1589, 105, 66, 'SC9C3EB2FF', 115, 'EXTENSIÓN', 214, NULL, '5 MT', 3, 'CABLE VULCANIZADO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1590, 105, 66, 'SCF54EA9E3', 115, 'EXTENSIÓN', 214, NULL, '2.50 MT', 3, 'CABLE VULCANIZADO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1591, 105, 66, 'SCDC2619D8', 115, 'EXTENSIÓN', 214, NULL, '5 MT', 2, 'CABLE VULCANIZADO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1592, 105, 66, 'SC27A2F22F', 115, 'EXTENSIÓN AMARILLA', 214, NULL, '5 MT', 2, 'NO FUNCIONA', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1593, 105, 66, '266587', 115, 'PIZARRA ELECTRONICA', 215, 324, '1,60X1,30', 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1594, 106, 66, '705702', 115, 'SILLA TAPIZADA DE METAL PARA DOCENTE', NULL, NULL, NULL, 3, 'NEGRO', 0, NULL, 17, 17, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1595, 105, 66, '601796', 115, 'SILLA GIRATORIA DE METAL', NULL, NULL, NULL, 3, 'NEGRO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1596, 105, 66, '306697', 115, 'SILLA GIRATORIA DE METAL', NULL, NULL, NULL, 3, 'AZUL', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1597, 105, 66, '705699', 115, 'SILLA FIJA DE METAL', NULL, NULL, NULL, 3, 'TAPIZ MARROQUI SIN BRAZOS (NEGRO)', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1598, 106, 66, '801310', 115, 'MESA DE MADERA PARA DOCENTE CON 3 CAJONES', NULL, NULL, NULL, 2, 'MARRÓN / NEGRO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1599, 106, 66, '262014', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1600, 106, 66, '258261', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1601, 106, 66, '258257', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1602, 106, 66, '258250', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1603, 106, 66, '258253', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1604, 106, 66, '261872', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1605, 106, 66, '262045', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1606, 106, 66, '258234', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1607, 106, 66, '305835', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1608, 106, 66, '260199', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1609, 106, 66, '305834', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1610, 106, 66, '264228', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1611, 106, 66, '258232', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1612, 106, 66, '264867', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1613, 106, 66, '261893', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1614, 106, 66, '261882', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1615, 106, 66, '258256', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1616, 106, 66, '260189', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1617, 106, 66, '261861', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1618, 106, 66, '262034', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1619, 106, 66, '264226', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1620, 106, 66, '261870', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1621, 106, 66, '258247', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1622, 106, 66, '261958', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1623, 106, 66, '258252', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1624, 106, 66, '261876', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1625, 106, 66, 'SC18B3693A', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1626, 106, 66, '261889', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1627, 106, 66, '261628', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1628, 106, 66, '258264', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1629, 106, 66, '258262', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1630, 106, 66, '261887', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1631, 106, 66, '258266', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1632, 106, 66, '264405', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, 'PLOMO', 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1633, 118, 66, '264411', 115, 'ESCRITORIO PARA DOCENTE DE MELAMINA', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1634, 118, 66, '264412', 115, 'SILLA APILABLE DE METAL TAPIZADA', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1635, 118, 66, '305888', 115, 'PIZARRA ACRÍLICA PARA PLUMÓN CON MARCO DE ALUMINIO', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:50', '2026-12-08 21:40:50', NULL),
(1636, 118, 66, '705723', 115, 'PIZARRA ACRÍLICA PARA PLUMÓN CON MARCO DE ALUMINIO', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1637, 118, 66, '261622', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1638, 118, 66, '260187', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1639, 118, 66, '261625', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1640, 118, 66, '261635', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1641, 118, 66, '258245', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1642, 118, 66, '262041', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1643, 118, 66, '705920', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1644, 118, 66, '261886', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1645, 118, 66, '262081', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL);
INSERT INTO `bienes` (`id`, `sala_id`, `grupo_id`, `cbi`, `tipo_id`, `descripcion`, `marca_id`, `modelo_id`, `serie_medida`, `estado_id`, `otras_especificaciones`, `prestado`, `prestado_por`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1646, 118, 66, '705724', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1647, 118, 66, '258240', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1648, 118, 66, '261005', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1649, 118, 66, '261878', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1650, 118, 66, '261674', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1651, 118, 66, '261869', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1652, 118, 66, '260183', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1653, 118, 66, '305911', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1654, 118, 66, '261007', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1655, 118, 66, '264230', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1656, 118, 66, '258246', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1657, 118, 66, 'S/CBI', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1658, 118, 66, '264854', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1659, 118, 66, '261890', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1660, 118, 66, '258263', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1661, 118, 66, '261881', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1662, 118, 66, '261899', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1663, 118, 66, '261900', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1664, 118, 66, '258251', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1665, 118, 66, '261885', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1666, 118, 66, '265411', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1667, 118, 66, '264243', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1668, 118, 66, '261888', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1669, 118, 66, '218735', 115, 'CARPETA DE METAL UNIPERSONAL CON BRAZO DE MADERA', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1670, 118, 66, '223311', 115, 'CARPETA DE METAL UNIPERSONAL CON BRAZO DE MADERA', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1671, 118, 66, '219963', 115, 'CARPETA DE METAL UNIPERSONAL CON BRAZO DE MADERA', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1672, 118, 66, '219948', 115, 'CARPETA DE METAL UNIPERSONAL CON BRAZO DE MADERA', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1673, 118, 66, '219924', 115, 'CARPETA DE METAL UNIPERSONAL CON BRAZO DE MADERA', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1674, 118, 66, '223161', 115, 'CARPETA DE METAL UNIPERSONAL CON BRAZO DE MADERA', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1675, 118, 66, '219973', 115, 'CARPETA DE METAL UNIPERSONAL CON BRAZO DE MADERA', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1676, 118, 66, '222549', 115, 'CARPETA DE METAL UNIPERSONAL CON BRAZO DE MADERA', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1677, 118, 66, '305889', 115, 'SOPORTE METÁLICO PARA PROYECTOR MULTIMEDIA', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1678, 107, 66, '262013', 115, 'MESA DE MADERA PARA DOCENTE', NULL, NULL, NULL, 2, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1679, 107, 66, '261987', 115, 'SILLA TAPIZADA PARA DOCENTE', NULL, NULL, NULL, 2, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1680, 107, 66, '705735', 115, 'PIZARRA ACRÍLICA BLANCA', NULL, NULL, NULL, 2, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1681, 107, 66, '705736', 115, 'PIZARRA ACRÍLICA BLANCA', NULL, NULL, NULL, 2, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1682, 107, 66, '262005', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1683, 107, 66, '260837', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1684, 107, 66, '258244', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1685, 107, 66, '260833', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1686, 107, 66, '260848', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1687, 107, 66, '260843', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1688, 107, 66, '260827', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1689, 107, 66, '264248', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1690, 107, 66, '260826', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1691, 107, 66, '260840', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1692, 107, 66, '264809', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1693, 107, 66, '265022', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1694, 107, 66, '260829', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1695, 107, 66, '264213', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1696, 107, 66, '264841', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1697, 107, 66, '260828', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1698, 107, 66, '260838', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1699, 107, 66, '258271', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1700, 107, 66, '264247', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1701, 107, 66, '262004', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1702, 107, 66, '260841', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1703, 107, 66, '264814', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1704, 107, 66, '264224', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1705, 107, 66, '305926', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1706, 107, 66, '262002', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1707, 107, 66, '262007', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1708, 107, 66, '265009', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1709, 107, 66, '262009', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1710, 107, 66, '264820', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1711, 107, 66, '260192', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1712, 107, 66, '260839', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1713, 107, 66, '260920', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1714, 107, 66, '264830', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1715, 107, 66, '260842', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1716, 107, 66, '265034', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL),
(1717, 107, 66, '260835', 115, 'CARPETA DE METAL UNIPERSONAL', NULL, NULL, NULL, 3, NULL, 0, NULL, 17, NULL, '2026-12-08 21:40:51', '2026-12-08 21:40:51', NULL);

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
(129, 18, 'MUEBLES Y BIENES DIVERSOS', 17, NULL, '2026-12-09 02:23:27', '2026-12-09 02:23:27', NULL);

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
(9, '20330611023', 'IESTP JULIO C.TELLO', 'INSTITUTO', 'Bolivar n° 100, Villa EL Salvador 15834', 'I.E.S.T.P|JULIO CESAR|TELLO', 'logos/TTy3fyoaMNjwuWaYkVOLn6vMRA2ODKGqUIpmiTYz.jpg', 1, 1, 1, '2026-11-21 04:29:26', '2026-12-02 03:20:40', NULL);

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
(1, 18, '2026', '1', 53, 'LABORATORIO DE DESARROLLO 01', 10, 'BRAVO PEDRO', NULL, NULL, NULL, NULL, NULL, NULL, 'ABIERTO', 1, 14, '2026-12-02 03:31:05', '2026-12-02 04:26:00', NULL),
(2, 22, '2026', '1', 61, 'TALLER DE INSTALACIONES ELECTRICAS', 20, 'VARGAS MORALES HECTOR MANUEL', 21, 'CASTRO NAVARRO BRYAN JOSUE', 22, 'SILVA HERRERA CARMEN JULIA', NULL, NULL, 'CERRADO', 14, 14, '2026-12-02 03:49:04', '2026-12-02 03:49:13', NULL),
(3, 18, '2026', '2', 115, 'LABORATORIO DE CÓMPUTO NRO 01', 10, 'BRAVO PEDRO', NULL, NULL, NULL, NULL, '2025-07-20', NULL, 'CERRADO', 1, 14, '2026-12-09 02:45:55', '2026-12-09 05:04:02', NULL);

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
(1, 3, 1089, 49, 'PC01', NULL, '266474', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80215S2', 2, 'BUENO', 'INTEL CORE I7-7700 @ 3.60GHZ | 16 GB RAM (2X8GB DDR4 @ 2400MHZ) | HDD 1 TB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(2, 3, 1090, 49, 'PC01', NULL, '266428', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK75019PK/23.8\"', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(3, 3, 1091, 49, 'PC01', NULL, '266471', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 268, 'KU-1156', 'BEXLOALA971UY', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(4, 3, 1092, 49, 'PC01', NULL, 'SCCA70CAA7', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 269, 'M-U0010-O', 'FCMHHOAKZA1ITF', 2, 'BUENO', 'OPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(5, 3, 1093, 67, 'PC02', NULL, '266519', 115, 'EQUIPO / MOBILIARIO', 'MODULO COMP.', NULL, NULL, NULL, NULL, '1.20X0.71X0.71 ALTO(PARA 2 PC)', 3, 'REGULAR', 'MADERA/MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(6, 3, 1094, 67, 'PC02', NULL, '266475', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8021076', 2, 'BUENO', 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(7, 3, 1095, 67, 'PC02', NULL, '709890', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 270, 'V214A', 'CNC8170RTY', 2, 'BUENO', 'PANTALLA LED 20.7\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(8, 3, 1096, 67, 'PC02', NULL, '705708', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 271, 'KBAR211', NULL, 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(9, 3, 1097, 67, 'PC02', NULL, 'SC593C2BDF', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', NULL, 2, 'BUENO', 'OPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(10, 3, 1098, 50, 'PC03', NULL, '266476', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8020YK8', 2, 'BUENO', 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(11, 3, 1099, 50, 'PC03', NULL, '266434', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK75019PD', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(12, 3, 1100, 50, 'PC03', NULL, '266462', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'BEXJL0BV8993XR', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(13, 3, 1101, 50, 'PC03', NULL, 'SCDCD67233', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'FCMHHA0A67991G9', 2, 'BUENO', 'OPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(14, 3, 1102, 68, 'PC04', NULL, '266520', 115, 'EQUIPO / MOBILIARIO', 'MODULO COMP.', NULL, NULL, NULL, NULL, '1.23X0.60 X0.75ALTO(PARA 2 PC)', 3, 'REGULAR', 'MADERA/MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(15, 3, 1103, 68, 'PC04', NULL, '266477', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL802161H', 2, 'BUENO', 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(16, 3, 1104, 68, 'PC04', NULL, '266315', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 274, 'HP V241P', '3CQ5353CJZ', 2, 'BUENO', 'PANTALLA LED 23.6\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(17, 3, 1105, 68, 'PC04', NULL, '266459', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'BEXJL0BV8993TA', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(18, 3, 1106, 68, 'PC04', NULL, 'SC2F19D842', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'FCMHH0AKZA1J69', 2, 'BUENO', 'OPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(19, 3, 1107, 69, 'PC05', NULL, '266478', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL802164C', 2, 'BUENO', 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(20, 3, 1108, 69, 'PC05', NULL, '266432', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7241VVX', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(21, 3, 1109, 69, 'PC05', NULL, '265862', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'BEXJL0B5Y861IJ', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(22, 3, 1110, 69, 'PC05', NULL, 'SC24AD4FC1', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'FCMHHOA199CMR8', 2, 'BUENO', 'OPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(23, 3, 1111, 70, 'PC06', NULL, '266521', 115, 'EQUIPO / MOBILIARIO', 'MODULO COMP.', NULL, NULL, NULL, NULL, '1.23X0.60 X0.75ALTO(PARA 2 PC)', 3, 'REGULAR', 'MADERA/MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(24, 3, 1112, 70, 'PC06', NULL, '266479', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8020YK3', 2, 'BUENO', 'CORE I7-7700 / 24GB RAM / HDD 1TB SEAGATE', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(25, 3, 1113, 70, 'PC06', NULL, '266443', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK75019P5', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(26, 3, 1114, 70, 'PC06', NULL, '705722', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', NULL, 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(27, 3, 1115, 70, 'PC06', NULL, 'SC5092C00E', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 31, 'DELL', 275, 'MS116T1', 'CN-0PRDV9-LO300-97P-00X1', 2, 'BUENO', 'OPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(28, 3, 1116, 71, 'PC07', NULL, '266486', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80215KW', 2, 'BUENO', 'CORE I7-7700 / 8GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(29, 3, 1117, 71, 'PC07', NULL, '266438', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7241V1Z', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(30, 3, 1118, 71, 'PC07', NULL, '266455', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', NULL, 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(31, 3, 1119, 71, 'PC07', NULL, 'SC4228ABDF', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', NULL, 2, 'BUENO', 'OPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(32, 3, 1120, 71, 'PC07', NULL, '266526', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA/MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(33, 3, 1121, 72, 'PC08', NULL, '266487', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8021614', 2, 'BUENO', 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(34, 3, 1122, 72, 'PC08', NULL, '266440', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7241VTN', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(35, 3, 1123, 72, 'PC08', NULL, '266454', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BVB993VU', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(36, 3, 1124, 72, 'PC08', NULL, 'SCBDF816FF', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHH0AKZA01SA', 2, 'BUENO', 'OPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(37, 3, 1125, 72, 'PC08', NULL, '265839', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA/MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(38, 3, 1126, 73, 'PC09', NULL, '266484', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8021613', 2, 'BUENO', 'CORE I7-7700 / 24GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(39, 3, 1127, 73, 'PC09', NULL, 'SC8A0E294F', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 187, 'LENOVO', 276, 'E2054A / 60DF-AAR1-WW', 'VK277829', 2, 'BUENO', 'PANTALLA LED 19.5\" / VGA / MTM 60DF-AAR1-WW', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(40, 3, 1128, 73, 'PC09', NULL, '266466', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 271, 'KBAR211', 'CT: BEXJL0ALA9722H', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(41, 3, 1129, 73, 'PC09', NULL, 'SC2F063DF2', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', NULL, 2, 'BUENO', 'OPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(42, 3, 1130, 73, 'PC09', NULL, '266527', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA/MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(43, 3, 1131, 74, 'PC10', NULL, '266485', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL802105P', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(44, 3, 1132, 74, 'PC10', NULL, '266419', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N2G', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(45, 3, 1133, 74, 'PC10', NULL, '266458', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'BEXJL0BVB993T3', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(46, 3, 1134, 74, 'PC10', NULL, 'SCD4DF53DD', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'FCMHHOAKZA0IK5', 2, 'BUENO', 'OPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(47, 3, 1135, 74, 'PC10', NULL, '265835', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA/MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(48, 3, 1136, 75, 'PC11', NULL, '266482', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80210CH', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / HDD 1TB SEAGATE', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(49, 3, 1137, 75, 'PC11', NULL, '266441', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7150R2M', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(50, 3, 1138, 75, 'PC11', NULL, 'SCCECDD605', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'BEXJLOBSYB44BK', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(51, 3, 1139, 75, 'PC11', NULL, 'SC5C7958BE', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'FCMHHOA6799I8Z', 2, 'BUENO', 'OPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(52, 3, 1140, 75, 'PC11', NULL, '265837', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA/MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(53, 3, 1141, 76, 'PC12', NULL, '266483', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80215PL', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(54, 3, 1142, 76, 'PC12', NULL, '266423', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK75019PN', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(55, 3, 1143, 76, 'PC12', NULL, '266468', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 271, 'KBAR211', 'BEXJLOALA971T', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(56, 3, 1144, 76, 'PC12', NULL, 'SC6D567002', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'FCMHHOAKZA00N6', 2, 'BUENO', 'OPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(57, 3, 1145, 76, 'PC12', NULL, '266534', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA/MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(58, 3, 1146, 77, 'PC13', NULL, '266501', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL802162F', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(59, 3, 1147, 77, 'PC13', NULL, '266424', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N2V', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(60, 3, 1148, 77, 'PC13', NULL, '266453', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'BEXJL0BV8993W6', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(61, 3, 1149, 77, 'PC13', NULL, 'SC26698E5D', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'FCMHHOAKZA0375', 2, 'BUENO', 'OPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(62, 3, 1150, 78, 'PC14', NULL, '265849', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA/MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(63, 3, 1151, 78, 'PC14', NULL, '266500', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80210C8', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(64, 3, 1152, 78, 'PC14', NULL, '266421', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N1V', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(65, 3, 1153, 78, 'PC14', NULL, '266449', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'BEXJL0BV8993SZ', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(66, 3, 1154, 78, 'PC14', NULL, 'SC04EF73C9', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'FCMHHOAKZA032V', 2, 'BUENO', 'OPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(67, 3, 1155, 79, 'PC15', NULL, '266488', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL802161J', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(68, 3, 1156, 79, 'PC15', NULL, '266430', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK75019PP', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(69, 3, 1157, 79, 'PC15', NULL, '705674', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0B5YB448U', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(70, 3, 1158, 79, 'PC15', NULL, 'SC61D87407', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZ924Z3', 2, 'BUENO', 'ÓPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(71, 3, 1159, 79, 'PC15', NULL, '266540', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(72, 3, 1160, 80, 'PC16', NULL, '266481', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80215LF', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(73, 3, 1161, 80, 'PC16', NULL, '266425', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N2Q', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(74, 3, 1162, 80, 'PC16', NULL, '266467', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 271, 'KBAR211', 'CT: BEXJL0ALA970TU', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(75, 3, 1163, 80, 'PC16', NULL, 'SC7A6D7139', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZA00M3', 2, 'BUENO', 'ÓPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(76, 3, 1164, 80, 'PC16', NULL, '266535', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(77, 3, 1165, 81, 'PC17', NULL, '266490', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80215QJ', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(78, 3, 1166, 81, 'PC17', NULL, '266431', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N2K', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(79, 3, 1167, 81, 'PC17', NULL, '266448', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BVB9942N', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(80, 3, 1168, 81, 'PC17', NULL, 'SC29BE1736', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZA1IS5', 2, 'BUENO', 'ÓPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(81, 3, 1169, 81, 'PC17', NULL, '266544', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(82, 3, 1170, 82, 'PC18', NULL, '266491', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80215R3', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(83, 3, 1171, 82, 'PC18', NULL, '266422', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N2Z', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(84, 3, 1172, 82, 'PC18', NULL, '266444', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV89940R', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(85, 3, 1173, 82, 'PC18', NULL, 'SC09E8213E', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZA0GGD', 2, 'BUENO', 'ÓPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(86, 3, 1174, 82, 'PC18', NULL, '266541', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(87, 3, 1175, 119, 'PC22', NULL, '266492', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8020Y5J', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / HDD 1TB WD BLUE', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(88, 3, 1176, 83, 'PC19', NULL, '265860', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK71405NB', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(89, 3, 1177, 83, 'PC19', NULL, '266446', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV899425', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(90, 3, 1178, 83, 'PC19', NULL, 'SC5857313D', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', NULL, 2, 'BUENO', 'ÓPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(91, 3, 1179, 83, 'PC19', NULL, '266531', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(92, 3, 1180, 84, 'PC20', NULL, '266493', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8021098', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(93, 3, 1181, 84, 'PC20', NULL, '266433', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7241VTW', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(94, 3, 1182, 84, 'PC20', NULL, '266447', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV89942K', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(95, 3, 1183, 84, 'PC20', NULL, 'SC9C661266', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZA1J4U', 2, 'BUENO', 'ÓPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(96, 3, 1184, 84, 'PC20', NULL, '266533', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(97, 3, 1185, 118, 'PC21', NULL, '266480', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80215NY', 2, 'BUENO', 'CORE I7-7700 / 8GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(98, 3, 1186, 118, 'PC21', NULL, '266418', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK75019P5', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(99, 3, 1187, 118, 'PC21', NULL, '266460', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV8993TE', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(100, 3, 1188, 118, 'PC21', NULL, 'SCB40AE849', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOA679916Z', 2, 'BUENO', 'ÓPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(101, 3, 1189, 118, 'PC21', NULL, '266522', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(102, 3, 1190, 119, 'PC22', NULL, '266416', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N1F', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(103, 3, 1191, 119, 'PC22', NULL, '266465', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BCP977YY', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(104, 3, 1192, 119, 'PC22', NULL, 'SC8458333D', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZA1J41', 2, 'BUENO', 'ÓPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(105, 3, 1193, 119, 'PC22', NULL, '266543', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(106, 3, 1194, 120, 'PC23', NULL, '266489', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8021057', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(107, 3, 1195, 120, 'PC23', NULL, '266420', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N11', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(108, 3, 1196, 120, 'PC23', NULL, '266456', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV8933SX', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(109, 3, 1197, 120, 'PC23', NULL, 'SC43A38671', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOA6799182', 2, 'BUENO', 'ÓPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(110, 3, 1198, 120, 'PC23', NULL, '266528', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(111, 3, 1199, 121, 'PC24', NULL, '266494', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8021620', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(112, 3, 1200, 121, 'PC24', NULL, '266435', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7501N18', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(113, 3, 1201, 121, 'PC24', NULL, '266464', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV8993LG', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(114, 3, 1202, 121, 'PC24', NULL, 'SCB27304CE', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZA11UR', 2, 'BUENO', 'ÓPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(115, 3, 1203, 121, 'PC24', NULL, '266529', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(116, 3, 1204, 122, 'PC25', NULL, '266498', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL802163D', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(117, 3, 1205, 122, 'PC25', NULL, '266439', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7241VVM', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(118, 3, 1206, 122, 'PC25', NULL, '266461', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV8993SV', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(119, 3, 1207, 122, 'PC25', NULL, 'SC254A31E6', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', NULL, 2, 'BUENO', 'ÓPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(120, 3, 1208, 122, 'PC25', NULL, '266536', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(121, 3, 1209, 123, 'PC26', NULL, '266499', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL802109L', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(122, 3, 1210, 123, 'PC26', NULL, '266437', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK75019PB', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(123, 3, 1211, 123, 'PC26', NULL, '266457', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV8993ZZ', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(124, 3, 1212, 123, 'PC26', NULL, 'SCDD10C2DC', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOA6799188', 2, 'BUENO', 'ÓPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(125, 3, 1213, 123, 'PC26', NULL, '266538', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(126, 3, 1214, 124, 'PC27', NULL, '266502', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL8020YLG', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(127, 3, 1215, 124, 'PC27', NULL, 'SCC31E1BE0', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 187, 'LENOVO', 277, 'LT1953 WIDE / 1453-HB1', 'V124803', 2, 'BUENO', 'LCD LED', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(128, 3, 1216, 124, 'PC27', NULL, '266451', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV8993ND', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(129, 3, 1217, 124, 'PC27', NULL, 'SC1217F492', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZA1J6F', 2, 'BUENO', 'ÓPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(130, 3, 1218, 124, 'PC27', NULL, '266539', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(131, 3, 1219, 125, 'PC28', NULL, '266503', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL802163Y', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(132, 3, 1220, 125, 'PC28', NULL, '266155', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK7190YGK', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(133, 3, 1221, 125, 'PC28', NULL, '705716', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 278, 'KB212-B', 'CN-0C639N-71616-488-082R-A00', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(134, 3, 1222, 125, 'PC28', NULL, 'SC15DD4A3E', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHH0CQW9LABP', 2, 'BUENO', 'ÓPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(135, 3, 1223, 125, 'PC28', NULL, '266545', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(136, 3, 1224, 126, 'PC29', NULL, '266497', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80210BL', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(137, 3, 1225, 126, 'PC29', NULL, '266417', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 267, 'HP V244H', 'CNK75019PW', 2, 'BUENO', 'PANTALLA LED 23.8\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(138, 3, 1226, 126, 'PC29', NULL, '266445', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 271, 'KBAR211', 'CT: BEXJL0BV89940B', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(139, 3, 1227, 126, 'PC29', NULL, 'SC23C6306A', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 74, 'HP', 272, 'MOFYUO', 'CT: FCMHHOAKZA0OLP', 2, 'BUENO', 'ÓPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(140, 3, 1228, 126, 'PC29', NULL, '266542', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(141, 3, 1229, 127, 'PC30', NULL, '266496', 115, 'EQUIPO / MOBILIARIO', 'CASE', 74, 'HP', 266, 'HP PRODESK 600 G3 SFF', 'MXL80215LC', 2, 'BUENO', 'CORE I7-7700 / 16GB RAM / SSD 512GB ADATA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(142, 3, 1230, 127, 'PC30', NULL, 'SC561BF62A', 115, 'EQUIPO / MOBILIARIO', 'MONITOR', 74, 'HP', 270, 'V214A', 'CNC8222CGV', 2, 'BUENO', 'PANTALLA LED 20.7\"', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(143, 3, 1231, 127, 'PC30', NULL, '266463', 115, 'EQUIPO / MOBILIARIO', 'TECLADO', 74, 'HP', 273, 'KU-1469', 'CT: BEXJL0BV8993ZO', 2, 'BUENO', 'CONEXIÓN USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(144, 3, 1232, 127, 'PC30', NULL, 'SCDB89F339', 115, 'EQUIPO / MOBILIARIO', 'MOUSE', 31, 'DELL', 275, 'MS116T1', 'CN-0PRDV9-LQ300-970-01TP', 2, 'BUENO', 'ÓPTICO USB', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(145, 3, 1233, 127, 'PC30', NULL, '266537', 115, 'EQUIPO / MOBILIARIO', 'MODULO  COMP.', NULL, NULL, NULL, NULL, '0.78X0.50X0.75, 02 DIV, 01', 3, 'REGULAR', 'MADERA / MELAMINA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(146, 3, 1234, 128, 'OTROS  EQUIPOS', NULL, '266590', 115, 'EQUIPO / MOBILIARIO', 'PIZARRA ACRILICA', NULL, NULL, NULL, NULL, '2.40MTX1.20MT X 0.3CM ALTO', 3, 'REGULAR', 'MARCO DE ALUMINIO BLANCO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(147, 3, 1235, 128, 'OTROS  EQUIPOS', NULL, '266584', 115, 'EQUIPO / MOBILIARIO', 'EQUIPO DE SONIDO', 188, 'SONY', 279, 'GENEZI', 'MHC-GT22', 3, 'REGULAR', 'NEGRO / CON USB Y CD CON 3 PARLANTES', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(148, 3, 1236, 128, 'OTROS  EQUIPOS', NULL, '267782', 115, 'EQUIPO / MOBILIARIO', 'EXTINTOR', NULL, NULL, NULL, NULL, 'S/M', 3, 'REGULAR', '6 KG', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(149, 3, 1237, 128, 'OTROS  EQUIPOS', NULL, '266595', 115, 'EQUIPO / MOBILIARIO', 'SWITCH', 189, 'TP-LINK', 280, 'TL-SG1024D', NULL, 2, 'BUENO', '24 PUERTOS', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(150, 3, 1238, 128, 'OTROS  EQUIPOS', NULL, '266596', 115, 'EQUIPO / MOBILIARIO', 'SWITCH', 190, 'D-LINK', 281, 'DES-1026G', 'F38G386000129', 2, 'BUENO', '24 PUERTOS + 2', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(151, 3, 1239, 128, 'OTROS  EQUIPOS', NULL, 'SCF298EA6C', 115, 'EQUIPO / MOBILIARIO', 'PATCH PANEL', 191, 'DIXON', NULL, NULL, 'S/M', 3, 'REGULAR', 'DE 48 SALIDAS', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(152, 3, 1240, 128, 'OTROS  EQUIPOS', NULL, '266597', 115, 'EQUIPO / MOBILIARIO', 'GABINETE DE METAL', 192, 'FORTE PE', NULL, NULL, '1.80MT X 1.10MT X 0.45CM FONDO', 3, 'REGULAR', 'BEIGE / GRIS CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(153, 3, 1241, 128, 'OTROS  EQUIPOS', NULL, '267826', 115, 'EQUIPO / MOBILIARIO', 'ESCRITORIO  DE MADERA', NULL, NULL, NULL, NULL, '1MT X 0.50CM X 0.75 ALTO', 2, 'BUENO', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(154, 3, 1242, 128, 'OTROS  EQUIPOS', NULL, '265815', 115, 'EQUIPO / MOBILIARIO', 'SILLA METALICA TAPIZADA', NULL, NULL, NULL, NULL, 'SILLA DOCENTE', 3, 'REGULAR', 'NEGRO / TAPIZADO DAÑADO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(155, 3, 1243, 128, 'OTROS  EQUIPOS', NULL, '266586', 115, 'EQUIPO / MOBILIARIO', 'LUZ DE EMERGENCIA', 193, 'OPALUX', 282, '9101.220LED', 'S/M', 4, 'MALO', 'BEIGE / BLANCO INOPERATIVO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(156, 3, 1244, 128, 'OTROS  EQUIPOS', NULL, '266589', 115, 'EQUIPO / MOBILIARIO', 'VENTILADOR ELECTRICO AEREO', 194, 'MEDITERRANEO', NULL, NULL, 'S/M', 3, 'REGULAR', 'BLANCO / METALICO. 3 PALETAS', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(157, 3, 1245, 128, 'OTROS  EQUIPOS', NULL, '401603', 115, 'EQUIPO / MOBILIARIO', 'ESTABILIZADOR', 195, 'ENERGIT', 283, 'EN-PCG1200II', 'ENPCG1200II0606220123', 3, 'REGULAR', 'COLOR GRIS DE 8 TOMAS DE SALIDA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(158, 3, 1246, 128, 'OTROS  EQUIPOS', NULL, '401572', 115, 'EQUIPO / MOBILIARIO', 'ESTABILIZADOR', 196, 'FORZA', 283, 'EN-PCG1200II', 'ENPCG1200II0606220140', 3, 'REGULAR', 'COLOR NEGRO DE 8 TOMAS DE SALIDA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(159, 3, 1247, 128, 'OTROS  EQUIPOS', NULL, '401474', 115, 'EQUIPO / MOBILIARIO', 'ESTABILIZADOR', 195, 'ENERGIT', 283, 'EN-PCG1200II', 'ENPCG1200II0606220310', 3, 'REGULAR', 'COLOR GRIS DE 8 TOMAS DE SALIDA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(160, 3, 1248, 128, 'OTROS  EQUIPOS', NULL, '401565', 115, 'EQUIPO / MOBILIARIO', 'ESTABILIZADOR', 195, 'ENERGIT', 283, 'EN-PCG1200II', 'ENPCG1200II0606220284', 3, 'REGULAR', 'COLOR GRIS DE 8 TOMAS DE SALIDA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(161, 3, 1250, 128, 'OTROS  EQUIPOS', NULL, '266514', 115, 'EQUIPO / MOBILIARIO', 'ESTABILIZADOR', 196, 'FORZA', 284, 'FVR-1221B', '11312696702', 3, 'REGULAR', 'COLOR NEGRO DE 8 TOMAS DE SALIDA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(162, 3, 1252, 128, 'OTROS  EQUIPOS', NULL, '266379', 115, 'EQUIPO / MOBILIARIO', 'ESTABILIZADOR', 197, 'STABY LINE', NULL, NULL, NULL, 3, 'REGULAR', 'COLOR NEGRO DE 8 TOMAS DE SALIDA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(163, 3, 1253, 128, 'OTROS  EQUIPOS', NULL, '266508', 115, 'EQUIPO / MOBILIARIO', 'ESTABILIZADOR', 198, 'OMEGA', 285, '4A50B (PCG 1000)', '08423802001623FNR', 3, 'REGULAR', 'COLOR NEGRO DE 8 TOMAS DE SALIDA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(164, 3, 1254, 128, 'OTROS  EQUIPOS', NULL, '401415', 115, 'EQUIPO / MOBILIARIO', 'ESTABILIZADOR', 195, 'ENERGIT', 283, 'EN-PCG1200II', 'ENPCG1200II0606220251', 3, 'REGULAR', 'COLOR GRIS DE 8 TOMAS DE SALIDA', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(165, 3, 1255, 128, 'OTROS  EQUIPOS', NULL, '266554', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(166, 3, 1256, 128, 'OTROS  EQUIPOS', NULL, '266556', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(167, 3, 1257, 128, 'OTROS  EQUIPOS', NULL, '266547', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(168, 3, 1258, 128, 'OTROS  EQUIPOS', NULL, '266570', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(169, 3, 1259, 128, 'OTROS  EQUIPOS', NULL, '266388', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(170, 3, 1260, 128, 'OTROS  EQUIPOS', NULL, '264961', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(171, 3, 1261, 128, 'OTROS  EQUIPOS', NULL, '264980', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(172, 3, 1262, 128, 'OTROS  EQUIPOS', NULL, '266558', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(173, 3, 1263, 128, 'OTROS  EQUIPOS', NULL, '266555', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(174, 3, 1264, 128, 'OTROS  EQUIPOS', NULL, '265813', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(175, 3, 1265, 128, 'OTROS  EQUIPOS', NULL, '265806', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(176, 3, 1266, 128, 'OTROS  EQUIPOS', NULL, '266546', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(177, 3, 1267, 128, 'OTROS  EQUIPOS', NULL, '266400', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(178, 3, 1268, 128, 'OTROS  EQUIPOS', NULL, '266562', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(179, 3, 1269, 128, 'OTROS  EQUIPOS', NULL, '266565', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(180, 3, 1270, 128, 'OTROS  EQUIPOS', NULL, '264024', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, 14, '2026-12-09 02:45:55', '2026-12-09 05:04:01', NULL),
(181, 3, 1271, 128, 'OTROS  EQUIPOS', NULL, '266549', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(182, 3, 1272, 128, 'OTROS  EQUIPOS', NULL, '266394', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(183, 3, 1273, 128, 'OTROS  EQUIPOS', NULL, '266566', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(184, 3, 1274, 128, 'OTROS  EQUIPOS', NULL, '265149', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(185, 3, 1275, 128, 'OTROS  EQUIPOS', NULL, '265146', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(186, 3, 1276, 128, 'OTROS  EQUIPOS', NULL, '266209', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(187, 3, 1277, 128, 'OTROS  EQUIPOS', NULL, '264028', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(188, 3, 1278, 128, 'OTROS  EQUIPOS', NULL, 'SC607942CF', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'INV: 43917 MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(189, 3, 1279, 128, 'OTROS  EQUIPOS', NULL, '266389', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(190, 3, 1280, 128, 'OTROS  EQUIPOS', NULL, '266398', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(191, 3, 1281, 128, 'OTROS  EQUIPOS', NULL, '261648', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, 14, '2026-12-09 02:45:55', '2026-12-09 05:03:58', NULL),
(192, 3, 1282, 128, 'OTROS  EQUIPOS', NULL, '266552', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(193, 3, 1283, 128, 'OTROS  EQUIPOS', NULL, '265159', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(194, 3, 1284, 128, 'OTROS  EQUIPOS', NULL, '266560', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(195, 3, 1285, 128, 'OTROS  EQUIPOS', NULL, '266567', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(196, 3, 1286, 128, 'OTROS  EQUIPOS', NULL, '264525', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'NEGRO / GRIS OSCURO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(197, 3, 1287, 128, 'OTROS  EQUIPOS', NULL, '305958', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(198, 3, 1288, 128, 'OTROS  EQUIPOS', NULL, '264878', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(199, 3, 1289, 128, 'OTROS  EQUIPOS', NULL, '265803', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(200, 3, 1290, 128, 'OTROS  EQUIPOS', NULL, '266572', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(201, 3, 1291, 128, 'OTROS  EQUIPOS', NULL, '266384', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(202, 3, 1292, 128, 'OTROS  EQUIPOS', NULL, '265809', 115, 'EQUIPO / MOBILIARIO', 'SILLA FIJA DE MADERA', NULL, NULL, NULL, NULL, 'BASE DE MADERA', 3, 'REGULAR', 'MARRON CLARO', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(203, 3, 1293, 128, 'OTROS  EQUIPOS', NULL, '265822', 115, 'EQUIPO / MOBILIARIO', 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'REGULAR', 'MADERA MARRÓN / CON COMPARTIMIENTOS', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(204, 3, 1294, 128, 'OTROS  EQUIPOS', NULL, '265836', 115, 'EQUIPO / MOBILIARIO', 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'REGULAR', 'MADERA MARRÓN / CON COMPARTIMIENTOS', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(205, 3, 1295, 128, 'OTROS  EQUIPOS', NULL, '265831', 115, 'EQUIPO / MOBILIARIO', 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'REGULAR', 'MADERA MARRÓN / CON COMPARTIMIENTOS', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(206, 3, 1296, 128, 'OTROS  EQUIPOS', NULL, '265830', 115, 'EQUIPO / MOBILIARIO', 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'REGULAR', 'MADERA MARRÓN / CON COMPARTIMIENTOS', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL),
(207, 3, 1297, 128, 'OTROS  EQUIPOS', NULL, '265823', 115, 'EQUIPO / MOBILIARIO', 'MESA PARA PROYECTOR / MESITA DE MADERA', NULL, NULL, NULL, NULL, '0.46X0.51X0.76 ALTO', 3, 'REGULAR', 'MADERA MARRÓN / CON COMPARTIMIENTOS', 1, NULL, '2026-12-09 02:45:55', '2026-12-09 02:45:55', NULL);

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
(14, 11, 19, 'COORDINADOR', '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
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
(34, 8, 18, 'ASISTENTE', '2026-12-09 04:59:06', '2026-12-09 04:59:06');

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
(19, 9, 'ASISTENTE ADMINISTRATIVO', 'ADMIN', 11, 12, 13, NULL, 1, 14, 14, '2026-11-21 04:30:28', '2026-11-24 07:41:09', NULL),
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
('dD8nXLp788O8sdDzhMPjEIf7xFTJanj7QVcOQZNZ', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoiSEhKb3JKakJmNnhlOXRyZ0hwakZqTXh4RjA2M2FFekVCWEd2UVFKciI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hbG1hY2VuL2JpZW5lcy9leHBvcnRhci1wZGYiO3M6NToicm91dGUiO3M6MTk6ImJpZW5lcy5leHBvcnRhci5wZGYiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjY0OiIyNWIwNWJjZTZjODg1ODQ3MDVhY2EyYWE2MjJhZTMyZTIxOWQ3ZWM0MzEzMzlkMWZjMDQ2M2MzZWE3ZWZmOTk0IjtzOjE5OiJwcm9ncmFtYV9lc3R1ZGlvX2lkIjtpOjE0O30=', 1796774451),
('dx79xnpJlvFMatwwzzU4ZtrWQn67lmeiF0PeijQ9', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTo4OntzOjY6Il90b2tlbiI7czo0MDoiTGEyNHNTdVFJN0VxcFlHUzBPTnBlZGpSM043MEJWVGtCUDJ1Z3lZdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hbG1hY2VuL2JpZW5lcy9leHBvcnRhci1wZGY/cHJvZ3JhbWFfZXN0dWRpb19pZD0xOCZzYWxhX2lkPTExNiI7czo1OiJyb3V0ZSI7czoxOToiYmllbmVzLmV4cG9ydGFyLnBkZiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6MzoidXJsIjthOjE6e3M6ODoiaW50ZW5kZWQiO3M6MjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9tZW51Ijt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2NDoiMjViMDViY2U2Yzg4NTg0NzA1YWNhMmFhNjIyYWUzMmUyMTlkN2VjNDMxMzM5ZDFmYzA0NjNjM2VhN2VmZjk5NCI7czoxOToicHJvZ3JhbWFfZXN0dWRpb19pZCI7aToxNDtzOjE0OiJpbnN0aXR1Y2lvbl9pZCI7aTo5O30=', 1796766136),
('fOIAVyH2KN67Cqxrg1cm78t8mE22ENfpF4ifPsMg', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoicDlNTUlyS0VSVG5haGlWaGFWb1BTSTdvNnRuMFZJbllSVGdsSXk0MSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796773178),
('LQJorP4rO3qSXGMKXlYNC7epaWUKISLlYqqtGt18', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo4OntzOjY6Il90b2tlbiI7czo0MDoiREZEb2VTUkF5YmY3TEdYUkRXcjN2RVZYZjMxWHZ0amNFSjVzSXlnYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9tZW51IjtzOjU6InJvdXRlIjtzOjQ6Im1lbnUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjM6InVybCI7YToxOntzOjg6ImludGVuZGVkIjtzOjI2OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvbWVudSI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjQ6IjI1YjA1YmNlNmM4ODU4NDcwNWFjYTJhYTYyMmFlMzJlMjE5ZDdlYzQzMTMzOWQxZmMwNDYzYzNlYTdlZmY5OTQiO3M6MTk6InByb2dyYW1hX2VzdHVkaW9faWQiO2k6MTQ7czoxNDoiaW5zdGl0dWNpb25faWQiO2k6OTt9', 1796773303),
('yNDru2ZFTd9FTLqiAtW6kWTXLf0eNErHrdgBmjNi', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoiNEE3S05LZDRjd0sxRGFWWUk4c3poNnVOc2tISGI0cXQ3SGtCWGxQcSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hbG1hY2VuL2JpZW5lcyI7czo1OiJyb3V0ZSI7czoxMjoiYmllbmVzLmluZGV4Ijt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6NDtzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2NDoiMzVhNmQ4NmZlMWYzZTQwNTc3YzcyYTA4YzNkNzllOGNiMDE2YzNlYmIzMjJkNGUzMTlhMjNjMWZmZGJiMGFhNCI7czoxOToicHJvZ3JhbWFfZXN0dWRpb19pZCI7aToyNjt9', 1796774725);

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
(18, 'coord.admin@tello.edu.pe', '$2y$12$Iz/uPJ.NTvP264uSOaEOsOQjR/flonGMszSwc5Ck2/SyV.6F8OIe6', 11, 9, 'COORDINADOR', 1, NULL, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09', NULL),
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
(23, 18, 19, 1, 14, NULL, '2026-11-24 07:41:09', '2026-11-24 07:41:09'),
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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1718;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=130;

--
-- AUTO_INCREMENT de la tabla `instituciones`
--
ALTER TABLE `instituciones`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `inventarios`
--
ALTER TABLE `inventarios`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `inventario_detalles`
--
ALTER TABLE `inventario_detalles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=208;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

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
