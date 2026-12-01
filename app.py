import math
import re
from flask import Flask, flash, redirect, render_template, request, url_for
from mysql.connector import Error

import db

app = Flask(__name__)
app.secret_key = "clave-secreta-practica-inf133"

EMAIL_REGEX = re.compile(r"^[^@\s]+@[^@\s]+\.[^@\s]+$")
POR_PAGINA = 5


def validar_carrera(nombre, descripcion, excluir_id=None):
    errores = []
    nombre_limpio = (nombre or "").strip()
    desc_limpia = (descripcion or "").strip()

    if not nombre_limpio:
        errores.append("El nombre de la carrera es obligatorio.")
    elif len(nombre_limpio) > 100:
        errores.append("El nombre de la carrera no puede superar los 100 caracteres.")
    elif db.existe_nombre_carrera(nombre_limpio, excluir_id=excluir_id):
        errores.append("Ya existe una carrera registrada con ese nombre.")

    if len(desc_limpia) > 255:
        errores.append("La descripción no puede superar los 255 caracteres.")

    return errores, nombre_limpio, desc_limpia


def validar_estudiante(nombre, apellido, correo, carrera_id_raw, excluir_id=None):
    errores = []
    nombre_limpio = (nombre or "").strip()
    apellido_limpio = (apellido or "").strip()
    correo_limpio = (correo or "").strip().lower()

    if not nombre_limpio:
        errores.append("El nombre del estudiante es obligatorio.")
    elif len(nombre_limpio) > 80:
        errores.append("El nombre no puede superar los 80 caracteres.")

    if not apellido_limpio:
        errores.append("El apellido del estudiante es obligatorio.")
    elif len(apellido_limpio) > 80:
        errores.append("El apellido no puede superar los 80 caracteres.")

    if not correo_limpio:
        errores.append("El correo electrónico es obligatorio.")
    elif len(correo_limpio) > 120:
        errores.append("El correo no puede superar los 120 caracteres.")
    elif not EMAIL_REGEX.match(correo_limpio):
        errores.append("El formato del correo electrónico no es válido.")
    elif db.existe_correo_estudiante(correo_limpio, excluir_id=excluir_id):
        errores.append("Ya existe un estudiante registrado con ese correo.")

    carrera_id = None
    try:
        carrera_id = int(carrera_id_raw)
    except (TypeError, ValueError):
        errores.append("Debes seleccionar una carrera válida.")

    if carrera_id is not None:
        if db.obtener_carrera_por_id(carrera_id) is None:
            errores.append("La carrera seleccionada no existe en el sistema.")

    return errores, nombre_limpio, apellido_limpio, correo_limpio, carrera_id


# ---------------- RUTA PRINCIPAL Y CARRERAS ----------------

@app.route("/")
def index():
    return redirect(url_for("listar_carreras"))


@app.route("/carreras", methods=["GET"])
def listar_carreras():
    try:
        carreras = db.obtener_carreras_con_conteo()
        return render_template("carreras/lista.html", carreras=carreras)
    except Error:
        flash("Ocurrió un error al consultar las carreras en la base de datos.", "danger")
        return render_template("carreras/lista.html", carreras=[])


@app.route("/carreras/nueva", methods=["GET", "POST"])
def crear_carrera():
    form_data = {"nombre": "", "descripcion": ""}

    if request.method == "POST":
        form_data = {
            "nombre": request.form.get("nombre", ""),
            "descripcion": request.form.get("descripcion", ""),
        }
        errores, nombre_limpio, desc_limpia = validar_carrera(
            form_data["nombre"], form_data["descripcion"]
        )

        if errores:
            for err in errores:
                flash(err, "danger")
            return render_template("carreras/form.html", carrera=form_data, modo="crear")

        try:
            db.insertar_carrera(nombre_limpio, desc_limpia)
            flash("Carrera creada correctamente.", "success")
            return redirect(url_for("listar_carreras"))
        except Error:
            flash("Error al guardar la carrera en la base de datos.", "danger")
            return render_template("carreras/form.html", carrera=form_data, modo="crear")

    return render_template("carreras/form.html", carrera=form_data, modo="crear")


