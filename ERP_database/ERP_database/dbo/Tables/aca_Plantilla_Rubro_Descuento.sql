CREATE TABLE [dbo].[aca_Plantilla_Rubro_Descuento] (
    [iID]                        NUMERIC (18)    IDENTITY (1, 1) NOT NULL,
    [IdEmpresa]                  INT             NOT NULL,
    [IdAnio]                     INT             NOT NULL,
    [IdPlantilla]                INT             NOT NULL,
    [IdRubro]                    INT             NOT NULL,
    [Nivel]                      INT             NOT NULL,
    [TipoDescuento_descuentoDet] VARCHAR (1)     NOT NULL,
    [Valor_descuentoDet]         NUMERIC (18, 2) NOT NULL,
    CONSTRAINT [PK_aca_Plantilla_Rubro_Descuento] PRIMARY KEY CLUSTERED ([iID] ASC),
    CONSTRAINT [FK_aca_Plantilla_Rubro_Descuento_aca_Plantilla_Rubro] FOREIGN KEY ([IdEmpresa], [IdAnio], [IdPlantilla], [IdRubro]) REFERENCES [dbo].[aca_Plantilla_Rubro] ([IdEmpresa], [IdAnio], [IdPlantilla], [IdRubro])
);

