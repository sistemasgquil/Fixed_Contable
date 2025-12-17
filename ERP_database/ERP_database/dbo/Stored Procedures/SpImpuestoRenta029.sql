CREATE procedure [dbo].[SpImpuestoRenta029]
@idempresa int,@idsucursal int         --   by Acueva 2022-02-19
,@FechaCorte date=NULL
,@Fecha date=NULL
As

DECLARE @ElIdemple AS int-- variable para el cursor de Empleados
declare @cIngBrutosGob float -- ingresos brutos(11310.01*2.13=24090.32)
declare @cIngBrutos float=0
declare @GastoPer float=0   --a) gastos personales
declare @cbf float  --b) canastas basicas (719.65*7=5037.55)
declare @elidrol int=0
declare @elIdEmpresa int -- =1
declare @elidSucursal int -- =1
declare @idEmpleado int -- Empleado a Calcular! @@@@@
Declare @Sueldo float , @Bono float, @basico float, @Dec13 float, @Dec14 float, @FR float -- fondo de reserva
Declare @SueldoProy float, @SueldoCorte float
Declare @IngGrabados float, @iess float, @IngExentos float, @IngBrutos float,@r float, @BasImponib float,@ImpFrBasica float,@ImpRentaAnual float ,@ImpRentaPagar float ,@RtaMensual float, @porcDscto float
			Set @elIdEmpresa= @idempresa  -- 1
			Set @elidSucursal=@idsucursal -- 1
				set @cIngBrutosGob=24090.32
				set @cbf =5037.55 
DECLARE EmpleadoInfo CURSOR FOR SELECT IdEmpleado FROM ro_empleado(Nolock) where em_estado='A' and (em_status<>'EST_LIQ' and em_status <>'EST_PLQ') AND IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal -- and IdEmpleado=222
OPEN EmpleadoInfo
FETCH NEXT FROM EmpleadoInfo INTO @ElIdemple
WHILE @@fetch_status = 0
BEGIN

declare @w_IdAjuste numeric = 0, @w_Secuencia int, @IdPeriodoIni int, @IdPeriodoFin int, @MesesHastaDiciembre int, @IdRubroAportePatronal int, @IdRubro_IR int,@IdPeriodoFin2 int
select @FechaCorte=FechaCorte from ro_AjusteImpuestoRenta(nolock) where IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal and IdAnio=year(@FechaCorte) and Estado=1 -- 2022-03-23 By Acueva
set @IdPeriodoIni = dbo.fxGetIdPeriodo(DATEFROMPARTS(YEAR(@FechaCorte),1,1))
set @IdPeriodoFin = dbo.fxGetIdPeriodo(@FechaCorte)-1 
set @IdPeriodoFin2 = dbo.fxGetIdPeriodo(@FechaCorte) 
set @MesesHastaDiciembre = 12 - month(@FechaCorte)
select @IdRubroAportePatronal = IdRubro_iess_perso, @IdRubro_IR = IdRubro_IR from ro_rubros_calculados where IdEmpresa = @IdEmpresa
Declare @z1 int = year(@FechaCorte)
Declare @z2 int = 0

	Print ' **************** CÁLCULO DEL EMPLEADO  *************************'
    PRINT 'IdEmpleado: '+ Convert(Varchar(10),@ElIdemple )  
		Set @idEmpleado=@ElIdemple  set @Sueldo=0
								if(@z1=2022) begin set @z1=202201  set @z2=202212  end
								if(@z1=2023) begin set @z1=202301  set @z2=202312  end
								if(@z1=2024) begin set @z1=202401  set @z2=202412  end
