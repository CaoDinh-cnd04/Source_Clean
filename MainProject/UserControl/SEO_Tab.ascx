<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="SEO_Tab.ascx.cs"
    Inherits="MainProject.UserControl.SEO_Tab" %>
<div class="tablist " id="tab-93" data-name="SEO">
    <span class='pc htab hinactive'>
        <a href="/RenderMain.aspx?muid=TProject_Info&type=93&tName=SEO&pID=<%=this.SEO_ID %>">Thông tin</a>
    </span>
    <span class='pc htab hinactive'>
        <a href="/RenderMain.aspx?muid=Project_Task&type=<%=this.Request.Params["type"] %>&tName=<%=this.Request.Params["tName"] %>&pID=<%=this.SEO_ID %>">Task</a>
    </span>
    <span class='pc htab hinactive'>
        <a href="/RenderMain.aspx?muid=TSEO_Keyword_List&type=93&tName=SEO&pID=<%=this.SEO_ID %>">Từ khoá</a>
    </span>
    <span class='pc htab hinactive'>
        <a href="/RenderMain.aspx?muid=SEO_BaiViet_List&type=93&tName=SEO&pID=<%=this.SEO_ID %>">Bài viết</a>
    </span>
    <span class='pc htab hinactive'>
        <a href="/RenderMain.aspx?muid=TSEO_TinDang_List&p_type=93&type=93&tName=SEO&pID=<%=this.SEO_ID %>">Tin đăng</a>
    </span>
    <span class='pc htab hinactive'>
        <a href="/RenderMain.aspx?muid=TDataForSEO_Keyword_Report&type=93&tName=SEO&pID=<%=this.SEO_ID %>">Lấy thứ hạng</a>
    </span>

    <span class='pc htab' style="background: #a8d4ff;">
        <a href="/RenderMain.aspx?muid=TProjectList_SEO&type=93&tName=SEO">List</a>
    </span>

</div>

<div class="tablist " id="tab-0" data-name="Other">
    <span class='pc htab hinactive'>
        <a href="/RenderMain.aspx?muid=TProject_Info&type=<%=this.Request.Params["type"] %>&tName=<%=this.Request.Params["tName"] %>&pID=<%=this.SEO_ID %>">Thông tin</a>
    </span>
    <span class='pc htab hinactive'>
        <a href="/RenderMain.aspx?muid=Project_Task&type=<%=this.Request.Params["type"] %>&tName=<%=this.Request.Params["tName"] %>&pID=<%=this.SEO_ID %>">Task</a>
        <%--<a href="/RenderMain.aspx?muid=TProject_Task&type=<%=this.Request.Params["type"] %>&tName=<%=this.Request.Params["tName"] %>&pID=<%=this.SEO_ID %>">Task</a>--%>
    </span>

    <span class='pc htab' style="background: #a8d4ff;">
        <a href="/RenderMain.aspx?muid=TProjectList&type=<%=this.Request.Params["type"] %>">List</a>
    </span>


</div>

&nbsp;&nbsp;&nbsp;
<span class="project_name"></span>

<style>
    .tablist {
        display: none;
    }

    .header {
        background: #0077b1 url(/images/bg-sb-title.jpg) repeat-x left top;
        padding: 10px 15px 0px 15px;
        height: 33px;
    }

    h3 {
        font-variant: none;
        font-weight: 100;
    }

        h3 a {
            font-size: 12pt !important;
            font-weight: 100 !important;
        }
</style>

<script type="text/javascript">

    // ---- Cookie helper (lưu URL khi đang ở trang SEO) ----
    function seo_setCookie(name, value, days) {
        var expires = "";
        if (days) {
            var d = new Date();
            d.setTime(d.getTime() + days * 24 * 60 * 60 * 1000);
            expires = "; expires=" + d.toUTCString();
        }
        document.cookie = name + "=" + encodeURIComponent(value) + expires + "; path=/";
    }

    $(document).ready(function () {

        var project_name = $('.dl_project option:selected').text();
        if (!project_name)
            project_name = $('.dl_seo option:selected').text();

        $('.project_name').html(project_name);

        var urlParams = new URLSearchParams(window.location.search);
        var type = urlParams.get("type");
        if (type != 93) type = 0;

        $('#tab-' + type).css('display', 'inline');



        var muid = urlParams.get("muid");

        // Highlight tab đang active
        $("span.htab a[href*='" + muid + "']")
            .closest("span")
            .removeClass("hinactive");

        // Lưu URL trang SEO hiện tại vào cookie (30 ngày)
        var pID = urlParams.get("pID");
        if (pID) {
            var seoUrl = window.location.href;
            seo_setCookie("seo_last_url", seoUrl, 30);
        }

    });

</script>
