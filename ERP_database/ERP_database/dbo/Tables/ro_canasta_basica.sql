CREATE TABLE [dbo].[ro_canasta_basica] (
    [Anio]                   INT           NOT NULL,
    [valorCanasta]           FLOAT (53)    NOT NULL,
    [MultiploCanastaBasica]  FLOAT (53)    NOT NULL,
    [MultiploFraccionBasica] FLOAT (53)    NOT NULL,
    [Observacion]            VARCHAR (MAX) NOT NULL,
    [IdUsuario]              VARCHAR (50)  NOT NULL,
    [IdUsuarioUltMod]        VARCHAR (50)  NULL,
    [FechaTansaccion]        DATE          NULL,
    [FechaUltModi]           DATE          NULL,
    CONSTRAINT [PK_ro_canasta_basica] PRIMARY KEY CLUSTERED ([Anio] ASC)
);

