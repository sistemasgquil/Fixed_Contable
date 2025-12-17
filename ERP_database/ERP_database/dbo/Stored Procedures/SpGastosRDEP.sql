CREATE procedure [dbo].[SpGastosRDEP]
@idempresa int,@idsucursal int         --   by Acueva 2023-01-04
,@FechaCorte date=NULL				-- PROCESO: Para recalcular el RDEP, CAMPOS nuevos, y lo que tenia desactualizado el Carlitos.	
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
				Set @r=0 -- Rebaja
DECLARE EmpleadoInfo CURSOR FOR SELECT IdEmpleado FROM ro_empleado(Nolock) where em_estado='A' and (em_status<>'EST_LIQ' and em_status <>'EST_PLQ') AND IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal -- and IdEmpleado=222
OPEN EmpleadoInfo
FETCH NEXT FROM EmpleadoInfo INTO @ElIdemple
WHILE @@fetch_status = 0
BEGIN

declare @w_IdAjuste numeric = 0, @w_Secuencia int, @IdPeriodoIni int, @IdPeriodoFin int, @MesesHastaDiciembre int, @IdRubroAportePatronal int, @IdRubro_IR int,@IdPeriodoFin2 int
select @FechaCorte=FechaCorte from ro_AjusteImpuestoRenta(nolock) where IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal and Estado=1  --and IdAnio=year(getdate())-1
set @IdPeriodoIni = dbo.fxGetIdPeriodo(DATEFROMPARTS(YEAR(@FechaCorte),1,1))
set @IdPeriodoFin = dbo.fxGetIdPeriodo(@FechaCorte)-1 
set @IdPeriodoFin2 = dbo.fxGetIdPeriodo(@FechaCorte) 
set @MesesHastaDiciembre = 12 - month(@FechaCorte)
select @IdRubroAportePatronal = IdRubro_iess_perso, @IdRubro_IR = IdRubro_IR from ro_rubros_calculados where IdEmpresa = @IdEmpresa
Declare @z1 int = year(getdate())
Declare @z2 int = 0
Declare @ElRdep int=0
Select @ElRdep=isnull(Id_Rdep,0) from  EntidadRegulatoria.ro_rdep (nolock) where IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal and Estado=1 and pe_anio=year(@FechaCorte)-- pe_anio=year(getdate())-1

	Print ' **************** CÁLCULO DEL EMPLEADO  *************************'
    PRINT 'IdEmpleado: '+ Convert(Varchar(10),@ElIdemple )  
		Set @idEmpleado=@ElIdemple  set @Sueldo=0
								if(@z1=2022) begin set @z1=202201  set @z2=202212  end
								if(@z1=2023) begin set @z1=202301  set @z2=202312  end
								if(@z1=2024) begin set @z1=202401  set @z2=202412  end
								if(@z1=2025) begin set @z1=202501  set @z2=202512  end
-- *********************       IDROL  ***************** --
--select @elidrol= max(idrol) from ro_rol(NOLOCK) where IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal and IdNominaTipo=1 and IdNominaTipoLiqui=2 -- Fin de mes siempre
--print 'Idrol:'+ Convert(Varchar(10),@elidrol ) 
---- *********************       sUELDO actual  ***************** --
----if (@elIdEmpresa=1 or @elIdEmpresa=3 or @elIdEmpresa=5 or @elIdEmpresa=8)
----Begin -- caso del liceo (coge todo los ingresos del rol menos (Fnd.Reserva-10m4-10m3)) --- sueldo ultimo
--if(month(getdate())<>12)
--	Begin
--			 	Select @Sueldo= dbo.bankersrounding(sum(isnull(Valor,0)),2) from ro_rol_detalle(nolock)
--								  Inner join ro_rol(nolock) on ro_rol.IdEmpresa=ro_rol_detalle.IdEmpresa and ro_rol.IdRol=ro_rol_detalle.IdRol 
--								  and ro_rol.IdNominaTipo=1 and ro_rol.IdNominaTipoLiqui=2
--								  where ro_rol.IdEmpresa=@elIdEmpresa  and IdEmpleado= @idEmpleado and ro_rol.IdSucursal=@elidSucursal 
--			 and IdRubro  in (Select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and ru_estado='A' and ru_tipo='I')
--			  and IdRubro in (select ISNULL(IdRubro_fondo_reserva,0) from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa)
--			 and IdRubro  in (select IdRubro_DIV from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa) 
--			 and IdRubro  in (select IdRubro_DIII from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa)		
--			 -- and  IdRubro not in (select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and ru_descripcion like '%DECIMO%') 
--			   and IdPeriodo>=@IdPeriodoIni and IdPeriodo<=@IdPeriodoFin

