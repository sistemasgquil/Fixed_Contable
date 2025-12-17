CREATE TABLE [dbo].[aca_AnioLectivo_PeriodoDet] (
    [IdDet]                 INT           IDENTITY (1, 1) NOT NULL,
    [IdEmpresa]             INT           NOT NULL,
    [IdPeriodo]             INT           NOT NULL,
    [FechaDesde]            DATE          NOT NULL,
    [FechaHasta]            DATE          NOT NULL,
    [Nivel]                 INT           NOT NULL,
    [IdUsuarioCreacion]     VARCHAR (200) NOT NULL,
    [FechaCreacion]         DATETIME      NOT NULL,
    [IdUsuarioModificacion] VARCHAR (200) NULL,
    [FechaModificacion]     DATETIME      NULL,
    CONSTRAINT [PK_aca_AnioLectivo_PeriodoDet_1] PRIMARY KEY CLUSTERED ([IdDet] ASC),
    CONSTRAINT [FK_aca_AnioLectivo_PeriodoDet_aca_AnioLectivo_Periodo] FOREIGN KEY ([IdEmpresa], [IdPeriodo]) REFERENCES [dbo].[aca_AnioLectivo_Periodo] ([IdEmpresa], [IdPeriodo])
);











