CREATE TABLE [dbo].[aca_MatriculaCambioRepresentante] (
    [IdMatriculaCambioRepresentante] INT           NOT NULL,
    [IdEmpresa]                      INT           NOT NULL,
    [IdMatricula]                    NUMERIC (18)  NOT NULL,
    [Fecha]                          DATE          NOT NULL,
    [Observacion]                    VARCHAR (MAX) NULL,
    [IdPersonaRepresentanteAnterior] NUMERIC (18)  NOT NULL,
    [IdPersonaRepresentanteActual]   NUMERIC (18)  NULL,
    [IdPersonaFacturaAnterior]       NUMERIC (18)  NOT NULL,
    [IdPersonaFacturaActual]         NUMERIC (18)  NULL,
    [IdUsuarioCreacion]              VARCHAR (200) NULL,
    [FechaCreacion]                  DATETIME      NULL,
    CONSTRAINT [PK_aca_MatriculaCambioRepresentante] PRIMARY KEY CLUSTERED ([IdMatriculaCambioRepresentante] ASC),
    CONSTRAINT [FK_aca_MatriculaCambioRepresentante_aca_Matricula] FOREIGN KEY ([IdEmpresa], [IdMatricula]) REFERENCES [dbo].[aca_Matricula] ([IdEmpresa], [IdMatricula]),
    CONSTRAINT [FK_aca_MatriculaCambioRepresentante_tb_persona] FOREIGN KEY ([IdPersonaRepresentanteAnterior]) REFERENCES [dbo].[tb_persona] ([IdPersona]),
    CONSTRAINT [FK_aca_MatriculaCambioRepresentante_tb_persona1] FOREIGN KEY ([IdPersonaRepresentanteActual]) REFERENCES [dbo].[tb_persona] ([IdPersona]),
    CONSTRAINT [FK_aca_MatriculaCambioRepresentante_tb_persona2] FOREIGN KEY ([IdPersonaFacturaActual]) REFERENCES [dbo].[tb_persona] ([IdPersona]),
    CONSTRAINT [FK_aca_MatriculaCambioRepresentante_tb_persona3] FOREIGN KEY ([IdPersonaFacturaAnterior]) REFERENCES [dbo].[tb_persona] ([IdPersona])
);

