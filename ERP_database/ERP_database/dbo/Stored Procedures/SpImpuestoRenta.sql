CREATE procedure [dbo].[SpImpuestoRenta]
@idempresa int,@idsucursal int
As

DECLARE @ElIdemple AS int-- variable para el cursor de Empleados
declare @cIngBrutosGob float -- ingresos brutos(11310.01*2.13=24090.32)
declare @cIngBrutos float=0
declare @GastoPer float=0   --a) gastos personales
declare @cbf float  --b) canastas basicas (719.65*7=5037.55)
declare @elidrol int=0
declare @elIdEmpresa int  -- =1
declare @elidSucursal int -- =1
declare @idEmpleado int -- = Empleado a Calcular! @@@@@
Declare @Sueldo float , @Bono float, @basico float, @Dec13 float, @Dec14 float, @FR float -- fondo de reserva
Declare @IngGrabados float, @iess float, @IngExentos float, @IngBrutos float,@r float, @BasImponib float,@ImpFrBasica float,@ImpRentaAnual float ,@ImpRentaPagar float ,@RtaMensual float, @porcDscto float
			Set @elIdEmpresa=@idempresa --2  -- 1
			Set @elidSucursal=@idsucursal --8 -- 1
				set @cIngBrutosGob=24090.32
				set @cbf =5037.55 
				Declare @z1 int = year(getdate())
				Declare @z2 int = 0
DECLARE EmpleadoInfo CURSOR FOR SELECT IdEmpleado FROM ro_empleado(Nolock) where em_estado='A' and (em_status<>'EST_LIQ' and em_status <>'EST_PLQ') AND IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal -- and IdEmpleado=60
OPEN EmpleadoInfo
FETCH NEXT FROM EmpleadoInfo INTO @ElIdemple
WHILE @@fetch_status = 0
BEGIN
																					
	Print ' **************** CÁLCULO DEL EMPLEADO  *************************'
    PRINT 'IdEmpleado: '+ Convert(Varchar(10),@ElIdemple )  
		Set @idEmpleado=@ElIdemple
		set @GastoPer=0
								if(@z1=2022) begin set @z1=202201  set @z2=202212  end
								if(@z1=2023) begin set @z1=202301  set @z2=202312  end
								if(@z1=2024) begin set @z1=202401  set @z2=202412  end
