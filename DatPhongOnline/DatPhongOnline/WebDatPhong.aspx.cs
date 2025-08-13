using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.Linq;

namespace DatPhongOnline
{
    public partial class WebDatPhong : System.Web.UI.Page
    {
        // Trang xử lý event cho form đặt phòng web: đọc dữ liệu, kiểm tra hợp lệ, lưu khách hàng/đặt phòng và phản hồi
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        // Xử lý submit đặt phòng: tạo KH nếu chưa có, tìm phòng trống theo loại, tạo bản ghi DATPHONG và cập nhật trạng thái phòng
        protected void btnDatPhong_Click(object sender, EventArgs e)
        {
            lblThongBao.Visible = false;
            try
            {
                DataClasses1DataContext db = new DataClasses1DataContext();
                // 1. Get form values
                string hoTen = txtHoTen.Text.Trim();
                string email = txtEmail.Text.Trim();
                string sdt = txtSDT.Text.Trim();
                string maLoaiPhong = ddlLoaiPhong.SelectedValue;
                string ngayCheckInStr = txtNgayCheckIn.Text;
                string ngayCheckOutStr = txtNgayCheckOut.Text;
                int soNguoi = 1;
                int.TryParse(txtSoNguoi.Text, out soNguoi);
                string cccd = txtCCCD.Text.Trim();
                
                // Validate required fields: bắt buộc nhập các trường chính
                if (string.IsNullOrEmpty(hoTen) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(sdt) || string.IsNullOrEmpty(maLoaiPhong) || string.IsNullOrEmpty(ngayCheckInStr) || string.IsNullOrEmpty(ngayCheckOutStr) || string.IsNullOrEmpty(cccd))
                {
                    lblThongBao.Text = "Vui lòng nhập đầy đủ thông tin.";
                    lblThongBao.CssClass += " text-red-500";
                    lblThongBao.Visible = true;
                    return;
                }
                DateTime ngayCheckIn, ngayCheckOut;
                if (!DateTime.TryParse(ngayCheckInStr, out ngayCheckIn) || !DateTime.TryParse(ngayCheckOutStr, out ngayCheckOut))
                {
                    lblThongBao.Text = "Ngày nhận/trả phòng không hợp lệ.";
                    lblThongBao.CssClass += " text-red-500";
                    lblThongBao.Visible = true;
                    return;
                }
                if (ngayCheckOut < ngayCheckIn)
                {
                    lblThongBao.Text = "Ngày trả phòng phải sau ngày nhận phòng.";
                    lblThongBao.CssClass += " text-red-500";
                    lblThongBao.Visible = true;
                    return;
                }
                // 2. Tìm hoặc tạo khách hàng
                var kh = db.KHACHHANGs.FirstOrDefault(x => x.Email == email || x.SDT == sdt);
                if (kh == null)
                {
                    // Tạo mã khách hàng mới
                    string newMaKH = "KH" + (db.KHACHHANGs.Count() + 1).ToString("D3");
                    kh = new KHACHHANG
                    {
                        MaKH = newMaKH,
                        HoTen = hoTen,
                        Email = email,
                        SDT = sdt,
                        CCCD = cccd
                    };
                    db.KHACHHANGs.InsertOnSubmit(kh);
                    db.SubmitChanges();
                }
                // 3. Tìm phòng trống theo loại phòng
                var phong = db.PHONGs.FirstOrDefault(p => p.MaLoaiPhong == maLoaiPhong && p.TrangThai == "Trống");
                if (phong == null)
                {
                    lblThongBao.Text = "Hiện không còn phòng trống cho loại phòng này. Vui lòng chọn loại phòng khác.";
                    lblThongBao.CssClass += " text-red-500";
                    lblThongBao.Visible = true;
                    return;
                }
                // 4. Tạo mã đặt phòng mới
                string newMaDatPhong = "DP" + (db.DATPHONGs.Count() + 1).ToString("D3");
                // 5. Tạo đặt phòng
                DATPHONG datPhong = new DATPHONG
                {
                    MaDatPhong = newMaDatPhong,
                    MaKH = kh.MaKH,
                    MaPhong = phong.MaPhong,
                    NgayDat = DateTime.Now,
                    NgayCheckIn = ngayCheckIn,
                    NgayCheckOut = ngayCheckOut,
                    SoNguoi = soNguoi,
                    TrangThai = "Đã đặt"
                };
                db.DATPHONGs.InsertOnSubmit(datPhong);
                // 6. Cập nhật trạng thái phòng
                phong.TrangThai = "Đã đặt";
                db.SubmitChanges();
                lblThongBao.Text = "Đặt phòng thành công! Chúng tôi sẽ liên hệ với bạn sớm nhất.";
                lblThongBao.CssClass += " text-green-600";
                lblThongBao.Visible = true;
            }
            catch (Exception ex)
            {
                lblThongBao.Text = "Có lỗi xảy ra: " + ex.Message;
                lblThongBao.CssClass += " text-red-500";
                lblThongBao.Visible = true;
            }
        }
    }
}