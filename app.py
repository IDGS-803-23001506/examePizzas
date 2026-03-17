from flask import Flask, flash, redirect, render_template, request, url_for
from flask_migrate import Migrate
from flask_wtf.csrf import CSRFProtect

import forms
from config import DevelopmentConfig
from consultas.routes import consultas
from models import db
from pedidos.routes import pedidos

app = Flask(__name__)
app.config.from_object(DevelopmentConfig)
app.register_blueprint(pedidos)
app.register_blueprint(consultas)
db.init_app(app)
migrate = Migrate(app, db)
csrf = CSRFProtect()

@app.route("/")
def index():
    return render_template("index.html")

if __name__ == '__main__':
    csrf.init_app(app)
    with app.app_context():
        db.create_all()
    app.run()
