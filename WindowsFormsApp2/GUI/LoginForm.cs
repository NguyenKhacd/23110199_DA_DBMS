using System;
using System.Windows.Forms;
using WindowsFormsApp2.BLL;

namespace WindowsFormsApp2.GUI
{
	public partial class LoginForm : Form
	{
		public LoginForm()
		{
			InitializeComponent();
		}

		private void btnLogin_Click(object sender, EventArgs e)
		{
			var username = txtUsername.Text.Trim();
			var password = txtPassword.Text;
			if (string.IsNullOrWhiteSpace(username))
			{
				MessageBox.Show("Vui lòng nhập tài khoản.");
				return;
			}

			try
			{
				// Dùng connection string trong App.config
				AuthService.ConfigureConnectionFromConfig();

				var role = AuthService.ValidateUserAndGetRole(username, password);
				if (string.IsNullOrEmpty(role))
				{
					MessageBox.Show("Sai tài khoản hoặc mật khẩu.");
					return;
				}

				Form next = null;
				if (string.Equals(role, "Sinh viên", StringComparison.OrdinalIgnoreCase))
				{
					next = new SinhVienForm(username);
				}
				else if (string.Equals(role, "Thủ thư", StringComparison.OrdinalIgnoreCase))
				{
					next = new ThuThuForm(username);
				}
				else
				{
					MessageBox.Show("Chỉ hỗ trợ đăng nhập cho Thủ thư và Sinh viên.");
					return;
				}

				next.StartPosition = FormStartPosition.CenterScreen;
				next.FormClosed += (s, args) => this.Show();
				next.Show();
				this.Hide();
			}
			catch (Exception ex)
			{
				MessageBox.Show("Lỗi đăng nhập: " + ex.Message);
			}
		}
	}
}


