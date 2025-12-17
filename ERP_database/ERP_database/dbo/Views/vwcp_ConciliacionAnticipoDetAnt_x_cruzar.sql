CREATE VIEW dbo.vwcp_ConciliacionAnticipoDetAnt_x_cruzar
AS
SELECT dbo.cp_orden_pago_det.IdEmpresa, dbo.cp_orden_pago_det.IdOrdenPago, dbo.cp_orden_pago.IdSucursal, dbo.cp_orden_pago.IdEntidad AS IdProveedor, dbo.tb_persona.pe_nombreCompleto, dbo.cp_orden_pago.Observacion, 
                  dbo.cp_orden_pago.Fecha, dbo.cp_orden_pago_det.Valor_a_pagar AS ValorOP, ISNULL(DET.MontoAplicado, 0) AS MontoAplicado, ROUND(dbo.cp_orden_pago_det.Valor_a_pagar - ISNULL(DET.MontoAplicado, 0), 2) AS Saldo
FROM     dbo.cp_orden_pago WITH (nolock) INNER JOIN
                  dbo.cp_orden_pago_det WITH (nolock) ON dbo.cp_orden_pago.IdEmpresa = dbo.cp_orden_pago_det.IdEmpresa AND dbo.cp_orden_pago.IdOrdenPago = dbo.cp_orden_pago_det.IdOrdenPago INNER JOIN
                  dbo.cp_orden_pago_cancelaciones WITH (nolock) ON dbo.cp_orden_pago_det.IdEmpresa = dbo.cp_orden_pago_cancelaciones.IdEmpresa_op AND 
                  dbo.cp_orden_pago_det.IdOrdenPago = dbo.cp_orden_pago_cancelaciones.IdOrdenPago_op AND dbo.cp_orden_pago_det.Secuencia = dbo.cp_orden_pago_cancelaciones.Secuencia_op INNER JOIN
                  dbo.cp_orden_pago_tipo_x_empresa WITH (nolock) ON dbo.cp_orden_pago.IdTipo_op = dbo.cp_orden_pago_tipo_x_empresa.IdTipo_op AND dbo.cp_orden_pago.IdEmpresa = dbo.cp_orden_pago_tipo_x_empresa.IdEmpresa INNER JOIN
                  dbo.tb_persona WITH (nolock) ON dbo.cp_orden_pago.IdPersona = dbo.tb_persona.IdPersona LEFT OUTER JOIN
                      (SELECT IdEmpresa, IdOrdenPago, SUM(MontoAplicado) AS MontoAplicado
                       FROM      dbo.cp_ConciliacionAnticipoDetAnt AS D WITH (nolock)
                       GROUP BY IdEmpresa, IdOrdenPago) AS DET ON dbo.cp_orden_pago.IdEmpresa = DET.IdEmpresa AND dbo.cp_orden_pago.IdOrdenPago = DET.IdOrdenPago
WHERE  (dbo.cp_orden_pago_tipo_x_empresa.Dispara_Alerta = 1) AND (dbo.cp_orden_pago.IdTipo_Persona = 'PROVEE') AND (dbo.cp_orden_pago.Estado = 'A') AND (ROUND(dbo.cp_orden_pago_det.Valor_a_pagar - ISNULL(DET.MontoAplicado, 
                  0), 2) > 0)
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 2, @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwcp_ConciliacionAnticipoDetAnt_x_cruzar';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane2', @value = N'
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
', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwcp_ConciliacionAnticipoDetAnt_x_cruzar';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane1', @value = N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[41] 4[13] 2[28] 3) )"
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
         Begin Table = "cp_orden_pago"
            Begin Extent = 
               Top = 7
               Left = 48
               Bottom = 170
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "cp_orden_pago_det"
            Begin Extent = 
               Top = 175
               Left = 48
               Bottom = 338
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "cp_orden_pago_cancelaciones"
            Begin Extent = 
               Top = 343
               Left = 48
               Bottom = 506
               Right = 300
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "cp_orden_pago_tipo_x_empresa"
            Begin Extent = 
               Top = 511
               Left = 48
               Bottom = 674
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_persona"
            Begin Extent = 
               Top = 679
               Left = 48
               Bottom = 842
               Right = 322
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "DET"
            Begin Extent = 
               Top = 7
               Left = 340
               Bottom = 148
               Right = 584
            End
            DisplayFlags = 280
            TopColumn = 0
         End
      End
   End
   Begin SQLPane = 
   End
   Begin DataPane = 
      Begin ParameterDefaults = ""
      End
      Begin ColumnWidths = 9
         Width = 284', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwcp_ConciliacionAnticipoDetAnt_x_cruzar';

