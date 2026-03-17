from wtforms import Form, IntegerField, RadioField, StringField, validators


class pedidoForm(Form):
    id_pedido=IntegerField('id_pedido')
    nombre=StringField('Nombre',    [validators.DataRequired(message='El campo es requerido')])
    direccion=StringField('Direccion', [validators.DataRequired(message='El campo es requerido')])
    telefono=StringField('Telefono',  [validators.DataRequired(message='El campo es requerido')])
    tamano=RadioField('Tamano', choices=[('Chica','Chica $40'),('Mediana','Mediana $80'),('Grande','Grande $120')],
                           validators=[validators.DataRequired(message='Selecciona un tamaño')], default='Chica')
    cantidad=IntegerField('Cantidad', [validators.DataRequired(message='El campo es requerido')])


class consultaForm(Form):
    valor=StringField('Dia o Mes')
    fecha_ini=StringField('Fecha Inicio')
    fecha_fin=StringField('Fecha Fin')