-- *********************       IDROL  ***************** --
select @elidrol= max(idrol) from ro_rol(NOLOCK) where IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal and IdNominaTipo=1 and IdNominaTipoLiqui=2 -- Fin de mes siempre
print 'Idrol:'+ Convert(Varchar(10),@elidrol ) 
-- *********************       sUELDO actual  ***************** --
if (@elIdEmpresa=1 or @elIdEmpresa=3 or @elIdEmpresa=5)
Begin -- caso del liceo (coge todo los ingresos del rol menos (Fnd.Reserva-10m4-10m3)) --- sueldo ultimo
if(month(@FechaCorte)<>12)
	Begin
			 Select @Sueldo= dbo.bankersrounding(sum(isnull(Valor,0)),2) from ro_rol_detalle(nolock) where IdEmpresa=@elIdEmpresa 
			 and IdRol=@elidrol and IdEmpleado= @idEmpleado and IdSucursal=@elidSucursal --se add sucursal
			 and IdRubro in (Select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and ru_estado='A' and ru_tipo='I') and IdRubro not in (select ISNULL(IdRubro_fondo_reserva,0) from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa)
			 and IdRubro not in (select IdRubro_DIV from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa) and IdRubro not in (select IdRubro_DIII from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa)		
			 and  IdRubro not in (select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and ru_descripcion like '%DECIMO%') -- 135 DECIMO 4 ACUMULADOS
    End
	if(month(@FechaCorte)=12)
	Begin 
	Select @Sueldo= dbo.bankersrounding(sum(isnull(Valor,0)),2) from ro_rol_detalle(nolock)
								  Inner join ro_rol(nolock) on ro_rol.IdEmpresa=ro_rol_detalle.IdEmpresa and ro_rol.IdRol=ro_rol_detalle.IdRol and ro_rol.IdNominaTipo=1 and ro_rol.IdNominaTipoLiqui=2
								  where ro_rol.IdEmpresa=@elIdEmpresa  and IdEmpleado= @idEmpleado and ro_rol.IdSucursal=@elidSucursal --se quita el idrol x q es diciembre
			 and IdRubro in (Select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and ru_estado='A' and ru_tipo='I') and IdRubro not in (select ISNULL(IdRubro_fondo_reserva,0) from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa)
			 and IdRubro not in (select IdRubro_DIV from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa) and IdRubro not in (select IdRubro_DIII from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa)		
			  and  IdRubro not in (select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and ru_descripcion like '%DECIMO%') 
			   and IdPeriodo>=@z1 and IdPeriodo<=@z2
	End
End
	Else
		Begin -- Centro y demas casos
				if(month(@FechaCorte)<>12)
					Begin
							Select @Sueldo= dbo.bankersrounding(sum(isnull(Sueldo,0)),2) from ro_contrato(nolock) where IdEmpresa=@elIdEmpresa
							 and EstadoContrato='ECT_ACT' and IdEmpleado=@idEmpleado--@ElIdemple
					End
				if(month(@FechaCorte)=12)-- de enero a diciembre del año en curso
					 Begin
 						 Select @Sueldo= dbo.bankersrounding(sum(isnull(Valor,0)),2) from ro_rol_detalle(nolock)
								  Inner join ro_rol(nolock) on ro_rol.IdEmpresa=ro_rol_detalle.IdEmpresa and ro_rol.IdRol=ro_rol_detalle.IdRol and ro_rol.IdNominaTipo=1 and ro_rol.IdNominaTipoLiqui=2
								  where ro_rol.IdEmpresa=@elIdEmpresa  and IdEmpleado= @idEmpleado and ro_rol.IdSucursal=@elidSucursal --se quita el idrol x q es diciembre
						and IdRubro in (Select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and ru_estado='A' and ru_tipo='I') and IdRubro not in (select ISNULL(IdRubro_fondo_reserva,0) from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa)
						and IdRubro not in (select IdRubro_DIV from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa) and IdRubro not in (select IdRubro_DIII from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa)		
						and  IdRubro not in (select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and ru_descripcion like '%DECIMO%') 
						and IdPeriodo>=@z1 and IdPeriodo<=@z2
					 End
		End

 -- Set @Sueldo=ROUND(@Sueldo,2)*12.00     -- Set @Sueldo=ROUND(@Sueldo,2)*iif(month(@FechaCorte)=12,1,12.00)
  select @SueldoCorte=isnull(det.SueldoFechaCorte,0) from ro_AjusteImpuestoRentaDet det(nolock) where det.IdEmpresa=@elIdEmpresa and IdEmpleado=@idEmpleado--Lo trae Del 1er calculo 
  and det.IdAjuste in(
					 select max(c.IdAjuste) from ro_AjusteImpuestoRentaDet(nolock) d inner join ro_AjusteImpuestoRenta c on d.IdEmpresa=d.IdEmpresa and c.IdAjuste=d.IdAjuste
											  where c.IdEmpresa=@elIdEmpresa and  c.IdAnio=year(@FechaCorte) and c.Estado=1
   )
If(@MesesHastaDiciembre=0) -- Es decir ya estamos en Diciembre (12-12)=0
Begin
					Set @SueldoProy=0 --(isnull(@Sueldo,0)*@MesesHastaDiciembre) -- son los meese 12-Fecha del corte
							 -- sueldo fecha corte ya lo hace el primer proceso de Carlitos suma, todos los ingresos de sueldo roles..
End
	Else
Begin
					 Set @SueldoProy=Round(isnull(@Sueldo,0) * Round(@MesesHastaDiciembre,2),2) --(isnull(@Sueldo,0)*@MesesHastaDiciembre) -- son los meese 12-Fecha del corte
