using Microsoft.EntityFrameworkCore.ChangeTracking;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace QuanLyCuaHangTraSua.Data
{
    public class NGUYENLIEU
    {
        public int ID { get; set; } 
        public string TenNL { get; set; } = null!;
        public string DonViTinh { get; set; }
        public decimal SoLuong { get; set; }
        public decimal GiaNL { get; set; }
        public string TrangThaiNL { get; set; }
        

        public virtual ObservableCollectionListSource<CHITIETPHIEUNHAP> ChiTietPhieuNhap { get; } = new();
    }
}
