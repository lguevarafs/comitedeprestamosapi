CREATE SEQUENCE seq_dominio START WITH 1 INCREMENT BY 1;

CREATE  TABLE dominio ( 
	dom_id               bigint DEFAULT nextval('seq_dominio'::regclass) NOT NULL  ,
	dom_agrupador            varchar(120) not null    ,
	dom_valor                varchar(200) not null   ,	
	dom_crea             timestamp DEFAULT now() NOT NULL  ,
	dom_modifica         timestamp DEFAULT now() NOT NULL  ,
	dom_activo           boolean DEFAULT true,   
	CONSTRAINT pk_dominio PRIMARY KEY ( dom_id )
 );
 
CREATE INDEX idx_dominio_dom_agrupador ON dominio (dom_agrupador);
CREATE UNIQUE INDEX idx_dominio_dom_agrupadorvalor ON dominio (dom_agrupador,dom_valor);

COMMENT ON TABLE dominio IS 'Tabla maestra de dominios: almacena listas de valores usados como referencia en el sistema (ej. estados, tipos).';
COMMENT ON COLUMN dominio.dom_id IS 'Código único que identifica el valor de dominio (clave primaria).';
COMMENT ON COLUMN dominio.dom_agrupador IS 'Código agrupa los valores asociados a grupos de valores en el dominio.';
COMMENT ON COLUMN dominio.dom_valor IS 'Contenido dominio.';
COMMENT ON COLUMN dominio.dom_crea IS 'Fecha en que se registró el valor.';
COMMENT ON COLUMN dominio.dom_modifica IS 'Fecha en que se registró la modificacion del valor.';
COMMENT ON COLUMN dominio.dom_activo IS 'El estdo de vida del registro.';



insert into dominio(dom_agrupador,dom_valor) values ('rol','Adminstrador');
insert into dominio(dom_agrupador,dom_valor) values ('rol','Supervisor');
insert into dominio(dom_agrupador,dom_valor) values ('rol','Usuario');
insert into dominio(dom_agrupador,dom_valor) values ('rol','Consulta');

 
insert into dominio(dom_agrupador,dom_valor) values ('dochumano','Cedula');
insert into dominio(dom_agrupador,dom_valor) values ('dochumano','Pasaporte');
insert into dominio(dom_agrupador,dom_valor) values ('dochumano','Carnet');
insert into dominio(dom_agrupador,dom_valor) values ('dochumano','Registro civil');
insert into dominio(dom_agrupador,dom_valor) values ('dochumano','Tarjeta de identidad');

insert into dominio(dom_agrupador,dom_valor) values ('docorganizacion','NIT');
insert into dominio(dom_agrupador,dom_valor) values ('docorganizacion','RUT');

insert into dominio(dom_agrupador,dom_valor) values ('tiposervicio','Proyecto');
insert into dominio(dom_agrupador,dom_valor) values ('tiposervicio','Proyecto hijo');

insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Acta');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Memorando');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Circular');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Resolución');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Oficio');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Carta formal');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Solicitud');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Certificado');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Contrato');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Convenio');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Manual técnico');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Informe de mantenimiento');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Especificación técnica');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Diagrama');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Plano');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Procedimiento operativo');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Informe técnico');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Informe ejecutivo');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Reporte de auditoría');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Evaluación de desempeño');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Estudio de factibilidad');
insert into dominio(dom_agrupador,dom_valor) values ('tipofichero','Otro');

insert into dominio(dom_agrupador,dom_valor) values ('accionfichero','Carga');
insert into dominio(dom_agrupador,dom_valor) values ('accionfichero','Actualiza');
insert into dominio(dom_agrupador,dom_valor) values ('accionfichero','Consulta');


insert into dominio(dom_agrupador,dom_valor) values ('flujoaprobacion','Cargado');
insert into dominio(dom_agrupador,dom_valor) values ('flujoaprobacion','Validado');
insert into dominio(dom_agrupador,dom_valor) values ('flujoaprobacion','Rechazo');


insert into dominio(dom_agrupador,dom_valor) values ('responsableSeguimientoMRA_OPIAC','MRA');
insert into dominio(dom_agrupador,dom_valor) values ('responsableSeguimientoMRA_OPIAC','PLANEACIÓN');
insert into dominio(dom_agrupador,dom_valor) values ('responsableSeguimientoMRA_OPIAC','TENURE FACILITY');
insert into dominio(dom_agrupador,dom_valor) values ('responsableSeguimientoMRA_OPIAC','Varios');
insert into dominio(dom_agrupador,dom_valor) values ('responsableSeguimientoMRA_OPIAC','MADRE TIERRA');


insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio del Interior');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Relaciones Exteriores');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Hacienda y Crédito Público');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Justicia y del Derecho');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Defensa Nacional');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Agricultura y Desarrollo Rural');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Salud y Protección Social');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Trabajo');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Minas y Energía');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Comercio, Industria y Turismo');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Educación Nacional');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Ambiente y Desarrollo Sostenible');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Vivienda, Ciudad y Territorio');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Tecnologías de la Información y las Comunicaciones');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Transporte');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Cultura');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Ciencia, Tecnología e Innovación');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio del Deporte');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Ministerio de Igualdad y Equidad');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Departamento Administrativo de la Presidencia de la República');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Departamento Nacional de Planeación');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Departamento Administrativo de la Función Pública');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Departamento Administrativo para la Prosperidad Social');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Dirección Nacional de Inteligencia');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Departamento Administrativo Nacional de Estadística ');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','SENA');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','IPSE');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','ESAP');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','ICBF');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','IGAC');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','UNP');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Migración Colombia');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','URT');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','UNGRD');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','ART');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','UBPD');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','UARIV');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','ADR');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','ANT');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','ANM');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','ANH');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','SINCHI');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Instituto Humboldt');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Defensoría del Pueblo');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Visión Amazonía');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','CDA');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Procuraduría General de la Nación');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Corpoamazonía');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','OPIAC');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Gobernación');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','MRA');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Varios');
insert into dominio(dom_agrupador,dom_valor) values ('EntidadCompetenteGeneral','Otros');

insert into dominio(dom_agrupador,dom_valor) values ('CoordinacionCompetenteOPIAC','Coordinación competente');
insert into dominio(dom_agrupador,dom_valor) values ('CoordinacionCompetenteOPIAC','Coordinación General');
insert into dominio(dom_agrupador,dom_valor) values ('CoordinacionCompetenteOPIAC','Coordinación General - Patricia');
insert into dominio(dom_agrupador,dom_valor) values ('CoordinacionCompetenteOPIAC','Economías propias');
insert into dominio(dom_agrupador,dom_valor) values ('CoordinacionCompetenteOPIAC','Coordinación de Educación');
insert into dominio(dom_agrupador,dom_valor) values ('CoordinacionCompetenteOPIAC','Coordinación de Mujer, Niñez y Familia');
insert into dominio(dom_agrupador,dom_valor) values ('CoordinacionCompetenteOPIAC','Coordinación de Derechos humanos y paz');
insert into dominio(dom_agrupador,dom_valor) values ('CoordinacionCompetenteOPIAC','Coordinación de salud y medicina tradicional');
insert into dominio(dom_agrupador,dom_valor) values ('CoordinacionCompetenteOPIAC','Coordinación de cultura, recreación y deportes');
insert into dominio(dom_agrupador,dom_valor) values ('CoordinacionCompetenteOPIAC','Coordinación de Territorio, Medio Ambiente y Cambio Climático');
insert into dominio(dom_agrupador,dom_valor) values ('CoordinacionCompetenteOPIAC','MRA');
insert into dominio(dom_agrupador,dom_valor) values ('CoordinacionCompetenteOPIAC','Secretaría general');
insert into dominio(dom_agrupador,dom_valor) values ('CoordinacionCompetenteOPIAC','SIG');
insert into dominio(dom_agrupador,dom_valor) values ('CoordinacionCompetenteOPIAC','Coordinación de juventud');

insert into dominio(dom_agrupador,dom_valor) values ('EstadoDelAcuerdoOPIAC','Sin información');  -- Morado
insert into dominio(dom_agrupador,dom_valor) values ('EstadoDelAcuerdoOPIAC','En Gestión');  -- Verde Claro
insert into dominio(dom_agrupador,dom_valor) values ('EstadoDelAcuerdoOPIAC','Pendiente'); -- Azul Claro
insert into dominio(dom_agrupador,dom_valor) values ('EstadoDelAcuerdoOPIAC','Incumplido'); -- Rojo
insert into dominio(dom_agrupador,dom_valor) values ('EstadoDelAcuerdoOPIAC','Cumplido Parcialmente'); -- Blanco
insert into dominio(dom_agrupador,dom_valor) values ('EstadoDelAcuerdoOPIAC','Cumplido'); --  Verde Fuerte
insert into dominio(dom_agrupador,dom_valor) values ('EstadoDelAcuerdoOPIAC','No aplica');   -- Blanco



insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Ambiental');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Minería');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','DDHH');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Posconflicto');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Gobierno Propio');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Territorio');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Sostenibilidad Financiera');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','PIACI-PI en estado Natural');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Comunicación');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Infraestructura ');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Cultura');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Educación');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Salud');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Niñez');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Sistemas de Conocimiento - Gobierno Propio');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Políticas Públicas Amazónicas');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Mujer');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Juventud');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Fortalecimiento MRA');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Justicia');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Transporte');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Agenda internacional');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Otros');
insert into dominio(dom_agrupador,dom_valor) values ('TemaOPIAC','Varios');


insert into dominio(dom_agrupador,dom_valor) values ('EsPertinenteActualmente','Si');
insert into dominio(dom_agrupador,dom_valor) values ('EsPertinenteActualmente','No');
insert into dominio(dom_agrupador,dom_valor) values ('EsPertinenteActualmente','No determinar');









CREATE SEQUENCE seq_persona START WITH 1 INCREMENT BY 1;

CREATE  TABLE persona ( 
	per_id               bigint DEFAULT nextval('seq_persona'::regclass) NOT NULL  ,
	per_nombres          varchar(120) not null    ,
	per_apellidos        varchar(200) not null   ,
	per_tipodocumento    bigint not null,
	per_numerodocumento  bigint not null,
	per_email            varchar(200) not null   ,
	per_foto             varchar(700),
	per_crea             timestamp DEFAULT now() NOT NULL  ,
	per_modifica         timestamp DEFAULT now() NOT NULL  ,
	per_activo           boolean DEFAULT true,   
	CONSTRAINT fk_persona_dominio_tipodoc FOREIGN KEY ( per_tipodocumento ) REFERENCES dominio( dom_id ),  
	CONSTRAINT pk_persona PRIMARY KEY ( per_id )
 );

CREATE UNIQUE INDEX idx_persona_tipodoc ON persona (per_tipodocumento,per_numerodocumento);
CREATE UNIQUE INDEX idx_persona_email ON persona (per_email);

-- Documentación de la tabla
COMMENT ON TABLE persona IS 'Tabla que almacena los datos personales de usuarios o individuos registrados en el sistema. Incluye información básica como nombres, apellidos, documento de identidad y correo electrónico.';

-- Documentación de cada columna
COMMENT ON COLUMN persona.per_id IS 'Identificador único de la persona (autoincremental, generado por secuencia).';
COMMENT ON COLUMN persona.per_nombres IS 'Nombres completos de la persona.';
COMMENT ON COLUMN persona.per_apellidos IS 'Apellidos completos de la persona.';
COMMENT ON COLUMN persona.per_tipodocumento IS 'Tipo de documento, referenciado desde la tabla dominio.';
COMMENT ON COLUMN persona.per_numerodocumento IS 'Número del documento de identidad.';
COMMENT ON COLUMN persona.per_email IS 'Correo electrónico de contacto, único en el sistema.';
COMMENT ON COLUMN persona.per_crea IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN persona.per_modifica IS 'Fecha y hora de última modificación del registro.';
COMMENT ON COLUMN persona.per_activo IS 'Indica si la persona está activa (TRUE) o inactiva (FALSE).';



CREATE SEQUENCE seq_opciones START WITH 1 INCREMENT BY 1;

CREATE  TABLE opciones ( 
	ops_id               bigint DEFAULT nextval('seq_opciones'::regclass) NOT NULL  ,
	ops_id_padre         bigint DEFAULT 0 not null    ,
	ops_titulo           varchar(200) not null   ,
	ops_ruta             varchar(200) not null   ,
	ops_crea             timestamp DEFAULT now() NOT NULL  ,
	ops_modifica         timestamp DEFAULT now() NOT NULL  ,
	ops_activo           boolean DEFAULT true,   	
	CONSTRAINT pk_opciones PRIMARY KEY ( ops_id )
 );
 
CREATE UNIQUE INDEX idx_opciones_ruta ON opciones (ops_ruta);


-- Documentación de la tabla
COMMENT ON TABLE opciones IS 'Tabla que almacena las opciones o menús del sistema, permitiendo jerarquía entre opciones (padre-hijo) para estructurar menús de navegación.';

-- Documentación de cada columna
COMMENT ON COLUMN opciones.ops_id IS 'Identificador único de la opción (autoincremental mediante secuencia).';
COMMENT ON COLUMN opciones.ops_id_padre IS 'Identificador de la opción padre para construir jerarquías. Si es 0, la opción es raíz.';
COMMENT ON COLUMN opciones.ops_titulo IS 'Título o nombre de la opción que se mostrará en la interfaz.';
COMMENT ON COLUMN opciones.ops_ruta IS 'Ruta o URL asociada a la opción dentro del sistema.';
COMMENT ON COLUMN opciones.ops_crea IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN opciones.ops_modifica IS 'Fecha y hora de última modificación del registro.';
COMMENT ON COLUMN opciones.ops_activo IS 'Estado de la opción: TRUE (activa) o FALSE (inactiva).';



CREATE SEQUENCE seq_seguridadpersona START WITH 1 INCREMENT BY 1;

CREATE  TABLE seguridadpersona ( 
	seg_id               bigint DEFAULT nextval('seq_seguridadpersona'::regclass) NOT NULL  ,
	seg_id_persona       bigint not null,	
	seg_password         varchar(200) not null   ,
	seg_crea             timestamp DEFAULT now() NOT NULL  ,
	seg_modifica         timestamp DEFAULT now() NOT NULL  ,
	seg_activo           boolean DEFAULT true,   
	CONSTRAINT fk_seguridadpersona_persona_dominio FOREIGN KEY ( seg_id_persona ) REFERENCES persona( per_id ),  
	CONSTRAINT pk_seguridadpersona PRIMARY KEY ( seg_id )
 );

CREATE INDEX idx_seguridadpersona_activo ON seguridadpersona (seg_id_persona,seg_activo);


CREATE SEQUENCE seq_personarol START WITH 1 INCREMENT BY 1;

CREATE  TABLE personarol ( 
	prl_id               bigint DEFAULT nextval('seq_personarol'::regclass) NOT NULL  ,
	prl_id_per           bigint not null,
	prl_id_rol           bigint not null,
	per_crea             timestamp DEFAULT now() NOT NULL  ,
	per_modifica         timestamp DEFAULT now() NOT NULL  ,
	per_activo           boolean DEFAULT true,   
	CONSTRAINT fk_personarol_dominio_rol FOREIGN KEY ( prl_id_rol ) REFERENCES dominio( dom_id ),  
	CONSTRAINT fk_personarol_persona FOREIGN KEY ( prl_id_per ) REFERENCES persona( per_id ),  
	CONSTRAINT pk_personarol PRIMARY KEY ( prl_id )
 );

