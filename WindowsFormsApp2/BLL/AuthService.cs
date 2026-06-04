using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using WindowsFormsApp2.DAL;

namespace WindowsFormsApp2.BLL
{
	public static class AuthService
	{
		public static void ConfigureConnectionFromConfig()
		{
			var cs = ConfigurationManager.ConnectionStrings["QuanLyThuVien"]?.ConnectionString;
			if (string.IsNullOrWhiteSpace(cs)) throw new InvalidOperationException("Không tìm thấy connection string 'QuanLyThuVien' trong App.config");
			var builder = new SqlConnectionStringBuilder(cs)
			{
				TrustServerCertificate = true,
				MultipleActiveResultSets = true
			};
			SqlConnectionFactory.Configure(builder.ConnectionString);
		}

			public static void ConfigureConnectionFromConfigAndCredentials(string username, string password)
		{
				var cs = ConfigurationManager.ConnectionStrings["QuanLyThuVien"]?.ConnectionString;
				if (string.IsNullOrWhiteSpace(cs)) throw new InvalidOperationException("Không tìm thấy connection string 'QuanLyThuVien' trong App.config");
				var builder = new SqlConnectionStringBuilder(cs);
				if (!string.IsNullOrEmpty(username)) builder.UserID = username;
				if (password != null) builder.Password = password;
				builder.TrustServerCertificate = true;
				builder.MultipleActiveResultSets = true;
				SqlConnectionFactory.Configure(builder.ConnectionString);
		}

		public static string ValidateUserAndGetRole(string username, string password)
		{
			if (string.IsNullOrWhiteSpace(username) || password == null)
			{
				return null;
			}

			// Chỉ cho phép đăng nhập với vai trò Thủ thư (ma_vt = 2) hoặc Sinh viên (ma_vt = 3)
			var exists = Db.Query(
				"SELECT COUNT(1) AS cnt FROM NguoiDung WHERE username=@u AND password=@p AND ma_vt IN (2, 3)",
				new SqlParameter("@u", username),
				new SqlParameter("@p", password)
			);
			if (exists.Rows.Count == 0 || Convert.ToInt32(exists.Rows[0]["cnt"]) == 0)
			{
				return null;
			}

			return GetCurrentUserRole(username);
		}

		public static string GetCurrentUserRole(string username)
		{
			var table = Db.Query("SELECT dbo.fn_GetUserRole(@u) AS role_name", new SqlParameter("@u", username));
			if (table.Rows.Count == 0 || table.Rows[0]["role_name"] == DBNull.Value)
			{
				return null;
			}
			return Convert.ToString(table.Rows[0]["role_name"]);
		}

			public static bool TestConnection()
		{
			using (var conn = SqlConnectionFactory.Create())
			{
				conn.Open();
				return conn.State == ConnectionState.Open;
			}
		}
	}
}