End

  print 'Sueldo:'+ Convert(Varchar(15),round(@Sueldo,2) )
   

-- *********************       BONO  ***************** --
			create table TblTmpBono (valor float)
if (@elIdEmpresa=2)
Begin
-- caso q sean pastores(11) fijo va un bono en el año de $270 excepto TP, asi aun no sea grabado en los meses en curso, lo valido en el isnull
print 'Centro Cristiano de Guayaquil'
	   Insert into TblTmpBono  SELECT valor  FROM ro_rol_detalle(nolock) where IdEmpresa=@elIdEmpresa and IdRol in (Select IdRol from ro_rol(nolock)
	    where IdEmpresa=@elIdEmpresa and year(FechaIngresa)= year(@FechaCorte) and IdSucursal=@elidSucursal and IdNominaTipo=1 and IdNominaTipoLiqui=2
	 ) and IdEmpleado=@idEmpleado and IdRubro in (sELECT idrubro from ro_rubro_tipo where ru_estado='A' and IdEmpresa=@elIdEmpresa 
			and (rub_codigo like '%BONO%' or ru_descripcion like '%BONO%'))
	  -- and valor <>270  -- aqui se cambio desde el mes: 21/10/2022 x orden del eco. Cedeno
	   and IdSucursal=@elidSucursal group by valor
   		if(@IdEmpleado=4 or @IdEmpleado=12 or @IdEmpleado=42 or @IdEmpleado=44 or @IdEmpleado=56 or @IdEmpleado=60 or @IdEmpleado=62 or @IdEmpleado=63 or @IdEmpleado=64 or @IdEmpleado=91 or @IdEmpleado=92)
			  Begin 
		  			Select @Bono=isnull((select sum(valor) from TblTmpBono),0)
									Select @Bono= isnull(@Bono,0) 
			  End
				 else
						Begin  -- Resto del personal del CCG
							Select @Bono=isnull((select sum(valor) from TblTmpBono),0)
						End
