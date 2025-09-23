CREATE TABLE categoria (
	id int generated always as identity primary key,
	valor varchar(50) not null,
	descripcion varchar(100) not null unique,
	estado boolean default true not null
);

CREATE TABLE tipo_dato (
	id int generated always as identity primary key,
	valor varchar(50) not null,
	descripcion varchar(100) not null unique,
	id_categoria int not null,
	estado boolean not null,
	CONSTRAINT fk_tipo_dato_categoria foreign key(id_categoria) references categoria(id) on delete restrict on update cascade
);

CREATE TABLE usuario_informacion (
	id int generated always as identity primary key,
	nombre varchar(100) not null,
	correo varchar(30) not null unique,
	telefono varchar(20) not null,
	id_tipo_doc_identidad int not null,
	numero_doc_identidad varchar(20) not null,
	fecha_creacion timestamp default now() not null,
	fecha_modificacion timestamp default now() not null,
	CONSTRAINT fk_us_info_tipo_doc_identidad FOREIGN KEY(id_tipo_doc_identidad) REFERENCES tipo_dato(id) on delete restrict on update cascade
);

CREATE TABLE usuario_cuenta (
	id int generated always as identity primary key,
	id_informacion int not null unique,
	contrasena varchar(120) not null,
	fecha_creacion timestamp  default now() not null,
	fecha_modificacion timestamp  default now() not null,
	CONSTRAINT fk_us_cuenta_id_inf FOREIGN KEY(id_informacion) REFERENCES usuario_informacion(id) on delete restrict on update cascade
);

CREATE TABLE evento (
	id int generated always as identity primary key,
	id_tipo_evento int not null,
	nombre varchar(50) not null,
	descripcion text not null unique,
	fecha_evento timestamp not null,
	lugar varchar(100) not null,
	aforo_total int not null,
	estado boolean not null,
	fecha_creacion timestamp  default now() not null,
	fecha_modificacion timestamp  default now() not null,
	CONSTRAINT fk_evento_tipo_evento FOREIGN KEY (id_tipo_evento) REFERENCES tipo_dato(id)
);

CREATE TABLE entrada (
	id int generated always as identity primary key,
	id_evento int not null,
	cantidad int not null,
	stock int not null,
	cantidad_max_persona int not null,
	nombre varchar(20) not null,
	descripcion varchar(100) not null,
	precio_bruto numeric (6,2) not null,
	CONSTRAINT fk_entrada_id_evento FOREIGN KEY (id_evento) REFERENCES evento(id) on delete restrict on update cascade
);

CREATE TABLE compra (
	id int generated always as identity primary key,
	id_usuario_informacion int not null,
	subtotal numeric(10,2) not null,
	iva_total numeric(6,2) not null,
	total numeric(10,2) not null,
	fecha timestamp not null,
	CONSTRAINT fk_compra_id_us_info FOREIGN KEY (id_usuario_informacion) REFERENCES usuario_informacion(id) on delete restrict on update cascade
);

CREATE TABLE impuesto (
    id int generated always as identity primary key,
    nombre varchar(50) not null,
    valor numeric(5,2) not null
);

CREATE TABLE compra_detalle (
	id int generated always as identity primary key,
	id_compra int not null,
	id_entrada int not null,
	id_iva int not null,
	cantidad int,
	CONSTRAINT fk_compra_deta_id_compra FOREIGN KEY (id_compra) REFERENCES compra(id) on delete restrict on update cascade,
	CONSTRAINT fk_compra_deta_id_entrada FOREIGN KEY (id_entrada) REFERENCES entrada(id) on delete restrict on update cascade,
	CONSTRAINT fk_compra_deta_id_iva FOREIGN KEY (id_iva) REFERENCES impuesto(id) on delete restrict on update cascade
);

CREATE TABLE pago (
	id int generated always as identity primary key,
	id_compra int not null,
	id_transaccion varchar(50) not null,
	id_estado int not null,
	fecha timestamp not null,
	monto numeric(10,2) not null,
	CONSTRAINT fk_pago_id_compra FOREIGN KEY (id_compra) REFERENCES compra(id) on delete restrict on update cascade,
	CONSTRAINT fk_pago_id_estado FOREIGN KEY (id_estado) REFERENCES tipo_dato(id) on delete restrict on update cascade
);