-- *********************       IDROL  ***************** --
select @elidrol= max(idrol) from ro_rol(NOLOCK) where IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal and IdNominaTipo=1 and IdNominaTipoLiqui=2 -- Fin de mes siempre
print 'Idrol:'+ Convert(Varchar(10),@elidrol ) 
-- *********************       SUELDO  ***************** --
if ( (@elIdEmpresa=1 or @elIdEmpresa=3 or @elIdEmpresa=5))
Begin -- caso del liceo/TECNO /FILADELFIA (coge todo los ingresos del rol menos (Fnd.Reserva-10m4-10m3))
		if(month(getdate())<>12)
		Begin
							 Select @Sueldo= dbo.bankersrounding(sum(isnull(Valor,0)),2) from ro_rol_detalle(nolock) where IdEmpresa=@elIdEmpresa and IdRol=@elidrol and IdEmpleado= @idEmpleado and IdSucursal=@elidSucursal --se add sucursal
		 and IdRubro in (Select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and ru_estado='A' and ru_tipo='I') and IdRubro not in (select ISNULL(IdRubro_fondo_reserva,0) from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa)
		 and IdRubro not in (select IdRubro_DIV from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa) and IdRubro not in (select IdRubro_DIII from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa)		
		  and  IdRubro not in (select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and ru_descripcion like '%DECIMO%') -- 135 DECIMO 4 ACUMULADOS
		 End

			 if(month(getdate())=12)
			 Begin -- de enero a diciembre del año en curso
 		 Select @Sueldo= dbo.bankersrounding(sum(isnull(Valor,0)),2) from ro_rol_detalle(nolock)
								  Inner join ro_rol on ro_rol.IdEmpresa=ro_rol_detalle.IdEmpresa and ro_rol.IdRol=ro_rol_detalle.IdRol and ro_rol.IdNominaTipo=1 and ro_rol.IdNominaTipoLiqui=2
								  where ro_rol.IdEmpresa=@elIdEmpresa  and IdEmpleado= @idEmpleado and ro_rol.IdSucursal=@elidSucursal --se quita el idrol x q es diciembre
			 and IdRubro in (Select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and ru_estado='A' and ru_tipo='I') and IdRubro not in (select ISNULL(IdRubro_fondo_reserva,0) from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa)
			 and IdRubro not in (select IdRubro_DIV from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa) and IdRubro not in (select IdRubro_DIII from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa)		
			  and  IdRubro not in (select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and ru_descripcion like '%DECIMO%') 
			   and IdPeriodo>=@z1 and IdPeriodo<=@z2




			 End
		End
			Else
				Begin -- Centro y demas casos JJS, SINAI....
				if(month(getdate())<>12)
					Begin
						Select @Sueldo= dbo.bankersrounding(sum(isnull(Sueldo,0)),2) from ro_contrato(nolock) where IdEmpresa=@elIdEmpresa and IdEmpleado=@ElIdemple and EstadoContrato='ECT_ACT' --aqui
					End

					 if(month(getdate())=12)
					 Begin
					 -- de enero a diciembre del año en curso
 					--	 Select @Sueldo= dbo.bankersrounding(sum(isnull(Valor,0)),2) from ro_rol_detalle(nolock)
						--		  Inner join ro_rol on ro_rol.IdEmpresa=ro_rol_detalle.IdEmpresa and ro_rol.IdRol=ro_rol_detalle.IdRol and ro_rol.IdNominaTipo=1 and ro_rol.IdNominaTipoLiqui=2
						--		  where ro_rol.IdEmpresa=@elIdEmpresa  and IdEmpleado= @idEmpleado and ro_rol.IdSucursal=@elidSucursal --se quita el idrol x q es diciembre
						--and IdRubro in (Select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and ru_estado='A' and ru_tipo='I') and IdRubro not in (select ISNULL(IdRubro_fondo_reserva,0) from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa)
						--and IdRubro not in (select IdRubro_DIV from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa) and IdRubro not in (select IdRubro_DIII from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa)		
						--and  IdRubro not in (select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and ru_descripcion like '%DECIMO%') 
						--and IdPeriodo>=@z1 and IdPeriodo<=@z2
						Select @Sueldo= dbo.bankersrounding(sum(isnull(Sueldo,0)),2) from ro_contrato(nolock) where IdEmpresa=@elIdEmpresa and IdEmpleado=@ElIdemple and EstadoContrato='ECT_ACT' --aqui
					 End

						
			
End

   Set @Sueldo=ROUND(@Sueldo,2)*12.00  -- caso centro siempre
 -- Set @Sueldo=ROUND(@Sueldo,2)*iif(month(getdate())=12,1,12.00)
  print 'Sueldo:'+ Convert(Varchar(15),round(@Sueldo,2) )

-- *********************       BONO  ***************** --
					create table TblTmpBono (valor float)
if (@elIdEmpresa=2)
Begin
-- caso q sean pastores(11) fijo va un bono en el año de $270 excepto TP, asi aun no sea grabado en los meses en curso, lo valido en el isnull
print 'Centro Cristiano de Guayaquil'
 insert into TblTmpBono  SELECT valor  FROM ro_rol_detalle where IdEmpresa=@elIdEmpresa and IdRol in (Select IdRol from ro_rol(nolock) where IdEmpresa=@elIdEmpresa and year(FechaIngresa)= year(GETDATE()) and IdSucursal=@elidSucursal and IdNominaTipo=1 and IdNominaTipoLiqui=2
 ) and IdEmpleado=@idEmpleado and IdRubro in (sELECT idrubro from ro_rubro_tipo where ru_estado='A' and IdEmpresa=@elIdEmpresa and (rub_codigo like '%BONO%' or ru_descripcion like '%BONO%'))
  -- and valor <>270  -- aqui se cambio desde el mes: 21/10/2022 x orden del eco. Cedeno
   and IdSucursal=@elidSucursal group by valor

			-- select * from ro_empleado where IdPersona in(16250,20494,5539,2574,20493,3569,2706,4785,4608,5277,19561,31798) pastores

			if(@IdEmpleado=4 or @IdEmpleado=12 or @IdEmpleado=42 or @IdEmpleado=44 or @IdEmpleado=56 or @IdEmpleado=60 or @IdEmpleado=62 or @IdEmpleado=63 or @IdEmpleado=64 or @IdEmpleado=91 or @IdEmpleado=92)
		  Begin -- ***********       Para PASTORES Con otros ingresos en rol, q los toma en el impuesto a la renta    ********************************
				-- Select @Bono=isnull((select sum(valor) from TblTmpBono)+270,270) -- aqui se cambio desde el mes: 21/10/2022 x orden del eco. Cedeno
				Select @Bono=isnull((select sum(valor) from TblTmpBono),0)
					 -- Otros ingresos lo sumo al bono, para q me calcule como un ingreso al sueldo.
								Select @Bono= isnull(@Bono,0) 
					
		  End
		   else
			Begin  -- Resto del personal del CCG
				Select @Bono=isnull((select sum(valor) from TblTmpBono),0)
			End

				--	Delete from TblTmpBono	