End
	else
	Begin -- Demas Empresas
	
			insert into	TblTmpBono SELECT valor  FROM ro_rol_detalle(nolock) where IdEmpresa=@elIdEmpresa and IdRol in (Select IdRol from ro_rol(nolock) where IdEmpresa=@elIdEmpresa and year(FechaIngresa)= year(@FechaCorte) and IdSucursal=@elidSucursal and IdNominaTipo=1 and IdNominaTipoLiqui=2)
			 and IdEmpleado=@ElIdemple and IdSucursal=@elidSucursal and IdRubro in (sELECT idrubro from ro_rubro_tipo where ru_estado='A' and IdEmpresa=@elIdEmpresa and (rub_codigo like '%BONO%' or ru_descripcion like '%BONO%'))
		   group by valor
					Select @Bono=isnull((select sum(valor) from TblTmpBono),0)

	End
	drop table TblTmpBono
										-- *-***** si es Diciembre, ya no lo pongo, por q coge todo los sueldos del año, y alli ya estan los bonos incluidos ******
									if(right(dbo.fxGetIdPeriodo(@FechaCorte),2)=12) --Month(@FechaCorte)
												Begin
														Set @Bono=0
												End
   UPDATE ro_AjusteImpuestoRentaDet
					  SET ro_AjusteImpuestoRentaDet.SueldoProyectado= Round(isnull(@SueldoProy,0),2)  -- Actualizo el sueldo proyectado
						 from ro_AjusteImpuestoRenta c
						 Inner join ro_AjusteImpuestoRentaDet d on d.IdEmpresa=c.IdEmpresa and d.IdAjuste=c.IdAjuste 
						 where d.IdEmpresa=@elIdEmpresa and d.IdEmpleado=@idEmpleado  and c.IdAnio=year(@FechaCorte) and c.Estado=1

				-- *********************       @Dec13  ***************** --
				set @Dec13=Round((isnull(@Sueldo,0)+isnull(@Bono,2))/12,2)
				print '@Dec13: '+ Convert(Varchar(15),@Dec13 )
				-- *********************       @Dec14  ***************** --
				select @Dec14= max(isnull(Salariobasico,425)) from ro_rol(nolock) where IdEmpresa=@elIdEmpresa
				print '@Dec14: '+ Convert(Varchar(15),@Dec14 )
				-- *********************       @fr  ***************** --
				set @fr=Round(((isnull(@Sueldo,0)+isnull(@Bono,0))*8.33)/100,2)
				print '@fr: '+ Convert(Varchar(15),@fr ) --Select isnull(@fr,0)
				-- *********************       @IngGrabados  ***************** --
				set @IngGrabados=round(isnull(@Sueldo,0)+ISNULL(@Bono,0),2)
				print '@IngGrabados: '+ Convert(Varchar(20),round(@IngGrabados,2) ) 
				-- *********************       @iess  ***************** --
				set @iess=isnull((isnull(@IngGrabados,0)*9.45)/100,0)
				print '@iess: '+ Convert(Varchar(20),@iess ) 
				-- *********************       @IngExentos  ***************** --
				set @IngExentos=isnull(@Dec13,0)+ISNULL(@Dec14,0)+ISNULL(@FR,0)
				print '@IngExentos: '+ Convert(Varchar(15),@IngExentos ) 
				-- *********************       @IngBrutos:  ***************** --
				set @IngBrutos=isnull(@IngGrabados+@IngExentos,0)
				print '@IngBrutos: '+ Convert(Varchar(15),@IngBrutos ) 
				print '@cIngBrutosGob: '+ Convert(Varchar(15),@cIngBrutosGob ) 

  UPDATE ro_AjusteImpuestoRentaDet -- ******** Otros Ingresos ************
					  SET ro_AjusteImpuestoRentaDet.OtrosIngresos= Round(isnull(@Bono,0) ,2)
						 from ro_AjusteImpuestoRenta(nolock) c
						 Inner join ro_AjusteImpuestoRentaDet d on d.IdEmpresa=c.IdEmpresa and d.IdAjuste=c.IdAjuste 
						 where d.IdEmpresa=@elIdEmpresa and d.IdEmpleado=@idEmpleado  and c.IdAnio=year(@FechaCorte) and c.Estado=1

  UPDATE ro_AjusteImpuestoRentaDet -- ******** ingresos liquidos ************
					  SET ro_AjusteImpuestoRentaDet.IngresosLiquidos= Round(isnull(SueldoFechaCorte,0)+ isnull(SueldoProyectado,0)+ isnull(@Bono,0) ,2)
						 from ro_AjusteImpuestoRenta(nolock) c
						 Inner join ro_AjusteImpuestoRentaDet d on d.IdEmpresa=c.IdEmpresa and d.IdAjuste=c.IdAjuste 
						 where d.IdEmpresa=@elIdEmpresa and d.IdEmpleado=@idEmpleado  and c.IdAnio=year(@FechaCorte) and c.Estado=1

 UPDATE ro_AjusteImpuestoRentaDet -- ******** AporteFechaCorte (IESS)   UPDATE APORTE PATRONAL ************
					  SET ro_AjusteImpuestoRentaDet.AporteFechaCorte = Round((isnull(SueldoFechaCorte,0)+ isnull(SueldoProyectado,0))*0.0945 ,2) -- +isnull(@Bono,0)
						 from ro_AjusteImpuestoRenta(nolock) c
						 Inner join ro_AjusteImpuestoRentaDet(nolock) d on d.IdEmpresa=c.IdEmpresa and d.IdAjuste=c.IdAjuste 
						 where d.IdEmpresa=@elIdEmpresa and d.IdEmpleado=@idEmpleado  and c.IdAnio=year(@FechaCorte) and c.Estado=1
																								
				if(@IngBrutos>@cIngBrutosGob)-- si IngBrutos>cIngBrutosGob 10% caso contrario 20%
				Begin 
					print ' *** Aplico 10% canasta básica ***'
				End  else  Begin print ' *** Aplico 10% canasta básica ***'  End