-- DROP INDEX IF EXISTS idx_personarol_per_rol;
CREATE UNIQUE INDEX idx_personarol_per_rol
ON personarol (prl_id_per, prl_id_rol)
WHERE per_activo = true;

-- Documentación de la tabla
COMMENT ON TABLE seguridadpersona IS 'Tabla que almacena las credenciales de seguridad asociadas a cada persona. Permite gestionar contraseñas y el estado activo/inactivo de las mismas.';

-- Documentación de cada columna
COMMENT ON COLUMN seguridadpersona.seg_id IS 'Identificador único de la credencial (autoincremental mediante secuencia).';
COMMENT ON COLUMN seguridadpersona.seg_id_persona IS 'Referencia a la persona asociada (FK hacia persona.per_id).';
COMMENT ON COLUMN seguridadpersona.seg_password IS 'Contraseña cifrada de la persona.';
COMMENT ON COLUMN seguridadpersona.seg_crea IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN seguridadpersona.seg_modifica IS 'Fecha y hora de última modificación del registro.';
COMMENT ON COLUMN seguridadpersona.seg_activo IS 'Estado de la credencial: TRUE (activa) o FALSE (inactiva).';



CREATE SEQUENCE seq_rolmenu START WITH 1 INCREMENT BY 1;

CREATE  TABLE rolmenu ( 
	rme_id               bigint DEFAULT nextval('seq_rolmenu'::regclass) NOT NULL  ,
	rme_id_men           bigint not null,
	rme_id_rol           bigint not null,
	rme_crea             timestamp DEFAULT now() NOT NULL  ,
	rme_modifica         timestamp DEFAULT now() NOT NULL  ,
	rme_activo           boolean DEFAULT true,   
	CONSTRAINT fk_rolmenu_dominio_rol FOREIGN KEY ( rme_id_rol ) REFERENCES dominio( dom_id ),  
	CONSTRAINT fk_rolmenu_menu FOREIGN KEY ( rme_id_men ) REFERENCES opciones( ops_id ),  
	CONSTRAINT pk_rolmenu PRIMARY KEY ( rme_id )
 );

CREATE UNIQUE INDEX idx_rolmenu_ops_rol ON rolmenu (rme_id_men,rme_id_rol)
WHERE rme_activo = true;



-- Documentación de la tabla
COMMENT ON TABLE rolmenu IS 'Tabla que gestiona la relación entre roles y menús del sistema. Determina qué opciones del sistema son accesibles para cada rol.';

-- Documentación de cada columna
COMMENT ON COLUMN rolmenu.rme_id IS 'Identificador único de la relación rol-menú (autoincremental).';
COMMENT ON COLUMN rolmenu.rme_id_men IS 'Identificador del menú (FK hacia opciones.ops_id).';
COMMENT ON COLUMN rolmenu.rme_id_rol IS 'Identificador del rol (FK hacia dominio.dom_id).';
COMMENT ON COLUMN rolmenu.rme_crea IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN rolmenu.rme_modifica IS 'Fecha y hora de última modificación del registro.';
COMMENT ON COLUMN rolmenu.rme_activo IS 'Estado de la relación: TRUE (activa) o FALSE (inactiva).';


CREATE SEQUENCE seq_divipola START WITH 1 INCREMENT BY 1;


CREATE  TABLE divipola ( 
	dvp_id                      bigint DEFAULT nextval('seq_divipola'::regclass) NOT NULL  ,
	dvp_codigo_departamento     varchar(5) not null,
	dvp_nombre_departamento     varchar(500) not null,
    dvp_codigo_municipio        varchar(20) not null,
	dvp_nombre_municipio        varchar(500) not null,
    dvp_tipo                    varchar(500) not null,
	dvp_longitud                double precision not null,
	dvp_latitud                 double precision not null,
    CONSTRAINT pk_divipola PRIMARY KEY ( dvp_id )
);

CREATE INDEX idx_divipola_coddep ON divipola (dvp_codigo_departamento);
CREATE INDEX idx_divipola_dep ON divipola (dvp_nombre_departamento);
CREATE INDEX idx_divipola_codmun ON divipola (dvp_codigo_municipio);
CREATE INDEX idx_divipola_mun ON divipola (dvp_nombre_municipio);

-- Documentación de la tabla
COMMENT ON TABLE divipola IS 'Tabla que almacena los datos del DANE.';

-- Documentación de cada columna
COMMENT ON COLUMN divipola.dvp_id IS 'Identificador único del divipola (autoincremental).';
COMMENT ON COLUMN divipola.dvp_codigo_departamento IS 'Identificador del codigo departamento.';
COMMENT ON COLUMN divipola.dvp_nombre_departamento IS 'Nombre del departamento.';
COMMENT ON COLUMN divipola.dvp_codigo_municipio IS 'Identificador del codigo municipio.';
COMMENT ON COLUMN divipola.dvp_nombre_municipio IS 'Nombre municipio.';
COMMENT ON COLUMN divipola.dvp_tipo IS 'Tipo demunicipio.';
COMMENT ON COLUMN divipola.dvp_longitud IS 'Longitud.';
COMMENT ON COLUMN divipola.dvp_latitud IS 'Latitud.';


INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05001','MEDELLÍN','Municipio',-75.581775,6.246631);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05002','ABEJORRAL','Municipio',-75.428739,5.789315);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05004','ABRIAQUÍ','Municipio',-76.064304,6.632282);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05021','ALEJANDRÍA','Municipio',-75.141346,6.376061);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05030','AMAGÁ','Municipio',-75.702188,6.038708);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05031','AMALFI','Municipio',-75.077501,6.909655);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05034','ANDES','Municipio',-75.878828,5.657194);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05036','ANGELÓPOLIS','Municipio',-75.711389,6.109719);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05038','ANGOSTURA','Municipio',-75.335116,6.885175);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05040','ANORÍ','Municipio',-75.148355,7.074703);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05042','SANTA FÉ DE ANTIOQUIA','Municipio',-75.826648,6.556484);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05044','ANZÁ','Municipio',-75.854442,6.302641);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05045','APARTADÓ','Municipio',-76.625279,7.882968);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05051','ARBOLETES','Municipio',-76.426708,8.849317);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05055','ARGELIA','Municipio',-75.14107,5.731474);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05059','ARMENIA','Municipio',-75.786647,6.155667);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05079','BARBOSA','Municipio',-75.331627,6.439195);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05086','BELMIRA','Municipio',-75.667779,6.606319);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05088','BELLO','Municipio',-75.555245,6.333587);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05091','BETANIA','Municipio',-75.97679,5.74615);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05093','BETULIA','Municipio',-75.984452,6.115208);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05101','CIUDAD BOLÍVAR','Municipio',-76.021509,5.850273);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05107','BRICEÑO','Municipio',-75.55036,7.112803);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05113','BURITICÁ','Municipio',-75.907,6.720759);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05120','CÁCERES','Municipio',-75.35205,7.578366);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05125','CAICEDO','Municipio',-75.98293,6.405607);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05129','CALDAS','Municipio',-75.633673,6.091077);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05134','CAMPAMENTO','Municipio',-75.298091,6.979771);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05138','CAÑASGORDAS','Municipio',-76.028228,6.753859);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05142','CARACOLÍ','Municipio',-74.757421,6.409829);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05145','CARAMANTA','Municipio',-75.643868,5.54853);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05147','CAREPA','Municipio',-76.652652,7.755148);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05148','EL CARMEN DE VIBORAL','Municipio',-75.333901,6.082885);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05150','CAROLINA','Municipio',-75.283192,6.725995);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05154','CAUCASIA','Municipio',-75.197996,7.977278);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05172','CHIGORODÓ','Municipio',-76.681531,7.666147);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05190','CISNEROS','Municipio',-75.087047,6.537829);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05197','COCORNÁ','Municipio',-75.185483,6.058295);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05206','CONCEPCIÓN','Municipio',-75.257587,6.394348);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05209','CONCORDIA','Municipio',-75.908448,6.045738);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05212','COPACABANA','Municipio',-75.509384,6.348557);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05234','DABEIBA','Municipio',-76.261614,6.998112);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05237','DONMATÍAS','Municipio',-75.39263,6.485603);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05240','EBÉJICO','Municipio',-75.766413,6.325615);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05250','EL BAGRE','Municipio',-74.799097,7.5975);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05264','ENTRERRÍOS','Municipio',-75.517685,6.566273);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05266','ENVIGADO','Municipio',-75.582192,6.166695);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05282','FREDONIA','Municipio',-75.675072,5.928039);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05284','FRONTINO','Municipio',-76.130765,6.776066);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05306','GIRALDO','Municipio',-75.952158,6.680808);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05308','GIRARDOTA','Municipio',-75.444238,6.379472);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05310','GÓMEZ PLATA','Municipio',-75.220018,6.683269);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05313','GRANADA','Municipio',-75.184446,6.142892);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05315','GUADALUPE','Municipio',-75.239862,6.815069);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05318','GUARNE','Municipio',-75.441612,6.27787);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05321','GUATAPÉ','Municipio',-75.160041,6.232461);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05347','HELICONIA','Municipio',-75.734322,6.206757);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05353','HISPANIA','Municipio',-75.906587,5.799461);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05360','ITAGÜÍ','Municipio',-75.612056,6.175079);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05361','ITUANGO','Municipio',-75.764673,7.171629);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05364','JARDÍN','Municipio',-75.818982,5.597542);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05368','JERICÓ','Municipio',-75.785499,5.789748);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05376','LA CEJA','Municipio',-75.429433,6.028062);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05380','LA ESTRELLA','Municipio',-75.637708,6.145238);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05390','LA PINTADA','Municipio',-75.60781,5.743808);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05400','LA UNIÓN','Municipio',-75.360874,5.973845);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05411','LIBORINA','Municipio',-75.812838,6.677316);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05425','MACEO','Municipio',-74.78716,6.552116);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05440','MARINILLA','Municipio',-75.339345,6.173995);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05467','MONTEBELLO','Municipio',-75.523455,5.946313);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05475','MURINDÓ','Municipio',-76.817485,6.97771);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05480','MUTATÁ','Municipio',-76.435875,7.242875);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05483','NARIÑO','Municipio',-75.176262,5.610777);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05490','NECOCLÍ','Municipio',-76.787271,8.434526);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05495','NECHÍ','Municipio',-74.77647,8.094129);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05501','OLAYA','Municipio',-75.811773,6.626492);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05541','PEÑOL','Municipio',-75.242693,6.219349);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05543','PEQUE','Municipio',-75.910357,7.021029);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05576','PUEBLORRICO','Municipio',-75.839903,5.79158);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05579','PUERTO BERRÍO','Municipio',-74.410016,6.487028);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05585','PUERTO NARE','Municipio',-74.583012,6.186025);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05591','PUERTO TRIUNFO','Municipio',-74.64119,5.871318);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05604','REMEDIOS','Municipio',-74.698135,7.029424);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05607','RETIRO','Municipio',-75.501301,6.062454);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05615','RIONEGRO','Municipio',-75.377316,6.147148);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05628','SABANALARGA','Municipio',-75.816645,6.850028);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05631','SABANETA','Municipio',-75.615479,6.149903);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05642','SALGAR','Municipio',-75.976807,5.964198);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05647','SAN ANDRÉS DE CUERQUÍA','Municipio',-75.674564,6.916676);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05649','SAN CARLOS','Municipio',-74.988097,6.187746);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05652','SAN FRANCISCO','Municipio',-75.101562,5.963476);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05656','SAN JERÓNIMO','Municipio',-75.726975,6.44809);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05658','SAN JOSÉ DE LA MONTAÑA','Municipio',-75.683352,6.85009);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05659','SAN JUAN DE URABÁ','Municipio',-76.52857,8.758964);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05660','SAN LUIS','Municipio',-74.993619,6.043017);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05664','SAN PEDRO DE LOS MILAGROS','Municipio',-75.556743,6.46012);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05665','SAN PEDRO DE URABÁ','Municipio',-76.380567,8.276884);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05667','SAN RAFAEL','Municipio',-75.02849,6.293759);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05670','SAN ROQUE','Municipio',-75.019109,6.485939);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05674','SAN VICENTE FERRER','Municipio',-75.332616,6.282164);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05679','SANTA BÁRBARA','Municipio',-75.567351,5.875527);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05686','SANTA ROSA DE OSOS','Municipio',-75.460723,6.643366);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05690','SANTO DOMINGO','Municipio',-75.164903,6.473032);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05697','EL SANTUARIO','Municipio',-75.265465,6.136871);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05736','SEGOVIA','Municipio',-74.701596,7.079648);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05756','SONSÓN','Municipio',-75.309596,5.714851);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05761','SOPETRÁN','Municipio',-75.747378,6.500745);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05789','TÁMESIS','Municipio',-75.714429,5.664645);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05790','TARAZÁ','Municipio',-75.401407,7.580127);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05792','TARSO','Municipio',-75.822956,5.864542);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05809','TITIRIBÍ','Municipio',-75.791887,6.062391);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05819','TOLEDO','Municipio',-75.692281,7.010328);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05837','TURBO','Municipio',-76.728858,8.089929);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05842','URAMITA','Municipio',-76.173284,6.898393);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05847','URRAO','Municipio',-76.133951,6.317343);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05854','VALDIVIA','Municipio',-75.439274,7.1652);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05856','VALPARAÍSO','Municipio',-75.624452,5.614555);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05858','VEGACHÍ','Municipio',-74.798714,6.773525);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05861','VENECIA','Municipio',-75.735544,5.964693);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05873','VIGÍA DEL FUERTE','Municipio',-76.896004,6.588164);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05885','YALÍ','Municipio',-74.840059,6.676554);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05887','YARUMAL','Municipio',-75.418828,6.963832);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05890','YOLOMBÓ','Municipio',-75.013385,6.594511);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05893','YONDÓ','Municipio',-73.912445,7.00396);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('05','ANTIOQUIA','05895','ZARAGOZA','Municipio',-74.867075,7.488583);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08001','BARRANQUILLA','Municipio',-74.815546,10.977961);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08078','BARANOA','Municipio',-74.916077,10.79445);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08137','CAMPO DE LA CRUZ','Municipio',-74.880847,10.378291);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08141','CANDELARIA','Municipio',-74.879717,10.461903);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08296','GALAPA','Municipio',-74.870385,10.919033);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08372','JUAN DE ACOSTA','Municipio',-75.041032,10.83254);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08421','LURUACO','Municipio',-75.14199,10.610491);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08433','MALAMBO','Municipio',-74.776923,10.857086);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08436','MANATÍ','Municipio',-74.956867,10.449089);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08520','PALMAR DE VARELA','Municipio',-74.754765,10.738591);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08549','PIOJÓ','Municipio',-75.107592,10.749216);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08558','POLONUEVO','Municipio',-74.852981,10.777363);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08560','PONEDERA','Municipio',-74.753885,10.641779);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08573','PUERTO COLOMBIA','Municipio',-74.888627,11.015322);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08606','REPELÓN','Municipio',-75.125534,10.493357);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08634','SABANAGRANDE','Municipio',-74.759496,10.792453);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08638','SABANALARGA','Municipio',-74.921256,10.632091);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08675','SANTA LUCÍA','Municipio',-74.959204,10.324303);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08685','SANTO TOMÁS','Municipio',-74.757859,10.758735);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08758','SOLEDAD','Municipio',-74.786054,10.909921);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08770','SUAN','Municipio',-74.881687,10.335432);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08832','TUBARÁ','Municipio',-74.978704,10.873586);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('08','ATLÁNTICO','08849','USIACURÍ','Municipio',-74.976985,10.74298);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('11','BOGOTÁ, D.C.','11001','BOGOTÁ, D.C.','Municipio',-74.106992,4.649251);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13001','CARTAGENA DE INDIAS','Municipio',-75.496269,10.385126);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13006','ACHÍ','Municipio',-74.557676,8.570107);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13030','ALTOS DEL ROSARIO','Municipio',-74.164905,8.791865);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13042','ARENAL','Municipio',-73.941099,8.458865);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13052','ARJONA','Municipio',-75.344332,10.25666);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13062','ARROYOHONDO','Municipio',-75.019215,10.250075);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13074','BARRANCO DE LOBA','Municipio',-74.104391,8.947787);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13140','CALAMAR','Municipio',-74.916144,10.250431);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13160','CANTAGALLO','Municipio',-73.914605,7.378678);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13188','CICUCO','Municipio',-74.645981,9.274281);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13212','CÓRDOBA','Municipio',-74.827399,9.586942);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13222','CLEMENCIA','Municipio',-75.328469,10.567452);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13244','EL CARMEN DE BOLÍVAR','Municipio',-75.121178,9.718653);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13248','EL GUAMO','Municipio',-74.976084,10.030958);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13268','EL PEÑÓN','Municipio',-73.949274,8.988271);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13300','HATILLO DE LOBA','Municipio',-74.077912,8.956014);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13430','MAGANGUÉ','Municipio',-74.766742,9.263799);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13433','MAHATES','Municipio',-75.191643,10.233285);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13440','MARGARITA','Municipio',-74.285137,9.15784);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13442','MARÍA LA BAJA','Municipio',-75.300516,9.982402);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13458','MONTECRISTO','Municipio',-74.471176,8.297234);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13468','SANTA CRUZ DE MOMPOX','Municipio',-74.42818,9.244241);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13473','MORALES','Municipio',-73.868172,8.276558);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13490','NOROSÍ','Municipio',-74.038003,8.526259);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13549','PINILLOS','Municipio',-74.462279,8.914947);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13580','REGIDOR','Municipio',-73.821638,8.666258);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13600','RÍO VIEJO','Municipio',-73.840466,8.58795);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13620','SAN CRISTÓBAL','Municipio',-75.065076,10.392836);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13647','SAN ESTANISLAO','Municipio',-75.153101,10.398602);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13650','SAN FERNANDO','Municipio',-74.323811,9.214183);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13654','SAN JACINTO','Municipio',-75.12105,9.830275);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13655','SAN JACINTO DEL CAUCA','Municipio',-74.721156,8.25158);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13657','SAN JUAN NEPOMUCENO','Municipio',-75.081761,9.953751);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13667','SAN MARTÍN DE LOBA','Municipio',-74.039134,8.937485);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13670','SAN PABLO','Municipio',-73.924602,7.476747);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13673','SANTA CATALINA','Municipio',-75.287855,10.605294);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13683','SANTA ROSA','Municipio',-75.369824,10.444396);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13688','SANTA ROSA DEL SUR','Municipio',-74.052243,7.963938);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13744','SIMITÍ','Municipio',-73.947264,7.953916);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13760','SOPLAVIENTO','Municipio',-75.136404,10.38839);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13780','TALAIGUA NUEVO','Municipio',-74.567479,9.30403);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13810','TIQUISIO','Municipio',-74.262922,8.558666);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13836','TURBACO','Municipio',-75.427249,10.348316);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13838','TURBANÁ','Municipio',-75.44265,10.274585);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13873','VILLANUEVA','Municipio',-75.275613,10.444089);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('13','BOLÍVAR','13894','ZAMBRANO','Municipio',-74.817879,9.746306);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15001','TUNJA','Municipio',-73.355539,5.53988);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15022','ALMEIDA','Municipio',-73.378933,4.970857);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15047','AQUITANIA','Municipio',-72.88399,5.518602);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15051','ARCABUCO','Municipio',-73.437503,5.755673);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15087','BELÉN','Municipio',-72.911641,5.98923);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15090','BERBEO','Municipio',-73.12721,5.227451);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15092','BETÉITIVA','Municipio',-72.809014,5.909978);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15097','BOAVITA','Municipio',-72.584905,6.330703);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15104','BOYACÁ','Municipio',-73.361945,5.454578);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15106','BRICEÑO','Municipio',-73.92326,5.690879);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15109','BUENAVISTA','Municipio',-73.94217,5.512594);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15114','BUSBANZÁ','Municipio',-72.884158,5.831393);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15131','CALDAS','Municipio',-73.865553,5.55458);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15135','CAMPOHERMOSO','Municipio',-73.104173,5.031676);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15162','CERINZA','Municipio',-72.947918,5.955939);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15172','CHINAVITA','Municipio',-73.368476,5.167486);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15176','CHIQUINQUIRÁ','Municipio',-73.818745,5.61379);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15180','CHISCAS','Municipio',-72.500957,6.553136);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15183','CHITA','Municipio',-72.471892,6.187083);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15185','CHITARAQUE','Municipio',-73.4471,6.027425);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15187','CHIVATÁ','Municipio',-73.282529,5.558949);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15189','CIÉNEGA','Municipio',-73.296049,5.408694);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15204','CÓMBITA','Municipio',-73.323957,5.634545);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15212','COPER','Municipio',-74.045636,5.475074);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15215','CORRALES','Municipio',-72.844795,5.828064);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15218','COVARACHÍA','Municipio',-72.738978,6.500177);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15223','CUBARÁ','Municipio',-72.107939,6.997275);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15224','CUCAITA','Municipio',-73.454338,5.544452);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15226','CUÍTIVA','Municipio',-72.965923,5.580367);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15232','CHÍQUIZA','Municipio',-73.449463,5.639834);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15236','CHIVOR','Municipio',-73.368398,4.888173);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15238','DUITAMA','Municipio',-73.03063,5.822964);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15244','EL COCUY','Municipio',-72.444537,6.407738);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15248','EL ESPINO','Municipio',-72.497007,6.483027);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15272','FIRAVITOBA','Municipio',-72.993392,5.668885);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15276','FLORESTA','Municipio',-72.918111,5.859519);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15293','GACHANTIVÁ','Municipio',-73.549092,5.751891);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15296','GÁMEZA','Municipio',-72.80553,5.802333);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15299','GARAGOA','Municipio',-73.364413,5.083234);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15317','GUACAMAYAS','Municipio',-72.500812,6.459667);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15322','GUATEQUE','Municipio',-73.471207,5.007321);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15325','GUAYATÁ','Municipio',-73.489698,4.967122);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15332','GÜICÁN DE LA SIERRA','Municipio',-72.411763,6.462864);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15362','IZA','Municipio',-72.979559,5.611577);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15367','JENESANO','Municipio',-73.363738,5.385813);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15368','JERICÓ','Municipio',-72.571122,6.145735);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15377','LABRANZAGRANDE','Municipio',-72.57777,5.562687);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15380','LA CAPILLA','Municipio',-73.444347,5.095687);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15401','LA VICTORIA','Municipio',-74.234393,5.523792);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15403','LA UVITA','Municipio',-72.559982,6.31616);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15407','VILLA DE LEYVA','Municipio',-73.524948,5.632455);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15425','MACANAL','Municipio',-73.319593,4.972464);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15442','MARIPÍ','Municipio',-74.00405,5.550091);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15455','MIRAFLORES','Municipio',-73.14563,5.196515);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15464','MONGUA','Municipio',-72.79809,5.754242);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15466','MONGUÍ','Municipio',-72.849292,5.723486);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15469','MONIQUIRÁ','Municipio',-73.573374,5.876331);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15476','MOTAVITA','Municipio',-73.367841,5.5777);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15480','MUZO','Municipio',-74.10269,5.532758);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15491','NOBSA','Municipio',-72.937042,5.768046);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15494','NUEVO COLÓN','Municipio',-73.456759,5.355317);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15500','OICATÁ','Municipio',-73.308399,5.595235);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15507','OTANCHE','Municipio',-74.180965,5.657536);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15511','PACHAVITA','Municipio',-73.396953,5.140065);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15514','PÁEZ','Municipio',-73.052737,5.097319);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15516','PAIPA','Municipio',-73.11782,5.779894);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15518','PAJARITO','Municipio',-72.703231,5.293783);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15522','PANQUEBA','Municipio',-72.459424,6.443416);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15531','PAUNA','Municipio',-73.978449,5.656323);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15533','PAYA','Municipio',-72.423775,5.625699);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15537','PAZ DE RÍO','Municipio',-72.749137,5.987645);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15542','PESCA','Municipio',-73.050872,5.558808);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15550','PISBA','Municipio',-72.486023,5.72141);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15572','PUERTO BOYACÁ','Municipio',-74.587782,5.976646);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15580','QUÍPAMA','Municipio',-74.180033,5.52055);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15599','RAMIRIQUÍ','Municipio',-73.334839,5.400303);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15600','RÁQUIRA','Municipio',-73.632543,5.539136);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15621','RONDÓN','Municipio',-73.208474,5.357378);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15632','SABOYÁ','Municipio',-73.764456,5.697756);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15638','SÁCHICA','Municipio',-73.542539,5.584305);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15646','SAMACÁ','Municipio',-73.485589,5.492161);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15660','SAN EDUARDO','Municipio',-73.077747,5.22401);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15664','SAN JOSÉ DE PARE','Municipio',-73.545397,6.018924);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15667','SAN LUIS DE GACENO','Municipio',-73.168076,4.81976);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15673','SAN MATEO','Municipio',-72.555264,6.401683);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15676','SAN MIGUEL DE SEMA','Municipio',-73.722009,5.518083);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15681','SAN PABLO DE BORBUR','Municipio',-74.069963,5.650743);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15686','SANTANA','Municipio',-73.481639,6.056866);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15690','SANTA MARÍA','Municipio',-73.263518,4.857193);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15693','SANTA ROSA DE VITERBO','Municipio',-72.982461,5.874547);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15696','SANTA SOFÍA','Municipio',-73.602707,5.713269);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15720','SATIVANORTE','Municipio',-72.708458,6.131132);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15723','SATIVASUR','Municipio',-72.712435,6.093183);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15740','SIACHOQUE','Municipio',-73.24466,5.511811);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15753','SOATÁ','Municipio',-72.684051,6.331945);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15755','SOCOTÁ','Municipio',-72.636653,6.041162);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15757','SOCHA','Municipio',-72.691963,5.996717);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15759','SOGAMOSO','Municipio',-72.924355,5.723976);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15761','SOMONDOCO','Municipio',-73.433393,4.985726);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15762','SORA','Municipio',-73.450153,5.56684);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15763','SOTAQUIRÁ','Municipio',-73.246585,5.764986);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15764','SORACÁ','Municipio',-73.332804,5.500898);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15774','SUSACÓN','Municipio',-72.690289,6.230332);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15776','SUTAMARCHÁN','Municipio',-73.620536,5.619781);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15778','SUTATENZA','Municipio',-73.452317,5.022989);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15790','TASCO','Municipio',-72.781011,5.909821);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15798','TENZA','Municipio',-73.421176,5.076781);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15804','TIBANÁ','Municipio',-73.396457,5.317251);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15806','TIBASOSA','Municipio',-72.999449,5.74723);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15808','TINJACÁ','Municipio',-73.646847,5.579713);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15810','TIPACOQUE','Municipio',-72.691729,6.419203);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15814','TOCA','Municipio',-73.184794,5.566464);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15816','TOGÜÍ','Municipio',-73.513655,5.937438);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15820','TÓPAGA','Municipio',-72.832245,5.768201);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15822','TOTA','Municipio',-72.985898,5.560497);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15832','TUNUNGUÁ','Municipio',-73.933155,5.730582);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15835','TURMEQUÉ','Municipio',-73.491825,5.323261);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15837','TUTA','Municipio',-73.230285,5.689082);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15839','TUTAZÁ','Municipio',-72.856035,6.032608);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15842','ÚMBITA','Municipio',-73.456917,5.221176);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15861','VENTAQUEMADA','Municipio',-73.522368,5.368739);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15879','VIRACACHÁ','Municipio',-73.296894,5.436833);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('15','BOYACÁ','15897','ZETAQUIRA','Municipio',-73.17098,5.283443);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17001','MANIZALES','Municipio',-75.491025,5.057657);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17013','AGUADAS','Municipio',-75.45487,5.610244);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17042','ANSERMA','Municipio',-75.784343,5.236471);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17050','ARANZAZU','Municipio',-75.49129,5.271195);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17088','BELALCÁZAR','Municipio',-75.811918,4.993785);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17174','CHINCHINÁ','Municipio',-75.607529,4.985227);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17272','FILADELFIA','Municipio',-75.562474,5.297091);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17380','LA DORADA','Municipio',-74.668819,5.460834);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17388','LA MERCED','Municipio',-75.546486,5.39647);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17433','MANZANARES','Municipio',-75.152829,5.255699);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17442','MARMATO','Municipio',-75.600049,5.47422);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17444','MARQUETALIA','Municipio',-75.053097,5.297525);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17446','MARULANDA','Municipio',-75.259721,5.284304);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17486','NEIRA','Municipio',-75.520006,5.166895);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17495','NORCASIA','Municipio',-74.889543,5.574796);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17513','PÁCORA','Municipio',-75.459621,5.527172);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17524','PALESTINA','Municipio',-75.624577,5.017879);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17541','PENSILVANIA','Municipio',-75.160299,5.383281);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17614','RIOSUCIO','Municipio',-75.702104,5.423673);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17616','RISARALDA','Municipio',-75.76722,5.164509);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17653','SALAMINA','Municipio',-75.487223,5.403025);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17662','SAMANÁ','Municipio',-74.992263,5.41308);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17665','SAN JOSÉ','Municipio',-75.792063,5.08231);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17777','SUPÍA','Municipio',-75.64966,5.446843);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17867','VICTORIA','Municipio',-74.911239,5.317437);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17873','VILLAMARÍA','Municipio',-75.502487,5.038925);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('17','CALDAS','17877','VITERBO','Municipio',-75.87061,5.062664);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('18','CAQUETÁ','18001','FLORENCIA','Municipio',-75.609831,1.618196);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('18','CAQUETÁ','18029','ALBANIA','Municipio',-75.878375,1.328526);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('18','CAQUETÁ','18094','BELÉN DE LOS ANDAQUÍES','Municipio',-75.872405,1.415812);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('18','CAQUETÁ','18150','CARTAGENA DEL CHAIRÁ','Municipio',-74.847867,1.332371);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('18','CAQUETÁ','18205','CURILLO','Municipio',-75.919205,1.033473);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('18','CAQUETÁ','18247','EL DONCELLO','Municipio',-75.283631,1.679951);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('18','CAQUETÁ','18256','EL PAUJÍL','Municipio',-75.326093,1.570226);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('18','CAQUETÁ','18410','LA MONTAÑITA','Municipio',-75.436408,1.479173);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('18','CAQUETÁ','18460','MILÁN','Municipio',-75.506926,1.29021);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('18','CAQUETÁ','18479','MORELIA','Municipio',-75.724146,1.486611);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('18','CAQUETÁ','18592','PUERTO RICO','Municipio',-75.157604,1.909063);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('18','CAQUETÁ','18610','SAN JOSÉ DEL FRAGUA','Municipio',-75.973796,1.330266);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('18','CAQUETÁ','18753','SAN VICENTE DEL CAGUÁN','Municipio',-74.767894,2.119413);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('18','CAQUETÁ','18756','SOLANO','Municipio',-75.253702,0.699077);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('18','CAQUETÁ','18785','SOLITA','Municipio',-75.619902,0.87654);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('18','CAQUETÁ','18860','VALPARAÍSO','Municipio',-75.70671,1.194619);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19001','POPAYÁN','Municipio',-76.599377,2.459641);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19022','ALMAGUER','Municipio',-76.85607,1.913429);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19050','ARGELIA','Municipio',-77.24905,2.257427);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19075','BALBOA','Municipio',-77.215773,2.040998);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19100','BOLÍVAR','Municipio',-76.966215,1.837538);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19110','BUENOS AIRES','Municipio',-76.642238,3.015382);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19130','CAJIBÍO','Municipio',-76.570682,2.623371);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19137','CALDONO','Municipio',-76.484319,2.798059);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19142','CALOTO','Municipio',-76.408941,3.034531);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19212','CORINTO','Municipio',-76.261866,3.173854);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19256','EL TAMBO','Municipio',-76.810911,2.451409);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19290','FLORENCIA','Municipio',-77.072547,1.682535);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19300','GUACHENÉ','Municipio',-76.392189,3.134153);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19318','GUAPI','Municipio',-77.88797,2.571337);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19355','INZÁ','Municipio',-76.063503,2.549183);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19364','JAMBALÓ','Municipio',-76.323877,2.777834);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19392','LA SIERRA','Municipio',-76.763278,2.179383);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19397','LA VEGA','Municipio',-76.778771,2.001803);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19418','LÓPEZ DE MICAY','Municipio',-77.247803,2.846788);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19450','MERCADERES','Municipio',-77.164319,1.789193);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19455','MIRANDA','Municipio',-76.228722,3.254651);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19473','MORALES','Municipio',-76.629106,2.754684);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19513','PADILLA','Municipio',-76.313265,3.220984);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19517','PÁEZ','Municipio',-75.970685,2.645724);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19532','PATÍA','Municipio',-76.981075,2.115875);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19533','PIAMONTE','Municipio',-76.327588,1.11754);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19548','PIENDAMÓ - TUNÍA','Municipio',-76.528615,2.64228);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19573','PUERTO TEJADA','Municipio',-76.417673,3.233254);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19585','PURACÉ','Municipio',-76.496698,2.341507);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19622','ROSAS','Municipio',-76.740336,2.260941);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19693','SAN SEBASTIÁN','Municipio',-76.769467,1.838451);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19698','SANTANDER DE QUILICHAO','Municipio',-76.485141,3.015008);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19701','SANTA ROSA','Municipio',-76.573252,1.700916);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19743','SILVIA','Municipio',-76.379753,2.611927);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19760','SOTARÁ - PAISPAMBA','Municipio',-76.613365,2.253156);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19780','SUÁREZ','Municipio',-76.69357,2.959785);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19785','SUCRE','Municipio',-76.926279,2.038237);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19807','TIMBÍO','Municipio',-76.684476,2.349686);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19809','TIMBIQUÍ','Municipio',-77.667541,2.777312);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19821','TORIBÍO','Municipio',-76.270284,2.953017);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19824','TOTORÓ','Municipio',-76.403628,2.510252);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('19','CAUCA','19845','VILLA RICA','Municipio',-76.458025,3.17762);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20001','VALLEDUPAR','Municipio',-73.259398,10.460472);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20011','AGUACHICA','Municipio',-73.614027,8.306811);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20013','AGUSTÍN CODAZZI','Municipio',-73.238389,10.040454);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20032','ASTREA','Municipio',-73.975842,9.498062);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20045','BECERRIL','Municipio',-73.278707,9.704404);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20060','BOSCONIA','Municipio',-73.888761,9.975098);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20175','CHIMICHAGUA','Municipio',-73.813278,9.25875);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20178','CHIRIGUANÁ','Municipio',-73.599913,9.361058);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20228','CURUMANÍ','Municipio',-73.540843,9.201716);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20238','EL COPEY','Municipio',-73.962703,10.149883);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20250','EL PASO','Municipio',-73.742012,9.668461);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20295','GAMARRA','Municipio',-73.737558,8.324793);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20310','GONZÁLEZ','Municipio',-73.38004,8.389604);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20383','LA GLORIA','Municipio',-73.80321,8.619298);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20400','LA JAGUA DE IBIRICO','Municipio',-73.334143,9.563752);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20443','MANAURE BALCÓN DEL CESAR','Municipio',-73.029472,10.390776);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20517','PAILITAS','Municipio',-73.625825,8.959399);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20550','PELAYA','Municipio',-73.666735,8.689451);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20570','PUEBLO BELLO','Municipio',-73.586211,10.417321);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20614','RÍO DE ORO','Municipio',-73.386393,8.292292);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20621','LA PAZ','Municipio',-73.171365,10.387552);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20710','SAN ALBERTO','Municipio',-73.393889,7.76111);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20750','SAN DIEGO','Municipio',-73.181208,10.333039);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20770','SAN MARTÍN','Municipio',-73.510914,7.999855);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('20','CESAR','20787','TAMALAMEQUE','Municipio',-73.812172,8.861725);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23001','MONTERÍA','Municipio',-75.873096,8.759789);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23068','AYAPEL','Municipio',-75.146048,8.313838);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23079','BUENAVISTA','Municipio',-75.480897,8.221187);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23090','CANALETE','Municipio',-76.241476,8.786939);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23162','CERETÉ','Municipio',-75.796093,8.888532);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23168','CHIMÁ','Municipio',-75.626886,9.149698);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23182','CHINÚ','Municipio',-75.399633,9.105473);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23189','CIÉNAGA DE ORO','Municipio',-75.620807,8.875794);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23300','COTORRA','Municipio',-75.799216,9.037163);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23350','LA APARTADA','Municipio',-75.336031,8.050125);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23417','LORICA','Municipio',-75.816084,9.240789);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23419','LOS CÓRDOBAS','Municipio',-76.35518,8.892098);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23464','MOMIL','Municipio',-75.67796,9.240707);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23466','MONTELÍBANO','Municipio',-75.416818,7.973777);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23500','MOÑITOS','Municipio',-76.1291,9.245223);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23555','PLANETA RICA','Municipio',-75.583241,8.4082);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23570','PUEBLO NUEVO','Municipio',-75.508035,8.504099);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23574','PUERTO ESCONDIDO','Municipio',-76.260411,9.005372);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23580','PUERTO LIBERTADOR','Municipio',-75.671761,7.888859);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23586','PURÍSIMA DE LA CONCEPCIÓN','Municipio',-75.724987,9.239295);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23660','SAHAGÚN','Municipio',-75.445834,8.943048);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23670','SAN ANDRÉS DE SOTAVENTO','Municipio',-75.50879,9.145448);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23672','SAN ANTERO','Municipio',-75.76112,9.376434);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23675','SAN BERNARDO DEL VIENTO','Municipio',-75.955107,9.35247);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23678','SAN CARLOS','Municipio',-75.698799,8.799282);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23682','SAN JOSÉ DE URÉ','Municipio',-75.533476,7.787303);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23686','SAN PELAYO','Municipio',-75.835615,8.958436);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23807','TIERRALTA','Municipio',-76.059797,8.170612);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23815','TUCHÍN','Municipio',-75.553962,9.186625);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('23','CÓRDOBA','23855','VALENCIA','Municipio',-76.150756,8.255016);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25001','AGUA DE DIOS','Municipio',-74.669221,4.375309);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25019','ALBÁN','Municipio',-74.438261,4.878022);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25035','ANAPOIMA','Municipio',-74.528676,4.562737);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25040','ANOLAIMA','Municipio',-74.46384,4.7617);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25053','ARBELÁEZ','Municipio',-74.414901,4.272534);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25086','BELTRÁN','Municipio',-74.741666,4.802832);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25095','BITUIMA','Municipio',-74.539609,4.872171);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25099','BOJACÁ','Municipio',-74.344594,4.737205);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25120','CABRERA','Municipio',-74.484549,3.985164);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25123','CACHIPAY','Municipio',-74.435711,4.730957);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25126','CAJICÁ','Municipio',-74.02298,4.920009);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25148','CAPARRAPÍ','Municipio',-74.491045,5.34758);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25151','CÁQUEZA','Municipio',-73.946473,4.404112);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25154','CARMEN DE CARUPA','Municipio',-73.901357,5.349119);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25168','CHAGUANÍ','Municipio',-74.593455,4.948916);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25175','CHÍA','Municipio',-74.05,4.866508);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25178','CHIPAQUE','Municipio',-74.044876,4.442671);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25181','CHOACHÍ','Municipio',-73.922894,4.527048);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25183','CHOCONTÁ','Municipio',-73.683533,5.145224);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25200','COGUA','Municipio',-73.978497,5.061842);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25214','COTA','Municipio',-74.102569,4.812564);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25224','CUCUNUBÁ','Municipio',-73.766113,5.249795);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25245','EL COLEGIO','Municipio',-74.442261,4.577951);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25258','EL PEÑÓN','Municipio',-74.290207,5.248747);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25260','EL ROSAL','Municipio',-74.263103,4.850589);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25269','FACATATIVÁ','Municipio',-74.350085,4.813353);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25279','FÓMEQUE','Municipio',-73.892523,4.485474);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25281','FOSCA','Municipio',-73.93902,4.339093);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25286','FUNZA','Municipio',-74.201528,4.710412);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25288','FÚQUENE','Municipio',-73.795855,5.403997);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25290','FUSAGASUGÁ','Municipio',-74.37543,4.336723);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25293','GACHALÁ','Municipio',-73.520161,4.693579);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25295','GACHANCIPÁ','Municipio',-73.873464,4.990947);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25297','GACHETÁ','Municipio',-73.636377,4.816411);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25299','GAMA','Municipio',-73.611037,4.763325);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25307','GIRARDOT','Municipio',-74.798201,4.313069);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25312','GRANADA','Municipio',-74.350766,4.519763);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25317','GUACHETÁ','Municipio',-73.686972,5.383378);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25320','GUADUAS','Municipio',-74.603402,5.072076);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25322','GUASCA','Municipio',-73.877143,4.866719);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25324','GUATAQUÍ','Municipio',-74.790058,4.517517);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25326','GUATAVITA','Municipio',-73.83293,4.935211);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25328','GUAYABAL DE SÍQUIMA','Municipio',-74.467437,4.877968);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25335','GUAYABETAL','Municipio',-73.815107,4.215306);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25339','GUTIÉRREZ','Municipio',-74.003042,4.254679);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25368','JERUSALÉN','Municipio',-74.695474,4.562273);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25372','JUNÍN','Municipio',-73.662961,4.79057);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25377','LA CALERA','Municipio',-73.968161,4.721104);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25386','LA MESA','Municipio',-74.461588,4.631028);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25394','LA PALMA','Municipio',-74.391022,5.358816);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25398','LA PEÑA','Municipio',-74.394105,5.198945);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25402','LA VEGA','Municipio',-74.336885,4.997768);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25407','LENGUAZAQUE','Municipio',-73.711512,5.306131);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25426','MACHETÁ','Municipio',-73.608226,5.08007);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25430','MADRID','Municipio',-74.265854,4.732791);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25436','MANTA','Municipio',-73.540444,5.009008);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25438','MEDINA','Municipio',-73.348449,4.506298);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25473','MOSQUERA','Municipio',-74.221154,4.70653);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25483','NARIÑO','Municipio',-74.824732,4.399837);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25486','NEMOCÓN','Municipio',-73.877888,5.068705);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25488','NILO','Municipio',-74.620009,4.305838);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25489','NIMAIMA','Municipio',-74.38604,5.125992);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25491','NOCAIMA','Municipio',-74.379093,5.069466);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25506','VENECIA','Municipio',-74.478301,4.089056);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25513','PACHO','Municipio',-74.156132,5.136907);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25518','PAIME','Municipio',-74.152213,5.370487);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25524','PANDI','Municipio',-74.486641,4.190393);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25530','PARATEBUENO','Municipio',-73.212825,4.374832);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25535','PASCA','Municipio',-74.302276,4.308979);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25572','PUERTO SALGAR','Municipio',-74.653695,5.465413);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25580','PULÍ','Municipio',-74.71438,4.682022);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25592','QUEBRADANEGRA','Municipio',-74.48014,5.118076);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25594','QUETAME','Municipio',-73.863214,4.329884);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25596','QUIPILE','Municipio',-74.533705,4.74481);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25599','APULO','Municipio',-74.593926,4.520304);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25612','RICAURTE','Municipio',-74.772861,4.282113);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25645','SAN ANTONIO DEL TEQUENDAMA','Municipio',-74.351443,4.616138);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25649','SAN BERNARDO','Municipio',-74.42296,4.179433);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25653','SAN CAYETANO','Municipio',-74.024754,5.332938);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25658','SAN FRANCISCO','Municipio',-74.289672,4.972917);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25662','SAN JUAN DE RIOSECO','Municipio',-74.621919,4.847575);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25718','SASAIMA','Municipio',-74.432628,4.962167);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25736','SESQUILÉ','Municipio',-73.796099,5.04476);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25740','SIBATÉ','Municipio',-74.257874,4.492625);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25743','SILVANIA','Municipio',-74.405534,4.381981);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25745','SIMIJACA','Municipio',-73.850703,5.505231);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25754','SOACHA','Municipio',-74.215463,4.579268);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25758','SOPÓ','Municipio',-73.943328,4.915395);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25769','SUBACHOQUE','Municipio',-74.172773,4.929118);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25772','SUESCA','Municipio',-73.798227,5.103495);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25777','SUPATÁ','Municipio',-74.235403,5.06162);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25779','SUSA','Municipio',-73.813938,5.455291);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25781','SUTATAUSA','Municipio',-73.853159,5.247482);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25785','TABIO','Municipio',-74.096461,4.916832);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25793','TAUSA','Municipio',-73.887813,5.196333);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25797','TENA','Municipio',-74.389193,4.655286);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25799','TENJO','Municipio',-74.143724,4.872014);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25805','TIBACUY','Municipio',-74.452662,4.348605);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25807','TIBIRITA','Municipio',-73.504514,5.052278);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25815','TOCAIMA','Municipio',-74.636296,4.459279);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25817','TOCANCIPÁ','Municipio',-73.91207,4.964641);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25823','TOPAIPÍ','Municipio',-74.300626,5.336224);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25839','UBALÁ','Municipio',-73.531489,4.74762);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25841','UBAQUE','Municipio',-73.933477,4.483788);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25843','VILLA DE SAN DIEGO DE UBATÉ','Municipio',-73.814367,5.307463);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25845','UNE','Municipio',-74.025183,4.40245);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25851','ÚTICA','Municipio',-74.483154,5.19055);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25862','VERGARA','Municipio',-74.346163,5.117258);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25867','VIANÍ','Municipio',-74.56132,4.875208);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25871','VILLAGÓMEZ','Municipio',-74.195145,5.273024);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25873','VILLAPINZÓN','Municipio',-73.595704,5.216393);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25875','VILLETA','Municipio',-74.469686,5.012754);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25878','VIOTÁ','Municipio',-74.523131,4.43935);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25885','YACOPÍ','Municipio',-74.33806,5.459272);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25898','ZIPACÓN','Municipio',-74.379566,4.759932);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('25','CUNDINAMARCA','25899','ZIPAQUIRÁ','Municipio',-73.994444,5.025477);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27001','QUIBDÓ','Municipio',-76.638144,5.682166);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27006','ACANDÍ','Municipio',-77.279951,8.512178);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27025','ALTO BAUDÓ','Municipio',-76.974373,5.516221);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27050','ATRATO','Municipio',-76.635674,5.531419);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27073','BAGADÓ','Municipio',-76.416063,5.409681);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27075','BAHÍA SOLANO','Municipio',-77.401359,6.222807);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27077','BAJO BAUDÓ','Municipio',-77.365717,4.954576);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27099','BOJAYÁ','Municipio',-76.886773,6.559708);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27135','EL CANTÓN DEL SAN PABLO','Municipio',-76.726844,5.335321);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27150','CARMEN DEL DARIÉN','Municipio',-76.970798,7.158294);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27160','CÉRTEGUI','Municipio',-76.607619,5.371373);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27205','CONDOTO','Municipio',-76.650683,5.091003);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27245','EL CARMEN DE ATRATO','Municipio',-76.142112,5.899789);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27250','EL LITORAL DEL SAN JUAN','Municipio',-77.363702,4.259564);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27361','ISTMINA','Municipio',-76.68518,5.153946);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27372','JURADÓ','Municipio',-77.762751,7.103619);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27413','LLORÓ','Municipio',-76.545147,5.49789);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27425','MEDIO ATRATO','Municipio',-76.783042,5.994935);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27430','MEDIO BAUDÓ','Municipio',-76.950891,5.192471);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27450','MEDIO SAN JUAN','Municipio',-76.694409,5.098291);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27491','NÓVITA','Municipio',-76.609467,4.956063);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27493','NUEVO BELÉN DE BAJIRÁ','Municipio',-76.71727,7.3719);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27495','NUQUÍ','Municipio',-77.265507,5.709812);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27580','RÍO IRÓ','Municipio',-76.472925,5.1863);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27600','RÍO QUITO','Municipio',-76.740684,5.483667);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27615','RIOSUCIO','Municipio',-77.113156,7.436704);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27660','SAN JOSÉ DEL PALMAR','Municipio',-76.234227,4.896954);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27745','SIPÍ','Municipio',-76.643453,4.65262);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27787','TADÓ','Municipio',-76.558571,5.264873);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27800','UNGUÍA','Municipio',-77.092538,8.04406);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('27','CHOCÓ','27810','UNIÓN PANAMERICANA','Municipio',-76.630143,5.281108);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41001','NEIVA','Municipio',-75.277327,2.935432);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41006','ACEVEDO','Municipio',-75.888706,1.805173);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41013','AGRADO','Municipio',-75.772022,2.25987);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41016','AIPE','Municipio',-75.239017,3.223996);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41020','ALGECIRAS','Municipio',-75.315389,2.521674);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41026','ALTAMIRA','Municipio',-75.788471,2.063841);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41078','BARAYA','Municipio',-75.054843,3.152204);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41132','CAMPOALEGRE','Municipio',-75.325748,2.686767);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41206','COLOMBIA','Municipio',-74.802815,3.376745);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41244','ELÍAS','Municipio',-75.938301,2.012854);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41298','GARZÓN','Municipio',-75.627057,2.196493);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41306','GIGANTE','Municipio',-75.547681,2.384031);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41319','GUADALUPE','Municipio',-75.757185,2.02426);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41349','HOBO','Municipio',-75.447697,2.580812);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41357','ÍQUIRA','Municipio',-75.634497,2.649359);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41359','ISNOS','Municipio',-76.217637,1.929467);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41378','LA ARGENTINA','Municipio',-75.979763,2.198496);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41396','LA PLATA','Municipio',-75.891254,2.389263);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41483','NÁTAGA','Municipio',-75.808756,2.5451);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41503','OPORAPA','Municipio',-75.995165,2.025088);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41518','PAICOL','Municipio',-75.773158,2.449651);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41524','PALERMO','Municipio',-75.435296,2.889649);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41530','PALESTINA','Municipio',-76.133251,1.723725);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41548','PITAL','Municipio',-75.804544,2.266618);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41551','PITALITO','Municipio',-76.049441,1.852631);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41615','RIVERA','Municipio',-75.258753,2.777586);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41660','SALADOBLANCO','Municipio',-76.044747,1.9934);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41668','SAN AGUSTÍN','Municipio',-76.27036,1.881081);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41676','SANTA MARÍA','Municipio',-75.586223,2.939603);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41770','SUAZA','Municipio',-75.79525,1.976051);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41791','TARQUI','Municipio',-75.823976,2.111325);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41797','TESALIA','Municipio',-75.730271,2.486364);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41799','TELLO','Municipio',-75.138773,3.067538);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41801','TERUEL','Municipio',-75.567034,2.740968);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41807','TIMANÁ','Municipio',-75.932167,1.974539);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41872','VILLAVIEJA','Municipio',-75.217174,3.218822);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('41','HUILA','41885','YAGUARÁ','Municipio',-75.518023,2.664694);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('44','LA GUAJIRA','44001','RIOHACHA','Municipio',-72.911795,11.528588);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('44','LA GUAJIRA','44035','ALBANIA','Municipio',-72.61232,11.151628);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('44','LA GUAJIRA','44078','BARRANCAS','Municipio',-72.793639,10.958669);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('44','LA GUAJIRA','44090','DIBULLA','Municipio',-73.307598,11.27155);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('44','LA GUAJIRA','44098','DISTRACCIÓN','Municipio',-72.887405,10.898414);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('44','LA GUAJIRA','44110','EL MOLINO','Municipio',-72.92673,10.653505);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('44','LA GUAJIRA','44279','FONSECA','Municipio',-72.846319,10.886734);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('44','LA GUAJIRA','44378','HATONUEVO','Municipio',-72.75904,11.068864);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('44','LA GUAJIRA','44420','LA JAGUA DEL PILAR','Municipio',-73.072638,10.511862);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('44','LA GUAJIRA','44430','MAICAO','Municipio',-72.242738,11.378535);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('44','LA GUAJIRA','44560','MANAURE','Municipio',-72.438739,11.773767);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('44','LA GUAJIRA','44650','SAN JUAN DEL CESAR','Municipio',-73.000629,10.769546);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('44','LA GUAJIRA','44847','URIBIA','Municipio',-72.265906,11.711904);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('44','LA GUAJIRA','44855','URUMITA','Municipio',-73.012507,10.560169);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('44','LA GUAJIRA','44874','VILLANUEVA','Municipio',-72.977583,10.608774);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47001','SANTA MARTA','Municipio',-74.199829,11.204679);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47030','ALGARROBO','Municipio',-74.061132,10.188059);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47053','ARACATACA','Municipio',-74.186702,10.589791);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47058','ARIGUANÍ','Municipio',-74.236515,9.847047);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47161','CERRO DE SAN ANTONIO','Municipio',-74.868474,10.325531);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47170','CHIVOLO','Municipio',-74.622242,10.026631);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47189','CIÉNAGA','Municipio',-74.241286,11.006654);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47205','CONCORDIA','Municipio',-74.83303,10.257314);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47245','EL BANCO','Municipio',-73.97437,9.008503);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47258','EL PIÑÓN','Municipio',-74.823094,10.402781);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47268','EL RETÉN','Municipio',-74.268444,10.610488);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47288','FUNDACIÓN','Municipio',-74.191453,10.514146);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47318','GUAMAL','Municipio',-74.223689,9.144354);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47460','NUEVA GRANADA','Municipio',-74.391841,9.80186);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47541','PEDRAZA','Municipio',-74.9154,10.18825);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47545','PIJIÑO DEL CARMEN','Municipio',-74.459034,9.331922);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47551','PIVIJAY','Municipio',-74.613312,10.460707);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47555','PLATO','Municipio',-74.784549,9.796713);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47570','PUEBLOVIEJO','Municipio',-74.28253,10.994766);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47605','REMOLINO','Municipio',-74.716172,10.701952);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47660','SABANAS DE SAN ÁNGEL','Municipio',-74.213946,10.032536);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47675','SALAMINA','Municipio',-74.794189,10.491229);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47692','SAN SEBASTIÁN DE BUENAVISTA','Municipio',-74.351498,9.241656);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47703','SAN ZENÓN','Municipio',-74.498992,9.245061);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47707','SANTA ANA','Municipio',-74.566845,9.324294);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47720','SANTA BÁRBARA DE PINTO','Municipio',-74.704667,9.432263);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47745','SITIONUEVO','Municipio',-74.720021,10.775285);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47798','TENERIFE','Municipio',-74.859783,9.898273);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47960','ZAPAYÁN','Municipio',-74.716878,10.168297);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('47','MAGDALENA','47980','ZONA BANANERA','Municipio',-74.140091,10.763024);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50001','VILLAVICENCIO','Municipio',-73.622601,4.126369);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50006','ACACÍAS','Municipio',-73.766034,3.990413);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50110','BARRANCA DE UPÍA','Municipio',-72.961083,4.566225);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50124','CABUYARO','Municipio',-72.791768,4.286705);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50150','CASTILLA LA NUEVA','Municipio',-73.687302,3.830005);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50223','CUBARRAL','Municipio',-73.837999,3.793653);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50226','CUMARAL','Municipio',-73.487052,4.270042);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50245','EL CALVARIO','Municipio',-73.713325,4.352665);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50251','EL CASTILLO','Municipio',-73.794225,3.563907);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50270','EL DORADO','Municipio',-73.835264,3.739984);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50287','FUENTE DE ORO','Municipio',-73.618121,3.462875);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50313','GRANADA','Municipio',-73.705815,3.547147);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50318','GUAMAL','Municipio',-73.768815,3.879657);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50325','MAPIRIPÁN','Municipio',-72.135509,2.896617);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50330','MESETAS','Municipio',-74.044328,3.382732);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50350','LA MACARENA','Municipio',-73.78661,2.177143);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50370','URIBE','Municipio',-74.351508,3.239634);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50400','LEJANÍAS','Municipio',-74.023514,3.525115);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50450','PUERTO CONCORDIA','Municipio',-72.760209,2.624006);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50568','PUERTO GAITÁN','Municipio',-72.087649,4.314905);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50573','PUERTO LÓPEZ','Municipio',-72.957324,4.09349);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50577','PUERTO LLERAS','Municipio',-73.37385,3.272117);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50590','PUERTO RICO','Municipio',-73.206314,2.939621);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50606','RESTREPO','Municipio',-73.565408,4.259556);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50680','SAN CARLOS DE GUAROA','Municipio',-73.242253,3.71065);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50683','SAN JUAN DE ARAMA','Municipio',-73.875832,3.373728);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50686','SAN JUANITO','Municipio',-73.676699,4.458181);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50689','SAN MARTÍN','Municipio',-73.695812,3.701899);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('50','META','50711','VISTAHERMOSA','Municipio',-73.750966,3.125579);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52001','PASTO','Municipio',-77.278795,1.212352);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52019','ALBÁN','Municipio',-77.080712,1.474978);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52022','ALDANA','Municipio',-77.700564,0.882381);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52036','ANCUYA','Municipio',-77.514512,1.263276);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52051','ARBOLEDA','Municipio',-77.135467,1.503418);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52079','BARBACOAS','Municipio',-78.13765,1.671733);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52083','BELÉN','Municipio',-77.015619,1.595681);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52110','BUESACO','Municipio',-77.156463,1.381453);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52203','COLÓN','Municipio',-77.019777,1.643878);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52207','CONSACÁ','Municipio',-77.466136,1.207854);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52210','CONTADERO','Municipio',-77.549409,0.910458);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52215','CÓRDOBA','Municipio',-77.517897,0.854564);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52224','CUASPUD CARLOSAMA','Municipio',-77.728947,0.862978);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52227','CUMBAL','Municipio',-77.792505,0.906367);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52233','CUMBITARA','Municipio',-77.578616,1.647163);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52240','CHACHAGÜÍ','Municipio',-77.281869,1.360545);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52250','EL CHARCO','Municipio',-78.110217,2.479688);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52254','EL PEÑOL','Municipio',-77.438522,1.453567);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52256','EL ROSARIO','Municipio',-77.33417,1.745309);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52258','EL TABLÓN DE GÓMEZ','Municipio',-77.097101,1.427277);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52260','EL TAMBO','Municipio',-77.390772,1.407913);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52287','FUNES','Municipio',-77.448913,1.001159);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52317','GUACHUCAL','Municipio',-77.731589,0.959744);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52320','GUAITARILLA','Municipio',-77.549824,1.129574);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52323','GUALMATÁN','Municipio',-77.568701,0.919652);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52352','ILES','Municipio',-77.521227,0.96952);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52354','IMUÉS','Municipio',-77.496339,1.05506);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52356','IPIALES','Municipio',-77.646367,0.827732);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52378','LA CRUZ','Municipio',-76.970504,1.601318);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52381','LA FLORIDA','Municipio',-77.402882,1.29753);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52385','LA LLANADA','Municipio',-77.58091,1.472892);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52390','LA TOLA','Municipio',-78.189725,2.398999);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52399','LA UNIÓN','Municipio',-77.131316,1.600219);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52405','LEIVA','Municipio',-77.306135,1.934453);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52411','LINARES','Municipio',-77.523953,1.350814);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52418','LOS ANDES','Municipio',-77.521303,1.494587);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52427','MAGÜÍ','Municipio',-78.182924,1.765633);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52435','MALLAMA','Municipio',-77.864549,1.141037);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52473','MOSQUERA','Municipio',-78.452992,2.507139);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52480','NARIÑO','Municipio',-77.357972,1.288979);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52490','OLAYA HERRERA','Municipio',-78.325814,2.347457);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52506','OSPINA','Municipio',-77.566082,1.058433);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52520','FRANCISCO PIZARRO','Municipio',-78.658361,2.040629);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52540','POLICARPA','Municipio',-77.458686,1.627196);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52560','POTOSÍ','Municipio',-77.573003,0.806639);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52565','PROVIDENCIA','Municipio',-77.596794,1.237814);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52573','PUERRES','Municipio',-77.504211,0.885125);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52585','PUPIALES','Municipio',-77.636042,0.870442);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52612','RICAURTE','Municipio',-77.995153,1.212492);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52621','ROBERTO PAYÁN','Municipio',-78.245716,1.697492);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52678','SAMANIEGO','Municipio',-77.594341,1.335438);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52683','SANDONÁ','Municipio',-77.47313,1.283438);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52685','SAN BERNARDO','Municipio',-77.0475,1.513762);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52687','SAN LORENZO','Municipio',-77.21542,1.503362);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52693','SAN PABLO','Municipio',-77.013984,1.669429);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52694','SAN PEDRO DE CARTAGO','Municipio',-77.11941,1.551572);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52696','SANTA BÁRBARA','Municipio',-77.979916,2.449653);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52699','SANTACRUZ','Municipio',-77.677035,1.222589);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52720','SAPUYES','Municipio',-77.62028,1.037536);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52786','TAMINANGO','Municipio',-77.2808,1.570358);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52788','TANGUA','Municipio',-77.393735,1.09482);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52835','SAN ANDRÉS DE TUMACO','Municipio',-78.764073,1.807399);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52838','TÚQUERRES','Municipio',-77.61672,1.085044);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('52','NARIÑO','52885','YACUANQUER','Municipio',-77.400169,1.115937);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54001','SAN JOSÉ DE CÚCUTA','Municipio',-72.508178,7.905725);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54003','ÁBREGO','Municipio',-73.221722,8.081616);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54051','ARBOLEDAS','Municipio',-72.798952,7.642985);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54099','BOCHALEMA','Municipio',-72.64701,7.612192);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54109','BUCARASICA','Municipio',-72.868231,8.041299);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54125','CÁCOTA','Municipio',-72.642059,7.268705);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54128','CÁCHIRA','Municipio',-73.048983,7.741248);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54172','CHINÁCOTA','Municipio',-72.601162,7.603112);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54174','CHITAGÁ','Municipio',-72.665468,7.138187);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54206','CONVENCIÓN','Municipio',-73.3372,8.470374);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54223','CUCUTILLA','Municipio',-72.772816,7.539633);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54239','DURANIA','Municipio',-72.658491,7.714804);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54245','EL CARMEN','Municipio',-73.446687,8.510579);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54250','EL TARRA','Municipio',-73.09614,8.574281);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54261','EL ZULIA','Municipio',-72.604717,7.938572);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54313','GRAMALOTE','Municipio',-72.787233,7.916946);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54344','HACARÍ','Municipio',-73.145997,8.321506);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54347','HERRÁN','Municipio',-72.483519,7.506541);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54377','LABATECA','Municipio',-72.495983,7.298414);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54385','LA ESPERANZA','Municipio',-73.328126,7.639839);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54398','LA PLAYA','Municipio',-73.239986,8.21124);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54405','LOS PATIOS','Municipio',-72.505612,7.833186);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54418','LOURDES','Municipio',-72.832376,7.945631);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54480','MUTISCUA','Municipio',-72.747169,7.300469);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54498','OCAÑA','Municipio',-73.35607,8.248574);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54518','PAMPLONA','Municipio',-72.647714,7.372802);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54520','PAMPLONITA','Municipio',-72.639111,7.436745);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54553','PUERTO SANTANDER','Municipio',-72.411363,8.359993);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54599','RAGONVALIA','Municipio',-72.476708,7.577861);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54660','SALAZAR','Municipio',-72.813064,7.773683);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54670','SAN CALIXTO','Municipio',-73.208622,8.40214);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54673','SAN CAYETANO','Municipio',-72.625459,7.875695);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54680','SANTIAGO','Municipio',-72.716203,7.865856);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54720','SARDINATA','Municipio',-72.800577,8.082105);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54743','SILOS','Municipio',-72.757128,7.204736);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54800','TEORAMA','Municipio',-73.28707,8.438134);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54810','TIBÚ','Municipio',-72.734496,8.639891);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54820','TOLEDO','Municipio',-72.481915,7.307692);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54871','VILLA CARO','Municipio',-72.973601,7.914244);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('54','NORTE DE SANTANDER','54874','VILLA DEL ROSARIO','Municipio',-72.469758,7.847672);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('63','QUINDÍO','63001','ARMENIA','Municipio',-75.680786,4.53598);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('63','QUINDÍO','63111','BUENAVISTA','Municipio',-75.739572,4.360029);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('63','QUINDÍO','63130','CALARCÁ','Municipio',-75.646085,4.520982);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('63','QUINDÍO','63190','CIRCASIA','Municipio',-75.636533,4.617759);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('63','QUINDÍO','63212','CÓRDOBA','Municipio',-75.687866,4.392485);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('63','QUINDÍO','63272','FILANDIA','Municipio',-75.658387,4.674338);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('63','QUINDÍO','63302','GÉNOVA','Municipio',-75.790402,4.206641);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('63','QUINDÍO','63401','LA TEBAIDA','Municipio',-75.786887,4.453755);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('63','QUINDÍO','63470','MONTENEGRO','Municipio',-75.749827,4.565057);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('63','QUINDÍO','63548','PIJAO','Municipio',-75.703329,4.335036);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('63','QUINDÍO','63594','QUIMBAYA','Municipio',-75.765074,4.624387);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('63','QUINDÍO','63690','SALENTO','Municipio',-75.570844,4.637157);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('66','RISARALDA','66001','PEREIRA','Municipio',-75.719711,4.804985);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('66','RISARALDA','66045','APÍA','Municipio',-75.942356,5.106526);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('66','RISARALDA','66075','BALBOA','Municipio',-75.958663,4.949096);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('66','RISARALDA','66088','BELÉN DE UMBRÍA','Municipio',-75.868334,5.200793);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('66','RISARALDA','66170','DOSQUEBRADAS','Municipio',-75.675371,4.833131);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('66','RISARALDA','66318','GUÁTICA','Municipio',-75.799005,5.315367);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('66','RISARALDA','66383','LA CELIA','Municipio',-76.0032,5.002787);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('66','RISARALDA','66400','LA VIRGINIA','Municipio',-75.880394,4.896624);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('66','RISARALDA','66440','MARSELLA','Municipio',-75.73879,4.935771);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('66','RISARALDA','66456','MISTRATÓ','Municipio',-75.882886,5.297039);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('66','RISARALDA','66572','PUEBLO RICO','Municipio',-76.030801,5.222043);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('66','RISARALDA','66594','QUINCHÍA','Municipio',-75.730431,5.340456);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('66','RISARALDA','66682','SANTA ROSA DE CABAL','Municipio',-75.623268,4.876271);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('66','RISARALDA','66687','SANTUARIO','Municipio',-75.964628,5.074911);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68001','BUCARAMANGA','Municipio',-73.132562,7.11647);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68013','AGUADA','Municipio',-73.523132,6.162355);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68020','ALBANIA','Municipio',-73.91336,5.759166);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68051','ARATOCA','Municipio',-73.01786,6.694418);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68077','BARBOSA','Municipio',-73.615965,5.932531);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68079','BARICHARA','Municipio',-73.223047,6.634111);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68081','BARRANCABERMEJA','Municipio',-73.849243,7.064857);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68092','BETULIA','Municipio',-73.283669,6.899525);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68101','BOLÍVAR','Municipio',-73.771346,5.988953);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68121','CABRERA','Municipio',-73.246475,6.592118);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68132','CALIFORNIA','Municipio',-72.946491,7.347989);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68147','CAPITANEJO','Municipio',-72.695427,6.527394);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68152','CARCASÍ','Municipio',-72.627099,6.629016);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68160','CEPITÁ','Municipio',-72.973536,6.753518);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68162','CERRITO','Municipio',-72.694851,6.840405);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68167','CHARALÁ','Municipio',-73.146873,6.284339);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68169','CHARTA','Municipio',-72.968798,7.28082);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68176','CHIMA','Municipio',-73.373656,6.344348);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68179','CHIPATÁ','Municipio',-73.637111,6.062521);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68190','CIMITARRA','Municipio',-73.953011,6.320886);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68207','CONCEPCIÓN','Municipio',-72.694567,6.768908);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68209','CONFINES','Municipio',-73.240554,6.357327);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68211','CONTRATACIÓN','Municipio',-73.474426,6.290561);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68217','COROMORO','Municipio',-73.040816,6.294999);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68229','CURITÍ','Municipio',-73.069383,6.605099);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68235','EL CARMEN DE CHUCURÍ','Municipio',-73.51066,6.700038);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68245','EL GUACAMAYO','Municipio',-73.496908,6.245111);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68250','EL PEÑÓN','Municipio',-73.815532,6.05537);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68255','EL PLAYÓN','Municipio',-73.20287,7.470715);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68264','ENCINO','Municipio',-73.098749,6.137429);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68266','ENCISO','Municipio',-72.699647,6.668034);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68271','FLORIÁN','Municipio',-73.97143,5.804659);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68276','FLORIDABLANCA','Municipio',-73.099104,7.072329);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68296','GALÁN','Municipio',-73.287769,6.638423);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68298','GÁMBITA','Municipio',-73.344185,5.945998);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68307','GIRÓN','Municipio',-73.166832,7.070432);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68318','GUACA','Municipio',-72.856322,6.876563);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68320','GUADALUPE','Municipio',-73.419292,6.245847);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68322','GUAPOTÁ','Municipio',-73.320732,6.308635);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68324','GUAVATÁ','Municipio',-73.700906,5.954348);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68327','GÜEPSA','Municipio',-73.575146,6.025013);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68344','HATO','Municipio',-73.308399,6.543957);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68368','JESÚS MARÍA','Municipio',-73.783396,5.876497);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68370','JORDÁN','Municipio',-73.096053,6.732727);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68377','LA BELLEZA','Municipio',-73.965494,5.85925);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68385','LANDÁZURI','Municipio',-73.811359,6.218812);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68397','LA PAZ','Municipio',-73.58959,6.178509);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68406','LEBRIJA','Municipio',-73.219524,7.113351);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68418','LOS SANTOS','Municipio',-73.102739,6.755203);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68425','MACARAVITA','Municipio',-72.593105,6.50658);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68432','MÁLAGA','Municipio',-72.732089,6.703081);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68444','MATANZA','Municipio',-73.015566,7.323175);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68464','MOGOTES','Municipio',-72.969807,6.475246);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68468','MOLAGAVITA','Municipio',-72.809175,6.67432);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68498','OCAMONTE','Municipio',-73.122563,6.339988);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68500','OIBA','Municipio',-73.299791,6.26521);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68502','ONZAGA','Municipio',-72.816766,6.344104);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68522','PALMAR','Municipio',-73.29109,6.537789);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68524','PALMAS DEL SOCORRO','Municipio',-73.287764,6.406139);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68533','PÁRAMO','Municipio',-73.17022,6.416811);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68547','PIEDECUESTA','Municipio',-73.054795,6.997245);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68549','PINCHOTE','Municipio',-73.174209,6.531552);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68572','PUENTE NACIONAL','Municipio',-73.677567,5.878381);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68573','PUERTO PARRA','Municipio',-74.056129,6.650785);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68575','PUERTO WILCHES','Municipio',-73.899909,7.344057);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68615','RIONEGRO','Municipio',-73.150177,7.265014);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68655','SABANA DE TORRES','Municipio',-73.49906,7.391919);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68669','SAN ANDRÉS','Municipio',-72.848864,6.811511);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68673','SAN BENITO','Municipio',-73.50907,6.126656);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68679','SAN GIL','Municipio',-73.134776,6.551952);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68682','SAN JOAQUÍN','Municipio',-72.867638,6.427548);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68684','SAN JOSÉ DE MIRANDA','Municipio',-72.733616,6.658995);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68686','SAN MIGUEL','Municipio',-72.644123,6.575315);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68689','SAN VICENTE DE CHUCURÍ','Municipio',-73.411024,6.880383);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68705','SANTA BÁRBARA','Municipio',-72.907445,6.990996);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68720','SANTA HELENA DEL OPÓN','Municipio',-73.616716,6.339565);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68745','SIMACOTA','Municipio',-73.337368,6.443469);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68755','SOCORRO','Municipio',-73.261198,6.46387);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68770','SUAITA','Municipio',-73.44165,6.101329);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68773','SUCRE','Municipio',-73.790975,5.918743);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68780','SURATÁ','Municipio',-72.984232,7.36658);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68820','TONA','Municipio',-72.967023,7.201417);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68855','VALLE DE SAN JOSÉ','Municipio',-73.143507,6.448028);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68861','VÉLEZ','Municipio',-73.672447,6.009275);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68867','VETAS','Municipio',-72.871041,7.30981);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68872','VILLANUEVA','Municipio',-73.174307,6.670078);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('68','SANTANDER','68895','ZAPATOCA','Municipio',-73.268034,6.814387);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70001','SINCELEJO','Municipio',-75.395445,9.302322);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70110','BUENAVISTA','Municipio',-74.972827,9.319794);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70124','CAIMITO','Municipio',-75.117141,8.789324);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70204','COLOSÓ','Municipio',-75.353256,9.494192);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70215','COROZAL','Municipio',-75.293048,9.318749);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70221','COVEÑAS','Municipio',-75.680158,9.402779);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70230','CHALÁN','Municipio',-75.312697,9.545352);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70233','EL ROBLE','Municipio',-75.198378,9.100647);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70235','GALERAS','Municipio',-75.04959,9.160379);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70265','GUARANDA','Municipio',-74.537749,8.468556);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70400','LA UNIÓN','Municipio',-75.276056,8.853975);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70418','LOS PALMITOS','Municipio',-75.268716,9.380269);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70429','MAJAGUAL','Municipio',-74.628077,8.541163);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70473','MORROA','Municipio',-75.305949,9.331395);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70508','OVEJAS','Municipio',-75.229037,9.527176);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70523','PALMITO','Municipio',-75.541264,9.333157);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70670','SAMPUÉS','Municipio',-75.380222,9.183193);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70678','SAN BENITO ABAD','Municipio',-75.031089,8.930108);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70702','SAN JUAN DE BETULIA','Municipio',-75.243565,9.273066);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70708','SAN MARCOS','Municipio',-75.133831,8.661774);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70713','SAN ONOFRE','Municipio',-75.522398,9.736955);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70717','SAN PEDRO','Municipio',-75.063647,9.39625);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70742','SAN LUIS DE SINCÉ','Municipio',-75.145999,9.244308);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70771','SUCRE','Municipio',-74.723175,8.811737);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70820','SANTIAGO DE TOLÚ','Municipio',-75.581112,9.525387);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('70','SUCRE','70823','SAN JOSÉ DE TOLUVIEJO','Municipio',-75.44085,9.451819);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73001','IBAGUÉ','Municipio',-75.19425,4.432248);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73024','ALPUJARRA','Municipio',-74.9329,3.391548);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73026','ALVARADO','Municipio',-74.953418,4.567356);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73030','AMBALEMA','Municipio',-74.764429,4.782682);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73043','ANZOÁTEGUI','Municipio',-75.093772,4.631756);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73055','ARMERO','Municipio',-74.884438,5.030744);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73067','ATACO','Municipio',-75.382545,3.590591);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73124','CAJAMARCA','Municipio',-75.431971,4.438812);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73148','CARMEN DE APICALÁ','Municipio',-74.717633,4.152334);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73152','CASABIANCA','Municipio',-75.120966,5.078465);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73168','CHAPARRAL','Municipio',-75.480765,3.722918);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73200','COELLO','Municipio',-74.898464,4.287276);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73217','COYAIMA','Municipio',-75.193862,3.798036);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73226','CUNDAY','Municipio',-74.692227,4.059259);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73236','DOLORES','Municipio',-74.896761,3.539072);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73268','ESPINAL','Municipio',-74.885446,4.151314);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73270','FALAN','Municipio',-74.953007,5.123104);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73275','FLANDES','Municipio',-74.818763,4.276373);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73283','FRESNO','Municipio',-75.035722,5.153576);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73319','GUAMO','Municipio',-74.968135,4.030992);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73347','HERVEO','Municipio',-75.177151,5.080228);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73349','HONDA','Municipio',-74.75699,5.211816);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73352','ICONONZO','Municipio',-74.531969,4.176487);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73408','LÉRIDA','Municipio',-74.910716,4.862046);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73411','LÍBANO','Municipio',-75.061959,4.92042);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73443','SAN SEBASTIÁN DE MARIQUITA','Municipio',-74.889276,5.199708);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73449','MELGAR','Municipio',-74.641317,4.203655);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73461','MURILLO','Municipio',-75.171022,4.874341);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73483','NATAGAIMA','Municipio',-75.093182,3.624324);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73504','ORTEGA','Municipio',-75.222601,3.934916);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73520','PALOCABILDO','Municipio',-75.022167,5.120918);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73547','PIEDRAS','Municipio',-74.878106,4.543951);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73555','PLANADAS','Municipio',-75.644163,3.197911);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73563','PRADO','Municipio',-74.927447,3.750939);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73585','PURIFICACIÓN','Municipio',-74.935555,3.857246);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73616','RIOBLANCO','Municipio',-75.644069,3.529932);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73622','RONCESVALLES','Municipio',-75.605959,4.011567);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73624','ROVIRA','Municipio',-75.240648,4.239019);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73671','SALDAÑA','Municipio',-75.016852,3.929815);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73675','SAN ANTONIO','Municipio',-75.480074,3.914146);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73678','SAN LUIS','Municipio',-75.095804,4.133721);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73686','SANTA ISABEL','Municipio',-75.097934,4.713606);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73770','SUÁREZ','Municipio',-74.831885,4.048891);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73854','VALLE DE SAN JUAN','Municipio',-75.115669,4.197494);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73861','VENADILLO','Municipio',-74.929333,4.717878);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73870','VILLAHERMOSA','Municipio',-75.117729,5.030452);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('73','TOLIMA','73873','VILLARRICA','Municipio',-74.600285,3.936902);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76001','SANTIAGO DE CALI','Municipio',-76.52133,3.413686);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76020','ALCALÁ','Municipio',-75.779792,4.674994);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76036','ANDALUCÍA','Municipio',-76.167925,4.171713);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76041','ANSERMANUEVO','Municipio',-75.992003,4.794984);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76054','ARGELIA','Municipio',-76.119905,4.726945);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76100','BOLÍVAR','Municipio',-76.183583,4.337846);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76109','BUENAVENTURA','Municipio',-77.01074,3.875708);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76111','GUADALAJARA DE BUGA','Municipio',-76.298979,3.900736);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76113','BUGALAGRANDE','Municipio',-76.15682,4.208358);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76122','CAICEDONIA','Municipio',-75.830594,4.334808);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76126','CALIMA','Municipio',-76.484132,3.933664);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76130','CANDELARIA','Municipio',-76.346519,3.408354);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76147','CARTAGO','Municipio',-75.924374,4.742192);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76233','DAGUA','Municipio',-76.68886,3.657318);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76243','EL ÁGUILA','Municipio',-76.042779,4.906062);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76246','EL CAIRO','Municipio',-76.221611,4.760874);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76248','EL CERRITO','Municipio',-76.311972,3.684229);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76250','EL DOVIO','Municipio',-76.237084,4.510452);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76275','FLORIDA','Municipio',-76.234199,3.324118);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76306','GINEBRA','Municipio',-76.268068,3.724181);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76318','GUACARÍ','Municipio',-76.330911,3.761815);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76364','JAMUNDÍ','Municipio',-76.538472,3.258751);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76377','LA CUMBRE','Municipio',-76.56805,3.649268);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76400','LA UNIÓN','Municipio',-76.099661,4.533869);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76403','LA VICTORIA','Municipio',-76.036529,4.523603);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76497','OBANDO','Municipio',-75.974709,4.575712);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76520','PALMIRA','Municipio',-76.298846,3.531544);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76563','PRADERA','Municipio',-76.241799,3.419793);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76606','RESTREPO','Municipio',-76.523329,3.821351);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76616','RIOFRÍO','Municipio',-76.288313,4.156908);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76622','ROLDANILLO','Municipio',-76.152277,4.413601);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76670','SAN PEDRO','Municipio',-76.228692,3.995073);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76736','SEVILLA','Municipio',-75.931629,4.270714);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76823','TORO','Municipio',-76.076859,4.608085);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76828','TRUJILLO','Municipio',-76.318818,4.212037);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76834','TULUÁ','Municipio',-76.197731,4.085399);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76845','ULLOA','Municipio',-75.737808,4.703623);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76863','VERSALLES','Municipio',-76.199203,4.575019);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76869','VIJES','Municipio',-76.441804,3.698686);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76890','YOTOCO','Municipio',-76.382698,3.861241);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76892','YUMBO','Municipio',-76.499893,3.540097);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('76','VALLE DEL CAUCA','76895','ZARZAL','Municipio',-76.070795,4.392658);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('81','ARAUCA','81001','ARAUCA','Municipio',-70.747408,7.072726);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('81','ARAUCA','81065','ARAUQUITA','Municipio',-71.426733,7.02702);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('81','ARAUCA','81220','CRAVO NORTE','Municipio',-70.204286,6.303913);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('81','ARAUCA','81300','FORTUL','Municipio',-71.76877,6.796695);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('81','ARAUCA','81591','PUERTO RONDÓN','Municipio',-71.10339,6.281461);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('81','ARAUCA','81736','SARAVENA','Municipio',-71.872812,6.953926);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('81','ARAUCA','81794','TAME','Municipio',-71.754427,6.453324);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85001','YOPAL','Municipio',-72.396132,5.327102);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85010','AGUAZUL','Municipio',-72.546838,5.172641);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85015','CHÁMEZA','Municipio',-72.87016,5.214527);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85125','HATO COROZAL','Municipio',-71.764213,6.154099);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85136','LA SALINA','Municipio',-72.334978,6.127762);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85139','MANÍ','Municipio',-72.281384,4.81681);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85162','MONTERREY','Municipio',-72.894065,4.877017);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85225','NUNCHÍA','Municipio',-72.195323,5.636474);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85230','OROCUÉ','Municipio',-71.338533,4.790258);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85250','PAZ DE ARIPORO','Municipio',-71.890348,5.879827);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85263','PORE','Municipio',-71.99286,5.72773);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85279','RECETOR','Municipio',-72.760991,5.229181);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85300','SABANALARGA','Municipio',-73.038696,4.854787);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85315','SÁCAMA','Municipio',-72.250157,6.096738);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85325','SAN LUIS DE PALENQUE','Municipio',-71.732198,5.422397);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85400','TÁMARA','Municipio',-72.16165,5.829543);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85410','TAURAMENA','Municipio',-72.74662,5.018977);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85430','TRINIDAD','Municipio',-71.662812,5.412178);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('85','CASANARE','85440','VILLANUEVA','Municipio',-72.927797,4.61035);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('86','PUTUMAYO','86001','MOCOA','Municipio',-76.654238,1.151172);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('86','PUTUMAYO','86219','COLÓN','Municipio',-76.972566,1.190133);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('86','PUTUMAYO','86320','ORITO','Municipio',-76.873276,0.663593);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('86','PUTUMAYO','86568','PUERTO ASÍS','Municipio',-76.496887,0.505627);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('86','PUTUMAYO','86569','PUERTO CAICEDO','Municipio',-76.606118,0.687784);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('86','PUTUMAYO','86571','PUERTO GUZMÁN','Municipio',-76.407663,0.962854);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('86','PUTUMAYO','86573','PUERTO LEGUÍZAMO','Municipio',-74.781842,-0.192318);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('86','PUTUMAYO','86749','SIBUNDOY','Municipio',-76.917814,1.20026);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('86','PUTUMAYO','86755','SAN FRANCISCO','Municipio',-76.879283,1.174194);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('86','PUTUMAYO','86757','SAN MIGUEL','Municipio',-76.91217,0.34346);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('86','PUTUMAYO','86760','SANTIAGO','Municipio',-77.002641,1.147076);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('86','PUTUMAYO','86865','VALLE DEL GUAMUEZ','Municipio',-76.906751,0.423506);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('86','PUTUMAYO','86885','VILLAGARZÓN','Municipio',-76.61721,1.028821);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('88','ARCHIPIÉLAGO DE SAN ANDRÉS, PROVIDENCIA Y SANTA CATALINA','88001','SAN ANDRÉS','Isla',-81.707181,12.578108);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('88','ARCHIPIÉLAGO DE SAN ANDRÉS, PROVIDENCIA Y SANTA CATALINA','88564','PROVIDENCIA','Municipio',-81.368386,13.373185);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('91','AMAZONAS','91001','LETICIA','Municipio',-69.941721,-4.19895);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('91','AMAZONAS','91263','EL ENCANTO','Área no municipalizada',-73.207114,-1.74806);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('91','AMAZONAS','91405','LA CHORRERA','Área no municipalizada',-72.791889,-1.442617);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('91','AMAZONAS','91407','LA PEDRERA','Área no municipalizada',-69.585499,-1.320301);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('91','AMAZONAS','91430','LA VICTORIA','Área no municipalizada',-71.223208,0.054936);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('91','AMAZONAS','91460','MIRITÍ - PARANÁ','Área no municipalizada',-70.98893,-0.888833);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('91','AMAZONAS','91530','PUERTO ALEGRÍA','Área no municipalizada',-74.014461,-1.005674);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('91','AMAZONAS','91536','PUERTO ARICA','Área no municipalizada',-71.752186,-2.147039);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('91','AMAZONAS','91540','PUERTO NARIÑO','Municipio',-70.364937,-3.779934);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('91','AMAZONAS','91669','PUERTO SANTANDER','Área no municipalizada',-72.384213,-0.621184);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('91','AMAZONAS','91798','TARAPACÁ','Área no municipalizada',-69.741745,-2.890126);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('94','GUAINÍA','94001','INÍRIDA','Municipio',-67.918613,3.866764);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('94','GUAINÍA','94343','BARRANCOMINAS','Municipio',-69.814066,3.494178);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('94','GUAINÍA','94883','SAN FELIPE','Área no municipalizada',-67.067848,1.912495);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('94','GUAINÍA','94884','PUERTO COLOMBIA','Área no municipalizada',-67.566774,2.726438);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('94','GUAINÍA','94885','LA GUADALUPE','Área no municipalizada',-66.963692,1.632464);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('94','GUAINÍA','94886','CACAHUAL','Área no municipalizada',-67.413312,3.52617);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('94','GUAINÍA','94887','PANA PANA','Área no municipalizada',-69.0099,1.865668);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('94','GUAINÍA','94888','MORICHAL','Área no municipalizada',-69.919404,2.265132);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('95','GUAVIARE','95001','SAN JOSÉ DEL GUAVIARE','Municipio',-72.639254,2.565932);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('95','GUAVIARE','95015','CALAMAR','Municipio',-72.655197,1.960982);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('95','GUAVIARE','95025','EL RETORNO','Municipio',-72.627304,2.330164);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('95','GUAVIARE','95200','MIRAFLORES','Municipio',-71.950416,1.337539);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('97','VAUPÉS','97001','MITÚ','Municipio',-70.232641,1.253151);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('97','VAUPÉS','97161','CARURÚ','Municipio',-71.30221,1.016116);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('97','VAUPÉS','97511','PACOA','Área no municipalizada',-71.004339,0.020698);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('97','VAUPÉS','97666','TARAIRA','Municipio',-69.635497,-0.564984);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('97','VAUPÉS','97777','PAPUNAHUA','Área no municipalizada',-70.76091,1.908124);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('97','VAUPÉS','97889','YAVARATÉ','Área no municipalizada',-69.203337,0.609142);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('99','VICHADA','99001','PUERTO CARREÑO','Municipio',-67.487095,6.186636);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('99','VICHADA','99524','LA PRIMAVERA','Municipio',-70.410515,5.486309);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('99','VICHADA','99624','SANTA ROSALÍA','Municipio',-70.859499,5.136393);
INSERT INTO public.divipola(dvp_codigo_departamento, dvp_nombre_departamento, dvp_codigo_municipio, dvp_nombre_municipio, dvp_tipo, dvp_longitud, dvp_latitud)	VALUES ('99','VICHADA','99773','CUMARIBO','Municipio',-69.795533,4.446352);




