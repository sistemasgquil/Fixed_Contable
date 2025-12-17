CREATE TABLE [dbo].[Tmpaca_MatriculaCalificacionCualitativa] (
    [IdEmpresa]                 INT           NOT NULL,
    [IdMatricula]               NUMERIC (18)  NOT NULL,
    [IdMateria]                 INT           NOT NULL,
    [IdCatalogoParcial]         INT           NOT NULL,
    [IdProfesor]                NUMERIC (18)  NULL,
    [IdCalificacionCualitativa] INT           NULL,
    [Conducta]                  INT           NULL,
    [MotivoConducta]            VARCHAR (MAX) NULL,
    [IdUsuarioCreacion]         VARCHAR (200) NULL,
    [FechaCreacion]             DATETIME      NULL,
    [IdUsuarioModificacion]     VARCHAR (200) NULL,
    [FechaModificacion]         DATETIME      NULL,
    CONSTRAINT [PK_Tmpaca_MatriculaCalificacionCualitativa] PRIMARY KEY CLUSTERED ([IdEmpresa] ASC, [IdMatricula] ASC, [IdMateria] ASC, [IdCatalogoParcial] ASC)
);