Set @GastoPer=0
 select @GastoPer= isnull(valor,0) from ro_empleado_gatos_x_anio(nolock) where IdEmpresa=@elIdEmpresa and AnioFiscal=year(@FechaCorte) and IdEmpleado in(@idEmpleado)
					 print 'GastoPersonal: '+ Convert(Varchar(15),@gastoPer )   
					 print 'Canasta basica: '+ Convert(Varchar(15),@cbf )  
					 declare @ingBrutosTotal float=0
					 print '********** ing brutos - ing excentos ******* +isnull(@Bono,0)-(isnull(@Dec13,0)-isnull(@Dec14,0)-isnull(@FR,0))'
					 set @ingBrutosTotal =Round(isnull(@SueldoProy,0)+isnull(@SueldoCorte,0),2)
					  print Convert(varchar(10),isnull(@ingBrutosTotal,0))+' =IngresosBrutosTotal'

					 if(@IngBrutos>@cIngBrutosGob) -- if(@IngBrutos>@cIngBrutosGob)  @ingBrutosTotal
					 Begin 
					 --	set @r	=Round((@cbf*10)/100,2) 
					 	-- ahora cogo el de menor valor entre Gastos personales, y canasta básicas..
						if(isnull(@GastoPer,0)<@cbf)
						Begin 
							Set @r=Round((isnull(@GastoPer,0) * 10)/100.00,2) -- el de menor valor Gasto personal
						End 
							else
									Begin
											Set @r=Round((@cbf * 10)/100.00,2) --  el de menor valor canasta básica
											 if(@r=503.75)Begin Set @r=503.76 End -- x redondeo 503.755 = 503.76
									End
							print Convert(varchar(10),@r)+' @R:No excede Gasto Personal aplico 10% entre el de menor valor de Gasto Personal y CBF'
					 End 
						else
							 Begin 
					 			-- set @r	= Round((@cbf*20)/100,2) 
								if(@GastoPer<@cbf)
									Begin 
										Set @r=Round((isnull(@GastoPer,0) * 20)/100.00,2) -- el de menor valor Gasto personal
									End 
										else
											Begin
													Set @r=Round((@cbf * 20)/100.00,2) --  el de menor valor canasta básica
												End
									print Convert(varchar(10),@r)+'@R:No excede Gasto Personal aplico 20% entre el de menor valor de Gasto Personal y CBF'
							 End
					print @r

	-- *********************       @BasImponib  ***************** --
		 -- set @BasImponib= Round((round(isnull((@SueldoProy),0),2)) - round(isnull(@iess,0),2),2)
		 set @BasImponib= isnull(@SueldoProy,0)+ isnull(@SueldoCorte,0) -  (((isnull((@SueldoProy),0)) + isnull(@SueldoCorte,0) + isnull(@Bono,0))*0.0945 ) -- aportes iess *0.0945
		 print '**** base imponible ***'

		  UPDATE ro_AjusteImpuestoRentaDet -- ******** Base Imponible  ************
					  SET ro_AjusteImpuestoRentaDet.BaseImponible= Round(isnull(@BasImponib,0) ,2)
						 from ro_AjusteImpuestoRenta(nolock) c
						 Inner join ro_AjusteImpuestoRentaDet(nolock) d on d.IdEmpresa=c.IdEmpresa and d.IdAjuste=c.IdAjuste 
						 where d.IdEmpresa=@elIdEmpresa and d.IdEmpleado=@idEmpleado  and c.IdAnio=year(@FechaCorte) and c.Estado=1

		print '@BasImponib:'+ Convert(Varchar(15),Round(isnull(@BasImponib,0),2) ) 
 
		print '**********Comparo en la tbl: ro_tabla_Impu_Renta ***************'