CREATE SEQUENCE seq_proyecto START WITH 1 INCREMENT BY 1;


CREATE  TABLE proyecto ( 
	pry_id               bigint DEFAULT nextval('seq_proyecto'::regclass) NOT NULL  ,
	pry_padre            bigint DEFAULT 0, 
	pry_nombres          varchar(520) not null,
    pry_entidad_competente_general bigint NOT NULL,
    pry_responsable_seguiimento bigint NOT NULL,
    pry_ciudad bigint  Not NULL,
    pry_eje_tema character varying(512) NOT NULL,
    pry_entidad_competente_detallado character varying(1000),
    pry_coordinacion bigint NOT NULL,
    pry_valorpresupuestal numeric(19,2) DEFAULT 0,	
	pry_fecha            timestamp DEFAULT now() NOT NULL  , 
	pry_crea             timestamp DEFAULT now() NOT NULL  ,
	pry_modifica         timestamp DEFAULT now() NOT NULL  ,
	pry_activo           boolean DEFAULT true,   	
	CONSTRAINT fk_proyecto_entidad_competente_general FOREIGN KEY ( pry_entidad_competente_general ) REFERENCES dominio( dom_id ), 
	CONSTRAINT fk_proyecto_responsable_seguiimento FOREIGN KEY ( pry_responsable_seguiimento ) REFERENCES dominio( dom_id ), 
	CONSTRAINT fk_proyecto_coordinacion FOREIGN KEY ( pry_coordinacion ) REFERENCES dominio( dom_id ), 
	CONSTRAINT fk_proyecto_divipola FOREIGN KEY ( pry_ciudad ) REFERENCES divipola( dvp_id ), 
	CONSTRAINT pk_proyecto PRIMARY KEY ( pry_id )
 );
 ALTER TABLE proyecto
  ADD CONSTRAINT fk_proyecto_ciudad_divipola
  FOREIGN KEY (pry_ciudad) REFERENCES divipola(dvp_id);