End
	else
	Begin -- demas empresas
	
	insert into	TblTmpBono SELECT valor  FROM ro_rol_detalle where IdEmpresa=@elIdEmpresa and IdRol in (Select IdRol from ro_rol(nolock) where IdEmpresa=@elIdEmpresa and year(FechaIngresa)= year(GETDATE()) and IdSucursal=@elidSucursal and IdNominaTipo=1 and IdNominaTipoLiqui=2
 ) and IdEmpleado=@ElIdemple and IdSucursal=@elidSucursal and IdRubro in (sELECT idrubro from ro_rubro_tipo where ru_estado='A' and IdEmpresa=@elIdEmpresa and (rub_codigo like '%BONO%' or ru_descripcion like '%BONO%'))
   group by valor
			Select @Bono=isnull((select sum(valor) from TblTmpBono),0)

	End
	drop table TblTmpBono	
										--if(Month(Getdate())=12) -- si es Diciembre, ya no lo pongo, por q coge todo los sueldos del año, y alli ya estan los bonos incluidos
										--Begin
										--		Set @Bono=0
										--End
    print 'Bono: '+ Convert(Varchar(15),isnull(@Bono,0) )


-- *********************       @Dec13  ***************** --
	if(@IdEmpleado=4 or @IdEmpleado=12 or @IdEmpleado=42 or @IdEmpleado=44 or @IdEmpleado=56 or @IdEmpleado=60 or @IdEmpleado=62 or @IdEmpleado=63 or @IdEmpleado=64 or @IdEmpleado=91 or @IdEmpleado=92)
		  Begin 
				set @Dec13=Round((isnull(@Sueldo,0)+isnull(@Bono,2)+
				(select ISNULL(dbo.bankersrounding(Sum(isnull(Valor,0)),2),0) from ro_rol_detalle(nolock) where IdEmpresa=@elIdEmpresa
									   -- and IdRol=@elidrol
									   and IdRol in(select IdRol from ro_rol where IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal and IdPeriodo>=@z1 and  IdPeriodo<=@z2)
									    and IdEmpleado= @idEmpleado and IdSucursal=@elidSucursal --se add sucursal
									   and IdRubro in (select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and rub_AplicaIR=1 and ru_descripcion like '%OTROS INGRESOS%')
				
				)
				
				)/12,2)
					print '@Dec13: '+ Convert(Varchar(15),@Dec13 )
		  End
		  else
			Begin 
					set @Dec13=Round((isnull(@Sueldo,0)+isnull(@Bono,2))/12,2)
					print '@Dec13: '+ Convert(Varchar(15),@Dec13 )
			End

-- *********************       @Dec14  ***************** --
select @Dec14= max(isnull(Salariobasico,425)) from ro_rol(nolock) where IdEmpresa=@elIdEmpresa
print '@Dec14: '+ Convert(Varchar(15),@Dec14 )
-- *********************       @fr  ***************** --
	if(@IdEmpleado=4 or @IdEmpleado=12 or @IdEmpleado=42 or @IdEmpleado=44 or @IdEmpleado=56 or @IdEmpleado=60 or @IdEmpleado=62 or @IdEmpleado=63 or @IdEmpleado=64 or @IdEmpleado=91 or @IdEmpleado=92)
		  Begin 
			Set @fr=Round(((isnull(@Sueldo,0)+isnull(@Bono,0)+
			(select ISNULL(dbo.bankersrounding(Sum(isnull(Valor,0)),2),0) from ro_rol_detalle(nolock) where IdEmpresa=@elIdEmpresa
									   -- and IdRol=@elidrol
									   and IdRol in(select IdRol from ro_rol where IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal and IdPeriodo>=@z1 and  IdPeriodo<=@z2)
									    and IdEmpleado= @idEmpleado and IdSucursal=@elidSucursal --se add sucursal
									   and IdRubro in (select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and rub_AplicaIR=1 and ru_descripcion like '%OTROS INGRESOS%')
			))*8.33)/100
									   ,2)
			print '@fr: '+ Convert(Varchar(15),@fr ) -- para los pastores
		  End
			  Else
				  Begin 
						set @fr=Round(((isnull(@Sueldo,0)+isnull(@Bono,0))*8.33)/100,2)
							print '@fr: '+ Convert(Varchar(15),@fr ) -- Empleados normales
				  End

