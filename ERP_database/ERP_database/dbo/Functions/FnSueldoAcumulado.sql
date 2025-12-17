CREATE FUNCTION [dbo].[FnSueldoAcumulado] 
 (
   @IdEmpresa int -- parametros
  ,@IdEmpleado int 
  ,@IdRol int
 )
RETURNS float
AS
BEGIN

-- Select  [dbo].[FnSueldoAcumulado] (5,3,108)

						-- para DECIMOIII Y demas calculos que se necesiten .... by Acueva 2023-01-03
						-- Declare @Fini varchar(6),@Ffin varchar(6)
						--set @Fini=YEAR(GETDATE())-1		set @Fini=@Fini+'12' -- ult periodo año pasado
						--set @Ffin=YEAR(GETDATE())		set @Ffin=@Ffin+'11' --	penultimo periodo del año actual
						Declare @FechaI date
						Declare @FechaF date
						Declare @TotalSueldo as float=0
						Declare @IdPeriodo int
						select @IdPeriodo= isnull(IdPEriodo,0) from ro_rol(nolock) where IdEmpresa=@IdEmpresa and IdRol=@IdRol
						select @FechaI= pe_FechaIni, @FechaF=pe_FechaFin from ro_periodo(nolock) where IdEmpresa=@IdEmpresa and IdPeriodo=@IdPeriodo

SELECT @TotalSueldo= [dbo].[BankersRounding](SUM(isnull(rd.Valor,0)),2) 
FROM     ro_rol_detalle(nolock) AS rd 
INNER JOIN ro_rubro_tipo(nolock) ON rd.IdEmpresa = ro_rubro_tipo.IdEmpresa AND rd.IdRubro = ro_rubro_tipo.IdRubro 
INNER JOIN ro_rol(nolock) ON rd.IdEmpresa = ro_rol.IdEmpresa AND rd.IdRol = ro_rol.IdRol 
INNER JOIN ro_rubros_calculados(nolock) ON ro_rubro_tipo.IdEmpresa = ro_rubros_calculados.IdEmpresa
		WHERE  (ro_rubro_tipo.ru_tipo = 'I') and (ro_rubro_tipo.ru_estado='A')  AND (ro_rol.IdNominaTipoLiqui = 2)
		AND RD.IdRubro NOT IN (ro_rubros_calculados.IdRubro_fondo_reserva, ro_rubros_calculados.IdRubro_DIII, ro_rubros_calculados.IdRubro_DIV)
		AND ro_rubro_tipo.rub_grupo = 'INGRESOS'
		and ro_rol.IdEmpresa=@IdEmpresa and IdEmpleado=@IdEmpleado
		and rd.IdRol in(select IdRol from ro_rol(nolock) where IdEmpresa=@IdEmpresa and IdNominaTipo=1 and IdNominaTipoLiqui=2 
				 -- and IdPeriodo in (select top 12 IdPeriodo from ro_periodo(nolock) where IdEmpresa=@IdEmpresa and pe_estado='A' and IdPeriodo between @FechaI and @FechaF) 
				 and IdPeriodo in (select top 12 IdPeriodo from ro_periodo(nolock) where IdEmpresa=@IdEmpresa and pe_estado='A' and pe_FechaIni>= @FechaI and pe_FechaFin<= @FechaF) 
				)

 return isnull(@TotalSueldo,0)
 
END



/*
SELECT [dbo].[BankersRounding](SUM(rd.Valor),2) AS Valor
FROM     ro_rol_detalle(nolock) AS rd 
INNER JOIN ro_rubro_tipo(nolock) ON rd.IdEmpresa = ro_rubro_tipo.IdEmpresa AND rd.IdRubro = ro_rubro_tipo.IdRubro INNER JOIN
ro_rol(nolock) ON rd.IdEmpresa = ro_rol.IdEmpresa AND rd.IdRol = ro_rol.IdRol INNER JOIN
ro_rubros_calculados(nolock) ON ro_rubro_tipo.IdEmpresa = ro_rubros_calculados.IdEmpresa
WHERE  (ro_rubro_tipo.ru_tipo = 'I') AND (ro_rol.IdNominaTipoLiqui = 2)
AND RD.IdRubro NOT IN (ro_rubros_calculados.IdRubro_fondo_reserva, ro_rubros_calculados.IdRubro_DIII, ro_rubros_calculados.IdRubro_DIV)
AND ro_rubro_tipo.rub_grupo = 'INGRESOS'
and ro_rol.IdEmpresa=2 and IdEmpleado=1
--GROUP BY rd.IdEmpresa, rd.IdEmpleado,rd.Valor
and rd.IdRol in(select IdRol from ro_rol(nolock) where IdEmpresa=2  and IdNominaTipo=1 and IdNominaTipoLiqui=2 -- and IdSucursal=8
   and IdPeriodo in (select top 12 IdPeriodo from ro_periodo(nolock) where IdEmpresa=2 and pe_anio=YEAR(GETDATE())))

select dbo.FnSueldoAcum(5,3)
*/