-- itos
CREATE UNIQUE INDEX idx_proyecto_nombre ON proyecto (pry_nombres);

-- Documentación de la tabla
COMMENT ON TABLE proyecto IS 'Tabla que almacena los proyectos gestionados en el sistema. Permite jerarquía mediante el campo pry_padre para definir proyectos padres e hijos.';

-- Documentación de cada columna
COMMENT ON COLUMN proyecto.pry_id IS 'Identificador único del proyecto (autoincremental).';
COMMENT ON COLUMN proyecto.pry_padre IS 'Identificador del proyecto padre. Si es 0, el proyecto no tiene padre.';
COMMENT ON COLUMN proyecto.pry_nombres IS 'Nombre del proyecto. Es único en el sistema.';
COMMENT ON COLUMN proyecto.pry_crea IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN proyecto.pry_modifica IS 'Fecha y hora de última modificación del registro.';
COMMENT ON COLUMN proyecto.pry_entidad_competente_general IS 'Identificador del dominio EntidadCompetenteGeneral.';
COMMENT ON COLUMN proyecto.pry_responsable_seguiimento IS 'Identificador  del dominio responsableSeguimientoMRA_OPIAC.';
COMMENT ON COLUMN proyecto.pry_ciudad IS 'La ciudad del proyecto.';
COMMENT ON COLUMN proyecto.pry_eje_tema IS 'Ejedel tema.';
COMMENT ON COLUMN proyecto.pry_entidad_competente_detallado IS 'Detalle en texto asociado a la entidad competente.';
COMMENT ON COLUMN proyecto.pry_coordinacion IS 'Identificador  del dominio CoordinacionCompetenteOPIAC.';
COMMENT ON COLUMN proyecto.pry_valorpresupuestal IS 'Valor presupuestal del proyecto.';
COMMENT ON COLUMN proyecto.pry_fecha IS 'Fecha del proyecto.';
COMMENT ON COLUMN proyecto.pry_activo IS 'Estado del proyecto: TRUE (activo) o FALSE (inactivo).';




