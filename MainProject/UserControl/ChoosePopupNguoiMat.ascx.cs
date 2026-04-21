using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MainProject.BLC;
using MainProject.DAC;
using Telerik.WebControls;
using PQT.API;
using System.Collections;
using System.Data;
using UserManagement.BLC;
using PQT.API.File;
using PQT.API.DataDefine.Sys;
using PQT.Common;
using PQT.Controls;
using UserManagement.DAC;
using System.Data.SqlClient;

namespace MainProject.UserControl
{
    public partial class ChoosePopupNguoiMat : CommonUserControl
    {
        int pagesize = 100;
        //MainProject_BLC_A_HocVien blc = new MainProject_BLC_A_HocVien();
        // MainProject_BLC_A_Khoa_Hoc blc_khoahoc = new MainProject_BLC_A_Khoa_Hoc();

        UserMng_BLC_Users user = new UserMng_BLC_Users();
        UserMng_BLC_ACL_ROLES roles = new UserMng_BLC_ACL_ROLES();
        UserMng_BLC_ACL_ROLES_USERS blc_user = new UserMng_BLC_ACL_ROLES_USERS();

        MainProject_BLC_TBaseCode blc_basecode = new MainProject_BLC_TBaseCode();
        MainProject_BLC_TCustomer blc_cus = new MainProject_BLC_TCustomer();
        MainProject_BLC_ChuaVanPhuc hocvien_blc = new MainProject_BLC_ChuaVanPhuc();

        FileManager fileMng = new FileManager();

        protected void Page_Load(object sender, EventArgs e)
        {

            if(Helper.ValidateParam("action","") == "view")
            {

                btnChoose.Visible = false;
                txtMaO.ReadOnly  = true;
                txtMaO.Enabled = ddlTrangThaiO.Enabled = rdNgayDatViTri.Enabled = false;
            }

            if (this.CustomerLoginID > 0)
            {
                file_AnhTho.Visible = true;
                btn_XoaAnhTho.Visible = true;

                txtTen.ReadOnly = TxtPhapDanh.ReadOnly = TxtDiaChi.ReadOnly = false;


                ddlGioiTinh.Enabled = true;
                ddlTrangThai.Enabled = false;
                txtMaO.ReadOnly = true;
                txtMaO.Enabled = false;

                ddlTrangThaiO.Enabled = false;

                rdNgaySinh.Enabled = rdNgayMat.Enabled = true;

                rdNgayDatViTri.Enabled = false;

            }

            if (!IsPostBack)
            {
                //txtFromDate.SelectedDate = new DateTime(DateTime.Now.Year, DateTime.Now.Month, 1);
                //txtToDate.SelectedDate = DateTime.Now;
                //  rdNgayDatViTri.SelectedDate = DateTime.Now;
                Bind_Drop();
                Bind_Info();


            }
        }

