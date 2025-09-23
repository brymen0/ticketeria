from django.db import models

class Origen(models.Model):
    valor = models.CharField(max_length=50)
    descripcion = models.CharField(max_length=100)
    estado = models.BooleanField() 

    class Meta:
        db_table = "origen"
        managed = False

class TipoDato(models.Model):
    valor = models.CharField(max_length=50)
    descripcion = models.CharField(max_length=100)
    id_categoria = models.ForeignKey('Origen', on_delete=models.RESTRICT)
    estado = models.BooleanField()

    class Meta:
        db_table = "tipo_dato"
        managed = False

class UsuarioCuenta(models.Model):
    id_informacion = models.ForeignKey('UsuarioInformacion', on_delete=models.RESTRICT, unique=True)
    contrasena = models.CharField(max_length=120)
    fecha_creacion = models.DateTimeField(auto_now_add=True)
    fecha_modificacion = models.DateTimeField(auto_now=True)

    class Meta:
        db_table = "usuario_cuenta"

class UsuarioInformacion(models.Model):
    nombre = models.CharField(max_length=100)
    correo = models.CharField(max_length=30)
    telefono = models.CharField(max_length=20)
    id_tipo_doc_identidad = models.ForeignKey('TipoDato', on_delete=models.RESTRICT,db_column='id_tipo_doc_identidad')
    fecha_creacion = models.DateTimeField(auto_now_add=True)
    fecha_modificacion = models.DateTimeField(auto_now=True)

    class Meta:
        db_table = 'usuario_informacion'