CREATE SEQUENCE seq_proyectoseguimineto START WITH 1 INCREMENT BY 1;

CREATE  TABLE proyectoseguimineto ( 
	prs_id               bigint DEFAULT nextval('seq_proyectoseguimineto'::regclass) NOT NULL  ,
	prs_per_id           bigint not null, 
	prs_pry_id           bigint not null, 
	prs_recogePND        character varying(2500),
	prs_espertinte       bigint,
	prs_indicadores      character varying(2500),
	prs_estadoobservaciones      character varying(2500),
	prs_usopresupuestal  numeric(19,2) DEFAULT 0,	
	prs_tiempoproyecto   timestamp,
	prs_usoadicion       boolean DEFAULT true,   	
	prs_crea             timestamp DEFAULT now() NOT NULL  ,
	prs_modifica         timestamp DEFAULT now() NOT NULL  ,
	prp_activo           boolean DEFAULT true,   	
	CONSTRAINT fk_proyectoseguimineto_persona FOREIGN KEY ( prs_per_id ) REFERENCES persona( per_id ),
	CONSTRAINT fk_proyectoseguimineto_proyecto FOREIGN KEY ( prs_pry_id ) REFERENCES proyecto( pry_id ),
	CONSTRAINT fk_proyectoseguimineto_espertinte FOREIGN KEY ( prs_espertinte ) REFERENCES dominio( dom_id ), 
	CONSTRAINT pk_proyectoseguimineto PRIMARY KEY ( prs_id )
 );

