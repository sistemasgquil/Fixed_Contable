CREATE TABLE [dbo].[aca_AcuerdoParrafoAdicional] (
    [IdAcuerdoParrafo]      INT           IDENTITY (1, 1) NOT NULL,
    [IdEmpresa]             INT           NOT NULL,
    [Descripcion]           VARCHAR (100) NOT NULL,
    [Parrafo]               VARCHAR (MAX) NOT NULL,
    [Estado]                BIT           NOT NULL,
    [IdUsuarioCreacion]     VARCHAR (200) NULL,
    [FechaCreacion]         DATETIME      NULL,
    [IdUsuarioModificacion] VARCHAR (200) NULL,
    [FechaModificacion]     DATETIME      NULL,
    [IdUsuarioAnulacion]    VARCHAR (200) NULL,
    [FechaAnulacion]        DATETIME      NULL,
    [MotivoAnulacion]       VARCHAR (MAX) NULL,
    CONSTRAINT [PK_aca_AcuerdoParrafoAdicional] PRIMARY KEY CLUSTERED ([IdAcuerdoParrafo] ASC),
    CONSTRAINT [FK_aca_AcuerdoParrafoAdicional_tb_empresa] FOREIGN KEY ([IdEmpresa]) REFERENCES [dbo].[tb_empresa] ([IdEmpresa])
);