--    End

--		set @SueldoProy=0 -- Ya para los 12 meses no se proyecta ningun valor.
--  select @SueldoCorte=isnull(det.SueldoFechaCorte,0) from ro_AjusteImpuestoRentaDet det(nolock) where det.IdEmpresa=@elIdEmpresa and IdEmpleado=@idEmpleado--Lo trae Del 1er calculo 
--  and det.IdAjuste in(
--					 select max(c.IdAjuste) from ro_AjusteImpuestoRentaDet(nolock) d inner join ro_AjusteImpuestoRenta c on d.IdEmpresa=d.IdEmpresa and c.IdAjuste=d.IdAjuste
--											  where c.IdEmpresa=@elIdEmpresa and c.Estado=1 -- and  c.IdAnio=year(getdate())
--   )

--  print 'Sueldo:'+ Convert(Varchar(15),round(@Sueldo,2) )
   

---- *********************       BONO  ***************** --
--			create table TblTmpBono (valor float)
--if (@elIdEmpresa=2)
--Begin
---- caso q sean pastores(11) fijo va un bono en el año de $270 excepto TP, asi aun no sea grabado en los meses en curso, lo valido en el isnull
--print 'Centro Cristiano de Guayaquil'
--	   Insert into TblTmpBono  SELECT valor  FROM ro_rol_detalle(nolock) where IdEmpresa=@elIdEmpresa and IdRol in (Select IdRol from ro_rol(nolock)
--	    where IdEmpresa=@elIdEmpresa and year(FechaIngresa)= year(GETDATE()) and IdSucursal=@elidSucursal and IdNominaTipo=1 and IdNominaTipoLiqui=2
--	 ) and IdEmpleado=@idEmpleado and IdRubro in (sELECT idrubro from ro_rubro_tipo where ru_estado='A' and IdEmpresa=@elIdEmpresa 
--			and (rub_codigo like '%BONO%' or ru_descripcion like '%BONO%'))
--	  -- and valor <>270  -- aqui se cambio desde el mes: 21/10/2022 x orden del eco. Cedeno
--	   and IdSucursal=@elidSucursal group by valor
--   		if(@IdEmpleado=4 or @IdEmpleado=12 or @IdEmpleado=42 or @IdEmpleado=44 or @IdEmpleado=56 or @IdEmpleado=60 or @IdEmpleado=62 or @IdEmpleado=63 or @IdEmpleado=64 or @IdEmpleado=91 or @IdEmpleado=92)
--			  Begin 
--		  			Select @Bono=isnull((select sum(valor) from TblTmpBono),0)
--									Select @Bono= isnull(@Bono,0) 
--			  End
--				 else
--						Begin  -- Resto del personal del CCG
--							Select @Bono=isnull((select sum(valor) from TblTmpBono),0)
--						End
--End
--	else
--	Begin -- Demas Empresas
	
