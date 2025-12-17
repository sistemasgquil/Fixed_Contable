CREATE VIEW dbo.vwAf_Activo_fijo
AS
SELECT dbo.Af_Activo_fijo.IdEmpresa, dbo.Af_Activo_fijo.IdActivoFijo, dbo.Af_Activo_fijo.Af_Nombre, dbo.Af_Activo_fijo.Estado, dbo.Af_Catalogo.Descripcion AS EstadoProceso, dbo.Af_Activo_fijo_Categoria.Descripcion AS NomCategoria, 
                  dbo.Af_Activo_fijo_tipo.Af_Descripcion AS NomTipo, dbo.Af_Area.Descripcion AS NomArea, dbo.Af_Departamento.Descripcion AS NomDepartamento, p_enc.pe_nombreCompleto AS NomEncargado, 
                  p_cus.pe_nombreCompleto AS NomCustodio, dbo.Af_Activo_fijo.FechaEntrega, dbo.Af_Activo_fijo.Cantidad, dbo.Af_Activo_fijo.Estado_Proceso
FROM     dbo.tb_persona AS p_enc WITH (nolock) INNER JOIN
                  dbo.Af_Catalogo WITH (nolock) INNER JOIN
                  dbo.Af_Activo_fijo WITH (nolock) ON dbo.Af_Catalogo.IdCatalogo = dbo.Af_Activo_fijo.Estado_Proceso ON p_enc.IdPersona = dbo.Af_Activo_fijo.IdEmpleadoEncargado INNER JOIN
                  dbo.tb_persona AS p_cus WITH (nolock) ON dbo.Af_Activo_fijo.IdEmpleadoCustodio = p_cus.IdPersona LEFT OUTER JOIN
                  dbo.Af_Area WITH (nolock) INNER JOIN
                  dbo.Af_Departamento WITH (nolock) ON dbo.Af_Area.IdEmpresa = dbo.Af_Departamento.IdEmpresa AND dbo.Af_Area.IdArea = dbo.Af_Departamento.IdArea ON dbo.Af_Activo_fijo.IdEmpresa = dbo.Af_Departamento.IdEmpresa AND 
                  dbo.Af_Activo_fijo.IdDepartamento = dbo.Af_Departamento.IdDepartamento LEFT OUTER JOIN
                  dbo.Af_Activo_fijo_tipo WITH (nolock) INNER JOIN
                  dbo.Af_Activo_fijo_Categoria WITH (nolock) ON dbo.Af_Activo_fijo_tipo.IdEmpresa = dbo.Af_Activo_fijo_Categoria.IdEmpresa AND dbo.Af_Activo_fijo_tipo.IdActivoFijoTipo = dbo.Af_Activo_fijo_Categoria.IdActivoFijoTipo ON 
                  dbo.Af_Activo_fijo.IdEmpresa = dbo.Af_Activo_fijo_Categoria.IdEmpresa AND dbo.Af_Activo_fijo.IdCategoriaAF = dbo.Af_Activo_fijo_Categoria.IdCategoriaAF
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 2, @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwAf_Activo_fijo';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane2', @value = N'       End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "Af_Catalogo"
            Begin Extent = 
               Top = 175
               Left = 48
               Bottom = 338
               Right = 292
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
', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwAf_Activo_fijo';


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
         Begin Table = "p_enc"
            Begin Extent = 
               Top = 7
               Left = 48
               Bottom = 170
               Right = 322
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "Af_Activo_fijo"
            Begin Extent = 
               Top = 343
               Left = 48
               Bottom = 506
               Right = 319
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "p_cus"
            Begin Extent = 
               Top = 511
               Left = 48
               Bottom = 674
               Right = 322
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "Af_Area"
            Begin Extent = 
               Top = 679
               Left = 48
               Bottom = 842
               Right = 293
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "Af_Departamento"
            Begin Extent = 
               Top = 847
               Left = 48
               Bottom = 1010
               Right = 293
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "Af_Activo_fijo_tipo"
            Begin Extent = 
               Top = 1015
               Left = 48
               Bottom = 1178
               Right = 305
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "Af_Activo_fijo_Categoria"
            Begin Extent = 
               Top = 1183
               Left = 48
               Bottom = 1346
               Right = 292
     ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwAf_Activo_fijo';