-- *********************       @IngGrabados  ***************** --
if(@IdEmpleado=4 or @IdEmpleado=12 or @IdEmpleado=42 or @IdEmpleado=44 or @IdEmpleado=56 or @IdEmpleado=60 or @IdEmpleado=62 or @IdEmpleado=63 or @IdEmpleado=64 or @IdEmpleado=91 or @IdEmpleado=92)
		  Begin 
			set @IngGrabados=Round(isnull(@Sueldo,0)+isnull(@Bono,0)+
			(select ISNULL(dbo.bankersrounding(Sum(isnull(Valor,0)),2),0) from ro_rol_detalle(nolock) where IdEmpresa=@elIdEmpresa
									   and IdRol in(select IdRol from ro_rol where IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal and IdPeriodo>=@z1 and  IdPeriodo<=@z2)
									    and IdEmpleado= @idEmpleado and IdSucursal=@elidSucursal --se add sucursal
									   and IdRubro in (select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and rub_AplicaIR=1 and ru_descripcion like '%OTROS INGRESOS%')
			),2)
			print '@IngGrabados: '+ Convert(Varchar(20),round(@IngGrabados,2) ) 
		  End
			Else
				Begin
					set @IngGrabados=round(isnull(@Sueldo,0)+ISNULL(@Bono,0),2)
						print '@IngGrabados: '+ Convert(Varchar(20),round(@IngGrabados,2) ) 
				End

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
																								
				if(@IngBrutos>@cIngBrutosGob)-- si IngBrutos>cIngBrutosGob 10% caso contrario 20%
				Begin 
					print ' *** Aplico 10% canasta básica ***'
				End  else  Begin print ' *** Aplico 10% canasta básica ***'  End

 select @GastoPer= isnull(valor,0) from ro_empleado_gatos_x_anio(nolock) where IdEmpresa=@elIdEmpresa and AnioFiscal=year(getdate()) and IdEmpleado in(@idEmpleado)
					 print 'GastoPersonal: '+ Convert(Varchar(15),@gastoPer )   

					   if(@IngBrutos>@cIngBrutosGob)
					 Begin 
					 	-- ahora cogo el de menor valor entre Gastos personales, y canasta básicas..
						if(@GastoPer<@cbf)
						Begin 
							Set @r=Round((isnull(@GastoPer,0) * 10)/100.00,2) -- el de menor valor Gasto personal
						End 
							else
									Begin
											Set @r=Round((@cbf * 10)/100.00,2) --  el de menor valor canasta básica
									End
							print Convert(varchar(10),@r)+' @R:No excede Gasto Personal aplico 10% entre el de menor valor de Gasto Personal y CBF'
					 End 
						else
							 Begin 
					 			-- set @r	= Round((@cbf*20)/100,2) 
								if(isnull(@GastoPer,0)<@cbf)
									Begin 
										Set @r=Round((isnull(@GastoPer,0) * 20)/100.00,2) -- el de menor valor Gasto personal
									End 
										else
											Begin
													Set @r=Round((@cbf * 20)/100.00,2) --  el de menor valor canasta básica
												End
									print Convert(varchar(10),@r)+'@R:No excede Gasto Personal aplico 20% entre el de menor valor de Gasto Personal y CBF'
							 End
					

	-- *********************       @BasImponib  ***************** --
		set @BasImponib=Round((round(isnull((@IngGrabados),0),2)) - round(isnull(@iess,0),2),2)
		print '@BasImponib:'+ Convert(Varchar(15),Round(@BasImponib,2) ) 
 
		print '**********Comparo en la tbl: ro_tabla_Impu_Renta ***************'

declare @i int=1
declare @porc float ,@counter float, @fbasica float, @ehasta float,@result float ,@resultfbas float

select @counter=isnull(count(*),0) from ro_tabla_Impu_Renta(nolock)where AnioFiscal=YEAR(getdate())

