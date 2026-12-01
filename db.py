import mysql.connector
from mysql.connector import Error


def get_connection():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="",
        database="academico",
    )


# ---------------- CARRERAS ----------------

def obtener_carreras_con_conteo():
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        sql = """
            SELECT c.id, c.nombre, c.descripcion, COUNT(e.id) AS total_estudiantes
            FROM carreras c
            LEFT JOIN estudiantes e ON e.carrera_id = c.id
            GROUP BY c.id, c.nombre, c.descripcion
            ORDER BY c.nombre ASC
        """
        cursor.execute(sql)
        return cursor.fetchall()
    except Error:
        if conn:
            conn.rollback()
        raise
    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def obtener_todas_carreras():
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        sql = "SELECT id, nombre, descripcion FROM carreras ORDER BY nombre ASC"
        cursor.execute(sql)
        return cursor.fetchall()
    except Error:
        if conn:
            conn.rollback()
        raise
    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def obtener_carrera_por_id(carrera_id):
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        sql = """
            SELECT c.id, c.nombre, c.descripcion, COUNT(e.id) AS total_estudiantes
            FROM carreras c
            LEFT JOIN estudiantes e ON e.carrera_id = c.id
            WHERE c.id = %s
            GROUP BY c.id, c.nombre, c.descripcion
        """
        cursor.execute(sql, (carrera_id,))
        return cursor.fetchone()
    except Error:
        if conn:
            conn.rollback()
        raise
    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def existe_nombre_carrera(nombre, excluir_id=None):
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        if excluir_id is not None:
            sql = "SELECT id FROM carreras WHERE LOWER(nombre) = LOWER(%s) AND id != %s"
            cursor.execute(sql, (nombre, excluir_id))
        else:
            sql = "SELECT id FROM carreras WHERE LOWER(nombre) = LOWER(%s)"
            cursor.execute(sql, (nombre,))
        return cursor.fetchone() is not None
    except Error:
        if conn:
            conn.rollback()
        raise
    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def insertar_carrera(nombre, descripcion):
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor()
        sql = "INSERT INTO carreras (nombre, descripcion) VALUES (%s, %s)"
        cursor.execute(sql, (nombre, descripcion if descripcion else None))
        conn.commit()
        return cursor.lastrowid
    except Error:
        if conn:
            conn.rollback()
        raise
    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def actualizar_carrera(carrera_id, nombre, descripcion):
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor()
        sql = "UPDATE carreras SET nombre = %s, descripcion = %s WHERE id = %s"
        cursor.execute(sql, (nombre, descripcion if descripcion else None, carrera_id))
        conn.commit()
        return cursor.rowcount > 0
    except Error:
        if conn:
            conn.rollback()
        raise
    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def contar_estudiantes_de_carrera(carrera_id):
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        sql = "SELECT COUNT(*) AS total FROM estudiantes WHERE carrera_id = %s"
        cursor.execute(sql, (carrera_id,))
        row = cursor.fetchone()
        return row["total"] if row else 0
    except Error:
        if conn:
            conn.rollback()
        raise
    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def borrar_carrera(carrera_id):
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor()
        sql = "DELETE FROM carreras WHERE id = %s"
        cursor.execute(sql, (carrera_id,))
        conn.commit()
        return cursor.rowcount > 0
    except Error:
        if conn:
            conn.rollback()
        raise
    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


# ---------------- ESTUDIANTES ----------------

