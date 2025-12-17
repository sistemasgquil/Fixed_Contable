/*where ba_Archivo_Transferencia.IdArchivo = 83*/
CREATE VIEW dbo.vwba_Archivo_Transferencia_Det
AS
SELECT d.IdEmpresa, d.IdArchivo, d.Secuencia, d.IdEmpresa_OP, d.IdOrdenPago, d.Secuencia_OP, d.Estado, d.Valor, d.Secuencial_reg_x_proceso, 
                  CASE WHEN cp_orden_pago.IdTipo_op <> 'FACT_PROVEE' THEN ISNULL(cp_proveedor_detalle.IdTipoCta_acreditacion_cat, cp_proveedor.IdTipoCta_acreditacion_cat) ELSE ISNULL(pd.IdTipoCta_acreditacion_cat, 
                  pog.IdTipoCta_acreditacion_cat) END AS IdTipoCta_acreditacion_cat, CASE WHEN cp_orden_pago.IdTipo_op <> 'FACT_PROVEE' THEN ISNULL(cp_proveedor_detalle.num_cta_acreditacion, cp_proveedor.num_cta_acreditacion) 
                  ELSE ISNULL(pd.num_cta_acreditacion, pog.num_cta_acreditacion) END AS num_cta_acreditacion, CASE WHEN cp_orden_pago.IdTipo_op <> 'FACT_PROVEE' THEN ISNULL(cp_proveedor_detalle.IdBanco_acreditacion, 
                  cp_proveedor.IdBanco_acreditacion) ELSE ISNULL(pd.IdBanco_acreditacion, pog.IdBanco_acreditacion) END AS IdBanco_acreditacion, dbo.cp_proveedor.pr_direccion, 
                  CASE WHEN cp_orden_pago.IdTipo_op <> 'FACT_PROVEE' THEN ISNULL(cp_proveedor_detalle.pr_correo, cp_proveedor.pr_correo) ELSE ISNULL(pd.pr_correo, pog.pr_correo) END AS pr_correo, dbo.tb_persona.IdTipoDocumento, 
                  dbo.tb_persona.pe_cedulaRuc, CASE WHEN cp_orden_pago.IdTipo_op <> 'FACT_PROVEE' THEN ISNULL(cp_proveedor_detalle.NombreAdicional, tb_persona.pe_nombreCompleto) ELSE ISNULL(pd.NombreAdicional, 
                  eog.pe_nombreCompleto) END AS pe_nombreCompleto, dbo.tb_banco.CodigoLegal AS CodigoLegalBanco, d.Referencia, dbo.cp_orden_pago.IdTipo_Persona, dbo.cp_orden_pago.IdPersona, dbo.cp_orden_pago.IdEntidad, 
                  dbo.ct_cbtecble.cb_Fecha, ct.IdCtaCble_Acreedora, pc.IdCtaCble + ' - ' + pc.pc_Cuenta AS pc_Cuenta, dbo.cp_orden_pago_det.IdEmpresa_cxp, dbo.cp_orden_pago_det.IdTipoCbte_cxp, dbo.cp_orden_pago_det.IdCbteCble_cxp
