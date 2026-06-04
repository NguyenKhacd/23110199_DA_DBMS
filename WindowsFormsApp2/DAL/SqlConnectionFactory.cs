using System;
using System.Data;
using System.Data.SqlClient;

namespace WindowsFormsApp2.DAL
{
	public static class SqlConnectionFactory
	{
		private static string _connectionString;

			public static void Configure(string connectionString)
			{
				if (string.IsNullOrWhiteSpace(connectionString)) throw new ArgumentException("connectionString");
				_connectionString = connectionString;
			}

			public static void Configure(string server, string database, string username, string password)
		{
			if (string.IsNullOrWhiteSpace(server)) throw new ArgumentException("server");
			if (string.IsNullOrWhiteSpace(database)) throw new ArgumentException("database");
			if (string.IsNullOrWhiteSpace(username)) throw new ArgumentException("username");
			if (password == null) throw new ArgumentException("password");

			var builder = new SqlConnectionStringBuilder
			{
				DataSource = server,
				InitialCatalog = database,
				UserID = username,
				Password = password,
				IntegratedSecurity = false,
				TrustServerCertificate = true,
				MultipleActiveResultSets = true
			};
			_connectionString = builder.ConnectionString;
		}

		public static SqlConnection Create()
		{
			if (string.IsNullOrEmpty(_connectionString))
			{
				throw new InvalidOperationException("SqlConnectionFactory is not configured.");
			}
			return new SqlConnection(_connectionString);
		}
	}
}


