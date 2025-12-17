CREATE TABLE [dbo].[aca_MatriculaGrado] (
    [IdEmpresa]             INT             NOT NULL,
    [IdMatricula]           NUMERIC (18)    NOT NULL,
    [CalificacionGrado]     NUMERIC (18, 2) NULL,
    [IdUsuarioCreacion]     VARCHAR (200)   NULL,
    [FechaCreacion]         DATETIME        NULL,
    [IdUsuarioModificacion] VARCHAR (200)   NULL,
    [FechaModificacion]     DATETIME        NULL,
    CONSTRAINT [PK_aca_MatriculaGrado] PRIMARY KEY CLUSTERED ([IdEmpresa] ASC, [IdMatricula] ASC),
    CONSTRAINT [FK_aca_MatriculaGrado_aca_Matricula] FOREIGN KEY ([IdEmpresa], [IdMatricula]) REFERENCES [dbo].[aca_Matricula] ([IdEmpresa], [IdMatricula])
);

