using System;
using System.Data;
using System.Data.SqlClient;
using System.Windows.Forms;
using WindowsFormsApp2.DAL;

namespace WindowsFormsApp2.GUI
{
	public partial class SinhVienForm : Form
	{
		private readonly string _username;

		public SinhVienForm(string username)
		{
			_username = username;
			InitializeComponent();
			LoadData();
		}

		private void LoadData()
		{
			try
			{
				// Chỉ tải dữ liệu phiếu mượn của sinh viên hiện tại
				var loans = Db.Query("SELECT * FROM dbo.FN_PhieuMuon_SinhVien() WHERE ma_nd = (SELECT ma_nd FROM NguoiDung WHERE username = @username)", 
					new SqlParameter("@username", _username));
				gridLoans.DataSource = loans;

				// Tải danh sách sách có sẵn để mượn
				var books = Db.Query("SELECT ma_sach, ten_sach, so_luong FROM Sach");
				gridBooks.DataSource = books;
			}
			catch (Exception ex)
			{
				MessageBox.Show("Lỗi tải dữ liệu: " + ex.Message);
			}
		}

		private void btnMuon_Click(object sender, EventArgs e)
		{
			try
			{
				if (gridBooks.CurrentRow == null) return;
				int maSach = Convert.ToInt32(gridBooks.CurrentRow.Cells["ma_sach"].Value);
				var nd = Db.Query("SELECT ma_nd FROM NguoiDung WHERE username=@u", new SqlParameter("@u", _username));
				if (nd.Rows.Count == 0) { MessageBox.Show("Không tìm thấy user"); return; }
				int maNd = Convert.ToInt32(nd.Rows[0]["ma_nd"]);

				Db.ExecuteProcedure("SP_SinhVien_MuonSach",
					new SqlParameter("@ma_nd", maNd),
					new SqlParameter("@ma_sach", maSach),
					new SqlParameter("@ngay_muon", DateTime.Today),
					new SqlParameter("@ngay_hen_tra", DateTime.Today.AddDays(14))
				);
				LoadData();
				MessageBox.Show("Mượn sách thành công!", "Thông báo", MessageBoxButtons.OK, MessageBoxIcon.Information);
			}
			catch (Exception ex)
			{
				MessageBox.Show("Lỗi mượn sách: " + ex.Message);
			}
		}

		private void btnTra_Click(object sender, EventArgs e)
		{
			try
			{
				if (gridLoans.CurrentRow == null) return;
				int maPm = Convert.ToInt32(gridLoans.CurrentRow.Cells["ma_pm"].Value);
				int maSach = Convert.ToInt32(gridLoans.CurrentRow.Cells["ma_sach"].Value);

				Db.ExecuteProcedure("SP_SinhVien_TraSach",
					new SqlParameter("@ma_pm", maPm),
					new SqlParameter("@ma_sach", maSach),
					new SqlParameter("@ngay_tra_thuc_te", DateTime.Today)
				);
				LoadData();
				MessageBox.Show("Trả sách thành công!", "Thông báo", MessageBoxButtons.OK, MessageBoxIcon.Information);
			}
			catch (Exception ex)
			{
				MessageBox.Show("Lỗi trả sách: " + ex.Message);
			}
		}

	}
}


