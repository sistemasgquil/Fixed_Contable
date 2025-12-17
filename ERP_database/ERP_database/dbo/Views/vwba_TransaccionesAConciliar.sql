CREATE VIEW dbo.vwba_TransaccionesAConciliar
AS
SELECT ISNULL(ROW_NUMBER() OVER (ORDER BY A.IdEmpresa), 0) AS IdRow, A.*
FROM     (SELECT ba_Conciliacion.IdEmpresa, ba_Conciliacion.IdConciliacion, ba_Banco_Cuenta.IdBanco, ba_Banco_Cuenta.IdCtaCble, ba_Banco_Cuenta.ba_descripcion, ct_cbtecble_det.dc_Observacion, ct_cbtecble.cb_Fecha, 
                                    ct_cbtecble_tipo.tc_TipoCbte AS nom_IdTipoCbte, ct_cbtecble_det.dc_Valor, ba_Conciliacion.co_Fecha AS fechaConciliacion, ba_Conciliacion.IdEstado_Concil_Cat, ba_Conciliacion_det_IngEgr.checked, 
                                    ct_cbtecble_det.IdTipoCbte, ct_cbtecble_det.IdCbteCble, ct_cbtecble_det.secuencia, ba_Cbte_Ban.cb_Cheque, ba_Conciliacion.co_SaldoBanco_anterior
                  FROM      ba_Banco_Cuenta WITH (nolock) INNER JOIN
                                    ba_Conciliacion WITH (nolock) ON ba_Banco_Cuenta.IdEmpresa = ba_Conciliacion.IdEmpresa AND ba_Banco_Cuenta.IdBanco = ba_Conciliacion.IdBanco INNER JOIN
                                    ba_Conciliacion_det_IngEgr WITH (nolock) ON ba_Conciliacion.IdEmpresa = ba_Conciliacion_det_IngEgr.IdEmpresa AND ba_Conciliacion.IdConciliacion = ba_Conciliacion_det_IngEgr.IdConciliacion INNER JOIN
                                    ct_cbtecble_det WITH (nolock) INNER JOIN
                                    ct_cbtecble WITH (nolock) ON ct_cbtecble_det.IdEmpresa = ct_cbtecble.IdEmpresa AND ct_cbtecble_det.IdTipoCbte = ct_cbtecble.IdTipoCbte AND ct_cbtecble_det.IdCbteCble = ct_cbtecble.IdCbteCble ON 
                                    ba_Conciliacion_det_IngEgr.IdEmpresa = ct_cbtecble_det.IdEmpresa AND ba_Conciliacion_det_IngEgr.IdTipocbte = ct_cbtecble_det.IdTipoCbte AND ba_Conciliacion_det_IngEgr.IdCbteCble = ct_cbtecble_det.IdCbteCble AND 
                                    ba_Conciliacion_det_IngEgr.SecuenciaCbteCble = ct_cbtecble_det.secuencia INNER JOIN
                                    ct_cbtecble_tipo WITH (nolock) ON ct_cbtecble.IdEmpresa = ct_cbtecble_tipo.IdEmpresa AND ct_cbtecble.IdTipoCbte = ct_cbtecble_tipo.IdTipoCbte LEFT OUTER JOIN
                                    ba_Cbte_Ban WITH (nolock) ON ct_cbtecble.IdEmpresa = ba_Cbte_Ban.IdEmpresa AND ct_cbtecble.IdTipoCbte = ba_Cbte_Ban.IdTipocbte AND ct_cbtecble.IdCbteCble = ba_Cbte_Ban.IdCbteCble
                  WHERE   (NOT EXISTS
                                        (SELECT R.IdEmpresa
                                         FROM      ct_cbtecble_Reversado AS R WITH (nolock) 
                                         WHERE   R.IdEmpresa = ct_cbtecble_det.IdEmpresa AND R.IdTipoCbte = ct_cbtecble_det.IdTipoCbte AND r.IdCbteCble = ct_cbtecble_det.IdCbteCble) AND ba_Conciliacion_det_IngEgr.checked = 1)
                  UNION
                  SELECT ct_cbtecble.IdEmpresa, 0 AS IdConciliacion, ba_Banco_Cuenta.IdBanco, ba_Banco_Cuenta.IdCtaCble, ba_Banco_Cuenta.ba_descripcion, ct_cbtecble_det.dc_Observacion, ct_cbtecble.cb_Fecha, ct_cbtecble_tipo.tc_TipoCbte, 
                                    ct_cbtecble_det.dc_Valor, NULL AS FechaConciliacion, 'X_CONCILIAR' AS IdEstado_Concil_Cat, 0 AS checked, ct_cbtecble_det.IdTipoCbte, ct_cbtecble_det.IdCbteCble, ct_cbtecble_det.secuencia, ba_Cbte_Ban.cb_Cheque, 
                                    0
                  FROM     ct_cbtecble_det WITH (nolock) INNER JOIN
                                    ct_cbtecble WITH (nolock) ON ct_cbtecble_det.IdEmpresa = ct_cbtecble.IdEmpresa AND ct_cbtecble_det.IdTipoCbte = ct_cbtecble.IdTipoCbte AND ct_cbtecble_det.IdCbteCble = ct_cbtecble.IdCbteCble INNER JOIN
                                    ct_cbtecble_tipo WITH (nolock) ON ct_cbtecble.IdEmpresa = ct_cbtecble_tipo.IdEmpresa AND ct_cbtecble.IdTipoCbte = ct_cbtecble_tipo.IdTipoCbte INNER JOIN
                                    ba_Banco_Cuenta WITH (nolock) ON ct_cbtecble_det.IdEmpresa = ba_Banco_Cuenta.IdEmpresa AND ct_cbtecble_det.IdCtaCble = ba_Banco_Cuenta.IdCtaCble LEFT OUTER JOIN
                                    ba_Cbte_Ban WITH (nolock) ON ct_cbtecble.IdEmpresa = ba_Cbte_Ban.IdEmpresa AND ct_cbtecble.IdTipoCbte = ba_Cbte_Ban.IdTipocbte AND ct_cbtecble.IdCbteCble = ba_Cbte_Ban.IdCbteCble
                  WHERE  (NOT EXISTS
                                        (SELECT A.IdEmpresa
                                         FROM      ba_Conciliacion_det_IngEgr AS A, ba_Conciliacion B, ct_cbtecble_Reversado AS R WITH (nolock) 
                                         WHERE   A.IdEmpresa = B.IdEmpresa AND A.IdConciliacion = B.IdConciliacion AND (A.IdEmpresa = ct_cbtecble.IdEmpresa) AND (A.IdTipocbte = ct_cbtecble.IdTipoCbte) AND (A.IdCbteCble = ct_cbtecble.IdCbteCble) AND 
                                                           B.Estado = 'A' AND R.IdEmpresa = ct_cbtecble_det.IdEmpresa AND R.IdTipoCbte = ct_cbtecble_det.IdTipoCbte AND r.IdCbteCble = ct_cbtecble_det.IdCbteCble)) AND NOT EXISTS
                                        (SELECT A.IdEmpresa
                                         FROM      ba_Conciliacion_det_IngEgr A WITH (nolock) 
                                         WHERE   A.IdEmpresa = ct_cbtecble_det.IdEmpresa AND A.IdTipocbte = ct_cbtecble_det.IdTipoCbte AND A.IdCbteCble = ct_cbtecble_det.IdCbteCble AND a.SecuenciaCbteCble = ct_cbtecble_det.secuencia AND a.checked = 1) 
                                    AND NOT EXISTS
                                        (SELECT A.IdEmpresa
                                         FROM      ct_cbtecble_Reversado A WITH (nolock) 
                                         WHERE   A.IdEmpresa_Anu = ct_cbtecble_det.IdEmpresa AND A.IdTipoCbte_Anu = ct_cbtecble_det.IdTipoCbte AND A.IdCbteCble_Anu = ct_cbtecble_det.IdCbteCble) AND isnull(ct_cbtecble_det.dc_para_conciliar, 0) = 1 AND 
                                    ct_cbtecble.cb_Estado = 'A') A
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 1, @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwba_TransaccionesAConciliar';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane1', @value = N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[41] 4[12] 2[28] 3) )"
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
      Begin ColumnWidths = 9
         Width = 284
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
', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwba_TransaccionesAConciliar';