--			insert into	TblTmpBono SELECT valor  FROM ro_rol_detalle(nolock) where IdEmpresa=@elIdEmpresa and IdRol in (Select IdRol from ro_rol(nolock) where IdEmpresa=@elIdEmpresa and year(FechaIngresa)= year(GETDATE()) and IdSucursal=@elidSucursal and IdNominaTipo=1 and IdNominaTipoLiqui=2)
--			 and IdEmpleado=@ElIdemple and IdSucursal=@elidSucursal and IdRubro in (sELECT idrubro from ro_rubro_tipo where ru_estado='A' and IdEmpresa=@elIdEmpresa and (rub_codigo like '%BONO%' or ru_descripcion like '%BONO%'))
--		   group by valor
--					Select @Bono=isnull((select sum(valor) from TblTmpBono),0)

--	End
--	drop table TblTmpBono
--										-- *-***** si es Diciembre, ya no lo pongo, por q coge todo los sueldos del año, y alli ya estan los bonos incluidos ******
--									if(right(dbo.fxGetIdPeriodo(@FechaCorte),2)=12) 
--												Begin
--														Set @Bono=0
--												End


--				-- *********************       @Dec13  ***************** --
--				set @Dec13=Round((isnull(@Sueldo,0)+isnull(@Bono,2))/12,2)
--				print '@Dec13: '+ Convert(Varchar(15),@Dec13 )
--				-- *********************       @Dec14  ***************** --
--				select @Dec14= max(isnull(Salariobasico,425)) from ro_rol(nolock) where IdEmpresa=@elIdEmpresa
--				print '@Dec14: '+ Convert(Varchar(15),@Dec14 )
--				-- *********************       @fr  ***************** --
--				set @fr=Round(((isnull(@Sueldo,0)+isnull(@Bono,0))*8.33)/100,2)
--				print '@fr: '+ Convert(Varchar(15),@fr ) --Select isnull(@fr,0)
--				-- *********************       @IngGrabados  ***************** --
--				set @IngGrabados=round(isnull(@Sueldo,0)+ISNULL(@Bono,0),2)
--				print '@IngGrabados: '+ Convert(Varchar(20),round(@IngGrabados,2) ) 
--				-- *********************       @iess  ***************** --
--				set @iess=isnull((isnull(@IngGrabados,0)*9.45)/100,0)
--				print '@iess: '+ Convert(Varchar(20),@iess ) 
--				-- *********************       @IngExentos  ***************** --
--				set @IngExentos=isnull(@Dec13,0)+ISNULL(@Dec14,0)+ISNULL(@FR,0)
--				print '@IngExentos: '+ Convert(Varchar(15),@IngExentos ) 
--				-- *********************       @IngBrutos:  ***************** --
--				set @IngBrutos=isnull(@IngGrabados+@IngExentos,0)
--				print '@IngBrutos: '+ Convert(Varchar(15),@IngBrutos ) 
--				print '@cIngBrutosGob: '+ Convert(Varchar(15),@cIngBrutosGob ) 

																								
--				if(@IngBrutos>@cIngBrutosGob)-- si IngBrutos>cIngBrutosGob 10% caso contrario 20%
--				Begin 
--					print ' *** Aplico 10% canasta básica ***'
--				End  else  Begin print ' *** Aplico 10% canasta básica ***'  End
--Set @GastoPer=0
-- select @GastoPer= isnull(valor,0) from ro_empleado_gatos_x_anio(nolock) where IdEmpresa=@elIdEmpresa and IdEmpleado in(@idEmpleado) -- and AnioFiscal=year(getdate())-1
--					 print 'GastoPersonal: '+ Convert(Varchar(15),@gastoPer )   
--					 print 'Canasta basica: '+ Convert(Varchar(15),@cbf )  
--					 declare @ingBrutosTotal float=0
--					 print '********** ing brutos - ing excentos ******* +isnull(@Bono,0)-(isnull(@Dec13,0)-isnull(@Dec14,0)-isnull(@FR,0))'
--					 set @ingBrutosTotal =Round(isnull(@SueldoProy,0)+isnull(@SueldoCorte,0),2)
--					  print Convert(varchar(10),isnull(@ingBrutosTotal,0))+' =IngresosBrutosTotal'