CREATE INDEX idx_proyectoseguimineto_proyectopersona ON proyectoseguimineto (prs_per_id,prs_pry_id);
CREATE INDEX idx_proyectoseguimineto_proyecto ON proyectoseguimineto (prs_pry_id);


-- Documentación de la tabla
COMMENT ON TABLE proyectoseguimineto IS 'Tabla que almacena los seguiminto de proyectos gestionados en el sistema. ';

-- Documentación de cada columna
COMMENT ON COLUMN proyectoseguimineto.prs_id IS 'Identificador único del proyectoseguimineto (autoincremental).';
COMMENT ON COLUMN proyectoseguimineto.prs_per_id IS 'Identificador del la persona que hace  el seguimineto.';
COMMENT ON COLUMN proyectoseguimineto.prs_pry_id IS 'Identificador del proyecto  de seguimineto.';
COMMENT ON COLUMN proyectoseguimineto.prs_estadoobservaciones IS 'Descripcion observasion.';
COMMENT ON COLUMN proyectoseguimineto.prs_espertinte IS 'Es pertinente actualmente asociado a dominio.';
COMMENT ON COLUMN proyectoseguimineto.prs_usopresupuestal IS 'Es valor presupuesta de uso o adicion.';
COMMENT ON COLUMN proyectoseguimineto.prs_tiempoproyecto IS 'Es valor que modifica la fecha final del proyecto.';
COMMENT ON COLUMN proyectoseguimineto.prs_usoadicion IS 'indica si es  uso o adicion.';
COMMENT ON COLUMN proyectoseguimineto.prs_crea IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN proyectoseguimineto.prs_modifica IS 'Fecha y hora de última modificación del registro.';


