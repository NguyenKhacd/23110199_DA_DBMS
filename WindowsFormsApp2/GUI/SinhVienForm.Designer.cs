namespace WindowsFormsApp2.GUI
{
	partial class SinhVienForm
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
            this.gridLoans = new System.Windows.Forms.DataGridView();
            this.gridBooks = new System.Windows.Forms.DataGridView();
            this.btnMuon = new System.Windows.Forms.Button();
            this.btnTra = new System.Windows.Forms.Button();
            ((System.ComponentModel.ISupportInitialize)(this.gridLoans)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.gridBooks)).BeginInit();
            this.SuspendLayout();
            // 
            // gridLoans
            // 
            this.gridLoans.AllowUserToAddRows = false;
            this.gridLoans.AllowUserToDeleteRows = false;
            this.gridLoans.AutoSizeColumnsMode = System.Windows.Forms.DataGridViewAutoSizeColumnsMode.Fill;
            this.gridLoans.ColumnHeadersHeight = 29;
            this.gridLoans.Location = new System.Drawing.Point(16, 15);
            this.gridLoans.Margin = new System.Windows.Forms.Padding(4);
            this.gridLoans.MultiSelect = false;
            this.gridLoans.Name = "gridLoans";
            this.gridLoans.ReadOnly = true;
            this.gridLoans.RowHeadersWidth = 51;
            this.gridLoans.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect;
            this.gridLoans.Size = new System.Drawing.Size(1013, 185);
            this.gridLoans.TabIndex = 0;
            // 
            // gridBooks
            // 
            this.gridBooks.AllowUserToAddRows = false;
            this.gridBooks.AllowUserToDeleteRows = false;
            this.gridBooks.AutoSizeColumnsMode = System.Windows.Forms.DataGridViewAutoSizeColumnsMode.Fill;
            this.gridBooks.ColumnHeadersHeight = 29;
            this.gridBooks.Location = new System.Drawing.Point(16, 222);
            this.gridBooks.Margin = new System.Windows.Forms.Padding(4);
            this.gridBooks.MultiSelect = false;
            this.gridBooks.Name = "gridBooks";
            this.gridBooks.ReadOnly = true;
            this.gridBooks.RowHeadersWidth = 51;
            this.gridBooks.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect;
            this.gridBooks.Size = new System.Drawing.Size(747, 185);
            this.gridBooks.TabIndex = 1;
            // 
            // btnMuon
            // 
            this.btnMuon.Location = new System.Drawing.Point(787, 222);
            this.btnMuon.Margin = new System.Windows.Forms.Padding(4);
            this.btnMuon.Name = "btnMuon";
            this.btnMuon.Size = new System.Drawing.Size(243, 39);
            this.btnMuon.TabIndex = 3;
            this.btnMuon.Text = "Mượn sách";
            this.btnMuon.UseVisualStyleBackColor = true;
            this.btnMuon.Click += new System.EventHandler(this.btnMuon_Click);
            // 
            // btnTra
            // 
            this.btnTra.Location = new System.Drawing.Point(787, 271);
            this.btnTra.Margin = new System.Windows.Forms.Padding(4);
            this.btnTra.Name = "btnTra";
            this.btnTra.Size = new System.Drawing.Size(243, 39);
            this.btnTra.TabIndex = 4;
            this.btnTra.Text = "Trả sách (đánh dấu)";
            this.btnTra.UseVisualStyleBackColor = true;
            this.btnTra.Click += new System.EventHandler(this.btnTra_Click);
            // 
            // SinhVienForm
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(8F, 16F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(1045, 431);
            this.Controls.Add(this.btnTra);
            this.Controls.Add(this.btnMuon);
            this.Controls.Add(this.gridBooks);
            this.Controls.Add(this.gridLoans);
            this.Margin = new System.Windows.Forms.Padding(4);
            this.Name = "SinhVienForm";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "Sinh viên - Quản lý mượn trả";
            ((System.ComponentModel.ISupportInitialize)(this.gridLoans)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.gridBooks)).EndInit();
            this.ResumeLayout(false);

		}

		private System.Windows.Forms.DataGridView gridLoans;
		private System.Windows.Forms.DataGridView gridBooks;
		private System.Windows.Forms.Button btnMuon;
		private System.Windows.Forms.Button btnTra;
		private System.Windows.Forms.Button btnDatCho;
		private System.Windows.Forms.Button btnHuyDat;
    }
}