--					 if(@ingBrutosTotal>@cIngBrutosGob) -- if(@IngBrutos>@cIngBrutosGob)
--					 Begin 
--					 --	set @r	=Round((@cbf*10)/100,2) 
--					 	-- ahora cogo el de menor valor entre Gastos personales, y canasta básicas..
--						if(isnull(@GastoPer,0)<@cbf)
--						Begin 
--							Set @r=Round((isnull(@GastoPer,0) * 10)/100.00,2) -- el de menor valor Gasto personal
--						End 
--							else
--									Begin
--											Set @r=Round((@cbf * 10)/100.00,2) --  el de menor valor canasta básica
--									End
--							print Convert(varchar(10),@r)+' @R:No excede Gasto Personal aplico 10% entre el de menor valor de Gasto Personal y CBF'
--					 End 
--						else
--							 Begin 
--					 			-- set @r	= Round((@cbf*20)/100,2) 
--								if(@GastoPer<@cbf)
--									Begin 
--										Set @r=Round((isnull(@GastoPer,0) * 20)/100.00,2) -- el de menor valor Gasto personal
--									End 
--										else
--											Begin
--													Set @r=Round((@cbf * 20)/100.00,2) --  el de menor valor canasta básica
--												End
--									print Convert(varchar(10),@r)+' @R:No excede Gasto Personal aplico 20% entre el de menor valor de Gasto Personal y CBF'
--							 End
--					print @r

--	-- *********************       @BasImponib  ***************** --
--		 -- set @BasImponib= Round((round(isnull((@SueldoProy),0),2)) - round(isnull(@iess,0),2),2)
--		 set @BasImponib= isnull(@SueldoProy,0)+ isnull(@SueldoCorte,0) -  (((isnull((@SueldoProy),0)) + isnull(@SueldoCorte,0) + isnull(@Bono,0))*0.0945 ) -- aportes iess *0.0945
--		 print '********************* base imponible **************************'


--		print '@BasImponib:'+ Convert(Varchar(15),Round(isnull(@BasImponib,0),2) ) 
 
--		print '**********Comparo en la tbl: ro_tabla_Impu_Renta ***************'

--declare @i int=1
--declare @porc float ,@counter float, @fbasica float, @ehasta float,@result float ,@resultfbas float
--declare @ImpFbasica float
--select @counter=isnull(count(*),0) from ro_tabla_Impu_Renta(nolock)where AnioFiscal=Year(@FechaCorte)-- AnioFiscal=YEAR(getdate())-1 -- aqui
--set @result=0 set @resultfbas=0 set @ehasta=0 set @fbasica=0 set @porc=0 -- by Acueva 2022-03-23
--while (@i <= @counter)
--	Begin
--				select @fbasica= isnull(FraccionBasica,0) from ro_tabla_Impu_Renta(nolock) where AnioFiscal=YEAR(@FechaCorte) and Secuencia=@i
--				-- print ' FrBasica: '+Convert(Varchar(15), @fbasica)   Select * from ro_tabla_Impu_Renta(nolock) where AnioFiscal=YEAR(getdate()) and Secuencia=5
--				select @ehasta= isnull(ExcesoHasta,0) from ro_tabla_Impu_Renta(nolock) where AnioFiscal=YEAR(@FechaCorte) and Secuencia=@i
--				-- print ' ehasta: '+Convert(Varchar(15), @ehasta)  
--				Select @ImpFrBasica=isnull(ImpFraccionBasica,0) from ro_tabla_Impu_Renta(nolock) where AnioFiscal=YEAR(@FechaCorte) and Secuencia=@i
				
--				-- **************************** --
--				Select @porc=Por_ImpFraccion_Exce from ro_tabla_Impu_Renta(nolock) where AnioFiscal=YEAR(@FechaCorte) and Secuencia=@i

