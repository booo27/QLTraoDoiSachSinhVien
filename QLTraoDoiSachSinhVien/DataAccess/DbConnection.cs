
using System.Configuration;
using System.Data.SqlClient;

namespace QLTraoDoiSachSinhVien.DataAccess
{
    public class DbConnection
    {
        private static readonly string connectionString =
            ConfigurationManager.ConnectionStrings[
                "QLTraoDoiSachSinhVienConnection"
            ].ConnectionString;

        public static SqlConnection GetConnection()
        {
            return new SqlConnection(connectionString);
        }
    }
}
