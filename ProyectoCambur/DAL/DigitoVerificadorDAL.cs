using System;
using System.Data;
using System.Data.SqlClient;

namespace DAL
{
    public class DigitoVerificadorDAL
    {
        public string ObtenerDVV(string nombreTabla)
        {
            using (SqlConnection cone = GestorConexion.GestorCone.DevolverConexion())
            {
                cone.Open();
                string query = "SELECT dvv FROM DigitoVerificador WHERE tabla = @tabla";
                using (SqlCommand comando = new SqlCommand(query, cone))
                {
                    comando.Parameters.AddWithValue("@tabla", nombreTabla);
                    object resultado = comando.ExecuteScalar();
                    return (resultado == null || resultado == DBNull.Value) ? null : resultado.ToString();
                }
            }
        }

        public int ObtenerCR(string nombreTabla)
        {
            using (SqlConnection cone = GestorConexion.GestorCone.DevolverConexion())
            {
                cone.Open();
                string query = "SELECT cr FROM DigitoVerificador WHERE tabla = @tabla";
                using (SqlCommand comando = new SqlCommand(query, cone))
                {
                    comando.Parameters.AddWithValue("@tabla", nombreTabla);
                    object resultado = comando.ExecuteScalar();
                    return (resultado == null || resultado == DBNull.Value) ? 0 : Convert.ToInt32(resultado);
                }
            }
        }


        public void ActualizarDVV(string nombreTabla, string nuevoDVV, int nuevoCR)
        {
            using (SqlConnection cone = GestorConexion.GestorCone.DevolverConexion())
            {
                cone.Open();
                string query = @"MERGE INTO DigitoVerificador AS destino
                                  USING (SELECT @tabla AS tabla, @dvv AS dvv, @cr AS cr) AS origen
                                  ON destino.tabla = origen.tabla
                                  WHEN MATCHED THEN
                                      UPDATE SET dvv = origen.dvv, cr = origen.cr
                                  WHEN NOT MATCHED THEN
                                      INSERT (tabla, dvv, cr) VALUES (origen.tabla, origen.dvv, origen.cr);";

                using (SqlCommand comando = new SqlCommand(query, cone))
                {
                    comando.Parameters.AddWithValue("@tabla", nombreTabla);
                    comando.Parameters.AddWithValue("@dvv", nuevoDVV);
                    comando.Parameters.AddWithValue("@cr", nuevoCR);
                    comando.ExecuteNonQuery();
                }
            }
        }


    
        public void ActualizarMasivo(string nombreTabla, DataTable filas, string nuevoDVV, int nuevoCR)
        {
            using (SqlConnection cone = GestorConexion.GestorCone.DevolverConexion())
            {
                cone.Open();
                using (SqlCommand comando = new SqlCommand("dbo.sp_CamburActualizarDVHMasivo", cone))
                {
                    comando.CommandType = CommandType.StoredProcedure;

                    comando.Parameters.AddWithValue("@Tabla", nombreTabla);

                    SqlParameter paramFilas = new SqlParameter("@Filas", filas)
                    {
                        SqlDbType = SqlDbType.Structured,
                        TypeName = "dbo.TipoFilasDVH"
                    };
                    comando.Parameters.Add(paramFilas);

                    comando.Parameters.AddWithValue("@NuevoDVV", nuevoDVV);
                    comando.Parameters.AddWithValue("@NuevoCR", nuevoCR);

                    comando.ExecuteNonQuery();
                }
            }
        }

       
        public static DataTable NuevaTablaDeFilasDVH()
        {
            DataTable tabla = new DataTable();
            tabla.Columns.Add("Id", typeof(int));
            tabla.Columns.Add("NuevoDVH", typeof(string));
            return tabla;
        }

        public int CalcularCount(string nombreTabla)
        {
            using (SqlConnection cone = GestorConexion.GestorCone.DevolverConexion())
            {
                cone.Open();
                string query = "SELECT COUNT(*) FROM " + nombreTabla;
                using (SqlCommand comando = new SqlCommand(query, cone))
                {
                    return (int)comando.ExecuteScalar();
                }
            }
        }
    }
}