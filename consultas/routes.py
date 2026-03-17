from flask import render_template, request
from sqlalchemy import extract, func

import forms
from models import Cliente, Pedido, db

from . import consultas

dias = {
    'lunes': 2, 'martes': 3, 'miercoles': 4, 'miércoles': 4,
    'jueves': 5, 'viernes': 6, 'sabado': 7, 'sábado': 7, 'domingo': 1
}
meses = {
    'enero': 1, 'febrero': 2, 'marzo': 3, 'abril': 4,
    'mayo': 5, 'junio': 6, 'julio': 7, 'agosto': 8,
    'septiembre': 9, 'octubre': 10, 'noviembre': 11, 'diciembre': 12
}


@consultas.route("/consultaPorDia", methods=['GET', 'POST'])
def consultaPorDia():
    create_form = forms.consultaForm(request.form)
    resultados  = []
    total_busq  = 0

    if request.method == 'POST':
        valor   = create_form.valor.data.strip().lower()
        num_dia = dias.get(valor)
        if num_dia is not None:
            resultados = db.session.query(Pedido, Cliente)\
                .join(Cliente, Pedido.id_cliente == Cliente.id_cliente)\
                .filter(func.dayofweek(Pedido.fecha) == num_dia)\
                .all()
            total_busq = sum(float(r.Pedido.total) for r in resultados)

    return render_template('consultas/consultaPorDia.html',
                           form=create_form,
                           resultados=resultados,
                           total=total_busq)


@consultas.route("/consultaPorMes", methods=['GET', 'POST'])
def consultaPorMes():
    create_form = forms.consultaForm(request.form)
    resultados  = []
    total_busq  = 0

    if request.method == 'POST':
        valor   = create_form.valor.data.strip().lower()
        num_mes = meses.get(valor)
        if num_mes is not None:
            resultados = db.session.query(Pedido, Cliente)\
                .join(Cliente, Pedido.id_cliente == Cliente.id_cliente)\
                .filter(extract('month', Pedido.fecha) == num_mes)\
                .all()
            total_busq = sum(float(r.Pedido.total) for r in resultados)

    return render_template('consultas/consultaPorMes.html',
                           form=create_form,
                           resultados=resultados,
                           total=total_busq)


@consultas.route("/consultaPorRango", methods=['GET', 'POST'])
def consultaPorRango():
    create_form = forms.consultaForm(request.form)
    resultados  = []
    total_busq  = 0

    if request.method == 'POST':
        if create_form.fecha_ini.data and create_form.fecha_fin.data:
            resultados = db.session.query(Pedido, Cliente)\
                .join(Cliente, Pedido.id_cliente == Cliente.id_cliente)\
                .filter(Pedido.fecha >= create_form.fecha_ini.data,
                        Pedido.fecha <= create_form.fecha_fin.data)\
                .all()
            total_busq = sum(float(r.Pedido.total) for r in resultados)

    return render_template('consultas/consultaPorRango.html',
                           form=create_form,
                           resultados=resultados,
                           total=total_busq)