@app.route("/carreras/<int:id>/editar", methods=["GET", "POST"])
def editar_carrera(id):
    carrera_actual = db.obtener_carrera_por_id(id)
    if carrera_actual is None:
        return render_template("404.html"), 404

    form_data = {
        "id": carrera_actual["id"],
        "nombre": carrera_actual["nombre"],
        "descripcion": carrera_actual["descripcion"] or "",
    }

    if request.method == "POST":
        form_data["nombre"] = request.form.get("nombre", "")
        form_data["descripcion"] = request.form.get("descripcion", "")

        errores, nombre_limpio, desc_limpia = validar_carrera(
            form_data["nombre"], form_data["descripcion"], excluir_id=id
        )

        if errores:
            for err in errores:
                flash(err, "danger")
            return render_template("carreras/form.html", carrera=form_data, modo="editar")

        try:
            db.actualizar_carrera(id, nombre_limpio, desc_limpia)
            flash("Carrera actualizada correctamente.", "success")
            return redirect(url_for("listar_carreras"))
        except Error:
            flash("Error al actualizar la carrera en la base de datos.", "danger")
            return render_template("carreras/form.html", carrera=form_data, modo="editar")

    return render_template("carreras/form.html", carrera=form_data, modo="editar")


@app.route("/carreras/<int:id>/eliminar", methods=["POST"])
def eliminar_carrera(id):
    carrera_actual = db.obtener_carrera_por_id(id)
    if carrera_actual is None:
        return render_template("404.html"), 404

    try:
        total_estudiantes = db.contar_estudiantes_de_carrera(id)
        if total_estudiantes > 0:
            flash(
                f"No se puede eliminar la carrera '{carrera_actual['nombre']}' porque tiene {total_estudiantes} estudiante(s) asignado(s).",
                "warning",
            )
            return redirect(url_for("listar_carreras"))

        db.borrar_carrera(id)
        flash("Carrera eliminada correctamente.", "success")
        return redirect(url_for("listar_carreras"))
    except Error:
        flash("No se pudo eliminar la carrera debido a un error o restricción en la base de datos.", "danger")
        return redirect(url_for("listar_carreras"))


@app.route("/carreras/<int:id>", methods=["GET"])
def detalle_carrera(id):
    carrera = db.obtener_carrera_por_id(id)
    if carrera is None:
        return render_template("404.html"), 404

    estudiantes = db.obtener_estudiantes_por_carrera(id)
    return render_template(
        "carreras/detalle.html",
        carrera=carrera,
        estudiantes=estudiantes,
    )


# ---------------- ESTUDIANTES ----------------

@app.route("/estudiantes", methods=["GET"])
def listar_estudiantes():
    busqueda = request.args.get("q", "").strip()
    carrera_raw = request.args.get("carrera_id", "").strip()
    pagina_raw = request.args.get("pagina", "1").strip()

    try:
        pagina = max(1, int(pagina_raw))
    except ValueError:
        pagina = 1

    carrera_id = None
    if carrera_raw:
        try:
            carrera_id = int(carrera_raw)
        except ValueError:
            carrera_id = None

    try:
        carreras = db.obtener_todas_carreras()
        total_registros = db.contar_estudiantes_filtrados(busqueda=busqueda, carrera_id=carrera_id)
        total_paginas = max(1, math.ceil(total_registros / POR_PAGINA)) if total_registros > 0 else 1

        if pagina > total_paginas:
            pagina = total_paginas

        offset = (pagina - 1) * POR_PAGINA
        estudiantes = db.listar_estudiantes_paginados(
            busqueda=busqueda,
            carrera_id=carrera_id,
            limit=POR_PAGINA,
            offset=offset,
        )

        return render_template(
            "estudiantes/lista.html",
            estudiantes=estudiantes,
            carreras=carreras,
            busqueda=busqueda,
            carrera_seleccionada=carrera_id,
            pagina=pagina,
            total_paginas=total_paginas,
            total_registros=total_registros,
        )
    except Error:
        flash("Ocurrió un error al consultar los estudiantes.", "danger")
        return render_template(
            "estudiantes/lista.html",
            estudiantes=[],
            carreras=[],
            busqueda=busqueda,
            carrera_seleccionada=carrera_id,
            pagina=1,
            total_paginas=1,
            total_registros=0,
        )


