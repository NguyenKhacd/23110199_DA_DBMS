using System;
using System.Data;
using System.Data.SqlClient;
using System.Windows.Forms;
using WindowsFormsApp2.DAL;

namespace WindowsFormsApp2.GUI
{
	public partial class ThuThuForm : Form
	{
		private readonly string _username;
		private bool _isLoadingData = false;

		public ThuThuForm(string username)
		{
			_username = username;
			InitializeComponent();
			LoadData();
			
			// Add event handler for loan selection
			gridAllLoans.SelectionChanged += GridAllLoans_SelectionChanged;
		}
		
		private void LoadData()
		{
			try
			{
				_isLoadingData = true;
				// Tải tất cả phiếu mượn để thủ thư xác nhận
				var allLoans = Db.Query("SELECT * FROM dbo.FN_PhieuMuon_ThuThu() ORDER BY ngay_muon DESC");
				gridAllLoans.DataSource = allLoans;
			}
			catch (Exception ex)
			{
				MessageBox.Show("Lỗi tải dữ liệu: " + ex.Message);
			}
			finally
			{
				_isLoadingData = false;
			}
		}

		// Method để test database connection và view (có thể gọi từ debug hoặc test)
		private void TestDatabaseConnection()
		{
			try
			{
				// Test xem view có tồn tại không
				var testResult = Db.Query("SELECT COUNT(*) as count FROM ThongTinNguoiMuon");
				MessageBox.Show("Kết nối database thành công! View ThongTinNguoiMuon có " + testResult.Rows[0]["count"] + " records.");
			}
			catch (SqlException ex)
			{
				if (ex.Number == 208)
				{
					MessageBox.Show("View ThongTinNguoiMuon chưa được tạo! Vui lòng chạy script SQL để tạo view.");
				}
				else
				{
					MessageBox.Show("Lỗi database: " + ex.Message + " (Mã lỗi: " + ex.Number + ")");
				}
			}
			catch (Exception ex)
			{
				MessageBox.Show("Lỗi kết nối: " + ex.Message);
			}
		}

		private void btnXacNhanMuon_Click(object sender, EventArgs e)
		{
			try
			{
				if (gridAllLoans.CurrentRow == null) 
				{
					MessageBox.Show("Vui lòng chọn phiếu mượn cần xác nhận.");
					return;
				}
				int maPm = Convert.ToInt32(gridAllLoans.CurrentRow.Cells["ma_pm"].Value);
				Db.ExecuteProcedure("SP_ThuThu_XacNhanMuon", new SqlParameter("@ma_pm", maPm));
				MessageBox.Show("Xác nhận mượn sách thành công!");
				LoadData();
			}
			catch (Exception ex)
			{
				MessageBox.Show("Lỗi xác nhận mượn: " + ex.Message);
			}
		}

		private void btnXacNhanTra_Click(object sender, EventArgs e)
		{
			try
			{
				if (gridAllLoans.CurrentRow == null) 
				{
					MessageBox.Show("Vui lòng chọn phiếu mượn cần xác nhận trả.");
					return;
				}
				int maPm = Convert.ToInt32(gridAllLoans.CurrentRow.Cells["ma_pm"].Value);
				Db.ExecuteProcedure("SP_ThuThu_XacNhanTra", new SqlParameter("@ma_pm", maPm));
				MessageBox.Show("Xác nhận trả sách thành công!");
				LoadData();
			}
			catch (Exception ex)
			{
				MessageBox.Show("Lỗi xác nhận trả: " + ex.Message);
			}
		}

		private void btnGiaHan_Click(object sender, EventArgs e)
		{
			try
			{
				if (gridAllLoans.CurrentRow == null) 
				{
					MessageBox.Show("Vui lòng chọn phiếu mượn cần gia hạn.");
					return;
				}
				int maPm = Convert.ToInt32(gridAllLoans.CurrentRow.Cells["ma_pm"].Value);
				int maSach = Convert.ToInt32(gridAllLoans.CurrentRow.Cells["ma_sach"].Value);
				var ngayMoi = DateTime.Today.AddDays(7);
				Db.ExecuteProcedure("SP_ThuThu_GiaHan",
					new SqlParameter("@ma_pm", maPm),
					new SqlParameter("@ma_sach", maSach),
					new SqlParameter("@ngay_hen_tra_moi", ngayMoi)
				);
				MessageBox.Show("Gia hạn thành công! Ngày hẹn trả mới: " + ngayMoi.ToString("dd/MM/yyyy"));
				LoadData();
			}
			catch (Exception ex)
			{
				MessageBox.Show("Lỗi gia hạn: " + ex.Message);
			}
		}

		// Event handler for loan selection
		private void GridAllLoans_SelectionChanged(object sender, EventArgs e)
		{
			if (_isLoadingData || gridAllLoans.CurrentRow == null)
				return;

			try
			{
				// Get the user ID from the selected loan
				int maNd = Convert.ToInt32(gridAllLoans.CurrentRow.Cells["ma_nd"].Value);
				LoadStudentInfo(maNd);
			}
			catch (Exception ex)
			{
				MessageBox.Show("Lỗi tải thông tin sinh viên: " + ex.Message);
			}
		}

		// Method to load student information based on user ID
		private void LoadStudentInfo(int maNd)
		{
			try
			{
				string query = "SELECT * FROM dbo.FN_ThongTinSinhVien() WHERE ma_nd = @ma_nd";
				var studentInfo = Db.Query(query, new SqlParameter("@ma_nd", maNd));
				dgvThongTinSinhVien.DataSource = studentInfo;
			}
			catch (Exception ex)
			{
				MessageBox.Show("Lỗi tải thông tin sinh viên: " + ex.Message);
			}
		}
    }
}


