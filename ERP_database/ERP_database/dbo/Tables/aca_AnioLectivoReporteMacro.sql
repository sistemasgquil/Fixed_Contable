CREATE TABLE [dbo].[aca_AnioLectivoReporteMacro] (
    [IdEmpresa]             INT             NOT NULL,
    [IdAnio]                INT             NOT NULL,
    [IdSede]                INT             NOT NULL,
    [IdCatalogoGrupo]       INT             NOT NULL,
    [Etiqueta]              VARCHAR (50)    NOT NULL,
    [Porcentaje]            DECIMAL (18, 2) NOT NULL,
    [IdUsuarioCreacion]     VARCHAR (200)   NULL,
    [FechaCreacion]         DATETIME        NULL,
    [IdUsuarioModificacion] VARCHAR (200)   NULL,
    [FechaModificacion]     DATETIME        NULL,
    [IdUsuarioAnulacion]    VARCHAR (200)   NULL,
    [FechaAnulacion]        DATETIME        NULL,
    [MotivoAnulacion]       VARCHAR (MAX)   NULL,
    CONSTRAINT [PK_aca_AnioLectivoReporteMacro] PRIMARY KEY CLUSTERED ([IdEmpresa] ASC, [IdAnio] ASC, [IdSede] ASC, [IdCatalogoGrupo] ASC)
);

