CREATE TABLE [dbo].[aca_AnioLectivoCalificacionParticipacionHistorico] (
    [IdEmpresa]     INT             NOT NULL,
    [IdAnio]        INT             NOT NULL,
    [IdAlumno]      NUMERIC (18)    NOT NULL,
    [IdSede]        INT             NOT NULL,
    [IdNivel]       INT             NOT NULL,
    [IdJornada]     INT             NOT NULL,
    [IdCurso]       INT             NOT NULL,
    [IdTematica]    INT             NOT NULL,
    [IdCampoAccion] INT             NOT NULL,
    [PromedioFinal] NUMERIC (18, 2) NULL,
    CONSTRAINT [PK_aca_AnioLectivoCalificacionParticipacionHistorico] PRIMARY KEY CLUSTERED ([IdEmpresa] ASC, [IdAnio] ASC, [IdAlumno] ASC),
    CONSTRAINT [FK_aca_AnioLectivoCalificacionParticipacionHistorico_aca_AnioLectivo_Jornada_Curso] FOREIGN KEY ([IdEmpresa], [IdAnio], [IdSede], [IdNivel], [IdJornada], [IdCurso]) REFERENCES [dbo].[aca_AnioLectivo_Jornada_Curso] ([IdEmpresa], [IdAnio], [IdSede], [IdNivel], [IdJornada], [IdCurso]),
    CONSTRAINT [FK_aca_AnioLectivoCalificacionParticipacionHistorico_aca_AnioLectivo_Tematica] FOREIGN KEY ([IdEmpresa], [IdAnio], [IdTematica], [IdCampoAccion]) REFERENCES [dbo].[aca_AnioLectivo_Tematica] ([IdEmpresa], [IdAnio], [IdTematica], [IdCampoAccion])
);

