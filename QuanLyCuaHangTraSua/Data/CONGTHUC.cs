using Microsoft.EntityFrameworkCore.ChangeTracking;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace QuanLyCuaHangTraSua.Data
{
    public class CONGTHUC
    {
        public int ID { get; set; }
        public int SanPhamID { get; set; }      
        public int NguyenLieuID { get; set; }   

        public decimal DinhLuong { get; set; }  // Số lượng NL dùng cho 1 SP
        public string DonVi { get; set; } = null!; // gram, ml

        public virtual SANPHAM SanPham { get; set; } = null!;
        public virtual NGUYENLIEU NguyenLieu { get; set; } = null!;
    }
}
