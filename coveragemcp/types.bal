import ballerina/constraint;

# Objeto que contiene los datos de identificación del paciente 
# Para las llaves se deben usar las parametricas de llaves 'Patient'. 
# Para los valores en la llave 'TIPO_IDENTIFICACION' responde el codigo legal de la parametrica de BH 'TipoIdentificacion'
public type coverageRequest_patient record {
    # Identifica los tipos y números de identificación
    coverageHeader_patient_identifier[] identifier?;
};

# Contiene la información de la forma de atención a la prestación
public type coverageRequest_encounter record {
    # Tipo de atencion
    coverageRequest_encounter_class 'class?;
};

# Prestaciones a validar el estado habilitado
public type coverageRequest_procedure record {
    # Identifica codigos de la prestacion,  Para las llaves se deben usar las parametricas de llaves 'Procedure':
    coverageHeader_patient_identifier[] identifier;
    # Contiene la información de la forma de atención a la prestación
    coverageRequest_encounter encounter?;
    # Cantidad de la prestación, no es obligatorio, por defecto es 1
    decimal quantity?;
};

# Datos de la aseguradora. Para las llaves se deben usar las parametricas de llaves 'InsurancePlan' (CODIGO_PRODUCTO). 
# Para los valores estan dados por la parametrica 'Producto'
public type coverageHeader_coverage_insurancePlan record {
    # Elemento que define el valor
    @constraint:String {maxLength: 200}
    string 'type?;
    # El valor del identificador
    @constraint:String {maxLength: 60}
    string value?;
};

# Filtro de pacientes
public type coverageHeader_patient record {
    # Identifica los tipos y números de identificación
    coverageHeader_patient_identifier[] identifier?;
    # Edad minima de la persona en años, solo aplica cuando el swFamily se encuentra en true
    decimal minAge?;
    # Edad maxima de la persona en años, solo aplica cuando el swFamily se encuentra en true
    decimal maxAge?;
    # Codigo del parentesco de la persona, los valores de domino estan dado por la parametrica 'Parentesco' (codigoLegal), solo aplica cuando el swFamily se encuentra en true 
    decimal relationship?;
};

public type coverageRequest_body record {
    # Objeto que contiene los datos de identificación del paciente 
    # Para las llaves se deben usar las parametricas de llaves 'Patient'. 
    # Para los valores en la llave 'TIPO_IDENTIFICACION' responde el codigo legal de la parametrica de BH 'TipoIdentificacion'
    coverageRequest_patient patient;
    # Objeto que contiene los datos del contrato.
    coverageHeader_coverage coverage;
    # Datos de las prestaciones a consultar
    coverageRequest_procedure[] procedure;
    # Datos de los prestadores
    @constraint:Array {maxLength: 2, minLength: 1}
    coverageRequest_practitioner[] practitioner?;
    # Fecha de la cual se va a consultar el estado habilitado del usuario, si se desea
    string date?;
};

# Tipo de atencion
public type coverageRequest_encounter_class record {
    # Codigo del tipo de atención
    decimal code?;
};

public type coverageHeader_body record {
    # Filtro de pacientes
    coverageHeader_patient patient?;
    # Objeto que contiene los datos del contrato.
    coverageHeader_coverage coverage?;
    # Indica si en los campos de respuesta debe traer los pacientes del contrato
    boolean swFamily?;
    # Indica si debe traer solamente el ultimo o ultimos contratos vigentes a la fecha de la consulta por producto plan
    boolean lastValid?;
    # Fecha de prestación del servicio
    string date?;
};

# Prestadores remitentes y practicantes
public type coverageRequest_practitioner record {
    # Identifica los tipos y números de identificación y codigo de sucursal de los prestadores. 
    # Para las llaves se deben usar las parametricas de llaves 'Practitioner'. 
    # Para los valores en la llave 'TIPO_IDENTIFICACION' responde el codigo legal de la parametrica de BH 'TipoIdentificacion'
    coverageHeader_patient_identifier[] identifier?;
    # Rol del prestador en la atencion, como minimo siempre debe estar el rol PRACTICANTE
    "REMITENTE"|"PRACTICANTE" role?;
};

# Objeto identificador de una entidad
public type coverageHeader_patient_identifier record {
    # Elemento que define el valor
    @constraint:String {maxLength: 200}
    string 'type;
    # El valor del identificador
    @constraint:String {maxLength: 60}
    string value;
};

# Objeto que contiene los datos del contrato.
public type coverageHeader_coverage record {
    # Datos de la aseguradora. Para las llaves se deben usar las parametricas de llaves 'InsurancePlan' (CODIGO_PRODUCTO). 
    # Para los valores estan dados por la parametrica 'Producto'
    coverageHeader_coverage_insurancePlan insurancePlan?;
    # Identifica codigos que identifica el contrato. Para las llaves se deben usar las parametricas de llaves 'Contract' en donde los valores la llave 'PLAN' esta dada por la parametrica 'Plan'.
    coverageHeader_patient_identifier[] contract?;
};