def contar_estudiantes_filtrados(busqueda="", carrera_id=None):
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        condiciones = []
        params = []

        if busqueda:
            patron = f"%{busqueda}%"
            condiciones.append("(e.apellido LIKE %s OR e.correo LIKE %s)")
            params.extend([patron, patron])

        if carrera_id:
            condiciones.append("e.carrera_id = %s")
            params.append(carrera_id)

        where_sql = f"WHERE {' AND '.join(condiciones)}" if condiciones else ""
        sql = f"SELECT COUNT(*) AS total FROM estudiantes e {where_sql}"
        cursor.execute(sql, tuple(params))
        row = cursor.fetchone()
        return row["total"] if row else 0
    except Error:
        if conn:
            conn.rollback()
        raise
    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def listar_estudiantes_paginados(busqueda="", carrera_id=None, limit=10, offset=0):
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        condiciones = []
        params = []

        if busqueda:
            patron = f"%{busqueda}%"
            condiciones.append("(e.apellido LIKE %s OR e.correo LIKE %s)")
            params.extend([patron, patron])

        if carrera_id:
            condiciones.append("e.carrera_id = %s")
            params.append(carrera_id)

        where_sql = f"WHERE {' AND '.join(condiciones)}" if condiciones else ""
        sql = f"""
            SELECT e.id, e.nombre, e.apellido, e.correo, e.carrera_id,
                   c.nombre AS carrera_nombre
            FROM estudiantes e
            INNER JOIN carreras c ON c.id = e.carrera_id
            {where_sql}
            ORDER BY e.id DESC
            LIMIT %s OFFSET %s
        """
        params.extend([limit, offset])
        cursor.execute(sql, tuple(params))
        return cursor.fetchall()
    except Error:
        if conn:
            conn.rollback()
        raise
    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def obtener_estudiantes_por_carrera(carrera_id):
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        sql = """
            SELECT id, nombre, apellido, correo, carrera_id
            FROM estudiantes
            WHERE carrera_id = %s
            ORDER BY apellido ASC, nombre ASC
        """
        cursor.execute(sql, (carrera_id,))
        return cursor.fetchall()
    except Error:
        if conn:
            conn.rollback()
        raise
    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def obtener_estudiante_por_id(estudiante_id):
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        sql = """
            SELECT e.id, e.nombre, e.apellido, e.correo, e.carrera_id,
                   c.nombre AS carrera_nombre
            FROM estudiantes e
            INNER JOIN carreras c ON c.id = e.carrera_id
            WHERE e.id = %s
        """
        cursor.execute(sql, (estudiante_id,))
        return cursor.fetchone()
    except Error:
        if conn:
            conn.rollback()
        raise
    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def existe_correo_estudiante(correo, excluir_id=None):
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        if excluir_id is not None:
            sql = "SELECT id FROM estudiantes WHERE LOWER(correo) = LOWER(%s) AND id != %s"
            cursor.execute(sql, (correo, excluir_id))
        else:
            sql = "SELECT id FROM estudiantes WHERE LOWER(correo) = LOWER(%s)"
            cursor.execute(sql, (correo,))
        return cursor.fetchone() is not None
    except Error:
        if conn:
            conn.rollback()
        raise
    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def insertar_estudiante(nombre, apellido, correo, carrera_id):
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor()
        sql = """
            INSERT INTO estudiantes (nombre, apellido, correo, carrera_id)
            VALUES (%s, %s, %s, %s)
        """
        cursor.execute(sql, (nombre, apellido, correo, carrera_id))
        conn.commit()
        return cursor.lastrowid
    except Error:
        if conn:
            conn.rollback()
        raise
    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def actualizar_estudiante(estudiante_id, nombre, apellido, correo, carrera_id):
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor()
        sql = """
            UPDATE estudiantes
            SET nombre = %s, apellido = %s, correo = %s, carrera_id = %s
            WHERE id = %s
        """
        cursor.execute(sql, (nombre, apellido, correo, carrera_id, estudiante_id))
        conn.commit()
        return cursor.rowcount > 0
    except Error:
        if conn:
            conn.rollback()
        raise
    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def borrar_estudiante(estudiante_id):
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor()
        sql = "DELETE FROM estudiantes WHERE id = %s"
        cursor.execute(sql, (estudiante_id,))
        conn.commit()
        return cursor.rowcount > 0
    except Error:
        if conn:
            conn.rollback()
        raise
    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()