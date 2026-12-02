-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 02-12-2026 a las 01:09:38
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
(4, 31, 17, '0111', 10, 'LABORATORIO', NULL, NULL, '78451', 5, 'LLEGÓ DESACTUALIZADO', 0, NULL, 1, NULL, '2026-11-19 06:37:20', '2026-11-19 06:37:20', NULL),
(5, 32, 18, '1111111111', 12, 'GABINETE', 9, 7, 'S/N', 5, NULL, 0, NULL, 11, NULL, '2026-11-19 07:09:23', '2026-11-19 07:09:23', NULL),
(6, 34, 20, '2026000001', 13, 'CAMARA MIRRORLESS FULL FRAME 4K PARA GRABACION', 10, 8, 'SN-SNY-7401', 5, 'INCLUYE LENTE 28-70MM Y BATERIA', 0, NULL, 6, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(7, 33, 19, '2026000002', 14, 'MICROFONO DINAMICO VOCAL PARA CABINA DE PODCAST', 12, 10, 'SN-SHR-8821', 5, 'CON BRAZO ARTICULADO Y FILTRO ANTIPOP', 0, NULL, 6, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(8, 35, 22, '2026000003', 18, 'ESTACION COMPACTA DE RENDERIZADO DE VIDEO 4K', 15, 13, 'SN-APL-3310', 5, '32GB RAM, 1TB SSD', 0, NULL, 6, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(9, 37, 21, '2026000004', 16, 'REFLECTOR LED CONTINUO DE ALTA POTENCIA', 19, 17, 'SN-GDX-5509', 5, 'CON SOFTBOX OCTAGONAL Y PARANTE', 0, NULL, 6, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(10, 45, 31, '2026000005', 23, 'PC DE ESCRITORIO CORE I7 PARA SIMULACION EMPRESARIAL', 20, 18, 'SN-HP-40019', 5, '16GB RAM, SSD 512GB, WINDOWS 11 PRO', 0, NULL, 10, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(11, 47, 31, '2026000006', 24, 'LAPTOP EMPRESARIAL 15.6 PULGADAS COORDINACION', 21, 19, 'SN-LNV-90124', 5, 'CORE I7, 16GB RAM, CARGADOR ORIGINAL', 0, NULL, 10, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(12, 51, 32, '2026000007', 25, 'IMPRESORA MULTIFUNCIONAL SISTEMA CONTINUO WIFI', 22, 20, 'SN-EPS-77412', 5, 'OPERATIVA CON TANQUES LLENOS', 0, NULL, 10, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(13, 54, 39, '2026000008', 33, 'SWITCH GIGABIT ADMINISTRABLE CAPA 2 DE 24 PUERTOS', 30, 28, 'SN-CSC-29601', 5, 'INSTALADO EN RACK PRINCIPAL', 0, NULL, 14, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(14, 57, 43, '2026000009', 37, 'ESCANER MULTIMARCA DE DIAGNOSTICO ELECTRONICO', 34, 32, 'SN-LCH-43105', 5, 'CON MALETIN DE CONECTORES OBD1/OBD2', 0, NULL, 14, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(15, 61, 47, '2026000010', 41, 'MULTIMETRO DIGITAL TRUE RMS DE ALTA PRECISION', 38, 36, 'SN-FLK-87009', 5, 'CON PUNTAS DE PRUEBA Y FUNDA PROTECTORA', 0, NULL, 14, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(16, 41, 20, '2026000011', 13, 'CAMARA FOTOGRAFICA Y VIDEO CON SENSOR AVERIADO', 11, 9, 'SN-CNN-6102', 6, 'DADO DE BAJA POR FALLA DE OBTURADOR', 0, NULL, 6, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(17, 38, 19, '2026000012', 15, 'MEZCLADORA ANALOGICA DE 8 CANALES CON RUIDO', 13, 11, 'SN-BHR-8029', 6, 'CANALES 3 Y 4 INOPERATIVOS', 0, NULL, 6, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(18, 36, 23, '2026000013', 18, 'WORKSTATION ANTIGUA SIN SOPORTE DE HARDWARE', 14, 12, 'SN-DLL-3661', 6, 'PLACA MADRE QUEMADA', 0, NULL, 6, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(19, 42, 27, '2026000014', 22, 'PROYECTOR XGA CON LAMPARA AGOTADA', 17, 15, 'SN-EPS-2019', 6, 'PENDIENTE DE REEMPLAZO POR OBSOLESCENCIA', 0, NULL, 6, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(20, 39, 19, '2026000015', 14, 'MICROFONO DE ESTUDIO CON CAPSULA DAÑADA', 18, 16, 'SN-RDE-1104', 6, 'SUFRIO CAIDA EN PRACTICAS', 0, NULL, 6, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(21, 40, 26, '2026000016', 20, 'KIT PERIFERICO INALAMBRICO INCOMPLETO', 16, 14, 'SN-LGT-3098', 6, 'SIN RECEPTOR USB Y BATERIA AGOTADA', 0, NULL, 6, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(22, 43, 31, '2026000017', 23, 'MONITOR LED 24 PULGADAS CON LINEAS VERTICALES', 24, 22, 'SN-SMG-2401', 2, 'PANEL LCD DAÑADO', 0, NULL, 10, 1, '2026-11-21 22:27:29', '2026-11-21 22:33:17', NULL),
(23, 44, 31, '2026000018', 23, 'MONITOR FULL HD SIN ENCENDIDO', 25, 23, 'SN-LGE-4309', 6, 'FUENTE INTERNA AVERIADA', 0, NULL, 10, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(24, 48, 32, '2026000019', 25, 'IMPRESORA DE TINTA CON CABEZAL OBSTRUIDO', 23, 21, 'SN-BRT-5208', 6, 'REPARACION NO RENTABLE', 0, NULL, 10, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(25, 46, 37, '2026000020', 31, 'UPS RESPALDO DE ENERGIA 1000VA CON BATERIA MUERTA', 26, 24, 'SN-APC-1004', 6, 'EMITE ALARMA CONTINUA DE FALLA', 0, NULL, 10, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(26, 52, 37, '2026000021', 31, 'ESTABILIZADOR SOLIDO 1200VA CON RELE QUEMADO', 27, 25, 'SN-FRZ-1209', 6, 'RETIRADO DE LABORATORIO', 0, NULL, 10, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(27, 50, 31, '2026000022', 24, 'NOTEBOOK CON BISAGRA ROTA Y TECLADO DAÑADO', 28, 26, 'SN-ASU-1188', 6, 'ALMACENADO PARA DESCARTE', 0, NULL, 10, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(28, 49, 34, '2026000023', 32, 'PROYECTOR DLP CON CHIP DMD CON PUNTOS BLANCOS', 29, 27, 'SN-VWS-5032', 6, 'IMAGEN DISTORSIONADA', 0, NULL, 10, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(29, 53, 40, '2026000024', 34, 'CPU OPTIPLEX GENERACION ANTIGUA SIN DISCO', 31, 29, 'SN-DLL-7019', 6, 'BAJA POR OBSOLESCENCIA TECNOLOGICA', 0, NULL, 14, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(30, 55, 41, '2026000025', 35, 'FOTOCOPIADORA MULTIFUNCIONAL CON FUSOR DAÑADO', 32, 30, 'SN-RCH-2004', 6, 'CODIGO DE ERROR SC542', 0, NULL, 14, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(31, 56, 41, '2026000026', 35, 'IMPRESORA LASER MONOCROMATICA CON RODILLO GASTADO', 33, 31, 'SN-HP-40488', 6, 'ATASCO PERMANENTE DE PAPEL', 0, NULL, 14, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(32, 58, 44, '2026000027', 38, 'ANALIZADOR DE MOTORES CON PANTALLA TACTIL ROTA', 35, 33, 'SN-BSH-5003', 6, 'PENDIENTE DE BAJA PATRIMONIAL', 0, NULL, 14, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(33, 59, 45, '2026000028', 39, 'COMPUTADORA DE ESCRITORIO CON FUENTE QUEMADA', 36, 34, 'SN-LNV-7005', 6, 'RETIRADA POR CORTOCIRCUITO', 0, NULL, 14, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(34, 60, 45, '2026000029', 40, 'CALCULADORA SUMADORA CON RODILLO DE TINTA SECO', 37, 35, 'SN-CSO-1702', 6, 'DISPLAY CON DIGITOS INCOMPLETOS', 0, NULL, 14, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(35, 62, 48, '2026000030', 42, 'AMOLADORA INDUSTRIAL DE BANCO CON BOBINA QUEMADA', 39, 37, 'SN-MKT-9020', 6, 'DADA DE BAJA POR DESGASTE DE MOTOR', 0, NULL, 14, NULL, '2026-11-21 22:27:29', '2026-11-21 22:27:29', NULL),
(36, 53, 49, '154544', 34, 'MONITOR', 31, 29, '111111111111111111111111111', 5, NULL, 0, NULL, 1, NULL, '2026-11-22 23:55:42', '2026-11-22 23:55:42', NULL),
(37, 54, 49, '12344', 34, 'MOUSE', 31, 29, '444444444444444', 5, NULL, 0, NULL, 1, NULL, '2026-11-22 23:56:13', '2026-11-22 23:56:13', NULL),
(38, 76, 61, 'PR26000001', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(39, 76, 61, 'PR26000002', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(40, 76, 61, 'PR26000003', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(41, 76, 61, 'PR26000004', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(42, 76, 61, 'PR26000005', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(43, 76, 61, 'PR26000006', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(44, 76, 61, 'PR26000007', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(45, 76, 61, 'PR26000008', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(46, 76, 61, 'PR26000009', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(47, 76, 61, 'PR26000010', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(48, 76, 61, 'PR26000011', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(49, 76, 61, 'PR26000012', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(50, 76, 61, 'PR26000013', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(51, 76, 61, 'PR26000014', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(52, 76, 61, 'PR26000015', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(53, 76, 61, 'PR26000016', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(54, 76, 61, 'PR26000017', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(55, 76, 61, 'PR26000018', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(56, 76, 61, 'PR26000019', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(57, 76, 61, 'PR26000020', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(58, 76, 61, 'PR26000021', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(59, 76, 61, 'PR26000022', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(60, 76, 61, 'PR26000023', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(61, 76, 61, 'PR26000024', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(62, 76, 61, 'PR26000025', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(63, 76, 61, 'PR26000026', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(64, 76, 61, 'PR26000027', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(65, 76, 61, 'PR26000028', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(66, 76, 61, 'PR26000029', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(67, 76, 61, 'PR26000030', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(68, 76, 61, 'PR26000031', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(69, 76, 61, 'PR26000032', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(70, 76, 61, 'PR26000033', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(71, 76, 61, 'PR26000034', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(72, 76, 61, 'PR26000035', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(73, 76, 61, 'PR26000036', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(74, 76, 61, 'PR26000037', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(75, 76, 61, 'PR26000038', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(76, 76, 61, 'PR26000039', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(77, 76, 61, 'PR26000040', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(78, 76, 61, 'PR26000041', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(79, 76, 61, 'PR26000042', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(80, 76, 61, 'PR26000043', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(81, 76, 61, 'PR26000044', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(82, 76, 61, 'PR26000045', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(83, 76, 61, 'PR26000046', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(84, 76, 61, 'PR26000047', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(85, 76, 61, 'PR26000048', 91, 'CPU ENSAMBLADOS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 300.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(86, 78, 61, 'PR26000049', 92, 'LAPTOPS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 400.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(87, 78, 61, 'PR26000050', 92, 'LAPTOPS', 59, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 400.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(88, 76, 61, 'PR26000051', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(89, 76, 61, 'PR26000052', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(90, 76, 61, 'PR26000053', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(91, 76, 61, 'PR26000054', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(92, 76, 61, 'PR26000055', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(93, 76, 61, 'PR26000056', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(94, 76, 61, 'PR26000057', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(95, 76, 61, 'PR26000058', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(96, 76, 61, 'PR26000059', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(97, 76, 61, 'PR26000060', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(98, 76, 61, 'PR26000061', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(99, 76, 61, 'PR26000062', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(100, 76, 61, 'PR26000063', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(101, 76, 61, 'PR26000064', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(102, 76, 61, 'PR26000065', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(103, 76, 61, 'PR26000066', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(104, 76, 61, 'PR26000067', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(105, 76, 61, 'PR26000068', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(106, 76, 61, 'PR26000069', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(107, 76, 61, 'PR26000070', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(108, 76, 61, 'PR26000071', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(109, 76, 61, 'PR26000072', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(110, 76, 61, 'PR26000073', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(111, 76, 61, 'PR26000074', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(112, 76, 61, 'PR26000075', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(113, 76, 61, 'PR26000076', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(114, 76, 61, 'PR26000077', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(115, 76, 61, 'PR26000078', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(116, 76, 61, 'PR26000079', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(117, 76, 61, 'PR26000080', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(118, 76, 61, 'PR26000081', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(119, 76, 61, 'PR26000082', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(120, 76, 61, 'PR26000083', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(121, 76, 61, 'PR26000084', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(122, 76, 61, 'PR26000085', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(123, 76, 61, 'PR26000086', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(124, 76, 61, 'PR26000087', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(125, 76, 61, 'PR26000088', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(126, 76, 61, 'PR26000089', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(127, 76, 61, 'PR26000090', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(128, 76, 61, 'PR26000091', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(129, 76, 61, 'PR26000092', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(130, 76, 61, 'PR26000093', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(131, 76, 61, 'PR26000094', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(132, 76, 61, 'PR26000095', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(133, 76, 61, 'PR26000096', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(134, 76, 61, 'PR26000097', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(135, 76, 61, 'PR26000098', 93, 'MONITORES DE \"17', 60, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(136, 81, 62, 'PR26000099', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(137, 81, 62, 'PR26000100', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(138, 81, 62, 'PR26000101', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(139, 81, 62, 'PR26000102', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(140, 81, 62, 'PR26000103', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(141, 81, 62, 'PR26000104', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(142, 81, 62, 'PR26000105', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(143, 81, 62, 'PR26000106', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(144, 81, 62, 'PR26000107', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(145, 81, 62, 'PR26000108', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(146, 81, 62, 'PR26000109', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(147, 81, 62, 'PR26000110', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(148, 81, 62, 'PR26000111', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(149, 81, 62, 'PR26000112', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(150, 81, 62, 'PR26000113', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(151, 81, 62, 'PR26000114', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(152, 81, 62, 'PR26000115', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(153, 81, 62, 'PR26000116', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(154, 81, 62, 'PR26000117', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(155, 81, 62, 'PR26000118', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(156, 81, 62, 'PR26000119', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(157, 81, 62, 'PR26000120', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(158, 81, 62, 'PR26000121', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(159, 81, 62, 'PR26000122', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(160, 81, 62, 'PR26000123', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(161, 81, 62, 'PR26000124', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(162, 81, 62, 'PR26000125', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(163, 81, 62, 'PR26000126', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(164, 81, 62, 'PR26000127', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(165, 81, 62, 'PR26000128', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(166, 81, 62, 'PR26000129', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(167, 81, 62, 'PR26000130', 94, 'JUEGO DE CAMARAS DE SEGURIDAD', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(168, 81, 62, 'PR26000131', 95, 'DVR PARA LA CAMARA', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 400.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(169, 81, 62, 'PR26000132', 95, 'DVR PARA LA CAMARA', 61, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 400.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(170, 77, 63, 'PR26000133', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(171, 77, 63, 'PR26000134', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(172, 77, 63, 'PR26000135', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(173, 77, 63, 'PR26000136', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(174, 77, 63, 'PR26000137', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(175, 77, 63, 'PR26000138', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(176, 77, 63, 'PR26000139', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(177, 77, 63, 'PR26000140', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(178, 77, 63, 'PR26000141', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(179, 77, 63, 'PR26000142', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(180, 77, 63, 'PR26000143', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(181, 77, 63, 'PR26000144', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(182, 77, 63, 'PR26000145', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(183, 77, 63, 'PR26000146', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(184, 77, 63, 'PR26000147', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(185, 77, 63, 'PR26000148', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(186, 77, 63, 'PR26000149', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(187, 77, 63, 'PR26000150', 96, 'MESAS DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(188, 77, 63, 'PR26000151', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(189, 77, 63, 'PR26000152', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(190, 77, 63, 'PR26000153', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(191, 77, 63, 'PR26000154', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(192, 77, 63, 'PR26000155', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(193, 77, 63, 'PR26000156', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(194, 77, 63, 'PR26000157', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(195, 77, 63, 'PR26000158', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(196, 77, 63, 'PR26000159', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(197, 77, 63, 'PR26000160', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(198, 77, 63, 'PR26000161', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(199, 77, 63, 'PR26000162', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(200, 77, 63, 'PR26000163', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(201, 77, 63, 'PR26000164', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(202, 77, 63, 'PR26000165', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(203, 77, 63, 'PR26000166', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(204, 77, 63, 'PR26000167', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(205, 77, 63, 'PR26000168', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(206, 77, 63, 'PR26000169', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(207, 77, 63, 'PR26000170', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(208, 77, 63, 'PR26000171', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(209, 77, 63, 'PR26000172', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(210, 77, 63, 'PR26000173', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(211, 77, 63, 'PR26000174', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(212, 77, 63, 'PR26000175', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(213, 77, 63, 'PR26000176', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(214, 77, 63, 'PR26000177', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(215, 77, 63, 'PR26000178', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(216, 77, 63, 'PR26000179', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(217, 77, 63, 'PR26000180', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(218, 77, 63, 'PR26000181', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(219, 77, 63, 'PR26000182', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(220, 77, 63, 'PR26000183', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(221, 77, 63, 'PR26000184', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(222, 77, 63, 'PR26000185', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(223, 77, 63, 'PR26000186', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(224, 77, 63, 'PR26000187', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(225, 77, 63, 'PR26000188', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(226, 77, 63, 'PR26000189', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(227, 77, 63, 'PR26000190', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(228, 77, 63, 'PR26000191', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(229, 77, 63, 'PR26000192', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(230, 77, 63, 'PR26000193', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(231, 77, 63, 'PR26000194', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(232, 77, 63, 'PR26000195', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(233, 77, 63, 'PR26000196', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(234, 77, 63, 'PR26000197', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(235, 77, 63, 'PR26000198', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(236, 77, 63, 'PR26000199', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(237, 77, 63, 'PR26000200', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(238, 77, 63, 'PR26000201', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(239, 77, 63, 'PR26000202', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(240, 77, 63, 'PR26000203', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(241, 77, 63, 'PR26000204', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(242, 77, 63, 'PR26000205', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(243, 77, 63, 'PR26000206', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(244, 77, 63, 'PR26000207', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(245, 77, 63, 'PR26000208', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(246, 77, 63, 'PR26000209', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(247, 77, 63, 'PR26000210', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(248, 77, 63, 'PR26000211', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(249, 77, 63, 'PR26000212', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(250, 77, 63, 'PR26000213', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(251, 77, 63, 'PR26000214', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(252, 77, 63, 'PR26000215', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(253, 77, 63, 'PR26000216', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(254, 77, 63, 'PR26000217', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(255, 77, 63, 'PR26000218', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(256, 77, 63, 'PR26000219', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(257, 77, 63, 'PR26000220', 97, 'SILLAS PEQUEÑAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(258, 78, 63, 'PR26000221', 98, 'ESTANTES GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 100.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(259, 78, 63, 'PR26000222', 98, 'ESTANTES GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 100.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(260, 78, 63, 'PR26000223', 98, 'ESTANTES GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 100.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(261, 78, 63, 'PR26000224', 98, 'ESTANTES GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 100.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(262, 78, 63, 'PR26000225', 98, 'ESTANTES GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 100.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL);
INSERT INTO `bienes` (`id`, `sala_id`, `grupo_id`, `cbi`, `tipo_id`, `descripcion`, `marca_id`, `modelo_id`, `serie_medida`, `estado_id`, `otras_especificaciones`, `prestado`, `prestado_por`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(263, 77, 63, 'PR26000226', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(264, 77, 63, 'PR26000227', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(265, 77, 63, 'PR26000228', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(266, 77, 63, 'PR26000229', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(267, 77, 63, 'PR26000230', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(268, 77, 63, 'PR26000231', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(269, 77, 63, 'PR26000232', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(270, 77, 63, 'PR26000233', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(271, 77, 63, 'PR26000234', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(272, 77, 63, 'PR26000235', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(273, 77, 63, 'PR26000236', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(274, 77, 63, 'PR26000237', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(275, 77, 63, 'PR26000238', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(276, 77, 63, 'PR26000239', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(277, 77, 63, 'PR26000240', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(278, 77, 63, 'PR26000241', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(279, 77, 63, 'PR26000242', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(280, 77, 63, 'PR26000243', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(281, 77, 63, 'PR26000244', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(282, 77, 63, 'PR26000245', 99, 'ESTANTES PEQUEÑOS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(283, 77, 63, 'PR26000246', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(284, 77, 63, 'PR26000247', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(285, 77, 63, 'PR26000248', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(286, 77, 63, 'PR26000249', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(287, 77, 63, 'PR26000250', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(288, 77, 63, 'PR26000251', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(289, 77, 63, 'PR26000252', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(290, 77, 63, 'PR26000253', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(291, 77, 63, 'PR26000254', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(292, 77, 63, 'PR26000255', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(293, 77, 63, 'PR26000256', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(294, 77, 63, 'PR26000257', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(295, 77, 63, 'PR26000258', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(296, 77, 63, 'PR26000259', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(297, 77, 63, 'PR26000260', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(298, 77, 63, 'PR26000261', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(299, 77, 63, 'PR26000262', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(300, 77, 63, 'PR26000263', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(301, 77, 63, 'PR26000264', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(302, 77, 63, 'PR26000265', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(303, 77, 63, 'PR26000266', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(304, 77, 63, 'PR26000267', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(305, 77, 63, 'PR26000268', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(306, 77, 63, 'PR26000269', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(307, 77, 63, 'PR26000270', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(308, 77, 63, 'PR26000271', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(309, 77, 63, 'PR26000272', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(310, 77, 63, 'PR26000273', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(311, 77, 63, 'PR26000274', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(312, 77, 63, 'PR26000275', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(313, 77, 63, 'PR26000276', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(314, 77, 63, 'PR26000277', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(315, 77, 63, 'PR26000278', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(316, 77, 63, 'PR26000279', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(317, 77, 63, 'PR26000280', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(318, 77, 63, 'PR26000281', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(319, 77, 63, 'PR26000282', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(320, 77, 63, 'PR26000283', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(321, 77, 63, 'PR26000284', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(322, 77, 63, 'PR26000285', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(323, 77, 63, 'PR26000286', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(324, 77, 63, 'PR26000287', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(325, 77, 63, 'PR26000288', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(326, 77, 63, 'PR26000289', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(327, 77, 63, 'PR26000290', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(328, 77, 63, 'PR26000291', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(329, 77, 63, 'PR26000292', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(330, 77, 63, 'PR26000293', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(331, 77, 63, 'PR26000294', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(332, 77, 63, 'PR26000295', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(333, 77, 63, 'PR26000296', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(334, 77, 63, 'PR26000297', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(335, 77, 63, 'PR26000298', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(336, 77, 63, 'PR26000299', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(337, 77, 63, 'PR26000300', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(338, 77, 63, 'PR26000301', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(339, 77, 63, 'PR26000302', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(340, 77, 63, 'PR26000303', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(341, 77, 63, 'PR26000304', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(342, 77, 63, 'PR26000305', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(343, 77, 63, 'PR26000306', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(344, 77, 63, 'PR26000307', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(345, 77, 63, 'PR26000308', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(346, 77, 63, 'PR26000309', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(347, 77, 63, 'PR26000310', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(348, 77, 63, 'PR26000311', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(349, 77, 63, 'PR26000312', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(350, 77, 63, 'PR26000313', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(351, 77, 63, 'PR26000314', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(352, 77, 63, 'PR26000315', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(353, 77, 63, 'PR26000316', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(354, 77, 63, 'PR26000317', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(355, 77, 63, 'PR26000318', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(356, 77, 63, 'PR26000319', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(357, 77, 63, 'PR26000320', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(358, 77, 63, 'PR26000321', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(359, 77, 63, 'PR26000322', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(360, 77, 63, 'PR26000323', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(361, 77, 63, 'PR26000324', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(362, 77, 63, 'PR26000325', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(363, 77, 63, 'PR26000326', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(364, 77, 63, 'PR26000327', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(365, 77, 63, 'PR26000328', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(366, 77, 63, 'PR26000329', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(367, 77, 63, 'PR26000330', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(368, 77, 63, 'PR26000331', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(369, 77, 63, 'PR26000332', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(370, 77, 63, 'PR26000333', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(371, 77, 63, 'PR26000334', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(372, 77, 63, 'PR26000335', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(373, 77, 63, 'PR26000336', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(374, 77, 63, 'PR26000337', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(375, 77, 63, 'PR26000338', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(376, 77, 63, 'PR26000339', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(377, 77, 63, 'PR26000340', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(378, 77, 63, 'PR26000341', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(379, 77, 63, 'PR26000342', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(380, 77, 63, 'PR26000343', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(381, 77, 63, 'PR26000344', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(382, 77, 63, 'PR26000345', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(383, 77, 63, 'PR26000346', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(384, 77, 63, 'PR26000347', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(385, 77, 63, 'PR26000348', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(386, 77, 63, 'PR26000349', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(387, 77, 63, 'PR26000350', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(388, 77, 63, 'PR26000351', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(389, 77, 63, 'PR26000352', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(390, 77, 63, 'PR26000353', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(391, 77, 63, 'PR26000354', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(392, 77, 63, 'PR26000355', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(393, 77, 63, 'PR26000356', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(394, 77, 63, 'PR26000357', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(395, 77, 63, 'PR26000358', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(396, 77, 63, 'PR26000359', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(397, 77, 63, 'PR26000360', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(398, 77, 63, 'PR26000361', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(399, 77, 63, 'PR26000362', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(400, 77, 63, 'PR26000363', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(401, 77, 63, 'PR26000364', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(402, 77, 63, 'PR26000365', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(403, 77, 63, 'PR26000366', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(404, 77, 63, 'PR26000367', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(405, 77, 63, 'PR26000368', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(406, 77, 63, 'PR26000369', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(407, 77, 63, 'PR26000370', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(408, 77, 63, 'PR26000371', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(409, 77, 63, 'PR26000372', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(410, 77, 63, 'PR26000373', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(411, 77, 63, 'PR26000374', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(412, 77, 63, 'PR26000375', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(413, 77, 63, 'PR26000376', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(414, 77, 63, 'PR26000377', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(415, 77, 63, 'PR26000378', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(416, 77, 63, 'PR26000379', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(417, 77, 63, 'PR26000380', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(418, 77, 63, 'PR26000381', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(419, 77, 63, 'PR26000382', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(420, 77, 63, 'PR26000383', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(421, 77, 63, 'PR26000384', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(422, 77, 63, 'PR26000385', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(423, 77, 63, 'PR26000386', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(424, 77, 63, 'PR26000387', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(425, 77, 63, 'PR26000388', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(426, 77, 63, 'PR26000389', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(427, 77, 63, 'PR26000390', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(428, 77, 63, 'PR26000391', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(429, 77, 63, 'PR26000392', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(430, 77, 63, 'PR26000393', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(431, 77, 63, 'PR26000394', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(432, 77, 63, 'PR26000395', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(433, 77, 63, 'PR26000396', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(434, 77, 63, 'PR26000397', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(435, 77, 63, 'PR26000398', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(436, 77, 63, 'PR26000399', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(437, 77, 63, 'PR26000400', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(438, 77, 63, 'PR26000401', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(439, 77, 63, 'PR26000402', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(440, 77, 63, 'PR26000403', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(441, 77, 63, 'PR26000404', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(442, 77, 63, 'PR26000405', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(443, 77, 63, 'PR26000406', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(444, 77, 63, 'PR26000407', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(445, 77, 63, 'PR26000408', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(446, 77, 63, 'PR26000409', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(447, 77, 63, 'PR26000410', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(448, 77, 63, 'PR26000411', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(449, 77, 63, 'PR26000412', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(450, 77, 63, 'PR26000413', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(451, 77, 63, 'PR26000414', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(452, 77, 63, 'PR26000415', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(453, 77, 63, 'PR26000416', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(454, 77, 63, 'PR26000417', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(455, 77, 63, 'PR26000418', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(456, 77, 63, 'PR26000419', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(457, 77, 63, 'PR26000420', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(458, 77, 63, 'PR26000421', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(459, 77, 63, 'PR26000422', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(460, 77, 63, 'PR26000423', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(461, 77, 63, 'PR26000424', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(462, 77, 63, 'PR26000425', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(463, 77, 63, 'PR26000426', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(464, 77, 63, 'PR26000427', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(465, 77, 63, 'PR26000428', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(466, 77, 63, 'PR26000429', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(467, 77, 63, 'PR26000430', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(468, 77, 63, 'PR26000431', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(469, 77, 63, 'PR26000432', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(470, 77, 63, 'PR26000433', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(471, 77, 63, 'PR26000434', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(472, 77, 63, 'PR26000435', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(473, 77, 63, 'PR26000436', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(474, 77, 63, 'PR26000437', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(475, 77, 63, 'PR26000438', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(476, 77, 63, 'PR26000439', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(477, 77, 63, 'PR26000440', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(478, 77, 63, 'PR26000441', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(479, 77, 63, 'PR26000442', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(480, 77, 63, 'PR26000443', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(481, 77, 63, 'PR26000444', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(482, 77, 63, 'PR26000445', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(483, 77, 63, 'PR26000446', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(484, 77, 63, 'PR26000447', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(485, 77, 63, 'PR26000448', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(486, 77, 63, 'PR26000449', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(487, 77, 63, 'PR26000450', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(488, 77, 63, 'PR26000451', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(489, 77, 63, 'PR26000452', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(490, 77, 63, 'PR26000453', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(491, 77, 63, 'PR26000454', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(492, 77, 63, 'PR26000455', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(493, 77, 63, 'PR26000456', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(494, 77, 63, 'PR26000457', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(495, 77, 63, 'PR26000458', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(496, 77, 63, 'PR26000459', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(497, 77, 63, 'PR26000460', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(498, 77, 63, 'PR26000461', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(499, 77, 63, 'PR26000462', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(500, 77, 63, 'PR26000463', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(501, 77, 63, 'PR26000464', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(502, 77, 63, 'PR26000465', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(503, 77, 63, 'PR26000466', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(504, 77, 63, 'PR26000467', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(505, 77, 63, 'PR26000468', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(506, 77, 63, 'PR26000469', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(507, 77, 63, 'PR26000470', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(508, 77, 63, 'PR26000471', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(509, 77, 63, 'PR26000472', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(510, 77, 63, 'PR26000473', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(511, 77, 63, 'PR26000474', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(512, 77, 63, 'PR26000475', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(513, 77, 63, 'PR26000476', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(514, 77, 63, 'PR26000477', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(515, 77, 63, 'PR26000478', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(516, 77, 63, 'PR26000479', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(517, 77, 63, 'PR26000480', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL);
INSERT INTO `bienes` (`id`, `sala_id`, `grupo_id`, `cbi`, `tipo_id`, `descripcion`, `marca_id`, `modelo_id`, `serie_medida`, `estado_id`, `otras_especificaciones`, `prestado`, `prestado_por`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(518, 77, 63, 'PR26000481', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(519, 77, 63, 'PR26000482', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(520, 77, 63, 'PR26000483', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(521, 77, 63, 'PR26000484', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(522, 77, 63, 'PR26000485', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(523, 77, 63, 'PR26000486', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(524, 77, 63, 'PR26000487', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(525, 77, 63, 'PR26000488', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(526, 77, 63, 'PR26000489', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(527, 77, 63, 'PR26000490', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(528, 77, 63, 'PR26000491', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(529, 77, 63, 'PR26000492', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(530, 77, 63, 'PR26000493', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(531, 77, 63, 'PR26000494', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(532, 77, 63, 'PR26000495', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(533, 77, 63, 'PR26000496', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(534, 77, 63, 'PR26000497', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(535, 77, 63, 'PR26000498', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(536, 77, 63, 'PR26000499', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(537, 77, 63, 'PR26000500', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(538, 77, 63, 'PR26000501', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(539, 77, 63, 'PR26000502', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(540, 77, 63, 'PR26000503', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(541, 77, 63, 'PR26000504', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(542, 77, 63, 'PR26000505', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(543, 77, 63, 'PR26000506', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(544, 77, 63, 'PR26000507', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(545, 77, 63, 'PR26000508', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(546, 77, 63, 'PR26000509', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(547, 77, 63, 'PR26000510', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(548, 77, 63, 'PR26000511', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(549, 77, 63, 'PR26000512', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(550, 77, 63, 'PR26000513', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(551, 77, 63, 'PR26000514', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(552, 77, 63, 'PR26000515', 100, 'CARPETA BIPERSONALES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 50.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(553, 77, 63, 'PR26000516', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(554, 77, 63, 'PR26000517', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(555, 77, 63, 'PR26000518', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(556, 77, 63, 'PR26000519', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(557, 77, 63, 'PR26000520', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(558, 77, 63, 'PR26000521', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(559, 77, 63, 'PR26000522', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(560, 77, 63, 'PR26000523', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(561, 77, 63, 'PR26000524', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(562, 77, 63, 'PR26000525', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(563, 77, 63, 'PR26000526', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(564, 77, 63, 'PR26000527', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(565, 77, 63, 'PR26000528', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(566, 77, 63, 'PR26000529', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(567, 77, 63, 'PR26000530', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(568, 77, 63, 'PR26000531', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(569, 77, 63, 'PR26000532', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(570, 77, 63, 'PR26000533', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(571, 77, 63, 'PR26000534', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(572, 77, 63, 'PR26000535', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(573, 77, 63, 'PR26000536', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(574, 77, 63, 'PR26000537', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(575, 77, 63, 'PR26000538', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(576, 77, 63, 'PR26000539', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(577, 77, 63, 'PR26000540', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(578, 77, 63, 'PR26000541', 101, 'PUPITRES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 60.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(579, 77, 63, 'PR26000542', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(580, 77, 63, 'PR26000543', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(581, 77, 63, 'PR26000544', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(582, 77, 63, 'PR26000545', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(583, 77, 63, 'PR26000546', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(584, 77, 63, 'PR26000547', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(585, 77, 63, 'PR26000548', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(586, 77, 63, 'PR26000549', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(587, 77, 63, 'PR26000550', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(588, 77, 63, 'PR26000551', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(589, 77, 63, 'PR26000552', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(590, 77, 63, 'PR26000553', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(591, 77, 63, 'PR26000554', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(592, 77, 63, 'PR26000555', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(593, 77, 63, 'PR26000556', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(594, 77, 63, 'PR26000557', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(595, 77, 63, 'PR26000558', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(596, 77, 63, 'PR26000559', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(597, 77, 63, 'PR26000560', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(598, 77, 63, 'PR26000561', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(599, 77, 63, 'PR26000562', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(600, 77, 63, 'PR26000563', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(601, 77, 63, 'PR26000564', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(602, 77, 63, 'PR26000565', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(603, 77, 63, 'PR26000566', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(604, 77, 63, 'PR26000567', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(605, 77, 63, 'PR26000568', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(606, 77, 63, 'PR26000569', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(607, 77, 63, 'PR26000570', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(608, 77, 63, 'PR26000571', 102, 'SILLAS GRANDES', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 15.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(609, 78, 63, 'PR26000572', 103, 'ESCRITORIO DE MELAMINE', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(610, 78, 63, 'PR26000573', 104, 'ESCRITORIO DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 100.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(611, 78, 63, 'PR26000574', 104, 'ESCRITORIO DE MADERA', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 100.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(612, 80, 64, 'PR26000575', 105, 'PROYECTORES', 62, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 250.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(613, 80, 64, 'PR26000576', 105, 'PROYECTORES', 62, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 250.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(614, 80, 64, 'PR26000577', 105, 'PROYECTORES', 62, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 250.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(615, 80, 64, 'PR26000578', 105, 'PROYECTORES', 62, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 250.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(616, 78, 61, 'PR26000579', 106, 'FOTOCOPIADORAS', 63, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 1200.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(617, 78, 61, 'PR26000580', 106, 'FOTOCOPIADORAS', 63, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 1200.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(618, 78, 61, 'PR26000581', 106, 'FOTOCOPIADORAS', 63, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 1200.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(619, 78, 61, 'PR26000582', 107, 'IMPRESORAS', 62, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 250.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(620, 78, 61, 'PR26000583', 107, 'IMPRESORAS', 62, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 250.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(621, 78, 61, 'PR26000584', 107, 'IMPRESORAS', 62, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 250.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(622, 78, 61, 'PR26000585', 107, 'IMPRESORAS', 62, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 250.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(623, 78, 61, 'PR26000586', 107, 'IMPRESORAS', 62, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 250.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(624, 78, 61, 'PR26000587', 107, 'IMPRESORAS', 62, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 250.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(625, 79, 65, 'PR26000588', 108, 'MICROSCOPIOS', 64, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 200.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(626, 79, 65, 'PR26000589', 108, 'MICROSCOPIOS', 64, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 200.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(627, 79, 65, 'PR26000590', 108, 'MICROSCOPIOS', 64, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 200.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(628, 79, 65, 'PR26000591', 108, 'MICROSCOPIOS', 64, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 200.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(629, 79, 65, 'PR26000592', 109, 'JUEGOS DE LABORATORIO DE CIENCIAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 400.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(630, 79, 65, 'PR26000593', 109, 'JUEGOS DE LABORATORIO DE CIENCIAS', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 400.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(631, 78, 63, 'PR26000594', 110, 'ARCHIVEROS DE METAL', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 80.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(632, 78, 63, 'PR26000595', 111, 'CASILLEROS DE METAL', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 100.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(633, 78, 63, 'PR26000596', 111, 'CASILLEROS DE METAL', NULL, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 100.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(634, 80, 64, 'PR26000597', 112, 'TELEVISORES', 65, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 400.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(635, 80, 64, 'PR26000598', 112, 'TELEVISORES', 65, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 400.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(636, 80, 64, 'PR26000599', 112, 'TELEVISORES', 65, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 400.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(637, 80, 64, 'PR26000600', 112, 'TELEVISORES', 65, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 400.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(638, 80, 64, 'PR26000601', 113, 'EQUIPOS DE SONIDO PROFESIONAL', 66, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 4000.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(639, 80, 64, 'PR26000602', 114, 'EQUIPOS DE SONIDO PORTATIL', 67, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(640, 80, 64, 'PR26000603', 114, 'EQUIPOS DE SONIDO PORTATIL', 67, NULL, 'S/N', 5, 'VALOR UNITARIO: S/ 120.00 - ACTIVO FIJO 2026', 0, NULL, 4, NULL, '2026-11-30 21:03:11', '2026-11-30 21:03:11', NULL),
(641, 82, 41, 'CT26000001', 35, 'COMPUTADORA DE ESCRITORIO CORE I5 PARA CONTABILIDAD', 68, 43, 'SN-LNV-20101', 2, '8GB RAM, SSD 256GB, WINDOWS 11 PRO', 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(642, 82, 41, 'CT26000002', 35, 'COMPUTADORA DE ESCRITORIO CORE I5 PARA CONTABILIDAD', 68, 43, 'SN-LNV-20102', 2, '8GB RAM, SSD 256GB, WINDOWS 11 PRO', 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(643, 82, 41, 'CT26000003', 35, 'COMPUTADORA DE ESCRITORIO CORE I5 PARA CONTABILIDAD', 68, 43, 'SN-LNV-20103', 2, '8GB RAM, SSD 256GB, WINDOWS 11 PRO', 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(644, 82, 41, 'CT26000004', 35, 'COMPUTADORA DE ESCRITORIO CORE I5 PARA CONTABILIDAD', 68, 43, 'SN-LNV-20104', 2, '8GB RAM, SSD 256GB, WINDOWS 11 PRO', 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(645, 82, 41, 'CT26000005', 35, 'MONITOR LED 21.5 PULGADAS', 69, 44, 'SN-LGE-30111', 2, NULL, 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(646, 82, 41, 'CT26000006', 35, 'MONITOR LED 21.5 PULGADAS', 69, 44, 'SN-LGE-30112', 2, NULL, 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(647, 82, 41, 'CT26000007', 35, 'MONITOR LED 21.5 PULGADAS', 69, 44, 'SN-LGE-30113', 3, 'PEQUEÑO DESGASTE EN EL MARCO', 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(648, 82, 41, 'CT26000008', 35, 'MONITOR LED 21.5 PULGADAS', 69, 44, 'SN-LGE-30114', 2, NULL, 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(649, 82, 41, 'CT26000009', 35, 'IMPRESORA MULTIFUNCIONAL DE TINTA CONTINUA', 70, 45, 'SN-EPS-40121', 2, 'CON SISTEMA WIFI', 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(650, 82, 41, 'CT26000010', 35, 'PROYECTOR MULTIMEDIA XGA', 70, 46, 'SN-EPS-40122', 2, 'CON CONTROL REMOTO', 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(651, 82, 41, 'CT26000011', 35, 'ESTABILIZADOR DE VOLTAJE 1200VA', 71, 47, 'SN-FRZ-50131', 2, NULL, 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(652, 82, 41, 'CT26000012', 35, 'PIZARRA ACRILICA 2.40 X 1.20 M', NULL, NULL, NULL, 2, NULL, 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(653, 83, 41, 'CT26000013', 35, 'LAPTOP EMPRESARIAL 15.6 PULGADAS PARA DOCENTE', 68, 48, 'SN-LNV-60141', 2, 'CORE I7, 16GB RAM, CARGADOR ORIGINAL', 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(654, 83, 41, 'CT26000014', 35, 'PROYECTOR MULTIMEDIA XGA', 70, 46, 'SN-EPS-60142', 2, NULL, 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(655, 83, 41, 'CT26000015', 35, 'ECRAN DE PROYECCION RETRACTIL', 72, 49, 'SN-VWS-60143', 2, NULL, 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(656, 83, 41, 'CT26000016', 35, 'CALCULADORA SUMADORA CON RODILLO DE TINTA', 73, 50, 'SN-CSO-70151', 2, NULL, 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(657, 83, 41, 'CT26000017', 35, 'CALCULADORA SUMADORA CON RODILLO DE TINTA', 73, 50, 'SN-CSO-70152', 2, NULL, 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(658, 83, 41, 'CT26000018', 35, 'CALCULADORA SUMADORA CON RODILLO DE TINTA', 73, 50, 'SN-CSO-70153', 3, 'DISPLAY CON BRILLO REDUCIDO', 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(659, 83, 41, 'CT26000019', 35, 'ESCRITORIO DE MELAMINE PARA DOCENTE', NULL, NULL, NULL, 2, NULL, 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(660, 83, 41, 'CT26000020', 35, 'PIZARRA ACRILICA 2.40 X 1.20 M', NULL, NULL, NULL, 2, NULL, 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:16:39', NULL),
(661, 84, 41, 'CT26000021', 35, 'ARMARIO METALICO DE 2 PUERTAS', NULL, NULL, NULL, 2, 'PARA ARCHIVO DE PRACTICAS', 0, NULL, 14, 14, '2026-12-01 22:52:14', '2026-12-01 23:49:55', NULL);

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
(65, 26, 'EQUIPOS DE LABORATORIO', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL);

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
(2, 22, '2026', '1', 61, 'TALLER DE INSTALACIONES ELECTRICAS', 20, 'VARGAS MORALES HECTOR MANUEL', 21, 'CASTRO NAVARRO BRYAN JOSUE', 22, 'SILVA HERRERA CARMEN JULIA', NULL, NULL, 'CERRADO', 14, 14, '2026-12-02 03:49:04', '2026-12-02 03:49:13', NULL);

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
(1, 1, 29, 40, 'ESTACIONES DE PROGRAMACION', NULL, '2026000024', 34, 'WORKSTATION DESARROLLO', 'CPU OPTIPLEX GENERACION ANTIGUA SIN DISCO', 31, 'DELL', 29, 'OPTIPLEX 7010', 'SN-DLL-7019', 6, 'INACTIVO', 'BAJA POR OBSOLESCENCIA TECNOLOGICA', 1, NULL, '2026-12-02 03:31:05', '2026-12-02 03:31:05', NULL),
(2, 1, 36, 49, 'PC01', NULL, '154544', 34, 'WORKSTATION DESARROLLO', 'MONITOR', 31, 'DELL', 29, 'OPTIPLEX 7010', '111111111111111111111111111', 5, 'ACTIVO', NULL, 1, NULL, '2026-12-02 03:31:05', '2026-12-02 03:31:05', NULL),
(3, 2, 15, 47, 'TABLEROS Y MEDICION ELECTRICA', NULL, '2026000010', 41, 'MULTIMETRO DIGITAL INDUSTRIAL', 'MULTIMETRO DIGITAL TRUE RMS DE ALTA PRECISION', 38, 'FLUKE', 36, 'FLUKE 87V', 'SN-FLK-87009', 5, 'ACTIVO', 'CON PUNTAS DE PRUEBA Y FUNDA PROTECTORA', 14, NULL, '2026-12-02 03:49:04', '2026-12-02 03:49:04', NULL);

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
(73, 19, 'CASIO', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL);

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
(38, 18, 'LOGITIK', 15, NULL, '2026-11-23 00:57:59', '2026-11-23 00:57:59', NULL),
(39, 18, 'LOGITIK', 15, NULL, '2026-11-23 00:58:03', '2026-11-23 00:58:03', NULL),
(40, 18, 'LOGITIK', 15, NULL, '2026-11-23 00:58:04', '2026-11-23 00:58:04', NULL),
(41, 18, 'LOGITIK', 15, NULL, '2026-11-23 00:58:13', '2026-11-23 00:58:13', NULL),
(42, 18, 'LOGITIK', 15, NULL, '2026-11-23 00:58:35', '2026-11-23 00:58:35', NULL),
(43, 19, 'THINKCENTRE M70S', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(44, 19, '22MK430H-B', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(45, 19, 'ECOTANK L3250', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(46, 19, 'POWERLITE E20', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(47, 19, 'FVR-1202', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(48, 19, 'THINKPAD E15', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(49, 19, 'PA503S', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(50, 19, 'HR-170RC', 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL);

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
(8, 'CHAVEZ CONTRERAS', 'LUIS', '88888888', '444444444', 'matias2007jj@gmail.com', 'mz h', 14, NULL, '2026-11-23 04:58:06', '2026-11-23 04:58:06', NULL),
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
(13, 10, 18, 'COORDINADOR', '2026-11-24 18:35:36', '2026-11-24 18:35:36'),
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
(29, 8, 18, 'ASISTENTE', '2026-12-01 01:47:34', '2026-12-01 01:47:34'),
(30, 9, 18, 'ASISTENTE', '2026-12-02 03:39:40', '2026-12-02 03:39:40');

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
(18, 9, 'DESARROLLO DE SISTEMAS DE INFORMACION', 'DSI', 10, NULL, NULL, NULL, 1, 14, NULL, '2026-11-21 04:30:09', '2026-11-24 18:35:36', NULL),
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
(53, 18, 'LABORATORIO DE DESARROLLO 01', 'Pabellón DSI - 1er Piso', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(54, 18, 'LABORATORIO DE REDES Y SERVIDORES', 'Pabellón DSI - 2do Piso', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(55, 19, 'TALLER DE GESTION SECRETARIAL', 'Pabellón Administrativo - Aula 105', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(56, 19, 'SALA DE OFIMATICA EJECUTIVA', 'Pabellón Administrativo - Aula 106', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(57, 20, 'TALLER DE DIAGNOSTICO AUTOMOTRIZ', 'Nave Industrial 1', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(58, 20, 'LABORATORIO DE ELECTRONICA VEHICULAR', 'Nave Industrial 1 - Módulo B', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(59, 21, 'LABORATORIO CONTABLE Y TRIBUTARIO', 'Pabellón Contabilidad - Aula 201', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(60, 21, 'AULA DE AUDITORIA FINANCIERA', 'Pabellón Contabilidad - Aula 202', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(61, 22, 'TALLER DE INSTALACIONES ELECTRICAS', 'Nave Industrial 2', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(62, 23, 'TALLER DE TORNO Y FRESADORA', 'Nave Industrial 3', 14, NULL, '2026-11-21 22:23:56', '2026-11-21 22:23:56', NULL),
(63, 18, 'LABORATORIO 3', NULL, 15, NULL, '2026-11-23 01:10:21', '2026-11-23 01:10:21', NULL),
(76, 26, 'LABORATORIO DE COMPUTO', 'Equipos informáticos', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(77, 26, 'AULAS ACADEMICAS', 'Mobiliario escolar', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(78, 26, 'OFICINA ADMINISTRATIVA', 'Administración y dirección', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(79, 26, 'LABORATORIO DE CIENCIAS', 'Equipamiento de ciencias', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(80, 26, 'AUDITORIO Y AUDIOVISUALES', 'Equipos de sonido y proyección', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(81, 26, 'CENTRAL DE SEGURIDAD', 'Videovigilancia CCTV', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL),
(82, 19, 'LABORATORIO CONTABLE Y TRIBUTARIO', NULL, 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(83, 19, 'AULA DE AUDITORIA FINANCIERA', NULL, 14, NULL, '2026-12-02 03:52:14', '2026-12-02 03:52:14', NULL),
(84, 27, 'TÓPICO', NULL, 14, NULL, '2026-12-01 23:29:25', '2026-12-01 23:29:25', NULL);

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
('SfzHRsYr9YGqEqOJaEG1QNPTA0XLxNApfIReJuGc', 14, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoicUFOa0Y5bUZxMUxkQWU2d2ZrRGhEeXB2NnIwb2d0S0FON0V4cjBlWiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hbG1hY2VuL2JpZW5lcyI7czo1OiJyb3V0ZSI7czoxMjoiYmllbmVzLmluZGV4Ijt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTQ7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjQ6IjYwMjE5NzdiMzQwZTQ5NjFjY2UyMjZjNTczNDg1MjgwYWQzZjE2ODBkZTljMWU1YmM0MDMzN2M2NmYwNTc5OTkiO3M6MTk6InByb2dyYW1hX2VzdHVkaW9faWQiO2k6MTk7fQ==', 1796169514);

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
(114, 26, 'EQUIPO SONIDO PORTATIL', 4, NULL, '2026-11-30 21:03:10', '2026-11-30 21:03:10', NULL);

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
(15, 'luis', '$2y$12$sbzaSGRn4Z0sHuIDcU79KekWx9lqqgM2/82OM8qviRoykdTTUuUKq', 8, 9, 'ASISTENTE', 1, NULL, 14, 1, '2026-11-23 04:58:06', '2026-12-01 01:47:34', NULL),
(16, 'teo@gmail.com', '$2y$12$MBAdO3Xgn2H03sM2IFaq1eCiQYuYYal3TpWBo2ZqEaFRYlOBjm4su', 9, 9, 'ASISTENTE', 1, NULL, 14, 14, '2026-11-24 18:33:55', '2026-12-02 03:39:40', NULL),
(17, 'pedrobravo@gmail.com', '$2y$12$PLkUA.b51pkGOT5U5L3tX.gtbS06RZsQXSjro83noXpGVKwKeNykS', 10, 9, 'COORDINADOR', 1, NULL, 14, NULL, '2026-11-24 18:35:36', '2026-11-24 18:35:36', NULL),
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
(20, 15, 18, 1, NULL, NULL, '2026-11-23 04:58:06', '2026-12-01 01:47:34'),
(21, 16, 18, 1, NULL, NULL, '2026-11-24 18:33:55', '2026-12-02 03:39:40'),
(22, 17, 18, 1, NULL, NULL, '2026-11-24 18:35:36', '2026-11-24 18:35:36'),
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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=662;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT de la tabla `instituciones`
--
ALTER TABLE `instituciones`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `inventarios`
--
ALTER TABLE `inventarios`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `inventario_detalles`
--
ALTER TABLE `inventario_detalles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `marcas`
--
ALTER TABLE `marcas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `modelos`
--
ALTER TABLE `modelos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT de la tabla `personal`
--
ALTER TABLE `personal`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `personal_programa_estudio`
--
ALTER TABLE `personal_programa_estudio`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT de la tabla `programas_estudio`
--
ALTER TABLE `programas_estudio`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT de la tabla `salas`
--
ALTER TABLE `salas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT de la tabla `tipos`
--
ALTER TABLE `tipos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=115;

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
