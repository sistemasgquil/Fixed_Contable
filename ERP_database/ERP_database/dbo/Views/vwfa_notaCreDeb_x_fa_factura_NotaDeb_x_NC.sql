CREATE VIEW dbo.vwfa_notaCreDeb_x_fa_factura_NotaDeb_x_NC
AS
SELECT dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdEmpresa_nt, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdSucursal_nt, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdBodega_nt, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdNota_nt, 
                  dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.secuencia, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdEmpresa_fac_nd_doc_mod, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdSucursal_fac_nd_doc_mod, 
                  dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdBodega_fac_nd_doc_mod, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdCbteVta_fac_nd_doc_mod, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.vt_tipoDoc, 
                  dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.Valor_Aplicado, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.fecha_cruce, dbo.fa_factura.vt_serie1, dbo.fa_factura.vt_serie2, dbo.fa_factura.vt_NumFactura, dbo.fa_factura.vt_fecha, 
                  dbo.fa_factura.vt_fech_venc, dbo.fa_cliente.IdCliente, dbo.tb_persona.pe_nombreCompleto AS nom_Cliente, dbo.fa_factura.vt_Observacion, SUM(dbo.fa_factura_det.vt_total) AS vt_total, CASE WHEN fa_factura.vt_serie1 IS NULL 
                  THEN fa_factura.vt_tipoDoc + ' # ' + CAST(fa_factura.IdCbteVta AS varchar) ELSE (fa_factura.vt_tipoDoc + ' # ' + fa_factura.vt_serie1 + '-' + fa_factura.vt_serie2 + '-' + fa_factura.vt_NumFactura) END AS num_doc
FROM     dbo.fa_factura WITH (nolock) INNER JOIN
                  dbo.tb_persona WITH (nolock) INNER JOIN
                  dbo.fa_cliente WITH (nolock) ON dbo.tb_persona.IdPersona = dbo.fa_cliente.IdPersona ON dbo.fa_factura.IdEmpresa = dbo.fa_cliente.IdEmpresa AND dbo.fa_factura.IdCliente = dbo.fa_cliente.IdCliente INNER JOIN
                  dbo.fa_factura_det WITH (nolock) ON dbo.fa_factura.IdEmpresa = dbo.fa_factura_det.IdEmpresa AND dbo.fa_factura.IdSucursal = dbo.fa_factura_det.IdSucursal AND dbo.fa_factura.IdBodega = dbo.fa_factura_det.IdBodega AND 
                  dbo.fa_factura.IdCbteVta = dbo.fa_factura_det.IdCbteVta INNER JOIN
                  dbo.fa_notaCreDeb_x_fa_factura_NotaDeb WITH (nolock) ON dbo.fa_factura.IdEmpresa = dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdEmpresa_fac_nd_doc_mod AND 
                  dbo.fa_factura.IdSucursal = dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdSucursal_fac_nd_doc_mod AND dbo.fa_factura.IdBodega = dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdBodega_fac_nd_doc_mod AND 
                  dbo.fa_factura.IdCbteVta = dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdCbteVta_fac_nd_doc_mod AND dbo.fa_factura.vt_tipoDoc = dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.vt_tipoDoc
GROUP BY dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdEmpresa_nt, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdSucursal_nt, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdBodega_nt, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdNota_nt, 
                  dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.secuencia, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdEmpresa_fac_nd_doc_mod, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdSucursal_fac_nd_doc_mod, 
                  dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdBodega_fac_nd_doc_mod, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdCbteVta_fac_nd_doc_mod, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.vt_tipoDoc, 
                  dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.Valor_Aplicado, dbo.fa_cliente.IdCliente, dbo.tb_persona.pe_nombreCompleto, dbo.fa_factura.vt_serie1, dbo.fa_factura.vt_serie2, dbo.fa_factura.vt_NumFactura, dbo.fa_factura.vt_fecha, 
                  dbo.fa_factura.vt_fech_venc, dbo.fa_factura.vt_Observacion, dbo.fa_factura.vt_tipoDoc, dbo.fa_factura.IdCbteVta, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.fecha_cruce
