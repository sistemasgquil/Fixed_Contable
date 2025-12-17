 CREATE function [dbo].[calcular_dias_trabajadosAC]
 (
 @Fecha_inicio date,
  @Fecha_fin date,
  @fecha_ingreso date,
  @em_status varchar(10),
  @Fecha_salida date
		,@IdEmpresa int
		,@IdEmpleado int
 )
 returns int 
 as
 begin 
						DECLARE @IdTipoEmpleado VARCHAR(10)
						select @IdTipoEmpleado=case IdTipoEmpleado when 'NO' THEN 'NORMAL' WHEN 'TIEM_PARC' THEN 'PARCIAL' END
							from ro_empleado(nolock) where IdEmpresa=@IdEmpresa and IdEmpleado=@IdEmpleado   --   NO    -  TIEM_PARC

		-- SELECT @IdTipoEmpleado
   declare @dias int
	IF (@IdTipoEmpleado='NORMAL')
	Begin
															SET @Fecha_fin = CASE WHEN DAY(@Fecha_fin) = 31 THEN DATEADD(DAY,-1,@Fecha_fin) 
   																					WHEN DAY(@Fecha_fin) = 29 THEN DATEADD(DAY,1,@Fecha_fin) -- Acueva 12/02/2020
																					WHEN DAY(@Fecha_fin) = 28 THEN DATEADD(DAY,2,@Fecha_fin)
					
																					ELSE @Fecha_fin
																					END

																		if(@em_status='EST_ACT')
																		set @dias =  CASE WHEN @fecha_ingreso<=@Fecha_inicio 
																THEN DATEDIFF(day ,@Fecha_inicio, @Fecha_fin)+1
																		ELSE
																DATEDIFF(day ,@fecha_ingreso, @Fecha_fin)+1 END
																		if(@em_status='EST_PLQ')
																		set @dias= DATEDIFF(day ,@Fecha_inicio, @Fecha_salida)+1

	End
					else -- PARCIAL
										Begin
															if(@em_status='EST_ACT')
																												Set @dias =  15
																												ELSE
																																		SET @Fecha_fin = CASE WHEN DAY(@Fecha_fin) = 31 THEN DATEADD(DAY,-1,@Fecha_fin) 
   																																WHEN DAY(@Fecha_fin) = 29 THEN DATEADD(DAY,1,@Fecha_fin) 
																																			WHEN DAY(@Fecha_fin) = 28 THEN DATEADD(DAY,2,@Fecha_fin)
																																								ELSE @Fecha_fin
																																																			END

																																	if(@em_status='EST_PLQ')
																																	set @dias= DATEDIFF(day ,@Fecha_inicio, @Fecha_salida)+1
																										
										End
																
   /*
   if(@dias>30)
   set @dias=30
   if((@dias=28 or @dias=29 and datepart(MONTH, @Fecha_inicio)=2) )
   set @dias=30
   if(@dias < 30 and MONTH(@Fecha_inicio) != 2 and @em_status<>'EST_PLQ' AND DAY(@Fecha_fin) != 15)
   set @dias = @dias+1*/


   return @dias -- isnull(@dias,30)
 end;