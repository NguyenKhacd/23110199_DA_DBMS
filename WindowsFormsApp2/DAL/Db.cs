using System;
using System.Data;
using System.Data.SqlClient;

namespace WindowsFormsApp2.DAL
{
	public static class Db
	{
		public static DataTable Query(string sql, params SqlParameter[] parameters)
		{
			using (var conn = SqlConnectionFactory.Create())
			using (var cmd = new SqlCommand(sql, conn))
			using (var adapter = new SqlDataAdapter(cmd))
			{
				cmd.CommandType = CommandType.Text;
				if (parameters != null && parameters.Length > 0)
				{
					cmd.Parameters.AddRange(parameters);
				}
				var table = new DataTable();
				conn.Open();
				adapter.Fill(table);
				return table;
			}
		}

		public static int Execute(string sql, params SqlParameter[] parameters)
		{
			using (var conn = SqlConnectionFactory.Create())
			using (var cmd = new SqlCommand(sql, conn))
			{
				cmd.CommandType = CommandType.Text;
				if (parameters != null && parameters.Length > 0)
				{
					cmd.Parameters.AddRange(parameters);
				}
				conn.Open();
				return cmd.ExecuteNonQuery();
			}
		}

		public static DataTable ExecuteProcedure(string procedureName, params SqlParameter[] parameters)
		{
			using (var conn = SqlConnectionFactory.Create())
			using (var cmd = new SqlCommand(procedureName, conn))
			using (var adapter = new SqlDataAdapter(cmd))
			{
				cmd.CommandType = CommandType.StoredProcedure;
				if (parameters != null && parameters.Length > 0)
				{
					cmd.Parameters.AddRange(parameters);
				}
				var table = new DataTable();
				conn.Open();
				adapter.Fill(table);
				return table;
			}
		}
	}
}


