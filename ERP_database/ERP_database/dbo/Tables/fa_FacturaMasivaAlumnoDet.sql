CREATE TABLE [dbo].[fa_FacturaMasivaAlumnoDet] (
    [IdFacturaMasivaAlumnoDet] INT             IDENTITY (1, 1) NOT NULL,
    [IdFacturaMasivaAlumno]    INT             NOT NULL,
    [IdEmpresa]                INT             NOT NULL,
    [IdMatricula]              NUMERIC (18)    NOT NULL,
    [IdPeriodo]                INT             NOT NULL,
    [IdRubro]                  INT             NOT NULL,
    [IdAnio]                   INT             NOT NULL,
    [IdPlantilla]              INT             NOT NULL,
    [IdSede]                   INT             NULL,
    [IdNivel]                  INT             NULL,
    [IdJornada]                INT             NULL,
    [IdCurso]                  INT             NULL,
    [IdParalelo]               INT             NULL,
    [IdMecanismo]              NUMERIC (18)    NOT NULL,
    [IdProducto]               NUMERIC (18)    NOT NULL,
    [EnMatricula]              BIT             NOT NULL,
    [Subtotal]                 NUMERIC (18, 2) NOT NULL,
    [IdCod_Impuesto_Iva]       VARCHAR (50)    NOT NULL,
    [Porcentaje]               NUMERIC (18, 2) NOT NULL,
    [ValorIVA]                 NUMERIC (18, 2) NOT NULL,
    [Total]                    NUMERIC (18, 2) NOT NULL,
    [IdSucursal]               INT             NULL,
    [IdBodega]                 INT             NULL,
    [IdCbteVta]                NUMERIC (18)    NULL,
    [FechaFacturacion]         DATETIME        NULL,
    [vt_detallexItems]         NVARCHAR (MAX)  NULL,
    [PrecioUnitario]           NUMERIC (18, 2) NULL,
    [PorcentajeDescuento]      FLOAT (53)      NULL,
    [ValorDescuento]           NUMERIC (18, 2) NULL,
    CONSTRAINT [PK_fa_FacturaMasivaAlumnoDet] PRIMARY KEY CLUSTERED ([IdFacturaMasivaAlumnoDet] ASC),
    CONSTRAINT [FK_fa_FacturaMasivaAlumnoDet_aca_Matricula_Rubro] FOREIGN KEY ([IdEmpresa], [IdMatricula], [IdPeriodo], [IdRubro]) REFERENCES [dbo].[aca_Matricula_Rubro] ([IdEmpresa], [IdMatricula], [IdPeriodo], [IdRubro]),
    CONSTRAINT [FK_fa_FacturaMasivaAlumnoDet_fa_FacturaMasivaAlumno] FOREIGN KEY ([IdFacturaMasivaAlumno]) REFERENCES [dbo].[fa_FacturaMasivaAlumno] ([IdFacturaMasivaAlumno])
);





