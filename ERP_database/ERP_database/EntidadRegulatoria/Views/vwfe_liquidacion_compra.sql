

CREATE VIEW [EntidadRegulatoria].[vwfe_liquidacion_compra]
AS
SELECT     dbo.cp_orden_giro.IdEmpresa, dbo.cp_orden_giro.IdCbteCble_Ogiro, dbo.cp_orden_giro.IdTipoCbte_Ogiro, dbo.cp_orden_giro.IdOrden_giro_Tipo, 
                      dbo.cp_orden_giro.IdProveedor,isnull( dbo.cp_orden_giro.SecuenciaProveedor,1)SecuenciaProveedor, dbo.cp_orden_giro.co_fechaOg, dbo.cp_orden_giro.co_serie, dbo.cp_orden_giro.co_factura, 
                      dbo.cp_orden_giro.co_FechaFactura, dbo.cp_orden_giro.co_FechaContabilizacion, dbo.cp_orden_giro.co_FechaFactura_vct, dbo.cp_orden_giro.co_plazo, 
                      dbo.cp_orden_giro.co_observacion, dbo.cp_orden_giro.co_subtotal_iva, dbo.cp_orden_giro.co_subtotal_siniva, dbo.cp_orden_giro.co_baseImponible, 
                      dbo.cp_orden_giro.co_Por_iva, dbo.cp_orden_giro.co_valoriva, dbo.cp_orden_giro.co_total, dbo.cp_orden_giro.co_valorpagar, dbo.cp_orden_giro.co_vaCoa, 
                      dbo.cp_orden_giro.PagoLocExt, dbo.cp_orden_giro.PaisPago, dbo.tb_persona.pe_Naturaleza, dbo.tb_persona.pe_nombreCompleto, dbo.tb_persona.pe_razonSocial, 
                      dbo.tb_persona.pe_apellido, dbo.tb_persona.pe_nombre, dbo.tb_persona.IdTipoDocumento, dbo.tb_persona.pe_cedulaRuc, dbo.tb_persona.pe_direccion, 
                      dbo.tb_persona.pe_telfono_Contacto, dbo.tb_persona.pe_celular, dbo.tb_persona.pe_correo, dbo.tb_persona.pe_sexo, dbo.tb_empresa.em_nombre, 
                      dbo.tb_empresa.RazonSocial, dbo.tb_empresa.NombreComercial,isnull( dbo.tb_empresa.ContribuyenteEspecial,'')ContribuyenteEspecial, dbo.tb_empresa.em_ruc, dbo.tb_empresa.em_direccion, 
                      dbo.cp_orden_giro.IdSucursal, dbo.cp_orden_giro.IdBodega, dbo.cp_orden_giro.IdSucursal_cxp
,ContribuyenteRimpe,NumeroAgenteDeRetencion
FROM         dbo.cp_orden_giro INNER JOIN
                      dbo.cp_proveedor ON dbo.cp_orden_giro.IdEmpresa = dbo.cp_proveedor.IdEmpresa AND dbo.cp_orden_giro.IdProveedor = dbo.cp_proveedor.IdProveedor INNER JOIN
                      dbo.tb_persona ON dbo.cp_proveedor.IdPersona = dbo.tb_persona.IdPersona INNER JOIN
                      dbo.tb_empresa ON dbo.cp_proveedor.IdEmpresa = dbo.tb_empresa.IdEmpresa INNER JOIN
                      dbo.cp_TipoDocumento ON dbo.cp_orden_giro.IdOrden_giro_Tipo = dbo.cp_TipoDocumento.CodTipoDocumento
