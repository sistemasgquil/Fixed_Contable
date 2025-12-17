CREATE TABLE [dbo].[aca_CorreoPorEstado] (
    [IdCatalogo] INT           NOT NULL,
    [Asunto]     VARCHAR (500) NOT NULL,
    [Cuerpo]     VARCHAR (MAX) NOT NULL,
    CONSTRAINT [PK_aca_CorreoPorEstado] PRIMARY KEY CLUSTERED ([IdCatalogo] ASC),
    CONSTRAINT [FK_aca_CorreoPorEstado_aca_Catalogo] FOREIGN KEY ([IdCatalogo]) REFERENCES [dbo].[aca_Catalogo] ([IdCatalogo])
);