while (@i <= @counter)
	Begin
				select @fbasica= isnull(FraccionBasica,0) from ro_tabla_Impu_Renta(nolock) where AnioFiscal=YEAR(getdate()) and Secuencia=@i
				-- print ' FrBasica: '+Convert(Varchar(15), @fbasica)
				select @ehasta= isnull(ExcesoHasta,0) from ro_tabla_Impu_Renta(nolock) where AnioFiscal=YEAR(getdate()) and Secuencia=@i
				-- print ' ehasta: '+Convert(Varchar(15), @ehasta)  
				Select @ImpFrBasica=isnull(ImpFraccionBasica,0) from ro_tabla_Impu_Renta(nolock) where AnioFiscal=YEAR(getdate()) and Secuencia=@i
				-- **************************** --
				Select @porc=Por_ImpFraccion_Exce from ro_tabla_Impu_Renta(nolock) where AnioFiscal=YEAR(getdate()) and Secuencia=@i

				if (( @BasImponib>=@fbasica) and (@BasImponib<=@ehasta))
				Begin
					set @ImpFrBasica=isnull(@ImpFrBasica,0)
					print 'Impto. Fracción Básica(tbl) :'+ Convert(varchar(20),@ImpFrBasica)
					print Convert(Varchar(10),@BasImponib)+ ' - '+ Convert(Varchar(10),@fbasica) + ' )*' +Convert(Varchar(10),@porc) + '%'
					 set @Result= Round(isnull(((@BasImponib-@fbasica)* @porc),0)/100,2) -- Impto. Fracción Excedente
					--set @Result= Round(isnull(((@ImpFrBasica)* @porc),0)/100,2) -- Impto. Fracción Excedente
					set @resultfbas=isnull(@ImpFrBasica,0)
					Print 'Fraccion basica tbl: '+ Convert(varchar(10),@resultfbas)
					print 'Impto. Fracción Excedente(@Result) :'+ Convert(varchar(20),@Result) --@result
					set @ImpRentaAnual=Round(isnull(@resultfbas,0),2)+isnull(@result,0) -- sumo para saber el imp. renta anual + @result de la tabla
					Print 'Impuesto a la renta Anual : '+ Convert(varchar(20),@ImpRentaAnual)


					if(@r=503.75)Begin Set @r=@r+0.01   End -- $503.76 con el Redondeo le sale a mafer A mi(503.755)
					Print 'Rebaja: '+ Convert(varchar(20),@r)




					set @ImpRentaPagar=isnull(@ImpRentaAnual,0)-isnull(@r,0) -- (Anual - Rebaja)
					Print 'Impuesto a la renta a pagar: '+ Convert(varchar(20),@ImpRentaPagar)

				End
				set @i=@i+1
	End

		 If(@ImpRentaPagar<=0) -- Es decir un valor negativo
			Begin
				set @RtaMensual=0-- si existe el registro en un calculo anterior lo elimino

			End
			 If(@ImpRentaPagar>0) -- >0 debe declara todos los meses un valor, y debe estar en el rol de ese empleado
				Begin -- aqui hay valores actualizo o inserto en mi rol_detalle
						Declare @x int = year(getdate())
						Declare @acum float =0  -- variable que acumula los $meses pasados(IR) dentro del año del ejercicio fiscal.
						if(@x=2022) begin set @x=202200  end
						if(@x=2023) begin set @x=202300  end
						if(@x=2024) begin set @x=202400  end
					
						--  Acumula lo que tenia en meses anteriores IR
						select @acum = dbo.bankersrounding(sum(isnull(valor,0)),2) from ro_rol_detalle(nolock) where IdEmpresa=@elIdEmpresa and IdEmpleado=@ElIdemple and IdRol in
													(select IdRol from ro_rol(NOLOCK) where IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal
													 and IdNominaTipo=1 and IdNominaTipoLiqui=2 and IdPeriodo > @x
													and idrol not in (select max(IdRol) from ro_rol(NOLOCK) where IdEmpresa=@elIdEmpresa 
													and IdSucursal=@elidSucursal and IdNominaTipo=1 and IdNominaTipoLiqui=2 and IdPeriodo > @x))
						and IdRubro in(select IdRubro_IR from ro_rubros_calculados where IdEmpresa=@elIdEmpresa )
					
					 set @RtaMensual= Round((@ImpRentaPagar -@acum )/ (12.00 - (month(getdate())-1)),2) 
				
					
					print '***** Actualizo o Inserto mi dato mensual de Impuesto a la Renta *****'
					declare @ExitRegIr int
					set @ExitRegIr=0
					select @ExitRegIr=IdRubro from ro_rol_detalle(nolock) where IdEmpresa=@elIdEmpresa and IdRol=@elidrol and IdRubro in
					(select ISNULL(IdRubro_IR,0) from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa) and IdEmpleado=@idEmpleado
												and IdSucursal=@elidSucursal 
