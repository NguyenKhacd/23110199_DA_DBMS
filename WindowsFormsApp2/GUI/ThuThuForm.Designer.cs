namespace WindowsFormsApp2.GUI
{
	partial class ThuThuForm
	{
		private System.ComponentModel.IContainer components = null;

		protected override void Dispose(bool disposing)
		{
			if (disposing && (components != null))
			{
				components.Dispose();
			}
			base.Dispose(disposing);
		}

		private void InitializeComponent()
		{
            this.gridAllLoans = new System.Windows.Forms.DataGridView();
            this.btnXacNhanMuon = new System.Windows.Forms.Button();
            this.btnXacNhanTra = new System.Windows.Forms.Button();
            this.btnGiaHan = new System.Windows.Forms.Button();
            this.dgvThongTinSinhVien = new System.Windows.Forms.DataGridView();
            ((System.ComponentModel.ISupportInitialize)(this.gridAllLoans)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.dgvThongTinSinhVien)).BeginInit();
            this.SuspendLayout();
            // 
            // gridAllLoans
            // 
            this.gridAllLoans.AllowUserToAddRows = false;
            this.gridAllLoans.AllowUserToDeleteRows = false;
            this.gridAllLoans.AutoSizeColumnsMode = System.Windows.Forms.DataGridViewAutoSizeColumnsMode.Fill;
            this.gridAllLoans.ColumnHeadersHeight = 29;
            this.gridAllLoans.Location = new System.Drawing.Point(16, 15);
            this.gridAllLoans.Margin = new System.Windows.Forms.Padding(4);
            this.gridAllLoans.MultiSelect = false;
            this.gridAllLoans.Name = "gridAllLoans";
            this.gridAllLoans.ReadOnly = true;
            this.gridAllLoans.RowHeadersWidth = 51;
            this.gridAllLoans.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect;
            this.gridAllLoans.Size = new System.Drawing.Size(1016, 205);
            this.gridAllLoans.TabIndex = 0;
            // 
            // btnXacNhanMuon
            // 
            this.btnXacNhanMuon.Location = new System.Drawing.Point(16, 478);
            this.btnXacNhanMuon.Margin = new System.Windows.Forms.Padding(4);
            this.btnXacNhanMuon.Name = "btnXacNhanMuon";
            this.btnXacNhanMuon.Size = new System.Drawing.Size(240, 39);
            this.btnXacNhanMuon.TabIndex = 1;
            this.btnXacNhanMuon.Text = "Xác nhận mượn";
            this.btnXacNhanMuon.UseVisualStyleBackColor = true;
            this.btnXacNhanMuon.Click += new System.EventHandler(this.btnXacNhanMuon_Click);
            // 
            // btnXacNhanTra
            // 
            this.btnXacNhanTra.Location = new System.Drawing.Point(280, 478);
            this.btnXacNhanTra.Margin = new System.Windows.Forms.Padding(4);
            this.btnXacNhanTra.Name = "btnXacNhanTra";
            this.btnXacNhanTra.Size = new System.Drawing.Size(240, 39);
            this.btnXacNhanTra.TabIndex = 2;
            this.btnXacNhanTra.Text = "Xác nhận trả";
            this.btnXacNhanTra.UseVisualStyleBackColor = true;
            this.btnXacNhanTra.Click += new System.EventHandler(this.btnXacNhanTra_Click);
            // 
            // btnGiaHan
            // 
            this.btnGiaHan.Location = new System.Drawing.Point(544, 478);
            this.btnGiaHan.Margin = new System.Windows.Forms.Padding(4);
            this.btnGiaHan.Name = "btnGiaHan";
            this.btnGiaHan.Size = new System.Drawing.Size(240, 39);
            this.btnGiaHan.TabIndex = 3;
            this.btnGiaHan.Text = "Gia hạn (+7 ngày)";
            this.btnGiaHan.UseVisualStyleBackColor = true;
            this.btnGiaHan.Click += new System.EventHandler(this.btnGiaHan_Click);
            // 
            // dgvThongTinSinhVien
            // 
            this.dgvThongTinSinhVien.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.dgvThongTinSinhVien.Location = new System.Drawing.Point(22, 258);
            this.dgvThongTinSinhVien.Name = "dgvThongTinSinhVien";
            this.dgvThongTinSinhVien.RowHeadersWidth = 51;
            this.dgvThongTinSinhVien.RowTemplate.Height = 24;
            this.dgvThongTinSinhVien.Size = new System.Drawing.Size(1009, 205);
            this.dgvThongTinSinhVien.TabIndex = 4;
            // 
            // ThuThuForm
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(8F, 16F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(1045, 543);
            this.Controls.Add(this.dgvThongTinSinhVien);
            this.Controls.Add(this.btnGiaHan);
            this.Controls.Add(this.btnXacNhanTra);
            this.Controls.Add(this.btnXacNhanMuon);
            this.Controls.Add(this.gridAllLoans);
            this.Margin = new System.Windows.Forms.Padding(4);
            this.Name = "ThuThuForm";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "Thủ thư - Quản lý phiếu mượn";
            ((System.ComponentModel.ISupportInitialize)(this.gridAllLoans)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.dgvThongTinSinhVien)).EndInit();
            this.ResumeLayout(false);

		}

		private System.Windows.Forms.DataGridView gridAllLoans;
		private System.Windows.Forms.Button btnXacNhanMuon;
		private System.Windows.Forms.Button btnXacNhanTra;
		private System.Windows.Forms.Button btnGiaHan;
        private System.Windows.Forms.DataGridView dgvThongTinSinhVien;
    }
}


