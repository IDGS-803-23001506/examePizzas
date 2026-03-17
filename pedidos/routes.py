import datetime
import json
import os

from flask import flash, redirect, render_template, request, url_for
from sqlalchemy import func

import forms
from models import Cliente, DetallePedido, Pedido, Pizza, db

from . import pedidos

tam   = {'Chica': 40, 'Mediana': 80, 'Grande': 120}
ingre = {'Jamon': 10, 'Pina': 10, 'Champinones': 10}

carrito= 'carrito.json'


def leer_carrito():
    if os.path.exists(carrito):
        with open(carrito, 'r') as f:
            return json.load(f)
    return {'carrito': [], 'cliente': {'nombre': '', 'direccion': '', 'telefono': ''}}


def guardar_carrito(datos):
    with open(carrito, 'w') as f:
        json.dump(datos, f)


@pedidos.route("/pedidos")
def listadoPedidos():
    create_form   = forms.pedidoForm(request.form)
    lista_pedidos = Pedido.query.all()
    return render_template("pedidos/listadoPedidos.html", form=create_form, pedidos=lista_pedidos)


@pedidos.route("/nuevoPedido", methods=['GET', 'POST'])
def nuevoPedido():
    create_form = forms.pedidoForm(request.form)

    ventas_dia = db.session.query(
        Cliente.nombre,
        Pedido.id_pedido,
        Pedido.total
    ).join(Pedido, Pedido.id_cliente == Cliente.id_cliente)\
    .filter(Pedido.fecha == datetime.date.today())\
    .all()

    total_dia = sum(float(v.total) for v in ventas_dia)


    if request.method == 'POST':

        if 'agregar' in request.form:
            if not create_form.nombre.data or not create_form.direccion.data or not create_form.telefono.data:
                flash('Completa todos los datos del cliente.')
                return redirect(url_for('pedidos.nuevoPedido'))
            
            datos = leer_carrito()
            datos['cliente'] = {
                'nombre':    create_form.nombre.data,
                'direccion': create_form.direccion.data,
                'telefono':  create_form.telefono.data
            }
            tamano        = create_form.tamano.data
            ingredientes  = request.form.getlist('ingredientes')
            cantidad      = create_form.cantidad.data
            precio_base   = tam.get(tamano, 0)
            precio_extras = sum(ingre.get(i, 0) for i in ingredientes)
            subtotal      = (precio_base + precio_extras) * cantidad
            datos['carrito'].append({
                'tamano':       tamano,
                'ingredientes': ', '.join(ingredientes) if ingredientes else 'Sin extras',
                'cantidad':     cantidad,
                'subtotal':     subtotal
            })
            guardar_carrito(datos)

        if 'accion_quitar' in request.form:
            datos = leer_carrito()
            datos['cliente'] = {
                'nombre':    create_form.nombre.data,
                'direccion': create_form.direccion.data,
                'telefono':  create_form.telefono.data
            }
            id = int(request.form.get('quitar_id'))
            if 0 <= id < len(datos['carrito']):
                datos['carrito'].pop(id)
            guardar_carrito(datos)

        if 'terminar' in request.form:
            datos = leer_carrito()
            carrito = datos['carrito']

            if not carrito:
                flash('Agrega al menos una pizza antes de terminar.')
                return redirect(url_for('pedidos.nuevoPedido'))

            if not create_form.nombre.data or not create_form.direccion.data or not create_form.telefono.data:
                flash('Completa todos los datos del cliente.')
                return redirect(url_for('pedidos.nuevoPedido'))

            total   = sum(item['subtotal'] for item in carrito)
            cliente = Cliente(
                nombre    = create_form.nombre.data,
                direccion = create_form.direccion.data,
                telefono  = create_form.telefono.data
            )
            db.session.add(cliente)
            db.session.flush()

            pedido = Pedido(
                id_cliente = cliente.id_cliente,
                fecha      = datetime.date.today(),
                total      = total
            )
            db.session.add(pedido)
            db.session.flush()

            for item in carrito:
                pizza = Pizza(
                    tamano       = item['tamano'],
                    ingredientes = item['ingredientes'],
                    precio       = item['subtotal']
                )
                db.session.add(pizza)
                db.session.flush()

                detalle = DetallePedido(
                    id_pedido = pedido.id_pedido,
                    id_pizza  = pizza.id_pizza,
                    cantidad  = item['cantidad'],
                    subtotal  = item['subtotal']
                )
                db.session.add(detalle)

            db.session.commit()
            guardar_carrito({'carrito': [], 'cliente': {'nombre': '', 'direccion': '', 'telefono': ''}})
            flash(f'Pedido registrado. Total a pagar: ${total}')
            return redirect(url_for('pedidos.nuevoPedido'))

    datos   = leer_carrito()
    carrito = datos['carrito']
    cliente = datos['cliente']
    total   = sum(item['subtotal'] for item in carrito)

    return render_template('pedidos/nuevoPedido.html',
                           form=create_form,
                           carrito=carrito,
                           total=total,
                           cliente=cliente,
                           ventas_dia=ventas_dia,
                           total_dia=total_dia)


@pedidos.route("/detallePedido", methods=['GET'])
def detallePedido():
    id_pedido = request.args.get('id')
    pedido1   = db.session.query(Pedido).filter(Pedido.id_pedido == id_pedido).first()
    cliente1  = db.session.query(Cliente).filter(Cliente.id_cliente == pedido1.id_cliente).first()
    detalles  = DetallePedido.query.filter_by(id_pedido=id_pedido).all()
    return render_template("pedidos/detallePedido.html",
                           pedido=pedido1,
                           cliente=cliente1,
                           detalles=detalles)