UNION
SELECT fa_notaCreDeb_x_fa_factura_NotaDeb.IdEmpresa_nt, fa_notaCreDeb_x_fa_factura_NotaDeb.IdSucursal_nt, fa_notaCreDeb_x_fa_factura_NotaDeb.IdBodega_nt, fa_notaCreDeb_x_fa_factura_NotaDeb.IdNota_nt, 
                  fa_notaCreDeb_x_fa_factura_NotaDeb.secuencia, fa_notaCreDeb_x_fa_factura_NotaDeb.IdEmpresa_fac_nd_doc_mod, fa_notaCreDeb_x_fa_factura_NotaDeb.IdSucursal_fac_nd_doc_mod, 
                  fa_notaCreDeb_x_fa_factura_NotaDeb.IdBodega_fac_nd_doc_mod, fa_notaCreDeb_x_fa_factura_NotaDeb.IdCbteVta_fac_nd_doc_mod, fa_notaCreDeb_x_fa_factura_NotaDeb.vt_tipoDoc, 
                  fa_notaCreDeb_x_fa_factura_NotaDeb.Valor_Aplicado, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.fecha_cruce, fa_notaCreDeb.Serie1, fa_notaCreDeb.Serie2, fa_notaCreDeb.NumNota_Impresa, fa_notaCreDeb.no_fecha, 
                  fa_notaCreDeb.no_fecha_venc, fa_cliente.IdCliente, tb_persona.pe_nombreCompleto AS nom_Cliente, fa_notaCreDeb.sc_observacion, SUM(fa_notaCreDeb_det.sc_total) AS sc_total, CASE WHEN fa_notaCreDeb.Serie1 IS NULL 
                  THEN fa_notaCreDeb.CodDocumentoTipo + ' # ' + cast(fa_notaCreDeb.IdNota AS varchar) ELSE (fa_notaCreDeb.CodDocumentoTipo + ' # ' + fa_notaCreDeb.Serie1 + '-' + fa_notaCreDeb.Serie2 + '-' + fa_notaCreDeb.NumNota_Impresa) 
                  END AS num_doc
FROM     fa_notaCreDeb_x_fa_factura_NotaDeb WITH (nolock) INNER JOIN
                  tb_persona WITH (nolock) INNER JOIN
                  fa_cliente WITH (nolock) ON tb_persona.IdPersona = fa_cliente.IdPersona INNER JOIN
                  fa_notaCreDeb WITH (nolock) ON fa_cliente.IdCliente = fa_notaCreDeb.IdCliente AND fa_cliente.IdEmpresa = fa_notaCreDeb.IdEmpresa ON fa_notaCreDeb_x_fa_factura_NotaDeb.IdEmpresa_fac_nd_doc_mod = fa_notaCreDeb.IdEmpresa AND 
                  fa_notaCreDeb_x_fa_factura_NotaDeb.IdSucursal_fac_nd_doc_mod = fa_notaCreDeb.IdSucursal AND fa_notaCreDeb_x_fa_factura_NotaDeb.IdBodega_fac_nd_doc_mod = fa_notaCreDeb.IdBodega AND 
                  fa_notaCreDeb_x_fa_factura_NotaDeb.IdCbteVta_fac_nd_doc_mod = fa_notaCreDeb.IdNota AND fa_notaCreDeb_x_fa_factura_NotaDeb.vt_tipoDoc = fa_notaCreDeb.CodDocumentoTipo INNER JOIN
                  fa_notaCreDeb_det WITH (nolock) ON fa_notaCreDeb.IdEmpresa = fa_notaCreDeb_det.IdEmpresa AND fa_notaCreDeb.IdSucursal = fa_notaCreDeb_det.IdSucursal AND fa_notaCreDeb.IdBodega = fa_notaCreDeb_det.IdBodega AND 
                  fa_notaCreDeb.IdNota = fa_notaCreDeb_det.IdNota
GROUP BY fa_notaCreDeb_x_fa_factura_NotaDeb.IdEmpresa_nt, fa_notaCreDeb_x_fa_factura_NotaDeb.IdSucursal_nt, fa_notaCreDeb_x_fa_factura_NotaDeb.IdBodega_nt, fa_notaCreDeb_x_fa_factura_NotaDeb.IdNota_nt, 
                  fa_notaCreDeb_x_fa_factura_NotaDeb.secuencia, fa_notaCreDeb_x_fa_factura_NotaDeb.IdEmpresa_fac_nd_doc_mod, fa_notaCreDeb_x_fa_factura_NotaDeb.IdSucursal_fac_nd_doc_mod, 
                  fa_notaCreDeb_x_fa_factura_NotaDeb.IdBodega_fac_nd_doc_mod, fa_notaCreDeb_x_fa_factura_NotaDeb.IdCbteVta_fac_nd_doc_mod, fa_notaCreDeb_x_fa_factura_NotaDeb.vt_tipoDoc, 
                  fa_notaCreDeb_x_fa_factura_NotaDeb.Valor_Aplicado, fa_notaCreDeb.Serie1, fa_notaCreDeb.Serie2, fa_notaCreDeb.NumNota_Impresa, fa_notaCreDeb.no_fecha, fa_notaCreDeb.no_fecha_venc, fa_cliente.IdCliente, 
                  tb_persona.pe_nombreCompleto, fa_notaCreDeb.sc_observacion, fa_notaCreDeb.CodDocumentoTipo, fa_notaCreDeb.IdNota, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.fecha_cruce
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 1, @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwfa_notaCreDeb_x_fa_factura_NotaDeb_x_NC';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane1', @value = N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[24] 4[13] 2[44] 3) )"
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
      End
   End
   Begin SQLPane = 
   End
   Begin DataPane = 
      Begin ParameterDefaults = ""
      End
      Begin ColumnWidths = 23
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
', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwfa_notaCreDeb_x_fa_factura_NotaDeb_x_NC';

