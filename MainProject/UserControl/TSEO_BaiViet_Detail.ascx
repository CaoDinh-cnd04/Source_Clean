<%@ Control Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="MainProject.BLC" %>
<%@ Import Namespace="PQT.Common" %>
<%@ Import Namespace="System.Data" %>

<script runat="server">
    MainProject_BLC_SEO blc = new MainProject_BLC_SEO();

    protected DataTable dtKeyword;
    protected DataTable dtBaiViet;
    protected string keyword_name = "";
    protected string project_name = "";
    protected int id_keyword = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            id_keyword = Helper.ValidateParam("idKeyword", 0);
            if (id_keyword > 0)
                LoadData();
        }
    }

    private void LoadData()
    {
        DataSet ds = blc.Get_Keyword_BaiViet_Detail(id_keyword);
        if (ds == null || ds.Tables.Count < 2) return;

        dtKeyword = ds.Tables[0];
        dtBaiViet = ds.Tables[1];

        if (dtKeyword.Rows.Count > 0)
        {
            keyword_name = dtKeyword.Rows[0]["Keyword"] != DBNull.Value ? dtKeyword.Rows[0]["Keyword"].ToString() : "";
            project_name = dtKeyword.Rows[0]["Project"] != DBNull.Value ? dtKeyword.Rows[0]["Project"].ToString() : "";
        }

        gvKeyword.DataSource = dtKeyword;
        gvKeyword.DataBind();

        rptBaiViet.DataSource = dtBaiViet;
        rptBaiViet.DataBind();
    }
</script>

<link href="/css/seo.css?v=103" rel="stylesheet" type="text/css" />
<style>
    .detail-box { padding: 10px; }
    .detail-box h3 { font-size: 14pt; margin-bottom: 10px; }
    .detail-box h4 { font-size: 11pt; margin: 15px 0 8px; border-bottom: 1px solid #ccc; padding-bottom: 4px; }
    .tbl-info td { padding: 4px 8px; }
    .tbl-info td:first-child { font-weight: bold; width: 150px; color: #555; }
    .tbl-bv td, .tbl-bv th { padding: 5px 8px; border: 1px solid #ddd; font-size: 9pt; }
    .tbl-bv th { background: #e8eef5; }
    .tbl-bv tr:nth-child(even) { background: #f9f9f9; }
    .bv-item { border: 1px solid #d0dce8; border-radius: 4px; margin-bottom: 18px; background: #fff; }
    .bv-header { background: #e8eef5; padding: 8px 12px; border-bottom: 1px solid #c8d8e8; }
    .bv-id { color: #888; font-size: 8.5pt; margin-right: 10px; }
    .bv-title { font-weight: bold; font-size: 11pt; color: #003d7a; margin-right: 16px; }
    .bv-meta { font-size: 8pt; color: #999; }
    .bv-seo { padding: 4px 12px; font-size: 8.5pt; color: #555; border-bottom: 1px dashed #eee; }
    .bv-content { padding: 10px 14px; font-size: 10pt; line-height: 1.7; color: #333; white-space: pre-wrap; }
    .bv-empty { padding: 10px 14px; color: #bbb; font-style: italic; }
</style>

<div class="sb-box detail-box">
    <div class="header">
        <h3>Chi tiết từ khoá: <span style="color:#0055a8;"><%=keyword_name %></span>
            <small style="font-size:9pt; color:#888; margin-left:10px;">(<%=project_name %>)</small>
        </h3>
    </div>

    <%if (dtKeyword != null && dtKeyword.Rows.Count > 0) { %>
    <h4>Thông tin từ khoá</h4>
    <table class="tbl-info">
        <tr><td>ID</td><td><%=dtKeyword.Rows[0]["ID_Keyword"] %></td></tr>
        <tr><td>Từ khoá</td><td><b><%=dtKeyword.Rows[0]["Keyword"] %></b></td></tr>
        <tr><td>Dự án</td><td><%=dtKeyword.Rows[0]["Project"] %></td></tr>
        <tr><td>Loại</td><td><%=dtKeyword.Rows[0]["Loai"] %></td></tr>
        <tr><td>Nhóm</td><td><%=dtKeyword.Rows[0]["Phan_Nhom"] %></td></tr>
        <tr><td>Chi phí</td><td><%=string.Format("{0:N0}", dtKeyword.Rows[0]["Chi_Phi"]) %></td></tr>
        <tr><td>Cam kết</td><td><%=dtKeyword.Rows[0]["CamKet"] %></td></tr>
        <tr><td>Thứ hạng HT</td><td><%=dtKeyword.Rows[0]["Current_Index"] %></td></tr>
        <tr><td>Thứ hạng Last</td><td><%=dtKeyword.Rows[0]["Last_Index"] %></td></tr>
        <tr><td>Link</td><td><a href="<%=dtKeyword.Rows[0]["Link"] %>" target="_blank"><%=dtKeyword.Rows[0]["Link"] %></a></td></tr>
        <tr><td>Trạng thái viết bài</td><td><%=dtKeyword.Rows[0]["Trang_Thai_Viet_Bai_Name"] %></td></tr>
        <tr><td>Nhân viên</td><td><%=dtKeyword.Rows[0]["USER_NAME"] %></td></tr>
        <tr><td>Số bài viết</td><td><%=dtKeyword.Rows[0]["Count_Detail"] %></td></tr>
        <tr><td>Số tin đăng</td><td><%=dtKeyword.Rows[0]["Count_TinDang"] %></td></tr>
    </table>
    <%} else { %>
    <p style="color:red;">Không tìm thấy từ khoá ID = <%=id_keyword %>.</p>
    <%} %>

    <%if (dtBaiViet != null && dtBaiViet.Rows.Count > 0) { %>
    <h4>Danh sách bài viết (<%=dtBaiViet.Rows.Count %> bài)</h4>
    <asp:Repeater ID="rptBaiViet" runat="server">
        <ItemTemplate>
            <div class="bv-item">
                <div class="bv-header">
                    <span class="bv-id">#<%# Eval("ID_BaiViet") %></span>
                    <span class="bv-title"><%# Eval("Title") %></span>
                    <span class="bv-meta">Ngày tạo: <%# Eval("Create_Date", "{0:yyyy/MM/dd HH:mm}") %></span>
                </div>
                <%# !string.IsNullOrEmpty(Eval("MetaTitle").ToString()) ? string.Format("<div class='bv-seo'><b>Meta Title:</b> {0}</div>", Eval("MetaTitle")) : "" %>
                <%# !string.IsNullOrEmpty(Eval("MetaDescription").ToString()) ? string.Format("<div class='bv-seo'><b>Meta Desc:</b> {0}</div>", Eval("MetaDescription")) : "" %>
                <%# !string.IsNullOrEmpty(Eval("Content").ToString()) ? string.Format("<div class='bv-content'>{0}</div>", Eval("Content")) : "<div class='bv-empty'>Chưa có nội dung.</div>" %>
            </div>
        </ItemTemplate>
    </asp:Repeater>
    <%} else { %>
    <h4>Danh sách bài viết</h4>
    <p style="color:#888; font-style:italic;">Chưa có bài viết nào cho từ khoá này.</p>
    <%} %>

    <asp:GridView ID="gvKeyword" runat="server" Visible="false" AutoGenerateColumns="true" />
</div>