CREATE SEQUENCE seq_proyectopersona START WITH 1 INCREMENT BY 1;

CREATE  TABLE proyectopersona ( 
	prp_id               bigint DEFAULT nextval('seq_proyectopersona'::regclass) NOT NULL  ,
	prp_per_id           bigint not null, 
	prp_pry_id           bigint not null, 	
	prp_crea             timestamp DEFAULT now() NOT NULL  ,
	prp_modifica         timestamp DEFAULT now() NOT NULL  ,
	prp_activo           boolean DEFAULT true,   	
	CONSTRAINT fk_proyectopersona_persona FOREIGN KEY ( prp_per_id ) REFERENCES persona( per_id ),
	CONSTRAINT fk_proyectopersona_proyecto FOREIGN KEY ( prp_pry_id ) REFERENCES proyecto( pry_id ),
	CONSTRAINT pk_proyectopersona PRIMARY KEY ( prp_id )
 );

CREATE UNIQUE INDEX idx_proyectopersona_nombre ON proyectopersona (prp_per_id,prp_pry_id)
WHERE prp_activo = true;



-- Documentación de la tabla
COMMENT ON TABLE proyectopersona IS 'Tabla que almacena la relación entre personas y proyectos. Permite asignar múltiples personas a un mismo proyecto y viceversa.';

-- Documentación de cada columna
COMMENT ON COLUMN proyectopersona.prp_id IS 'Identificador único de la relación persona-proyecto (autoincremental).';
COMMENT ON COLUMN proyectopersona.prp_per_id IS 'Identificador de la persona asociada (FK hacia persona.per_id).';
COMMENT ON COLUMN proyectopersona.prp_pry_id IS 'Identificador del proyecto asociado (FK hacia proyecto.pry_id).';
COMMENT ON COLUMN proyectopersona.prp_crea IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN proyectopersona.prp_modifica IS 'Fecha y hora de última modificación del registro.';
COMMENT ON COLUMN proyectopersona.prp_activo IS 'Estado de la relación: TRUE (activa) o FALSE (inactiva).';


CREATE SEQUENCE seq_docmento START WITH 1 INCREMENT BY 1;

CREATE  TABLE documento ( 
	doc_id               bigint DEFAULT nextval('seq_docmento'::regclass) NOT NULL  ,
	doc_tipo             bigint  not null,
	doc_pry_id           bigint  not null,
	doc_descripcion      varchar(1000) not null,
	doc_texto            TEXT,
	doc_aprobado         boolean DEFAULT false,
	doc_crea             timestamp DEFAULT now() NOT NULL  ,
	doc_modifica         timestamp DEFAULT now() NOT NULL  ,
	doc_activo           boolean DEFAULT true,   
	CONSTRAINT fk_documento_dominio_tipoprod FOREIGN KEY ( doc_tipo ) REFERENCES dominio( dom_id ),  
	CONSTRAINT fk_documento_proyecto FOREIGN KEY ( doc_pry_id ) REFERENCES proyecto( pry_id ),
	CONSTRAINT Pk_documento PRIMARY KEY ( doc_id )
 );

CREATE INDEX idx_documento_tipodoc ON documento (doc_tipo,doc_descripcion);
CREATE INDEX idx_documento_texto ON documento (doc_texto);


-- Documentación de la tabla
COMMENT ON TABLE documento IS 'Tabla que almacena los documentos asociados a los proyectos, incluyendo su descripción, tipo y contenido en texto libre.';

-- Documentación de cada columna
COMMENT ON COLUMN documento.doc_id IS 'Identificador único del documento (autoincremental).';
COMMENT ON COLUMN documento.doc_tipo IS 'Tipo de documento, referenciado desde la tabla dominio.';
COMMENT ON COLUMN documento.doc_pry_id IS 'Proyecto al que pertenece el documento (FK hacia proyecto.pry_id).';
COMMENT ON COLUMN documento.doc_descripcion IS 'Descripción breve del documento (hasta 1000 caracteres).';
COMMENT ON COLUMN documento.doc_texto IS 'Contenido o cuerpo del documento en texto libre.';
COMMENT ON COLUMN documento.doc_crea IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN documento.doc_modifica IS 'Fecha y hora de última modificación del registro.';
COMMENT ON COLUMN documento.doc_activo IS 'Estado del documento: TRUE (activo) o FALSE (inactivo).';

-- Crear secuencia para ID de seguimiento
CREATE SEQUENCE seq_seguimiento START WITH 1 INCREMENT BY 1;

-- Crear tabla seguimiento
CREATE TABLE seguimiento ( 
    seg_id        bigint DEFAULT nextval('seq_seguimiento'::regclass) NOT NULL,
    seg_tipo      bigint NOT NULL,
    seg_doc_id    bigint NOT NULL,
    seg_per_id    bigint NOT NULL,
    seg_crea      timestamp DEFAULT now() NOT NULL,
    seg_modifica  timestamp DEFAULT now() NOT NULL,
    seg_activo    boolean DEFAULT true,
    CONSTRAINT fk_seguimiento_dominio_tipoprod FOREIGN KEY (seg_tipo) REFERENCES dominio(dom_id),
    CONSTRAINT fk_seguimiento_persona FOREIGN KEY (seg_per_id) REFERENCES persona(per_id),
    CONSTRAINT fk_seguimiento_documento FOREIGN KEY (seg_doc_id) REFERENCES documento(doc_id),
    CONSTRAINT pk_seguimiento PRIMARY KEY (seg_id)
);

-- Índices para optimización de búsquedas
CREATE INDEX idx_seguimiento_per_doc ON seguimiento (seg_doc_id, seg_per_id);
CREATE INDEX idx_seguimiento_persona ON seguimiento (seg_per_id);

-- Documentación de la tabla
COMMENT ON TABLE seguimiento IS 'Tabla que almacena el historial de seguimiento de documentos por persona, permitiendo registrar acciones y estados relacionados.';

-- Documentación de cada columna
COMMENT ON COLUMN seguimiento.seg_id IS 'Identificador único del registro de seguimiento (autoincremental).';
COMMENT ON COLUMN seguimiento.seg_tipo IS 'Tipo de seguimiento, referenciado desde la tabla dominio.';
COMMENT ON COLUMN seguimiento.seg_doc_id IS 'Documento asociado al seguimiento (FK hacia documento.doc_id).';
COMMENT ON COLUMN seguimiento.seg_per_id IS 'Persona que realiza o recibe el seguimiento (FK hacia persona.per_id).';
COMMENT ON COLUMN seguimiento.seg_crea IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN seguimiento.seg_modifica IS 'Fecha y hora de última modificación del registro.';
COMMENT ON COLUMN seguimiento.seg_activo IS 'Estado del seguimiento: TRUE (activo) o FALSE (inactivo).';



-- Crear secuencia para ID de seguimiento
CREATE SEQUENCE seq_flujoaprobacion START WITH 1 INCREMENT BY 1;



-- Crear tabla flujo de trabajo
CREATE TABLE flujoaprobacion ( 
    fab_id        bigint DEFAULT nextval('seq_flujoaprobacion'::regclass) NOT NULL,
    fab_estado    bigint NOT NULL,
    fab_doc_id    bigint NOT NULL,
    fab_per_id    bigint NOT NULL,
	fab_observacion      varchar(1000) default '',
    fab_crea      timestamp DEFAULT now() NOT NULL,
    fab_modifica  timestamp DEFAULT now() NOT NULL,
    fab_activo    boolean DEFAULT true,
    CONSTRAINT fk_flujoaprobacion_dominio_flujoaprobacion FOREIGN KEY (fab_estado) REFERENCES dominio(dom_id),
    CONSTRAINT fk_flujoaprobacion_persona FOREIGN KEY (fab_per_id) REFERENCES persona(per_id),
    CONSTRAINT fk_flujoaprobacion_documento FOREIGN KEY (fab_doc_id) REFERENCES documento(doc_id),
    CONSTRAINT pk_flujoaprobacion PRIMARY KEY (fab_id)
);

-- Índices para optimización de búsquedas
CREATE INDEX idx_flujoaprobacion_per_doc ON flujoaprobacion (fab_doc_id, fab_per_id);
CREATE INDEX idx_flujoaprobacion_persona ON flujoaprobacion (fab_per_id);
CREATE INDEX idx_flujoaprobacion_doc ON flujoaprobacion (fab_doc_id);

-- Documentación de la tabla
COMMENT ON TABLE flujoaprobacion IS 'Tabla que almacena el historial y flujo de aprobaciones de documentos por persona, permitiendo registrar el estados dentro del relacionados.';

-- Documentación de cada columna
COMMENT ON COLUMN flujoaprobacion.fab_id IS 'Identificador único del registro de seguimiento (autoincremental).';
COMMENT ON COLUMN flujoaprobacion.fab_estado IS 'Tipo de seguimiento, referenciado desde la tabla dominio.';
COMMENT ON COLUMN flujoaprobacion.fab_doc_id IS 'Documento asociado al seguimiento (FK hacia documento.doc_id).';
COMMENT ON COLUMN flujoaprobacion.fab_per_id IS 'Persona que realiza o recibe el seguimiento (FK hacia persona.per_id).';
COMMENT ON COLUMN flujoaprobacion.fab_observacion IS 'La obserbacion que justifica el estado en el flujo.';
COMMENT ON COLUMN flujoaprobacion.fab_crea IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN flujoaprobacion.fab_modifica IS 'Fecha y hora de última modificación del registro.';
COMMENT ON COLUMN flujoaprobacion.fab_activo IS 'Estado del seguimiento: TRUE (activo) o FALSE (inactivo).';




{
  "nombres": "Administador",
  "apellidos": "Sistema",
  "tipoDocumento": 
  {
    "id": 5,
    "agrupador": "dochumano",
    "valor": "Cedula",
    "fechaCreacion": "2025-08-07T18:21:02.831909",
    "fechaModificacion": "2025-08-07T18:21:02.831909",
    "activo": true
  },
  "numeroDocumento": 796390563,
  "email": "info@opiac.com",  
}


{
  "nombre": "Administrador",
  "apellido": "OPIC",
  "tipodoc": "5",
  "numerodoc": "796390563",
  "email": "info@opiac.com",
  "password": "Opiac79639056"
}


{
  "nombre": "Nombre  Tests01",
  "apellido": "Apellidos  Tests01",
  "numeroDocumento": "202508201536",
  "email": "test01@gmail.com",
  "password": "test1234",
  "rol": "2",
  "rols": 2,
  "tpoDocumento": "5",
  "tpoDocumentos": 5
}


CREATE  TABLE proyectoseguimineto ( 
	prs_id               bigint DEFAULT nextval('seq_proyectoseguimineto'::regclass) NOT NULL  ,
	prs_per_id           bigint not null, 
	prs_pry_id           bigint not null, 
	prs_recogePND        character varying(2500),
	prs_espertinte       bigint,
	prs_indicadores      character varying(2500),
	prs_estadoobservaciones      character varying(2500),
	prs_usopresupuestal  numeric(19,2) DEFAULT 0,	
	prs_usoadicion       boolean DEFAULT true,   	
	prs_crea             timestamp DEFAULT now() NOT NULL  ,
	prs_tiempoproyecto   timestamp ,
	prp_activo           boolean DEFAULT true,   	
	CONSTRAINT pk_proyectoseguimineto PRIMARY KEY ( prs_id )
 );
