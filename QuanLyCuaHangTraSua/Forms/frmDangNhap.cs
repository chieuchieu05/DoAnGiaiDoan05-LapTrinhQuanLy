using QuanLyCuaHangTraSua.Data;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace QuanLyCuaHangTraSua.Forms
{
    public partial class frmDangNhap : Form
    {
        QLCHTSDbContext context = new QLCHTSDbContext();
        public frmDangNhap()
        {
            InitializeComponent();
        }

        private void frmDangNhap_Load(object sender, EventArgs e)
        {
            txtMatKhau.PasswordChar = '*';
        }

        private void btnDangNhap_Click(object sender, EventArgs e)
        {
            string tenDangNhap = txtTenDangNhap.Text.Trim();
            string matKhau = txtMatKhau.Text;

            if (string.IsNullOrEmpty(tenDangNhap) || string.IsNullOrEmpty(matKhau))
            {
                MessageBox.Show("Vui lòng nhập đầy đủ tên đăng nhập và mật khẩu");
                return;
            }

            var nv = context.NhanVien.FirstOrDefault(x => x.TenDangNhap == tenDangNhap);

            if (nv == null)
            {
                MessageBox.Show("Sai tên đăng nhập");
                return;
            }

            bool hopLe = BCrypt.Net.BCrypt.Verify(matKhau, nv.MatKhau);

            if (!hopLe)
            {
                MessageBox.Show("Sai mật khẩu");
                return;
            }

            Session.CurrentUser = nv;

            //frmNhanVien frm = new frmNhanVien();
            //frmKhachHang frm = new frmKhachHang();
            //frmSanPham frm = new frmSanPham();
            //frmHoaDon frm = new frmHoaDon();
            //frmNhaCungCap frm = new frmNhaCungCap();
            frmLoaiSanPham frm = new frmLoaiSanPham();
            frm.Show();


            this.Hide();
        }

        private void btnThoat_Click(object sender, EventArgs e)
        {
            Application.Exit();
        }
    }
}
