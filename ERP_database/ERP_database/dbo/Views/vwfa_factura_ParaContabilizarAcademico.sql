CREATE VIEW [dbo].[vwfa_factura_ParaContabilizarAcademico]
AS
SELECT        fr.IdEmpresa, fr.IdSucursal, fr.IdBodega, fr.IdCbteVta, pp.IdCtaCbleDebe, pp.IdCtaCbleHaber, fr.SubtotalConDscto, fr.ValorIVA, fr.Total, dbo.tb_persona.pe_nombreCompleto AS NombreAlumno, 
                         tb_persona_1.pe_nombreCompleto AS NombreCliente, f.vt_serie1 + '-' + f.vt_serie2 + '-' + f.vt_NumFactura AS vt_NumFactura, f.vt_fecha, f.vt_Observacion
FROM            dbo.fa_factura AS f with (nolock) INNER JOIN
                         dbo.fa_factura_resumen AS fr with (nolock) ON f.IdCbteVta = fr.IdCbteVta AND f.IdBodega = fr.IdBodega AND f.IdSucursal = fr.IdSucursal AND f.IdEmpresa = fr.IdEmpresa INNER JOIN
                         dbo.aca_Alumno with (nolock) ON f.IdEmpresa = dbo.aca_Alumno.IdEmpresa AND f.IdAlumno = dbo.aca_Alumno.IdAlumno INNER JOIN
                         dbo.tb_persona with (nolock) ON dbo.aca_Alumno.IdPersona = dbo.tb_persona.IdPersona INNER JOIN
                         dbo.fa_cliente with (nolock) ON f.IdEmpresa = dbo.fa_cliente.IdEmpresa AND f.IdCliente = dbo.fa_cliente.IdCliente INNER JOIN
                         dbo.tb_persona AS tb_persona_1 with (nolock) ON dbo.fa_cliente.IdPersona = tb_persona_1.IdPersona INNER JOIN
                         dbo.aca_AnioLectivo_Curso_Plantilla_Parametrizacion AS pp with (nolock) INNER JOIN
                         dbo.aca_Matricula_Rubro AS m with (nolock) ON pp.IdEmpresa = m.IdEmpresa AND pp.IdAnio = m.IdAnio AND pp.IdSede = m.IdSede AND pp.IdNivel = m.IdNivel AND pp.IdJornada = m.IdJornada AND pp.IdCurso = m.IdCurso AND 
                         pp.IdPlantilla = m.IdPlantilla AND pp.IdRubro = m.IdRubro ON f.IdEmpresa = m.IdEmpresa AND f.IdSucursal = m.IdSucursal AND f.IdBodega = m.IdBodega AND f.IdCbteVta = m.IdCbteVta
UNION ALL
 
select a.IdEmpresa, a.IdSucursal, a.IdBodega, a.IdCbteVta, E.IdCtaCbleDebe, E.IdCtaCbleHaber, c.SubtotalConDscto, c.ValorIVA, c.Total, h.pe_nombreCompleto, j.pe_nombreCompleto, a.vt_serie1+'-'+a.vt_serie2+'-'+a.vt_NumFactura, a.vt_fecha, a.vt_Observacion
from fa_factura as a with (nolock) left join
aca_Matricula_Rubro as b  with (nolock) on a.IdEmpresa = b.IdEmpresa and a.IdSucursal = b.IdSucursal and a.IdBodega = b.IdBodega and a.IdCbteVta = b.IdCbteVta JOIN
fa_factura_resumen as c with (nolock) on a.IdEmpresa = c.IdEmpresa and a.IdSucursal = c.IdSucursal and a.IdBodega = c.IdBodega and a.IdCbteVta = c.IdCbteVta left join
aca_Matricula as d with (nolock) on a.IdEmpresa  = d.IdEmpresa and a.IdAlumno = d.IdAlumno and c.IdEmpresa = d.IdEmpresa and c.IdAnio = d.IdAnio left join
aca_AnioLectivo_Curso_Plantilla_Parametrizacion as e with (nolock) on d.IdEmpresa = e.IdEmpresa and d.IdAnio = e.IdAnio and d.IdSede = e.IdSede and d.IdNivel = e.IdNivel and d.IdJornada = e.IdJornada and d.IdCurso = e.IdCurso and d.IdPlantilla = e.IdPlantilla and c.IdRubro = e.IdRubro left join
aca_AnioLectivo as f with (nolock) on e.IdEmpresa = f.IdEmpresa and e.IdAnio = f.IdAnio left join
aca_Alumno as g with (nolock) on a.IdEmpresa = g.IdEmpresa and a.IdAlumno = g.IdAlumno left join
tb_persona as h with (nolock) on g.IdPersona = h.IdPersona left join
fa_cliente as i with (nolock) on a.IdEmpresa = i.IdEmpresa and a.IdCliente = i.IdCliente left join
tb_persona as j with (nolock) on i.IdPersona = j.IdPersona
where b.IdMatricula is null and a.Estado = 'A' and c.IdAnio is not null