declare @i int=1
declare @porc float ,@counter float, @fbasica float, @ehasta float,@result float ,@resultfbas float
declare @ImpFbasica float
select @counter=isnull(count(*),0) from ro_tabla_Impu_Renta(nolock)where AnioFiscal=YEAR(@FechaCorte)
set @result=0 set @resultfbas=0 set @ehasta=0 set @fbasica=0 set @porc=0 -- by Acueva 2022-03-23
while (@i <= @counter)
	Begin
				select @fbasica= isnull(FraccionBasica,0) from ro_tabla_Impu_Renta(nolock) where AnioFiscal=YEAR(@FechaCorte) and Secuencia=@i
				-- print ' FrBasica: '+Convert(Varchar(15), @fbasica)   Select * from ro_tabla_Impu_Renta(nolock) where AnioFiscal=YEAR(@FechaCorte) and Secuencia=5
				select @ehasta= isnull(ExcesoHasta,0) from ro_tabla_Impu_Renta(nolock) where AnioFiscal=YEAR(@FechaCorte) and Secuencia=@i
				-- print ' ehasta: '+Convert(Varchar(15), @ehasta)  
				Select @ImpFrBasica=isnull(ImpFraccionBasica,0) from ro_tabla_Impu_Renta(nolock) where AnioFiscal=YEAR(@FechaCorte) and Secuencia=@i
				
				-- **************************** --
				Select @porc=Por_ImpFraccion_Exce from ro_tabla_Impu_Renta(nolock) where AnioFiscal=YEAR(@FechaCorte) and Secuencia=@i

				if (( @BasImponib>=@fbasica) and (@BasImponib<=@ehasta))
				Begin
				select @ImpFbasica= isnull(FraccionBasica,0) from ro_tabla_Impu_Renta(nolock) where AnioFiscal=YEAR(@FechaCorte) and Secuencia=@i and FraccionBasica=@fbasica
					set @ImpFrBasica=isnull(@ImpFrBasica,0)
					print 'Impto. Fracción Básica(tbl) :'+ Convert(varchar(20),@ImpFrBasica)
					print Convert(Varchar(10),@BasImponib)+ ' - '+ Convert(Varchar(10),@fbasica) + ' )*' +Convert(Varchar(10),@porc) + '%'
					 set @Result= Round(isnull(((@BasImponib-@fbasica)* @porc),0)/100,2) -- Impto. Fracción Excedente
					
					set @resultfbas=isnull(@ImpFrBasica,0)
					Print 'Fraccion basica tbl: '+ Convert(varchar(10),@resultfbas)
					print 'Impto. Fracción Excedente(@Result) :'+ Convert(varchar(20),@Result) --@result
					set @ImpRentaAnual=Round(isnull(@resultfbas,0),2)+isnull(@result,0) -- sumo para saber el imp. renta anual + @result de la tabla
					Print 'Impuesto a la renta Anual : '+ Convert(varchar(20),@ImpRentaAnual)

					Print 'Rebaja: '+ Convert(varchar(20),@r)

					set @ImpRentaPagar=isnull(@ImpRentaAnual,0)-isnull(@r,0) -- (Anual - Rebaja)
					Print 'Impuesto a la renta a pagar: '+ Convert(varchar(20),@ImpRentaPagar)

				End
				set @i=@i+1
	End
			  UPDATE ro_AjusteImpuestoRentaDet -- ******** rebaja gastos personales ************
								  SET ro_AjusteImpuestoRentaDet.GastosPersonales= Round(isnull(@r,0) ,2)
									 from ro_AjusteImpuestoRenta(nolock) c
									 Inner join ro_AjusteImpuestoRentaDet(nolock) d on d.IdEmpresa=c.IdEmpresa and d.IdAjuste=c.IdAjuste 
									 where d.IdEmpresa=@elIdEmpresa and d.IdEmpleado=@idEmpleado  and c.IdAnio=year(@FechaCorte) and c.Estado=1
			  --UPDATE ro_AjusteImpuestoRentaDet -- ******** Casillero  de Fracción Básica en tabla ************
					--  SET ro_AjusteImpuestoRentaDet.FraccionBasica= Round(isnull(@ImpFrBasica,0) ,2)
					--	 from ro_AjusteImpuestoRenta c(Nolock)
					--	 Inner join ro_AjusteImpuestoRentaDet(Nolock) d on d.IdEmpresa=c.IdEmpresa and d.IdAjuste=c.IdAjuste 
					--	 where d.IdEmpresa=@elIdEmpresa and d.IdEmpleado=@idEmpleado  and c.IdAnio=year(@FechaCorte)

			 UPDATE ro_AjusteImpuestoRentaDet -- ******** Impto. Fracción Excedente ************
					  SET ro_AjusteImpuestoRentaDet.Excedente= Round(isnull(@Result,0) ,2)
						 from ro_AjusteImpuestoRenta c
						 Inner join ro_AjusteImpuestoRentaDet(nolock) d on d.IdEmpresa=c.IdEmpresa and d.IdAjuste=c.IdAjuste 
						 where d.IdEmpresa=@elIdEmpresa and d.IdEmpleado=@idEmpleado  and c.IdAnio=year(@FechaCorte) and c.Estado=1

			UPDATE ro_AjusteImpuestoRentaDet -- ******** imp. de Fracción Básica en tabla ************
					  SET ro_AjusteImpuestoRentaDet.FraccionBasica= Round(isnull(@resultfbas,0) ,2)
						 from ro_AjusteImpuestoRenta(nolock) c
						 Inner join ro_AjusteImpuestoRentaDet d on d.IdEmpresa=c.IdEmpresa and d.IdAjuste=c.IdAjuste 
						 where d.IdEmpresa=@elIdEmpresa and d.IdEmpleado=@idEmpleado  and c.IdAnio=year(@FechaCorte) and c.Estado=1


			UPDATE ro_AjusteImpuestoRentaDet -- ******** Impuesto a la Renta Causado ************ 
					  SET ro_AjusteImpuestoRentaDet.ImpuestoRentaCausado= Round(isnull(@ImpRentaPagar,0) ,2)
						 from ro_AjusteImpuestoRenta(nolock) c
						 Inner join ro_AjusteImpuestoRentaDet(nolock) d on d.IdEmpresa=c.IdEmpresa and d.IdAjuste=c.IdAjuste 
						 where d.IdEmpresa=@elIdEmpresa and d.IdEmpleado=@idEmpleado  and c.IdAnio=year(@FechaCorte) and c.Estado=1
						 print '--- Imp renta anual ***********'
						 -- [ImpuestoFraccionBasica]
						 UPDATE ro_AjusteImpuestoRentaDet -- ******** Impuesto Fraccion Basica ******* AQUI el primer campo de mi tabla de impuestos
					  SET 
					   -- ro_AjusteImpuestoRentaDet.ImpuestoFraccionBasica= Round(isnull(@BasImponib,0)-isnull(@ImpFbasica,0),2)
					    --                                                     Imp.Frac.Basica +Imp. Frac Excedente       
					   ro_AjusteImpuestoRentaDet.ImpuestoFraccionBasica= Round(isnull(@ImpRentaAnual,0),2)
						 from ro_AjusteImpuestoRenta(nolock) c
						 Inner join ro_AjusteImpuestoRentaDet(nolock) d on d.IdEmpresa=c.IdEmpresa and d.IdAjuste=c.IdAjuste 
						 where d.IdEmpresa=@elIdEmpresa and d.IdEmpleado=@idEmpleado  and c.IdAnio=year(@FechaCorte)  and c.Estado=1

						 print isnull(@resultfbas,0)-isnull(@Result,0)
	
		 If(@ImpRentaPagar<=0) -- Es decir un valor negativo
			Begin
				set @RtaMensual=0
			End
				 If(@ImpRentaPagar>0) -- >0 debe declara todos los meses un valor, y debe estar en el rol de ese empleado
				Begin
						Declare @x int = year(@FechaCorte)
						Declare @acum float =0  -- variable que acumula los meses pasados(IR) dentro del año del ejercicio fiscal.
						Declare @acum2 float =0
						if(@x=2022) begin set @x=202200  end
						if(@x=2023) begin set @x=202300  end
						if(@x=2024) begin set @x=202400  end
						
						--  Acumula lo que tenia en meses anteriores IR sin contar el actual
						
						select @acum = dbo.bankersrounding(sum(isnull(valor,0)),2) from ro_rol_detalle(nolock) where IdEmpresa=@elIdEmpresa and IdEmpleado=@ElIdemple and IdRol in
													(select IdRol from ro_rol(NOLOCK) where IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal
													 and IdNominaTipo=1 and IdNominaTipoLiqui=2 and IdPeriodo between @IdPeriodoIni and @IdPeriodoFin
													 and IdRubro in(select IdRubro_IR from ro_rubros_calculados(nolock) where IdEmpresa=@elIdEmpresa )
													)
						-- del inicio a la fecha del corte
						select @acum2 = dbo.bankersrounding(sum(isnull(valor,0)),2) from ro_rol_detalle(nolock) where IdEmpresa=@elIdEmpresa and IdEmpleado=@ElIdemple and IdRol in
													(select IdRol from ro_rol(NOLOCK) where IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal
													 and IdNominaTipo=1 and IdNominaTipoLiqui=2 and IdPeriodo between @IdPeriodoIni and @IdPeriodoFin2
													 and IdRubro in(select IdRubro_IR from ro_rubros_calculados(nolock) where IdEmpresa=@elIdEmpresa )
													)

					
					-- set @RtaMensual= Round((@ImpRentaPagar -@acum )/ (12.00 - (month(@FechaCorte)-1)),2)
					set @RtaMensual= Round((isnull(@ImpRentaPagar,0) -isnull(@acum,0) )/ (12.00 - (month(@FechaCorte)-1)),2) -- renta actual, a la fecha

						 ---- ******** Desctado fecha corte ************ 
						 	UPDATE ro_AjusteImpuestoRentaDet -- ******** ** Los otros meses IR(acum) ********* inculuido el actual*
							  SET
							  ro_AjusteImpuestoRentaDet.DescontadoFechaCorte=ISNULL(@acum,0) -- ISNULL(@acum2,0)
								 from ro_AjusteImpuestoRenta(nolock) c
								 Inner join ro_AjusteImpuestoRentaDet(Nolock) d on d.IdEmpresa=c.IdEmpresa and d.IdAjuste=c.IdAjuste 
								 where d.IdEmpresa=@elIdEmpresa and d.IdEmpleado=@idEmpleado  and c.IdAnio=year(@FechaCorte)  and Estado=1
					
					print '***** Actualizo mi dato liquido mensual de Impuesto a la Renta Causado *****'


						UPDATE ro_AjusteImpuestoRentaDet -- ******** Liquido Final: (ImpuestaRentaCausado - DescontadoFechaCorte) ** menos los otros meses IR(acum) **********
					  SET
					  -- ro_AjusteImpuestoRentaDet.LiquidacionFinal= Round(isnull(@ImpRentaPagar,0) - isnull(@RtaMensual,0) - isnull(@acum,0)  ,2)  
					   --ro_AjusteImpuestoRentaDet.LiquidacionFinal= Round(isnull(@ImpRentaPagar,0) - isnull(@acum2,0)  ,2)  / iif(@MesesHastaDiciembre=0,12,@MesesHastaDiciembre)
					   ro_AjusteImpuestoRentaDet.LiquidacionFinal= Round(isnull(@ImpRentaPagar,0) - isnull(@acum,0)  ,2)  / iif(@MesesHastaDiciembre=0,1,@MesesHastaDiciembre)
						 from ro_AjusteImpuestoRenta (nolock) c
						 Inner join ro_AjusteImpuestoRentaDet(nolock) d on d.IdEmpresa=c.IdEmpresa and d.IdAjuste=c.IdAjuste 
						 where d.IdEmpresa=@elIdEmpresa and d.IdEmpleado=@idEmpleado  and c.IdAnio=year(@FechaCorte)  and c.Estado=1
						 print  Round(isnull(@ImpRentaPagar,0) - isnull(@acum,0)  ,2) 

				End
					Print 'Impuesto a la Renta menos la Suma de los meses anteriores (Anual) dividido para (12 - (mes actual) -1): '+Convert(varchar(20),@ImpRentaPagar)+'-'+ Convert(varchar(20),@acum)
					If(@RtaMensual<=0) -- en algun caso se escapo un valor el total final de un calculo anterior, lo actualizo!
					Begin
							UPDATE ro_AjusteImpuestoRentaDet -- ******** Liquido Final: (ImpuestaRentaCausado - DescontadoFechaCorte) ** menos los otros meses IR(acum) **********
					  SET
					  ro_AjusteImpuestoRentaDet.LiquidacionFinal= 0 --Round(isnull(@ImpRentaPagar,0) - isnull(@acum,0)  ,2)  
						 from ro_AjusteImpuestoRenta(nolock) c
						 Inner join ro_AjusteImpuestoRentaDet (nolock) d on d.IdEmpresa=c.IdEmpresa and d.IdAjuste=c.IdAjuste 
						 where d.IdEmpresa=@elIdEmpresa and d.IdEmpleado=@idEmpleado  and c.IdAnio=year(@FechaCorte)  and c.Estado=1
					End
					Print 'Impuesto a la renta MENSUAL(Rol): '+ Convert(varchar(20),isnull(@RtaMensual,0))
					 print '****** Meses anteriores acumulados IR: '+ Convert(varchar(20),isnull(@acum,0))
							--UPDATE ro_AjusteImpuestoRentaDet -- ******** ** menos los otros meses IR(acum) **********
							--  SET
							--  ro_AjusteImpuestoRentaDet.DescontadoFechaCorte= ISNULL(@acum,0)
							--	 from ro_AjusteImpuestoRenta c
							--	 Inner join ro_AjusteImpuestoRentaDet(Nolock) d on d.IdEmpresa=c.IdEmpresa and d.IdAjuste=c.IdAjuste 
							--	 where d.IdEmpresa=@elIdEmpresa and d.IdEmpleado=@idEmpleado  and c.IdAnio=year(@FechaCorte)  and Estado=1



    FETCH NEXT FROM EmpleadoInfo INTO @ElIdemple
END
CLOSE EmpleadoInfo
DEALLOCATE EmpleadoInfo



/*
 select * from ro_rubros_calculados where IdEmpresa=2
 select * from ro_rol where IdEmpresa=2 and IdRol=273
 select * from ro_rol_detalle where IdEmpresa=2  and IdEmpleado=4 and Observacion like '%BONO%'  -- IDRUBRO=146,121 
 select * from ro_rol_detalle where IdEmpresa=2  and IdEmpleado=4 and IdRubro=19 -- sum(Valor)
select * from ro_rubro_tipo where IdEmpresa=2 and ru_tipo='I' and ru_estado='A' and IdRubro IN(121,146)
select * from ro_empleado_gatos_x_anio where IdEmpresa=2 and IdEmpleado=4
select * from ro_tabla_Impu_Renta where AnioFiscal=year(@FechaCorte)
select sum(valor) from ro_rol_detalle where IdEmpresa=1 and IdEmpleado=222 and IdRol=113 and IdRubro in (Select IdRubro from ro_rubro_tipo where IdEmpresa=1 and ru_estado='A' and ru_tipo='I') and IdRubro not in (select ISNULL(IdRubro_fondo_reserva,0) from ro_rubros_calculados(NOLOCK) where IdEmpresa=1)
*/