--				if (( @BasImponib>=@fbasica) and (@BasImponib<=@ehasta))
--				Begin
--				select @ImpFbasica= isnull(FraccionBasica,0) from ro_tabla_Impu_Renta(nolock) where AnioFiscal=YEAR(@FechaCorte) and Secuencia=@i and FraccionBasica=@fbasica
--					set @ImpFrBasica=isnull(@ImpFrBasica,0)
--					print 'Impto. Fracción Básica(tbl) :'+ Convert(varchar(20),@ImpFrBasica)
--					print Convert(Varchar(10),@BasImponib)+ ' - '+ Convert(Varchar(10),@fbasica) + ' )*' +Convert(Varchar(10),@porc) + '%'
--					 set @Result= Round(isnull(((@BasImponib-@fbasica)* @porc),0)/100,2) -- Impto. Fracción Excedente
					
--					set @resultfbas=isnull(@ImpFrBasica,0)
--					Print 'Fraccion basica tbl: '+ Convert(varchar(10),@resultfbas)
--					print 'Impto. Fracción Excedente(@Result) :'+ Convert(varchar(20),@Result) --@result
--					set @ImpRentaAnual=Round(isnull(@resultfbas,0),2)+isnull(@result,0) -- sumo para saber el imp. renta anual + @result de la tabla
--					Print 'Impuesto a la renta Anual : '+ Convert(varchar(20),@ImpRentaAnual)

--					set @ImpRentaPagar=isnull(@ImpRentaAnual,0)-isnull(@r,0) -- (Anual - Rebaja)
					

--				End
--				set @i=@i+1
--	End
--				 If(@ImpRentaPagar<=0) -- Es decir Hay un valor negativo
--						Begin
--							set @ImpRentaPagar=0
--						End
--								 If(@r<=0) -- Es decir Hay un valor negativo
--								Begin
--									set @r=0
--								End