        private void Bind_Info()
        {
            A_NguoiMat ent = hocvien_blc.GetA_NguoiMat_byId(this.Item_ID);
            if (ent != null)
            {
                if (Utilis.TryParseLong(ent.HinhAnh) > 0)
                {
                    div_AnhTho.Visible = true;
                    img_AnhTho.ImageUrl = BindImage(Utilis.TryParseLong(ent.HinhAnh));
                }
                else
                    div_AnhTho.Visible = false;

                txtTen.Text = ent.Ten;
                TxtDiaChi.Text = ent.DiaChi;
                TxtPhapDanh.Text = ent.PhapDanh;
                ddlGioiTinh.SelectedValue = ent.GioiTinh.ToString();
                rdNgaySinh.SelectedDate = ent.Ngay_Sinh == null ? DateTime.Now : ent.Ngay_Sinh.Value;
                rdNgayMat.SelectedDate = ent.Ngay_Mat == null ? DateTime.Now : ent.Ngay_Mat.Value;
                ddlTrangThai.SelectedValue = ent.TrangThai.ToString();




                rdNgayDatViTri.SelectedDate = ent.Ngay_Dat_ViTri == null ? DateTime.Now : ent.Ngay_Dat_ViTri.Value;
                txtMaO.Text = ent.Ma_O;

                A_Vi_Tri_O viTriO = hocvien_blc.GetA_Vi_Tri_O_byMaO(ent.Ma_O);
                if (viTriO != null)
                {
                    ddlTrangThaiO.SelectedValue = viTriO.TrangThai.ToString();
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {

                bool isNew = false;

                A_NguoiMat ent = hocvien_blc.GetA_NguoiMat_byId(this.Item_ID);
                if (ent == null)
                {
                    ent = new A_NguoiMat();
                    isNew = true;
                    ent.Ngay_Tao = DateTime.Now;
                    ent.Nguoi_Tao = (int)this.CustomerLoginID;
                    ent.TrangThai = 1;
                }

                CommonFileEntity fileEnt = null;

                if (file_AnhTho.HasFile)
                {
                    string filePath = Server.MapPath("Upload/AnhTho");

                    fileEnt = fileMng.UploadImageFile(file_AnhTho.PostedFile, filePath, DateTime.Now.ToString("yyyy_MM_dd_HH_mm_ss_ff"));

                    if (fileEnt != null)
                    {
                        long _FileID = Utilis.TryParseLong(ent.HinhAnh);

                        if (_FileID > 0)
                            fileMng.DeleteCommonFile(_FileID, true);
                        ent.HinhAnh = fileEnt.CommonFileID;
                    }
                }


                ent.Ten = txtTen.Text;
                ent.DiaChi = TxtDiaChi.Text;
                ent.PhapDanh = TxtPhapDanh.Text;
                ent.GioiTinh = Helper.TryParseInt(ddlGioiTinh.SelectedValue, 0);
                ent.Ngay_Sinh = rdNgaySinh.SelectedDate;
                ent.Ngay_Mat = rdNgayMat.SelectedDate;
                if (this.CustomerLoginID > 0)
                    ent.CustomerID = this.CustomerLoginID;

                ent.TrangThai = Helper.TryParseInt(ddlTrangThai.SelectedValue, 1);
                ent.Str1 = "";
                ent.Str2 = "";
                ent.Str3 = "";


                hocvien_blc.Create_Update_A_NguoiMat(ent, isNew);

                if (this.UserID > 0)
                {
                    string message;

                    hocvien_blc.SaveNguoiMatViTri(
                        this.Item_ID,
                        txtMaO.Text.Trim(),
                        Helper.TryParseInt(ddlTrangThai.SelectedValue, 0),
                        Helper.TryParseInt(ddlTrangThaiO.SelectedValue, 0),
                        rdNgayDatViTri.SelectedDate,
                        out message
                    );

                    MessageBox.Show("Lưu thông tin thành công!");

                    // MessageBox.Show(message);

                }


                MessageBox.Show("Lưu thông tin thành công!");

                if (Utility.ValidateParam("action", "") != "")//tạo mới thì đóng popup
                {
                    Response.Write("<script>parent.$.fancybox.close();</script>");
                }

                //Bind_Info();

            }
            catch (SqlException ex)
            {
                MessageBox.Show(ex.Message);
            }
            catch
            {
                MessageBox.Show("❌ Lỗi khi lưu dữ liệu.");
            }
        }


        private void Bind_Drop()
        {
            IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("NguoiMat_Status");
            ddlTrangThai.DataSource = list;
            ddlTrangThai.DataTextField = "Name";
            ddlTrangThai.DataValueField = "Option1";
            ddlTrangThai.DataBind();
        }

        private string BindImage(long p_fileID)
        {
            CommonFileEntity fileEnt = fileMng.RowCommonFile(p_fileID);
            if (fileEnt != null)
            {
                return "/upload/AnhTho/" + fileEnt.ServerFileName;
            }
            return "";
        }
        protected void btn_XoaAnhTho_Click(object sender, EventArgs e)
        {
            try
            {
                A_NguoiMat ent = hocvien_blc.GetA_NguoiMat_byId(this.Item_ID);
                if (ent != null)
                {
                    long _FileID = Utilis.TryParseLong(ent.HinhAnh);
                    if (_FileID > 0)
                        fileMng.DeleteCommonFile(_FileID, true);
                    ent.HinhAnh = 0;
                    hocvien_blc.Create_Update_A_NguoiMat(ent, false);
                    Bind_Info();
                }
            }
            catch
            {
                MessageBox.Show("❌ Lỗi khi xóa ảnh thờ.");
            }
        }

        //protected void btnSave_Click(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        long nguoiMatID = this.Item_ID;
        //        string maOMoi = txtMaO.Text.Trim();

        //        A_Vi_Tri_O ent = hocvien_blc.GetA_Vi_Tri_O_byMaO(maOMoi);
        //        if (ent == null)
        //            throw new Exception("Không tìm thấy thông tin người mất");

        //        string maOCu = (ent.Ma_O ?? "").Trim();
        //        int trangThaiOCu = 0;
        //        int trangThaiNguoiMat = Helper.TryParseInt(ddlTrangThai.SelectedValue, 0);
        //        int trangThaiO = Helper.TryParseInt(ddlTrangThaiO.SelectedValue, 0);
        //        DateTime ngayDatViTri = rdNgayDatViTri.SelectedDate;

        //        string message;

        //        // 🔹 KHÔNG CÓ THAY ĐỔI
        //        if (maOCu == maOMoi)
        //        {
        //            MessageBox.Show("Không có thay đổi vị trí để lưu.");
        //            return;
        //        }

        //        // 🔹 GÁN Ô LẦN ĐẦU
        //        if (string.IsNullOrEmpty(maOCu) && !string.IsNullOrEmpty(maOMoi))
        //        {
        //            hocvien_blc.GanViTriNguoiMat(
        //                nguoiMatID,
        //                trangThaiNguoiMat,
        //                maOMoi,
        //                trangThaiO,
        //                ngayDatViTri
        //            );

        //            message = "✔ Gán vị trí thành công.";
        //        }
        //        // 🔹 HỦY Ô
        //        else if (!string.IsNullOrEmpty(maOCu) && string.IsNullOrEmpty(maOMoi))
        //        {
        //            hocvien_blc.HuyViTriNguoiMat(
        //                nguoiMatID,
        //                trangThaiNguoiMat
        //            );

        //            message = "✔ Đã hủy vị trí ô thành công.";
        //        }
        //        // 🔹 CHUYỂN Ô
        //        else
        //        {
        //            hocvien_blc.DoiViTriO(
        //                nguoiMatID,
        //                trangThaiNguoiMat,
        //                maOMoi,
        //                trangThaiO,
        //                ngayDatViTri
        //            );

        //            message = "✔ Chuyển vị trí ô thành công.";
        //        }

        //        MessageBox.Show(message);
        //    }
        //    catch (SqlException sqlEx)
        //    {
        //        // Lỗi từ RAISERROR trong Stored Procedure
        //        MessageBox.Show(sqlEx.Message);
        //    }
        //    catch (Exception ex)
        //    {
        //        // Log ex nếu có logger
        //        MessageBox.Show("❌ Lỗi khi lưu dữ liệu. Vui lòng thử lại sau.");
        //    }
        //}


        protected int Item_ID
        {
            get
            {
                return Utility.ValidateParam("ID", 0);
            }
        }

        protected long CustomerLoginID
        {
            get
            {
                return Session["CustomerLoginID"] != null ? Convert.ToInt64(Session["CustomerLoginID"].ToString()) : 0;
            }
        }
    }
}