if (@RtaMensual>0)
Begin
				if(@ExitRegIr is null or @ExitRegIr=0)
					Begin
			
						insert into ro_rol_detalle values(@elIdEmpresa,@elidrol,@idEmpleado,(select ISNULL(IdRubro_IR,0) from ro_rubros_calculados(NOLOCK) where IdEmpresa=@elIdEmpresa)
						,3,Round(isnull(@RtaMensual,0),2),1,'IMPUESTO A LA RENTA(0.00)',@elidSucursal,NULL,NULL	)
						Print 'Inserto el dato IR en Rol_detalle VALOR:' + Convert(varchar(20),@RtaMensual)
					End
						Else
							Begin
								UPDATE ro_rol_detalle
								  SET ro_rol_detalle.Valor=Round(isnull(@RtaMensual,0),2)
									 from ro_rol_detalle
									 Inner join ro_rol_detalle d on ro_rol_detalle.IdEmpresa=d.IdEmpresa and ro_rol_detalle.IdSucursal=d.IdSucursal  and ro_rol_detalle.IdRol=d.IdRol
														 and ro_rol_detalle.IdEmpleado=d.IdEmpleado and  ro_rol_detalle.IdRubro=d.IdRubro
									   Where d.IdRubro IN(select ISNULL(IdRubro_IR,0) from ro_rubros_calculados where IdEmpresa=@elIdEmpresa) -- IR
														 and d.IdRol=@elidrol and d.Valor>0 and d.IdEmpresa=@elIdEmpresa and d.IdEmpleado=@idEmpleado 
														 and ro_rol_detalle.IdRol=@elidrol and ro_rol_detalle.IdEmpresa=@elIdEmpresa and ro_rol_detalle.IdSucursal=@elidSucursal and ro_rol_detalle.IdEmpleado=@idEmpleado
											 				Print 'Actualización del Impuesto a la renta MENSUAL(Rol valor): '+ Convert(varchar(20),@RtaMensual)
							End
End		
				--  --  **********  Actualizo  el valor de mi rol_detalle, el total de egresos y el total a pagar ya que el IR(Egreso a cambiado y es mayor a cero) *********
				Declare @TotaPagar float=0
				declare @TotalIng float=0
				Declare @TotalEgr float=0
				select @TotalIng=isnull(valor,0) from ro_rol_detalle where IdEmpresa=@elIdEmpresa and IdEmpleado=@idEmpleado and IdRol=@elidrol and IdRubro in(select IdRubro_tot_ing from ro_rubros_calculados(nolock) where IdEmpresa=@elIdEmpresa )
				
				Select @TotalEgr= dbo.bankersrounding(sum(isnull(Valor,0)),2) from ro_rol_detalle where IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal and IdRol=@elidrol and IdEmpleado= @idEmpleado
											and IdRubro in (Select IdRubro from ro_rubro_tipo where IdEmpresa=@elIdEmpresa and ru_estado='A' and ru_tipo='E') -- Actualizo el total de Egresos
				print '*** Actualizo mi valores de Total de Egresos y Total a pagar del ro_rol_detalle *****'
				print 'Total de Egresos:'
				update ro_rol_detalle set valor= isnull(@TotalEgr,0) where IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal and IdEmpleado=@idEmpleado and IdRol=@elidrol and IdRubro in(select IdRubro_tot_egr from ro_rubros_calculados(nolock) where IdEmpresa=@elIdEmpresa )
				Set @TotaPagar=isnull(@TotalIng,0)-isnull(@TotalEgr,0) 
				print 'Total a pagar:'
				update ro_rol_detalle set valor= isnull(@TotaPagar,0) where IdEmpresa=@elIdEmpresa and IdSucursal=@elidSucursal and IdEmpleado=@idEmpleado and IdRol=@elidrol and IdRubro in(select IdRubro_tot_pagar from ro_rubros_calculados(nolock) where IdEmpresa=@elIdEmpresa )


				End
					Print 'Impuesto a la Renta menos la Suma de los meses anteriores (Anual) dividido para (12 - (mes actual) -1): '+Convert(varchar(20),@ImpRentaPagar)+'-'+ Convert(varchar(20),@acum)
					Print 'Impuesto a la renta MENSUAL(Rol): '+ Convert(varchar(20),@RtaMensual)


    FETCH NEXT FROM EmpleadoInfo INTO @ElIdemple
END
CLOSE EmpleadoInfo
DEALLOCATE EmpleadoInfo