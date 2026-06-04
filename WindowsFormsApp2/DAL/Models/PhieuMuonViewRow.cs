using System;

namespace WindowsFormsApp2.DAL.Models
{
	public class PhieuMuonViewRow
	{
		public int MaPM { get; set; }
		public int MaNguoiDung { get; set; }
		public DateTime NgayMuon { get; set; }
		public DateTime NgayHenTra { get; set; }
		public string TrangThai { get; set; }
		public int MaSach { get; set; }
		public DateTime? NgayTraThucTe { get; set; }
		public int SoLanGiaHan { get; set; }
		public string TenSach { get; set; }
		public int? SoLuongSachHienCo { get; set; }
	}
}


