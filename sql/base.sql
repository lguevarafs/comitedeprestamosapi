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










CREATE SEQUENCE seq_persona START WITH 1 INCREMENT BY 1;

CREATE  TABLE persona ( 
	per_id               bigint DEFAULT nextval('seq_persona'::regclass) NOT NULL  ,
	per_nombres          varchar(120) not null    ,
	per_apellidos        varchar(200) not null   ,
	per_tipodocumento    bigint not null,
	per_numerodocumento  bigint not null,
	per_email            varchar(200) not null   ,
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

CREATE UNIQUE INDEX idx_personarol_per_rol ON personarol (prl_id_per,prl_id_rol);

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

CREATE UNIQUE INDEX idx_rolmenu_ops_rol ON rolmenu (rme_id_men,rme_id_rol);

-- Documentación de la tabla
COMMENT ON TABLE rolmenu IS 'Tabla que gestiona la relación entre roles y menús del sistema. Determina qué opciones del sistema son accesibles para cada rol.';

-- Documentación de cada columna
COMMENT ON COLUMN rolmenu.rme_id IS 'Identificador único de la relación rol-menú (autoincremental).';
COMMENT ON COLUMN rolmenu.rme_id_men IS 'Identificador del menú (FK hacia opciones.ops_id).';
COMMENT ON COLUMN rolmenu.rme_id_rol IS 'Identificador del rol (FK hacia dominio.dom_id).';
COMMENT ON COLUMN rolmenu.rme_crea IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN rolmenu.rme_modifica IS 'Fecha y hora de última modificación del registro.';
COMMENT ON COLUMN rolmenu.rme_activo IS 'Estado de la relación: TRUE (activa) o FALSE (inactiva).';


CREATE SEQUENCE seq_proyecto START WITH 1 INCREMENT BY 1;


CREATE  TABLE proyecto ( 
	pry_id               bigint DEFAULT nextval('seq_proyecto'::regclass) NOT NULL  ,
	pry_padre            bigint DEFAULT 0, 
	pry_nombres          varchar(520) not null,
    pry_entidad_competente_general bigint NOT NULL,
    pry_responsable_seguiimento bigint NOT NULL,
    pry_ciudad character varying(250) NOT NULL,
    pry_eje_tema character varying(512) NOT NULL,
    pry_entidad_competente_detallado character varying(1000),
    pry_coordinacion bigint NOT NULL,
    pry_valorpresupuestal money DEFAULT 0,	
	pry_fecha            timestamp DEFAULT now() NOT NULL  , 
	pry_crea             timestamp DEFAULT now() NOT NULL  ,
	pry_modifica         timestamp DEFAULT now() NOT NULL  ,
	pry_activo           boolean DEFAULT true,   	
	CONSTRAINT fk_proyecto_entidad_competente_general FOREIGN KEY ( pry_entidad_competente_general ) REFERENCES dominio( dom_id ), 
	CONSTRAINT fk_proyecto_responsable_seguiimento FOREIGN KEY ( pry_responsable_seguiimento ) REFERENCES dominio( dom_id ), 
	CONSTRAINT fk_proyecto_coordinacion FOREIGN KEY ( pry_coordinacion ) REFERENCES dominio( dom_id ), 
	CONSTRAINT pk_proyecto PRIMARY KEY ( pry_id )
 );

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
	prs_usopresupuestal money DEFAULT 0,	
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
COMMENT ON COLUMN proyectoseguimineto.prs_per_id IS 'Identificador del proyectoseguimineto padre. Si es 0, el proyectoseguimineto no tiene padre.';
COMMENT ON COLUMN proyectoseguimineto.prs_estadoobservaciones IS 'Nombre del proyectoseguimineto. Es único en el sistema.';
COMMENT ON COLUMN proyectoseguimineto.prs_crea IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN proyectoseguimineto.prs_modifica IS 'Fecha y hora de última modificación del registro.';
-- COMMENT ON COLUMN proyectoseguimineto.prs_entidad_competente_general IS 'Identificador del dominio EntidadCompetenteGeneral.';
-- COMMENT ON COLUMN proyectoseguimineto.prs_responsable_seguiimento IS 'Identificador  del dominio responsableSeguimientoMRA_OPIAC.';
-- COMMENT ON COLUMN proyectoseguimineto.prs_ciudad IS 'La ciudad del proyectoseguimineto.';
-- COMMENT ON COLUMN proyectoseguimineto.prs_eje_tema IS 'Ejedel tema.';
-- COMMENT ON COLUMN proyectoseguimineto.prs_entidad_competente_detallado IS 'Detalle en texto asociado a la entidad competente.';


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

CREATE UNIQUE INDEX idx_proyectopersona_nombre ON proyectopersona (prp_per_id,prp_pry_id);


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