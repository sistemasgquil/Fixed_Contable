using Core.Erp.Info.Reportes.RRHH;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Core.Erp.Data.Reportes.RRHH
{
    public class ROL_026_Data
    {
        public List<ROL_026_Info> get_list(int IdEmpresa, int IdSucursal, int IdNomina_Tipo, int IdAnio, decimal IdEmpleado)
        {
            try
            {
                int IdSucursalInicio = IdSucursal;
                int IdSucursalFin = IdSucursal == 0 ? 9999 : IdSucursal;

                decimal IdEmpleadoInicio = IdEmpleado;
                decimal IdEmpleadoFin = IdEmpleado == 0 ? 999999999 : IdEmpleado;

                List<ROL_026_Info> Lista = new List<ROL_026_Info>();
                #region ADO
                using (SqlConnection connection = new SqlConnection(ConexionERP.GetConnectionString()))
                {
                    connection.Open();
                    #region Query
                    string query = "declare @IdEmpresa int =  "+IdEmpresa
                    + " ,@IdSucursal int =  "+IdSucursal
                    + " ,@IdNominaTipo int =  "+IdNomina_Tipo
                    + " ,@IdAnio int = "+IdAnio
                    + " ,@IdEmpleado numeric =  "+IdEmpleado

                    + " SELECT ROW_NUMBER() OVER(ORDER BY EntidadRegulatoria.ro_rdep_det.Secuencia) AS IdRow, EntidadRegulatoria.ro_rdep.IdEmpresa, EntidadRegulatoria.ro_rdep.Id_Rdep, EntidadRegulatoria.ro_rdep.IdSucursal, "
                    + " EntidadRegulatoria.ro_rdep.pe_anio, EntidadRegulatoria.ro_rdep.IdNomina_Tipo, EntidadRegulatoria.ro_rdep.Su_CodigoEstablecimiento, EntidadRegulatoria.ro_rdep.Observacion, EntidadRegulatoria.ro_rdep.Estado, "
                    + " EntidadRegulatoria.ro_rdep_det.Secuencia, EntidadRegulatoria.ro_rdep_det.IdEmpleado, EntidadRegulatoria.ro_rdep_det.pe_cedulaRuc, EntidadRegulatoria.ro_rdep_det.pe_nombre, EntidadRegulatoria.ro_rdep_det.pe_apellido, "
                    + " EntidadRegulatoria.ro_rdep_det.Sueldo, EntidadRegulatoria.ro_rdep_det.FondosReserva, EntidadRegulatoria.ro_rdep_det.DecimoTercerSueldo, EntidadRegulatoria.ro_rdep_det.DecimoCuartoSueldo, "
                    + " EntidadRegulatoria.ro_rdep_det.Vacaciones, EntidadRegulatoria.ro_rdep_det.AportePErsonal, EntidadRegulatoria.ro_rdep_det.GastoAlimentacion, EntidadRegulatoria.ro_rdep_det.GastoEucacion, "
                    + " EntidadRegulatoria.ro_rdep_det.GastoSalud, EntidadRegulatoria.ro_rdep_det.GastoVestimenta, EntidadRegulatoria.ro_rdep_det.GastoVivienda, EntidadRegulatoria.ro_rdep_det.Utilidades, EntidadRegulatoria.ro_rdep_det.IngresoVarios, "
                    + " EntidadRegulatoria.ro_rdep_det.IngresoPorOtrosEmpleaodres, EntidadRegulatoria.ro_rdep_det.IessPorOtrosEmpleadores, EntidadRegulatoria.ro_rdep_det.ValorImpuestoPorEsteEmplador, "
                    + " EntidadRegulatoria.ro_rdep_det.ValorImpuestoPorOtroEmplador, EntidadRegulatoria.ro_rdep_det.ExoneraionPorDiscapacidad, EntidadRegulatoria.ro_rdep_det.ExoneracionPorTerceraEdad, "
                    + " EntidadRegulatoria.ro_rdep_det.OtrosIngresosRelacionDependencia, EntidadRegulatoria.ro_rdep_det.ImpuestoRentaCausado, EntidadRegulatoria.ro_rdep_det.ValorImpuestoRetenidoTrabajador, "
                    + " EntidadRegulatoria.ro_rdep_det.ImpuestoRentaAsumidoPorEsteEmpleador, EntidadRegulatoria.ro_rdep_det.BaseImponibleGravada, EntidadRegulatoria.ro_rdep_det.IngresosGravadorPorEsteEmpleador, "
                    + " isnull(EntidadRegulatoria.ro_rdep_det.GastoTurismo, 0) AS GastoTurismo, EntidadRegulatoria.ro_rdep_det.Rebaja, EntidadRegulatoria.ro_rdep_det.ImpRentaRebaja "
                    + " FROM            EntidadRegulatoria.ro_rdep(nolock) INNER JOIN "
                    + "                          EntidadRegulatoria.ro_rdep_det ON EntidadRegulatoria.ro_rdep.IdEmpresa = EntidadRegulatoria.ro_rdep_det.IdEmpresa AND EntidadRegulatoria.ro_rdep.Id_Rdep = EntidadRegulatoria.ro_rdep_det.Id_Rdep "
                    + " WHERE(EntidadRegulatoria.ro_rdep.Estado = 1) "
                    + " and EntidadRegulatoria.ro_rdep.IdEmpresa = @IdEmpresa "
                    + " and EntidadRegulatoria.ro_rdep.pe_anio = @IdAnio "
                    + " and EntidadRegulatoria.ro_rdep.IdNomina_Tipo = @IdNominaTipo "
                    + " and EntidadRegulatoria.ro_rdep.IdSucursal between @IdSucursal and case when @IdSucursal = 0 then EntidadRegulatoria.ro_rdep.IdSucursal else @IdSucursal end "
                    + " and EntidadRegulatoria.ro_rdep_det.IdEmpleado between @IdEmpleado and case when @IdEmpleado = 0 then EntidadRegulatoria.ro_rdep_det.IdEmpleado else @IdEmpleado end";
                    #endregion

                    SqlCommand command = new SqlCommand(query, connection);
                    SqlDataReader reader = command.ExecuteReader();
                    while (reader.Read())
                    {
                        Lista.Add(new ROL_026_Info
                        {
                            IdRow = Convert.ToInt32(reader["IdRow"]),
                            IdEmpresa = Convert.ToInt32(reader["IdEmpresa"]),
                            Id_Rdep = Convert.ToInt32(reader["Id_Rdep"]),
                            Estado = Convert.ToBoolean(reader["Estado"]),
                            pe_anio = Convert.ToInt32(reader["pe_anio"]),
                            IdEmpleado = Convert.ToDecimal(reader["IdEmpleado"]),
                            IdSucursal = Convert.ToInt32(reader["IdSucursal"]),
                            IdNomina_Tipo = Convert.ToInt32(reader["IdNomina_Tipo"]),
                            Su_CodigoEstablecimiento = string.IsNullOrEmpty(reader["Su_CodigoEstablecimiento"].ToString())?null : reader["Su_CodigoEstablecimiento"].ToString(),
                            pe_cedulaRuc = string.IsNullOrEmpty(reader["pe_cedulaRuc"].ToString()) ? null : reader["pe_cedulaRuc"].ToString(),
                            Empleado = reader["pe_apellido"].ToString() +" "+reader["pe_nombre"].ToString(),
                            pe_nombre = reader["pe_nombre"].ToString(),
                            pe_apellido = reader["pe_apellido"].ToString(),
                            Sueldo = string.IsNullOrEmpty(reader["Sueldo"].ToString())? (double?)null : Convert.ToDouble(reader["Sueldo"]),
                            FondosReserva = string.IsNullOrEmpty(reader["FondosReserva"].ToString()) ? (double?)null : Convert.ToDouble(reader["FondosReserva"]),
                            DecimoTercerSueldo = string.IsNullOrEmpty(reader["DecimoTercerSueldo"].ToString()) ? (double?)null : Convert.ToDouble(reader["DecimoTercerSueldo"]),
                            DecimoCuartoSueldo = string.IsNullOrEmpty(reader["DecimoCuartoSueldo"].ToString()) ? (double?)null : Convert.ToDouble(reader["DecimoCuartoSueldo"]),
                            Vacaciones = string.IsNullOrEmpty(reader["Vacaciones"].ToString()) ? (double?)null : Convert.ToDouble(reader["Vacaciones"]),
                            AportePErsonal = string.IsNullOrEmpty(reader["AportePErsonal"].ToString()) ? (double?)null : Convert.ToDouble(reader["AportePErsonal"]),
                            GastoAlimentacion = string.IsNullOrEmpty(reader["GastoAlimentacion"].ToString()) ? (double?)null : Convert.ToDouble(reader["GastoAlimentacion"]),
                            GastoEucacion = string.IsNullOrEmpty(reader["GastoEucacion"].ToString()) ? (double?)null : Convert.ToDouble(reader["GastoEucacion"]),
                            GastoSalud = string.IsNullOrEmpty(reader["GastoSalud"].ToString()) ? (double?)null : Convert.ToDouble(reader["GastoSalud"]),
                            GastoVestimenta = string.IsNullOrEmpty(reader["GastoVestimenta"].ToString()) ? (double?)null : Convert.ToDouble(reader["GastoVestimenta"]),
                            GastoVivienda = string.IsNullOrEmpty(reader["GastoVivienda"].ToString()) ? (double?)null : Convert.ToDouble(reader["GastoVivienda"]),
                            GastoTurismo = string.IsNullOrEmpty(reader["GastoTurismo"].ToString()) ? (double?)null : Convert.ToDouble(reader["GastoTurismo"]),// by Acueva 2022-01-04
                            Utilidades = string.IsNullOrEmpty(reader["Utilidades"].ToString()) ? (double?)null : Convert.ToDouble(reader["Utilidades"]),
                            IngresoVarios = string.IsNullOrEmpty(reader["IngresoVarios"].ToString()) ? (double?)null : Convert.ToDouble(reader["IngresoVarios"]),
                            IngresoPorOtrosEmpleaodres = string.IsNullOrEmpty(reader["IngresoPorOtrosEmpleaodres"].ToString()) ? (double?)null : Convert.ToDouble(reader["IngresoPorOtrosEmpleaodres"]),
                            IessPorOtrosEmpleadores = string.IsNullOrEmpty(reader["IessPorOtrosEmpleadores"].ToString()) ? (double?)null : Convert.ToDouble(reader["IessPorOtrosEmpleadores"]),
                            ValorImpuestoPorEsteEmplador = string.IsNullOrEmpty(reader["ValorImpuestoPorEsteEmplador"].ToString()) ? (double?)null : Convert.ToDouble(reader["ValorImpuestoPorEsteEmplador"]),
                            ValorImpuestoPorOtroEmplador = string.IsNullOrEmpty(reader["ValorImpuestoPorOtroEmplador"].ToString()) ? (double?)null : Convert.ToDouble(reader["ValorImpuestoPorOtroEmplador"]),
                            ExoneraionPorDiscapacidad = string.IsNullOrEmpty(reader["ExoneraionPorDiscapacidad"].ToString()) ? (double?)null : Convert.ToDouble(reader["ExoneraionPorDiscapacidad"]),
                            ExoneracionPorTerceraEdad = string.IsNullOrEmpty(reader["ExoneracionPorTerceraEdad"].ToString()) ? (double?)null : Convert.ToDouble(reader["ExoneracionPorTerceraEdad"]),
                            OtrosIngresosRelacionDependencia = string.IsNullOrEmpty(reader["OtrosIngresosRelacionDependencia"].ToString()) ? (double?)null : Convert.ToDouble(reader["OtrosIngresosRelacionDependencia"]),
                            ImpuestoRentaCausado = string.IsNullOrEmpty(reader["ImpuestoRentaCausado"].ToString()) ? (double?)null : Convert.ToDouble(reader["ImpuestoRentaCausado"]),
                            ValorImpuestoRetenidoTrabajador = string.IsNullOrEmpty(reader["ValorImpuestoRetenidoTrabajador"].ToString()) ? (double?)null : Convert.ToDouble(reader["ValorImpuestoRetenidoTrabajador"]),
                            ImpuestoRentaAsumidoPorEsteEmpleador = string.IsNullOrEmpty(reader["ImpuestoRentaAsumidoPorEsteEmpleador"].ToString()) ? (double?)null : Convert.ToDouble(reader["ImpuestoRentaAsumidoPorEsteEmpleador"]),
                            BaseImponibleGravada = string.IsNullOrEmpty(reader["BaseImponibleGravada"].ToString()) ? (double?)null : Convert.ToDouble(reader["BaseImponibleGravada"]),
                            IngresosGravadorPorEsteEmpleador = string.IsNullOrEmpty(reader["IngresosGravadorPorEsteEmpleador"].ToString()) ? (double?)null : Convert.ToDouble(reader["IngresosGravadorPorEsteEmpleador"]),
                            Rebaja = string.IsNullOrEmpty(reader["Rebaja"].ToString()) ? (double?)null : Convert.ToDouble(reader["Rebaja"]),
                            ImpRentaRebaja = string.IsNullOrEmpty(reader["ImpRentaRebaja"].ToString()) ? (double?)null : Convert.ToDouble(reader["ImpRentaRebaja"]),
                        });
                    }
                }
                #endregion
                #region Antiguo
                //using (Entities_reportes Context = new Entities_reportes())
                //{
                //    Lista = Context.VWROL_026.Where(q => q.IdEmpresa == IdEmpresa
                //    && q.IdSucursal >= IdSucursalInicio
                //    && q.IdSucursal <= IdSucursalFin
                //    && q.IdNomina_Tipo == IdNomina_Tipo
                //    && q.pe_anio == IdAnio
                //    && q.IdEmpleado >= IdEmpleadoInicio
                //    && q.IdEmpleado <= IdEmpleadoFin).OrderBy(q=> q.pe_apellido).ThenBy(q=> q.pe_nombre).Select(q => new ROL_026_Info
                //        {
                //            IdRow = q.IdRow,
                //            IdEmpresa = q.IdEmpresa,
                //            Id_Rdep = q.Id_Rdep,
                //            Estado = q.Estado,
                //            pe_anio = q.pe_anio,
                //            IdEmpleado = q.IdEmpleado,
                //            IdSucursal = q.IdSucursal,
                //            IdNomina_Tipo = q.IdNomina_Tipo,
                //            Su_CodigoEstablecimiento = q.Su_CodigoEstablecimiento,
                //            pe_cedulaRuc = q.pe_cedulaRuc,
                //            Empleado = q.pe_apellido+" "+ q.pe_nombre,
                //            pe_nombre = q.pe_nombre,
                //            pe_apellido = q.pe_apellido,
                //            Sueldo = q.Sueldo,
                //            FondosReserva = q.FondosReserva,
                //            DecimoTercerSueldo = q.DecimoTercerSueldo,
                //            DecimoCuartoSueldo = q.DecimoCuartoSueldo,
                //            Vacaciones = q.Vacaciones,
                //            AportePErsonal = q.AportePErsonal,
                //            GastoAlimentacion = q.GastoAlimentacion,
                //            GastoEucacion = q.GastoEucacion,
                //            GastoSalud = q.GastoSalud, 
                //            GastoVestimenta = q.GastoVestimenta,
                //            GastoVivienda = q.GastoVivienda,
                //            GastoTurismo=q.GastoTurismo,// by Acueva 2022-01-04
                //            Utilidades = q.Utilidades,
                //            IngresoVarios = q.IngresoVarios,
                //            IngresoPorOtrosEmpleaodres = q.IngresoPorOtrosEmpleaodres,
                //            IessPorOtrosEmpleadores = q.IessPorOtrosEmpleadores,
                //            ValorImpuestoPorEsteEmplador = q.ValorImpuestoPorEsteEmplador,
                //            ValorImpuestoPorOtroEmplador = q.ValorImpuestoPorOtroEmplador,
                //            ExoneraionPorDiscapacidad = q.ExoneraionPorDiscapacidad,
                //            ExoneracionPorTerceraEdad = q.ExoneracionPorTerceraEdad,
                //            OtrosIngresosRelacionDependencia = q.OtrosIngresosRelacionDependencia,
                //            ImpuestoRentaCausado = q.ImpuestoRentaCausado,
                //            ValorImpuestoRetenidoTrabajador = q.ValorImpuestoRetenidoTrabajador,
                //            ImpuestoRentaAsumidoPorEsteEmpleador = q.ImpuestoRentaAsumidoPorEsteEmpleador,
                //            BaseImponibleGravada = q.BaseImponibleGravada,
                //            IngresosGravadorPorEsteEmpleador = q.IngresosGravadorPorEsteEmpleador
                //}).ToList();
                //}
                #endregion
                return Lista;
            }
            catch (Exception)
            {

                throw;
            }
        }

    }
}
