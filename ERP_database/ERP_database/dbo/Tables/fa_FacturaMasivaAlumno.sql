CREATE TABLE [dbo].[fa_FacturaMasivaAlumno] (
    [IdFacturaMasivaAlumno] INT           IDENTITY (1, 1) NOT NULL,
    [IdEmpresa]             INT           NOT NULL,
    [IdSucursal]            INT           NOT NULL,
    [IdBodega]              INT           NOT NULL,
    [IdAlumno]              NUMERIC (18)  NOT NULL,
    [IdCliente]             NUMERIC (18)  NOT NULL,
    [IdVendedor]            INT           NOT NULL,
    [IdNivel]               INT           NOT NULL,
    [IdCatalogo_FormaPago]  VARCHAR (15)  NULL,
    [vt_fecha]              DATETIME      NOT NULL,
    [vt_plazo]              NUMERIC (10)  NOT NULL,
    [vt_fech_venc]          DATETIME      NOT NULL,
    [vt_tipo_venta]         VARCHAR (20)  NOT NULL,
    [vt_Observacion]        VARCHAR (500) NOT NULL,
    [Estado]                CHAR (1)      NOT NULL,
    [IdCaja]                INT           NOT NULL,
    [IdPuntoVta]            INT           NULL,
    [IdEmpresa_rol]         INT           NULL,
    [IdEmpleado]            NUMERIC (18)  NULL,
    [IdUsuario]             VARCHAR (20)  NULL,
    [Fecha_Transaccion]     DATETIME      NULL,
    [IdUsuarioUltModi]      VARCHAR (20)  NULL,
    [Fecha_UltMod]          DATETIME      NULL,
    [IdUsuarioUltAnu]       VARCHAR (20)  NULL,
    [Fecha_UltAnu]          DATETIME      NULL,
    [MotivoAnulacion]       VARCHAR (100) NULL,
    CONSTRAINT [PK_fa_FacturaMasivaAlumno] PRIMARY KEY CLUSTERED ([IdFacturaMasivaAlumno] ASC),
    CONSTRAINT [FK_fa_FacturaMasivaAlumno_aca_Alumno] FOREIGN KEY ([IdEmpresa], [IdAlumno]) REFERENCES [dbo].[aca_Alumno] ([IdEmpresa], [IdAlumno]),
    CONSTRAINT [FK_fa_FacturaMasivaAlumno_caj_Caja] FOREIGN KEY ([IdEmpresa], [IdCaja]) REFERENCES [dbo].[caj_Caja] ([IdEmpresa], [IdCaja]),
    CONSTRAINT [FK_fa_FacturaMasivaAlumno_fa_catalogo] FOREIGN KEY ([IdCatalogo_FormaPago]) REFERENCES [dbo].[fa_catalogo] ([IdCatalogo]),
    CONSTRAINT [FK_fa_FacturaMasivaAlumno_fa_cliente] FOREIGN KEY ([IdEmpresa], [IdCliente]) REFERENCES [dbo].[fa_cliente] ([IdEmpresa], [IdCliente]),
    CONSTRAINT [FK_fa_FacturaMasivaAlumno_fa_NivelDescuento] FOREIGN KEY ([IdEmpresa], [IdNivel]) REFERENCES [dbo].[fa_NivelDescuento] ([IdEmpresa], [IdNivel]),
    CONSTRAINT [FK_fa_FacturaMasivaAlumno_fa_Vendedor] FOREIGN KEY ([IdEmpresa], [IdVendedor]) REFERENCES [dbo].[fa_Vendedor] ([IdEmpresa], [IdVendedor]),
    CONSTRAINT [FK_fa_FacturaMasivaAlumno_ro_empleado] FOREIGN KEY ([IdEmpresa_rol], [IdEmpleado]) REFERENCES [dbo].[ro_empleado] ([IdEmpresa], [IdEmpleado]),
    CONSTRAINT [FK_fa_FacturaMasivaAlumno_tb_bodega] FOREIGN KEY ([IdEmpresa], [IdSucursal], [IdBodega]) REFERENCES [dbo].[tb_bodega] ([IdEmpresa], [IdSucursal], [IdBodega])
);