WHERE     (dbo.cp_orden_giro.IdOrden_giro_Tipo = '03') AND (dbo.cp_orden_giro.Estado = 'A') AND (dbo.cp_orden_giro.aprobada_enviar_sri = 1) AND (NOT EXISTS
                                                  (SELECT     f1.IdEmpresa, f1.IdComprobante, f1.IdTipoDocumento, f1.IdEstado_cbte, f1.Cedula_Ruc, f1.Numero_Autorizacion, f1.RutaArchivo, 
                                                                           f1.Nombre_file, f1.s_XML, f1.Fecha_Emi_Fact, f1.Fecha_transaccion, f1.FechaAutorizacion, f1.ClaveContingencia, f1.EstadoDoc, f1.Error, 
                                                                           f1.IdEstadoProceso, f1.IdError_Sri, f1.RespuestaSRI, f1.Total, f1.Ambiente, f1.s_xml_bak, f1.Clave_Acceso, f2.IdEmpresa AS Expr1, 
                                                                           f2.RazonSocial, f2.NombreComercial, f2.RUC, f2.DirMatriz, f2.ContribuyenteEspecial, f2.ObligadoAllevarConta, f2.NombreCertificado, 
                                                                           f2.Clave_Certificado, f2.FechaValidez, f2.Estado, f2.logo, f2.Alias, f2.IdToquenAFirmar, f2.cod_Ambiente, f2.cod_TipoEmision, f2.url, 
                                                                           f2.Tipo_Notificacion_a_cliente, f2.Nemonico_RIDE, f2.Tipo_Base_Exterior, f2.cadena_conexion_Exterior, f2.Cod_Empresa_Para_DB_Ext, 
                                                                           f2.Formato_fecha_Base_ext, f2.Formato_hora_Base_ext, f2.Nombre_tabla_Base_ext
                                                    FROM          DBFacturacion_Electronica.dbo.tb_Comprobante AS f1 INNER JOIN
                                                                           DBFacturacion_Electronica.dbo.tb_Empresa AS f2 ON f1.IdEmpresa = f2.IdEmpresa
                                                    WHERE      (f2.RUC = dbo.tb_empresa.em_ruc) AND 
                                                                           (f1.IdComprobante = 'LC-'+ dbo.cp_orden_giro.co_serie+'-'+DBO.cp_orden_giro.co_factura))) 
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 2, @level0type = N'SCHEMA', @level0name = N'EntidadRegulatoria', @level1type = N'VIEW', @level1name = N'vwfe_liquidacion_compra';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane2', @value = N'th = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
      End
   End
   Begin CriteriaPane = 
      Begin ColumnWidths = 11
         Column = 1440
         Alias = 900
         Table = 1170
         Output = 720
         Append = 1400
         NewValue = 1170
         SortType = 1350
         SortOrder = 1410
         GroupBy = 1350
         Filter = 1350
         Or = 1350
         Or = 1350
         Or = 1350
      End
   End
End
', @level0type = N'SCHEMA', @level0name = N'EntidadRegulatoria', @level1type = N'VIEW', @level1name = N'vwfe_liquidacion_compra';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane1', @value = N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[40] 4[20] 2[20] 3) )"
      End
      Begin PaneConfiguration = 1
         NumPanes = 3
         Configuration = "(H (1 [50] 4 [25] 3))"
      End
      Begin PaneConfiguration = 2
         NumPanes = 3
         Configuration = "(H (1 [50] 2 [25] 3))"
      End
      Begin PaneConfiguration = 3
         NumPanes = 3
         Configuration = "(H (4 [30] 2 [40] 3))"
      End
      Begin PaneConfiguration = 4
         NumPanes = 2
         Configuration = "(H (1 [56] 3))"
      End
      Begin PaneConfiguration = 5
         NumPanes = 2
         Configuration = "(H (2 [66] 3))"
      End
      Begin PaneConfiguration = 6
         NumPanes = 2
         Configuration = "(H (4 [50] 3))"
      End
      Begin PaneConfiguration = 7
         NumPanes = 1
         Configuration = "(V (3))"
      End
      Begin PaneConfiguration = 8
         NumPanes = 3
         Configuration = "(H (1[56] 4[18] 2) )"
      End
      Begin PaneConfiguration = 9
         NumPanes = 2
         Configuration = "(H (1 [75] 4))"
      End
      Begin PaneConfiguration = 10
         NumPanes = 2
         Configuration = "(H (1[66] 2) )"
      End
      Begin PaneConfiguration = 11
         NumPanes = 2
         Configuration = "(H (4 [60] 2))"
      End
      Begin PaneConfiguration = 12
         NumPanes = 1
         Configuration = "(H (1) )"
      End
      Begin PaneConfiguration = 13
         NumPanes = 1
         Configuration = "(V (4))"
      End
      Begin PaneConfiguration = 14
         NumPanes = 1
         Configuration = "(V (2))"
      End
      ActivePaneConfig = 0
   End
   Begin DiagramPane = 
      Begin Origin = 
         Top = 0
         Left = 0
      End
      Begin Tables = 
         Begin Table = "cp_orden_giro"
            Begin Extent = 
               Top = 7
               Left = 48
               Bottom = 311
               Right = 355
            End
            DisplayFlags = 280
            TopColumn = 45
         End
         Begin Table = "cp_proveedor"
            Begin Extent = 
               Top = 175
               Left = 48
               Bottom = 338
               Right = 322
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_persona"
            Begin Extent = 
               Top = 343
               Left = 48
               Bottom = 506
               Right = 322
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_empresa"
            Begin Extent = 
               Top = 511
               Left = 48
               Bottom = 674
               Right = 305
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "cp_TipoDocumento"
            Begin Extent = 
               Top = 6
               Left = 533
               Bottom = 169
               Right = 851
            End
            DisplayFlags = 280
            TopColumn = 1
         End
      End
   End
   Begin SQLPane = 
   End
   Begin DataPane = 
      Begin ParameterDefaults = ""
      End
      Begin ColumnWidths = 48
         Width = 284
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Wid', @level0type = N'SCHEMA', @level0name = N'EntidadRegulatoria', @level1type = N'VIEW', @level1name = N'vwfe_liquidacion_compra';