FROM     dbo.ba_Archivo_Transferencia WITH (nolock) INNER JOIN
                  dbo.ba_Archivo_Transferencia_Det AS d WITH (nolock) INNER JOIN
                  dbo.cp_orden_pago_det WITH (nolock) ON d.IdEmpresa_OP = dbo.cp_orden_pago_det.IdEmpresa AND d.IdOrdenPago = dbo.cp_orden_pago_det.IdOrdenPago AND d.Secuencia_OP = dbo.cp_orden_pago_det.Secuencia INNER JOIN
                  dbo.cp_orden_pago WITH (nolock) ON dbo.cp_orden_pago_det.IdEmpresa = dbo.cp_orden_pago.IdEmpresa AND dbo.cp_orden_pago_det.IdOrdenPago = dbo.cp_orden_pago.IdOrdenPago INNER JOIN
                  dbo.tb_persona WITH (nolock) INNER JOIN
                  dbo.cp_proveedor WITH (nolock) ON dbo.tb_persona.IdPersona = dbo.cp_proveedor.IdPersona ON dbo.cp_orden_pago.IdPersona = dbo.cp_proveedor.IdPersona AND dbo.cp_orden_pago.IdEntidad = dbo.cp_proveedor.IdProveedor AND 
                  dbo.cp_orden_pago.IdEmpresa = dbo.cp_proveedor.IdEmpresa ON dbo.ba_Archivo_Transferencia.IdEmpresa = d.IdEmpresa AND dbo.ba_Archivo_Transferencia.IdArchivo = d.IdArchivo LEFT OUTER JOIN
                  dbo.cp_orden_giro AS og WITH (nolock) ON dbo.cp_orden_pago_det.IdEmpresa_cxp = og.IdEmpresa AND dbo.cp_orden_pago_det.IdTipoCbte_cxp = og.IdTipoCbte_Ogiro AND 
                  dbo.cp_orden_pago_det.IdCbteCble_cxp = og.IdCbteCble_Ogiro LEFT OUTER JOIN
                  dbo.cp_proveedor_detalle AS pd WITH (nolock) ON pd.IdEmpresa = og.IdEmpresa AND pd.IdProveedor = og.IdProveedor AND pd.Secuencia = og.SecuenciaProveedor INNER JOIN
                  dbo.ct_cbtecble WITH (nolock) ON dbo.cp_orden_pago_det.IdEmpresa_cxp = dbo.ct_cbtecble.IdEmpresa AND dbo.cp_orden_pago_det.IdTipoCbte_cxp = dbo.ct_cbtecble.IdTipoCbte AND 
                  dbo.cp_orden_pago_det.IdCbteCble_cxp = dbo.ct_cbtecble.IdCbteCble LEFT OUTER JOIN
                  dbo.cp_proveedor AS pog WITH (nolock) ON og.IdEmpresa = pog.IdEmpresa AND og.IdProveedor = pog.IdProveedor LEFT OUTER JOIN
                  dbo.cp_proveedor_detalle WITH (nolock) ON dbo.cp_orden_pago.IdEmpresa = dbo.cp_proveedor_detalle.IdEmpresa AND dbo.cp_orden_pago.IdEntidad = dbo.cp_proveedor_detalle.IdProveedor AND 
                  dbo.cp_orden_pago.SecuenciaProveedor = dbo.cp_proveedor_detalle.Secuencia LEFT OUTER JOIN
                  dbo.vwct_cbtecble_con_ctacble_acreedora AS ct WITH (nolock) ON ct.IdEmpresa = dbo.cp_orden_pago_det.IdEmpresa AND ct.IdTipoCbte = dbo.cp_orden_pago_det.IdTipoCbte_cxp AND 
                  ct.IdCbteCble = dbo.cp_orden_pago_det.IdCbteCble_cxp LEFT OUTER JOIN
                  dbo.ct_plancta AS pc WITH (nolock) ON ct.IdEmpresa = pc.IdEmpresa AND ct.IdCtaCble_Acreedora = pc.IdCtaCble AND dbo.cp_orden_pago.IdTipo_Persona = 'PROVEE' LEFT OUTER JOIN
                  dbo.tb_persona AS eog WITH (nolock) ON pog.IdPersona = eog.IdPersona INNER JOIN
                  dbo.tb_banco WITH (nolock) ON dbo.tb_banco.IdBanco = CASE WHEN cp_orden_pago.IdTipo_op <> 'FACT_PROVEE' THEN ISNULL(cp_proveedor_detalle.IdBanco_acreditacion, cp_proveedor.IdBanco_acreditacion) 
                  ELSE ISNULL(pd.IdBanco_acreditacion, pog.IdBanco_acreditacion) END
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 2, @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwba_Archivo_Transferencia_Det';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane2', @value = N'
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "pd"
            Begin Extent = 
               Top = 175
               Left = 48
               Bottom = 338
               Right = 322
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "ct_cbtecble"
            Begin Extent = 
               Top = 323
               Left = 784
               Bottom = 596
               Right = 966
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "pog"
            Begin Extent = 
               Top = 343
               Left = 48
               Bottom = 506
               Right = 322
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "cp_proveedor_detalle"
            Begin Extent = 
               Top = 777
               Left = 48
               Bottom = 940
               Right = 322
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "ct"
            Begin Extent = 
               Top = 7
               Left = 1122
               Bottom = 170
               Right = 1357
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "pc"
            Begin Extent = 
               Top = 7
               Left = 1405
               Bottom = 170
               Right = 1616
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "eog"
            Begin Extent = 
               Top = 945
               Left = 48
               Bottom = 1108
               Right = 322
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_banco"
            Begin Extent = 
               Top = 425
               Left = 1021
               Bottom = 555
               Right = 1255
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
      Begin ColumnWidths = 23
         Width = 284
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
      End
   End
   Begin CriteriaPane = 
      Begin ColumnWidths = 11
         Column = 4392
         Alias = 900
         Table = 1176
         Output = 720
         Append = 1400
         NewValue = 1170
         SortType = 1356
         SortOrder = 1416
         GroupBy = 1350
         Filter = 1356
         Or = 1350
         Or = 1350
         Or = 1350
      End
   End
End
', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwba_Archivo_Transferencia_Det';










GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane1', @value = N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[29] 4[13] 2[51] 3) )"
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
         Begin Table = "ba_Archivo_Transferencia"
            Begin Extent = 
               Top = 0
               Left = 339
               Bottom = 300
               Right = 531
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "d"
            Begin Extent = 
               Top = 7
               Left = 48
               Bottom = 170
               Right = 313
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "cp_orden_pago_det"
            Begin Extent = 
               Top = 156
               Left = 668
               Bottom = 509
               Right = 874
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "cp_orden_pago"
            Begin Extent = 
               Top = 313
               Left = 340
               Bottom = 609
               Right = 531
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_persona"
            Begin Extent = 
               Top = 285
               Left = 1019
               Bottom = 415
               Right = 1251
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "cp_proveedor"
            Begin Extent = 
               Top = 55
               Left = 842
               Bottom = 185
               Right = 1074
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "og"
            Begin Extent = 
               Top = 609
               Left = 48
               Bottom = 772
               Right = 355
            End', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwba_Archivo_Transferencia_Det';