@app.route("/estudiantes/nuevo", methods=["GET", "POST"])
def crear_estudiante():
    carreras = db.obtener_todas_carreras()
    form_data = {
        "nombre": "",
        "apellido": "",
        "correo": "",
        "carrera_id": carreras[0]["id"] if carreras else "",
    }

    if request.method == "POST":
        form_data = {
            "nombre": request.form.get("nombre", ""),
            "apellido": request.form.get("apellido", ""),
            "correo": request.form.get("correo", ""),
            "carrera_id": request.form.get("carrera_id", ""),
        }
        errores, nombre_limpio, apellido_limpio, correo_limpio, carrera_id = validar_estudiante(
            form_data["nombre"],
            form_data["apellido"],
            form_data["correo"],
            form_data["carrera_id"],
        )

        if errores:
            for err in errores:
                flash(err, "danger")
            return render_template(
                "estudiantes/form.html",
                estudiante=form_data,
                carreras=carreras,
                modo="crear",
            )

        try:
            db.insertar_estudiante(nombre_limpio, apellido_limpio, correo_limpio, carrera_id)
            flash("Estudiante registrado correctamente.", "success")
            return redirect(url_for("listar_estudiantes"))
        except Error:
            flash("Error al guardar el estudiante en la base de datos.", "danger")
            return render_template(
                "estudiantes/form.html",
                estudiante=form_data,
                carreras=carreras,
                modo="crear",
            )

    return render_template(
        "estudiantes/form.html",
        estudiante=form_data,
        carreras=carreras,
        modo="crear",
    )


@app.route("/estudiantes/<int:id>/editar", methods=["GET", "POST"])
def editar_estudiante(id):
    estudiante_actual = db.obtener_estudiante_por_id(id)
    if estudiante_actual is None:
        return render_template("404.html"), 404

    carreras = db.obtener_todas_carreras()
    form_data = {
        "id": estudiante_actual["id"],
        "nombre": estudiante_actual["nombre"],
        "apellido": estudiante_actual["apellido"],
        "correo": estudiante_actual["correo"],
        "carrera_id": estudiante_actual["carrera_id"],
    }

    if request.method == "POST":
        form_data["nombre"] = request.form.get("nombre", "")
        form_data["apellido"] = request.form.get("apellido", "")
        form_data["correo"] = request.form.get("correo", "")
        form_data["carrera_id"] = request.form.get("carrera_id", "")

        errores, nombre_limpio, apellido_limpio, correo_limpio, carrera_id = validar_estudiante(
            form_data["nombre"],
            form_data["apellido"],
            form_data["correo"],
            form_data["carrera_id"],
            excluir_id=id,
        )

        if errores:
            for err in errores:
                flash(err, "danger")
            return render_template(
                "estudiantes/form.html",
                estudiante=form_data,
                carreras=carreras,
                modo="editar",
            )

        try:
            db.actualizar_estudiante(id, nombre_limpio, apellido_limpio, correo_limpio, carrera_id)
            flash("Estudiante actualizado correctamente.", "success")
            return redirect(url_for("listar_estudiantes"))
        except Error:
            flash("Error al actualizar el estudiante en la base de datos.", "danger")
            return render_template(
                "estudiantes/form.html",
                estudiante=form_data,
                carreras=carreras,
                modo="editar",
            )

    return render_template(
        "estudiantes/form.html",
        estudiante=form_data,
        carreras=carreras,
        modo="editar",
    )


@app.route("/estudiantes/<int:id>/eliminar", methods=["POST"])
def eliminar_estudiante(id):
    estudiante_actual = db.obtener_estudiante_por_id(id)
    if estudiante_actual is None:
        return render_template("404.html"), 404

    try:
        db.borrar_estudiante(id)
        flash("Estudiante eliminado correctamente.", "success")
        return redirect(url_for("listar_estudiantes"))
    except Error:
        flash("Error al eliminar el estudiante en la base de datos.", "danger")
        return redirect(url_for("listar_estudiantes"))


# ---------------- MANEJO DE 404 ----------------

@app.errorhandler(404)
def pagina_no_encontrada(error):
    return render_template("404.html"), 404


if __name__ == "__main__":
    app.run(debug=True)