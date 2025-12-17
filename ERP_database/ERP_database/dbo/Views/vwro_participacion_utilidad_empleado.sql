CREATE view [dbo].[vwro_participacion_utilidad_empleado]
as
SELECT        dbo.ro_participacion_utilidad_empleado.IdEmpresa, dbo.ro_participacion_utilidad_empleado.IdUtilidad, dbo.ro_participacion_utilidad_empleado.IdEmpleado,
 isnull(dbo.ro_participacion_utilidad_empleado.DiasTrabajados,0) as DiasTrabajados, 
                         dbo.ro_participacion_utilidad_empleado.CargasFamiliares, dbo.ro_participacion_utilidad_empleado.ValorIndividual, dbo.ro_participacion_utilidad_empleado.ValorCargaFamiliar, 
                         dbo.ro_participacion_utilidad_empleado.ValorExedenteIESS, dbo.ro_participacion_utilidad_empleado.ValorTotal, dbo.ro_participacion_utilidad.IdNomina, dbo.ro_participacion_utilidad.IdNominaTipo_liq, 
                         dbo.ro_participacion_utilidad.IdPeriodo, dbo.ro_participacion_utilidad.Estado, dbo.ro_cargo.ca_descripcion, dbo.tb_persona.pe_apellido, dbo.tb_persona.pe_nombre, dbo.tb_persona.pe_cedulaRuc, dbo.ro_empleado.em_status, 
                         dbo.ro_empleado.em_fechaIngaRol, dbo.ro_empleado.em_fechaIngaRol AS em_fecha_ingreso, dbo.ro_empleado.em_fechaSalida, dbo.ro_participacion_utilidad.UtilidadDerechoIndividual, 
                         dbo.ro_participacion_utilidad.UtilidadCargaFamiliar, tb_empresa.em_ruc, tb_empresa.RazonSocial, CASE ro_empleado.CodCatalogoSexo WHEN 'SEXO_MAS' THEN 'M' WHEN 'SEXO_FEM' THEN 'F' END Sexo, 
                         iif(ro_empleado.por_discapacidad > 0, 'X', '') AS por_discapacidad, isnull(Rtrim(ro_empleado.CodigoSectorial), '0000000000000') AS CodigoSectorial, 
                         CASE ro_empleado.em_tipoCta WHEN 'AHO' THEN 'A' WHEN 'COR' THEN 'A' WHEN 'VRT' THEN 'A' WHEN 'CHE' THEN 'P' END em_tipoCta, isnull
                             ((SELECT        CASE codContrato WHEN 'CTR08' THEN '' WHEN NULL THEN 'X' ELSE 'X' END
                                 FROM            vwro_TipoContrato(nolock)
                                 WHERE        codContrato = con.IdContrato_Tipo), '') Contrato_Tipo
								 ,Isnull((select case isnull(IdRubro,'') when 16 then 'X' else '' end from ro_empleado_x_rubro_acumulado where (Fec_Fin_Acumulacion >Fec_Inicio_Acumulacion) and Year(Fec_Fin_Acumulacion)=year(getdate())and IdRubro in(16)
								 and dbo.ro_participacion_utilidad_empleado.IdEmpleado=ro_empleado_x_rubro_acumulado.IdEmpleado and ro_participacion_utilidad_empleado.IdEmpresa=ro_empleado_x_rubro_acumulado.IdEmpresa),'') as AcumDIII
								
								,Isnull((select case isnull(IdRubro,'') when 15 then 'X' else '' end from ro_empleado_x_rubro_acumulado where (Fec_Fin_Acumulacion >Fec_Inicio_Acumulacion) and Year(Fec_Fin_Acumulacion)=year(getdate())and IdRubro in(15)
								 and dbo.ro_participacion_utilidad_empleado.IdEmpleado=ro_empleado_x_rubro_acumulado.IdEmpleado and ro_participacion_utilidad_empleado.IdEmpresa=ro_empleado_x_rubro_acumulado.IdEmpresa),'') as AcumDIV
								 
/* select * from ro_empleado_x_rubro_acumulado*/ FROM dbo.ro_participacion_utilidad(nolock) INNER JOIN
                         dbo.ro_participacion_utilidad_empleado(nolock) ON dbo.ro_participacion_utilidad.IdEmpresa = dbo.ro_participacion_utilidad_empleado.IdEmpresa AND 
                         dbo.ro_participacion_utilidad.IdUtilidad = dbo.ro_participacion_utilidad_empleado.IdUtilidad INNER JOIN
                         dbo.ro_empleado(nolock) ON dbo.ro_participacion_utilidad_empleado.IdEmpresa = dbo.ro_empleado.IdEmpresa AND dbo.ro_participacion_utilidad_empleado.IdEmpleado = dbo.ro_empleado.IdEmpleado INNER JOIN
                         dbo.tb_persona(nolock) ON dbo.ro_empleado.IdPersona = dbo.tb_persona.IdPersona INNER JOIN
                         dbo.ro_cargo(nolock) ON dbo.ro_empleado.IdEmpresa = dbo.ro_cargo.IdEmpresa AND dbo.ro_empleado.IdCargo = dbo.ro_cargo.IdCargo INNER JOIN
                         tb_empresa(nolock) ON tb_empresa.idempresa = dbo.ro_participacion_utilidad.IdEmpresa LEFT JOIN
                         ro_contrato(nolock) con ON ro_empleado.IdEmpresa = con.IdEmpresa AND ro_empleado.IdEmpleado = con.IdEmpleado AND con.Estado = 'A' AND (con.EstadoContrato <> 'ECT_LIQ' AND con.EstadoContrato <> 'ECT_PLQ')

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
         Begin Table = "ro_participacion_utilidad"
            Begin Extent = 
               Top = 6
               Left = 38
               Bottom = 211
               Right = 265
            End
            DisplayFlags = 280
            TopColumn = 2
         End
         Begin Table = "ro_participacion_utilidad_empleado"
            Begin Extent = 
               Top = 138
               Left = 38
               Bottom = 268
               Right = 227
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "ro_empleado"
            Begin Extent = 
               Top = 270
               Left = 38
               Bottom = 400
               Right = 327
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_persona"
            Begin Extent = 
               Top = 402
               Left = 38
               Bottom = 532
               Right = 270
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "ro_cargo"
            Begin Extent = 
               Top = 534
               Left = 38
               Bottom = 664
               Right = 255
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
      Begin ColumnWidths = 10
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
      End
   End
   Begin CriteriaPane = 
      Beg', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwro_participacion_utilidad_empleado';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane2', @value = N'in ColumnWidths = 11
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
', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwro_participacion_utilidad_empleado';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 2, @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwro_participacion_utilidad_empleado';