--				Print 'Rebaja: '+ Convert(varchar(20),@r)
--				Print 'Impuesto a la renta a pagar: '+ Convert(varchar(20),@ImpRentaPagar)


			-- ******** rebaja gastos personales ACTUALIZO LOS CAMPOS ******XML******
			
				 --UPDATE EntidadRegulatoria.ro_rdep_det  set Rebaja=iif(isnull(@r,0)<=0,0,iif(@r=503.75,503.76,Round(isnull(@r,0),2)))
					--		 where IdEmpresa=@elIdEmpresa and Id_Rdep=@ElRdep  and IdEmpleado=@idEmpleado


				-- ******************* ACTUALIZO LOS CAMPOS RESTANTES  ******XML******
					update EntidadRegulatoria.ro_rdep_det 
					Set
					 EntidadRegulatoria.ro_rdep_det.Rebaja=isnull(b.GastosPersonales,0) -- Rebaja
					 ,EntidadRegulatoria.ro_rdep_det.ImpuestoRentaCausado=isnull(b.ImpuestoFraccionBasica,0)
						 ,EntidadRegulatoria.ro_rdep_det.BaseImponibleGravada=isnull(b.BaseImponible,0) -- basImp
						--,EntidadRegulatoria.ro_rdep_det.ImpuestoRentaCausado=
						--		iif(isnull(b.ImpuestoFraccionBasica,0)<=0,0,b.ImpuestoFraccionBasica-isnull(Rebaja,0)) -- impRentCaus
						,EntidadRegulatoria.ro_rdep_det.ImpRentaRebaja=isnull(b.ImpuestoFraccionBasica,0)-isnull(Rebaja,0)

						,EntidadRegulatoria.ro_rdep_det.ValorImpuestoRetenidoTrabajador=
								iif(isnull(b.DescontadoFechaCorte,0)<=0,0,b.DescontadoFechaCorte)+IIf( isnull(b.LiquidacionFinal,0)<=0,0,b.LiquidacionFinal) -- valRet

						,EntidadRegulatoria.ro_rdep_det.Vacaciones=iif(EntidadRegulatoria.ro_rdep_det.Vacaciones is null,0,EntidadRegulatoria.ro_rdep_det.Vacaciones)
						,EntidadRegulatoria.ro_rdep_det.GastoTurismo=iif(EntidadRegulatoria.ro_rdep_det.GastoTurismo is null,0,EntidadRegulatoria.ro_rdep_det.GastoTurismo)
						
						,EntidadRegulatoria.ro_rdep_det.ValorImpuestoPorEsteEmplador=iif(EntidadRegulatoria.ro_rdep_det.ValorImpuestoPorEsteEmplador is null,0,EntidadRegulatoria.ro_rdep_det.ValorImpuestoPorEsteEmplador)
						,EntidadRegulatoria.ro_rdep_det.ValorImpuestoPorOtroEmplador=iif(EntidadRegulatoria.ro_rdep_det.ValorImpuestoPorOtroEmplador is null,0,EntidadRegulatoria.ro_rdep_det.ValorImpuestoPorOtroEmplador)
						,EntidadRegulatoria.ro_rdep_det.DecimoCuartoSueldo=iif(isnull(EntidadRegulatoria.ro_rdep_det.DecimoCuartoSueldo,0)=425.04,425,isnull(EntidadRegulatoria.ro_rdep_det.DecimoCuartoSueldo,0))
						
					from (
					select d.IdEmpresa,d.IdAjuste,d.IdEmpleado,d.BaseImponible,d.ImpuestoRentaCausado,d.ImpuestoFraccionBasica,d.DescontadoFechaCorte
					,d.GastosPersonales,d.LiquidacionFinal from ro_AjusteImpuestoRentaDet d
								Inner join ro_AjusteImpuestoRenta c on c.IdEmpresa=d.IdEmpresa and c.IdAjuste=d.IdAjuste and c.Estado=1
					) as b
								where b.IdEmpresa=EntidadRegulatoria.ro_rdep_det.IdEmpresa
								and EntidadRegulatoria.ro_rdep_det.Id_Rdep 
									in(select Max(Id_Rdep) from EntidadRegulatoria.ro_rdep (nolock) where IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal and Estado=1)
								and EntidadRegulatoria.ro_rdep_det.IdEmpleado=b.IdEmpleado
								and b.IdEmpresa=@elIdEmpresa
								and b.IdAjuste in (select max(IdAjuste) from ro_AjusteImpuestoRenta(nolock) where IdEmpresa=@elIdEmpresa and Estado=1)
								and b.IdEmpleado=@ElIdemple
		
		 UPDATE EntidadRegulatoria.ro_rdep_det  set ImpRentaRebaja=iif(isnull(ImpRentaRebaja,0)<=0,0,isnull(ImpRentaRebaja,0))
			 where IdEmpresa=@elIdEmpresa and Id_Rdep=@ElRdep  and IdEmpleado=@idEmpleado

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
select * from ro_tabla_Impu_Renta where AnioFiscal=year(getdate())
select sum(valor) from ro_rol_detalle where IdEmpresa=1 and IdEmpleado=222 and IdRol=113 and IdRubro in (Select IdRubro from ro_rubro_tipo where IdEmpresa=1 and ru_estado='A' and ru_tipo='I') and IdRubro not in (select ISNULL(IdRubro_fondo_reserva,0) from ro_rubros_calculados(NOLOCK) where IdEmpresa=1)

select * from EntidadRegulatoria.ro_rdep where IdEmpresa=1
select * from EntidadRegulatoria.ro_rdep_det where IdEmpresa=1 and Id_Rdep=4  and IdEmpleado=222 -- order by pe_apellido
select * from ro_AjusteImpuestoRentaDet where IdEmpresa=1 and IdAjuste=5 and IdEmpleado=222
PROCEDURE [EntidadRegulatoria].[GenerarRDEP]

-- update EntidadRegulatoria.ro_rdep_det set ImpRentaRebaja=isnull(ValorImpuestoPorEsteEmplador,0)+isnull(ImpuestoRentaAsumidoPorEsteEmpleador,0)+isnull(ValorImpuestoRetenidoTrabajador,0)
--+isnull(ValorImpuestoPorOtroEmplador,0)  where IdEmpresa=1 and Id_Rdep=4
*/