function ExporttoExcel_withChart(p_id, p_excelName, p_img, p_width, p_height) {
    var objData = document.getElementById(p_id);
    var form = document.createElement("form");
    form.setAttribute("method", "post");
    form.setAttribute("action", "ExportExcelCSharp.aspx");
    form.setAttribute("target", "formresult");

    var hiddenField = document.createElement("input");
    hiddenField.setAttribute("name", "ExportData");
    hiddenField.setAttribute("value", objData.innerHTML);
    form.appendChild(hiddenField);

    var hiddenField_Name = document.createElement("input");
    hiddenField_Name.setAttribute("name", "ReportName");
    hiddenField_Name.setAttribute("value", p_excelName);
    form.appendChild(hiddenField_Name);

    //image
    var hiddenField_Image = document.createElement("input");
    hiddenField_Image.setAttribute("name", "strFileimage");
    hiddenField_Image.setAttribute("value", p_img);
    form.appendChild(hiddenField_Image);

    //alert(p_height); 
    //alert(p_width);
    //width
    var hiddenField_width = document.createElement("input");
    hiddenField_width.setAttribute("name", "width");
    hiddenField_width.setAttribute("value", p_width);
    form.appendChild(hiddenField_width);

    //height
    var hiddenField_height = document.createElement("input");
    hiddenField_height.setAttribute("name", "height");
    hiddenField_height.setAttribute("value", p_height);
    form.appendChild(hiddenField_height);

    document.body.appendChild(form);
    // creating the 'formresult' window with custom features prior to submitting the form 

    var sOption = "toolbar=yes,location=no,directories=yes,menubar=yes,";
    sOption += "scrollbars=yes,width=100,height=100,left=100,top=25";
    window.open("ExportExcelCSharp.aspx", "", sOption);
    form.submit();
    return false;
}

function ExporttoExcel(p_id, p_excelName) {
    var objData = document.getElementById(p_id);

    $(objData).find('#MainContent_ctl00_frm01_txtFromDate_wrapper').remove();

    var form = document.createElement("form");
    form.setAttribute("method", "post");
    form.setAttribute("action", "ExportExcel.aspx");
    form.setAttribute("target", "formresult");

    var hiddenField = document.createElement("input");
    hiddenField.setAttribute("name", "ExportData");
    hiddenField.setAttribute("value", objData.innerHTML);
    form.appendChild(hiddenField);

    var hiddenField_Name = document.createElement("input");
    hiddenField_Name.setAttribute("name", "ReportName");
    hiddenField_Name.setAttribute("value", p_excelName);
    form.appendChild(hiddenField_Name);

    document.body.appendChild(form);
    // creating the 'formresult' window with custom features prior to submitting the form 
    
    var sOption = "toolbar=yes,location=no,directories=yes,menubar=yes,";
    sOption += "scrollbars=yes,width=100,height=100,left=100,top=25";
    window.open("ExportExcel.aspx", "", sOption);
    form.submit();
    return false;
}

function ExporttoExcel_withTitle(p_id, p_idTitle, p_excelName) {

    var objData = document.getElementById(p_id);
    var objDataTitle = document.getElementById(p_idTitle);    

    var form = document.createElement("form");
    form.setAttribute("method", "post");
    form.setAttribute("action", "ExportExcel.aspx");
    form.setAttribute("target", "formresult");

    var hiddenField = document.createElement("input");
    hiddenField.setAttribute("name", "ExportData");
    hiddenField.setAttribute("value", objData.innerHTML);
    form.appendChild(hiddenField);

    var hiddenField_Name = document.createElement("input");
    hiddenField_Name.setAttribute("name", "ReportName");
    hiddenField_Name.setAttribute("value", p_excelName);
    form.appendChild(hiddenField_Name);

    var hiddenField_Title = document.createElement("input");
    hiddenField_Title.setAttribute("name", "ExportDataTitle");
    hiddenField_Title.setAttribute("value", objDataTitle.innerHTML);
    form.appendChild(hiddenField_Title);

    document.body.appendChild(form);
    // creating the 'formresult' window with custom features prior to submitting the form 

    var sOption = "toolbar=yes,location=no,directories=yes,menubar=yes,";
    sOption += "scrollbars=yes,width=100,height=100,left=100,top=25";
    window.open("ExportExcel.aspx", "", sOption);
    form.submit();
    return false;
}

function ExporttoExcel_withTitle_Text(p_id, p_title, p_excelName) {

    var objData = document.getElementById(p_id);

    var form = document.createElement("form");
    form.setAttribute("method", "post");
    form.setAttribute("action", "ExportExcel.aspx");
    form.setAttribute("target", "formresult");

    var hiddenField = document.createElement("input");
    hiddenField.setAttribute("name", "ExportData");
    hiddenField.setAttribute("value", objData.innerHTML);
    form.appendChild(hiddenField);

    var hiddenField_Name = document.createElement("input");
    hiddenField_Name.setAttribute("name", "ReportName");
    hiddenField_Name.setAttribute("value", p_excelName);
    form.appendChild(hiddenField_Name);

    var hiddenField_Title = document.createElement("input");
    hiddenField_Title.setAttribute("name", "ExportDataTitle");
    hiddenField_Title.setAttribute("value", p_title);
    form.appendChild(hiddenField_Title);

    document.body.appendChild(form);
    // creating the 'formresult' window with custom features prior to submitting the form 

    var sOption = "toolbar=yes,location=no,directories=yes,menubar=yes,";
    sOption += "scrollbars=yes,width=100,height=100,left=100,top=25";
    window.open("ExportExcel.aspx", "", sOption);
    form.submit();
    return false;
}

function ExporttoExcel_withImage(p_id, p_excelName,p_img) {
    var objData = document.getElementById(p_id);

    var form = document.createElement("form");
    form.setAttribute("method", "post");
    form.setAttribute("action", "ExportExcel_withImage.aspx");
    form.setAttribute("target", "formresult");

    var hiddenField = document.createElement("input");
    hiddenField.setAttribute("name", "ExportData");
    hiddenField.setAttribute("value", objData.innerHTML);
    form.appendChild(hiddenField);

    var hiddenField_Name = document.createElement("input");
    hiddenField_Name.setAttribute("name", "ReportName");
    hiddenField_Name.setAttribute("value", p_excelName);
    form.appendChild(hiddenField_Name);

    //image
    var hiddenField_Image = document.createElement("input");
    hiddenField_Image.setAttribute("name", "strFileimage");
    hiddenField_Image.setAttribute("value", p_img);
    form.appendChild(hiddenField_Image);

    document.body.appendChild(form);
    // creating the 'formresult' window with custom features prior to submitting the form 

    var sOption = "toolbar=yes,location=no,directories=yes,menubar=yes,";
    sOption += "scrollbars=yes,width=100,height=100,left=100,top=25";
    window.open("ExportExcel_withImage.aspx", "", sOption);
    form.submit();
    return false;
}

function ExporttoExcel1(p_id) {
    var sOption = "toolbar=yes,location=no,directories=yes,menubar=yes,";
    sOption += "scrollbars=yes,width=100,height=100,left=100,top=25";

    window.open("WebForm3.aspx", "", sOption);
    return;
    var sWinHTML = document.getElementById(p_id).innerHTML;
    var winprint = window.open("ExportExcelPrepair.aspx", "", sOption);
    winprint.document.open();
    winprint.document.write('<html><head>')

    winprint.document.write('<meta http-equiv="Content-Type" content="application/vnd.ms-excel">')
    winprint.document.write('<meta http-equiv="Content-disposition": attachment; filename="file.xls">')
    winprint.document.write('</head><body  onload="self.close();">')

    winprint.document.write(sWinHTML);
    winprint.document.write('</body></html>');
    winprint.document.close();
    winprint.focus();
}

//function PrintReport(p_id) {
//    var objData = document.getElementById(p_id);
//    var objTitle = document.getElementById('printTitle');
//    var objHeader = document.getElementById('printHeader');

//    var form = document.createElement("form");
//    form.setAttribute("method", "post");
//    form.setAttribute("action", "PrintReport.aspx");
//    form.setAttribute("target", "formresult");

//    var hiddenField = document.createElement("input");
//    hiddenField.setAttribute("name", "ExportData");
//    hiddenField.setAttribute("value", objData.innerHTML);
//    form.appendChild(hiddenField);

//    if (objTitle != null) {
//        var hiddenField = document.createElement("input");
//        hiddenField.setAttribute("name", "TitleReport");
//        hiddenField.setAttribute("value", objTitle.innerHTML);
//        form.appendChild(hiddenField);
//    }

//    if (objHeader != null) {
//        var hiddenField = document.createElement("input");
//        hiddenField.setAttribute("name", "HeaderReport");
//        hiddenField.setAttribute("value", printHeader.innerHTML);
//        form.appendChild(hiddenField);
//    }

//    

////    var hiddenField_Name = document.createElement("input");
////    hiddenField_Name.setAttribute("name", "ReportName");
////    hiddenField_Name.setAttribute("value", p_excelName);
////    form.appendChild(hiddenField_Name);

//    document.body.appendChild(form);
//    // creating the 'formresult' window with custom features prior to submitting the form 

//    var sOption = "toolbar=yes,location=no,directories=yes,menubar=yes,";
//    sOption += "scrollbars=yes,width=100,height=100,left=100,top=25";
//    window.open("PrintReport.aspx", "", sOption);
//    form.submit();
//    return false;
//}

function PrintPreview(p_idData) {
    var sOption = "toolbar=no,location=no,directories=no,menubar=no,";
    sOption += "scrollbars=yes,width=1100,height=600,left=100,top=25";
    window.open("PrintReport.aspx?id=" + p_idData, "", sOption);
    
    return false;
}

function PrintPreview(p_idData, p_title_page) {
    var sOption = "toolbar=no,location=no,directories=no,menubar=no,";
    sOption += "scrollbars=yes,width=1100,height=600,left=100,top=25";

    window.open("PrintReport.aspx?id=" + p_idData + '&t=' + p_title_page, "", sOption);

    return false;
}

function PrintPreview_withTitle(p_idData, lbTitle) {
    var sOption = "toolbar=no,location=no,directories=no,menubar=no,";
    sOption += "scrollbars=yes,width=1100,height=600,left=100,top=25";
    window.open("PrintReport_withTitle.aspx?id=" + p_idData + "&title=" + lbTitle, "", sOption);

    return false;
}

function encode(p_value) {
    return encodeURIComponent(p_value);
}

function decode(p_value) {
    return decodeURIComponent(p_value.replace(/\+/g, " "));
}


function setCookie(c_name, value, exdays) {
    var exdate = new Date();
    exdate.setDate(exdate.getDate() + exdays);
    var c_value = escape(value) + ((exdays == null) ? "" : "; expires=" + exdate.toUTCString());
    document.cookie = c_name + "=" + c_value;
}

function getCookie(c_name) {
    var i, x, y, ARRcookies = document.cookie.split(";");
    for (i = 0; i < ARRcookies.length; i++) {
        x = ARRcookies[i].substr(0, ARRcookies[i].indexOf("="));
        y = ARRcookies[i].substr(ARRcookies[i].indexOf("=") + 1);
        x = x.replace(/^\s+|\s+$/g, "");
        if (x == c_name) {
            return unescape(y);
        }
    }
}

function validateChooseDropList(oSrc, args) {
    args.IsValid = (args.Value != '0');
}

function verify_delete() {
    msg = "Bạn chắc chắn muốn xóa mục này?";
    return confirm(msg);
}

function ToString_N0(number) {
    var decimals = 0
    var dec_point = '.'
    var thousands_sep = ','
    var n = number, prec = decimals;
    n = !isFinite(+n) ? 0 : +n;
    prec = !isFinite(+prec) ? 0 : Math.abs(prec);
    var sep = (typeof thousands_sep == "undefined") ? '.' : thousands_sep;
    var dec = (typeof dec_point == "undefined") ? ',' : dec_point;
    var s = (prec > 0) ? n.toFixed(prec) : Math.round(n).toFixed(prec); //fix for IE parseFloat(0.55).toFixed(0) = 0;
    var abs = Math.abs(n).toFixed(prec);
    var _, i;
    if (abs >= 1000) {
        _ = abs.split(/\D/);
        i = _[0].length % 3 || 3;
        _[0] = s.slice(0, i + (n < 0)) +
				  _[0].slice(i).replace(/(\d{3})/g, sep + '$1');
        s = _.join(dec);
    } else {
        s = s.replace(',', dec);
    }
    return s;
}

Number.prototype.ToString_N0 = function () {
    var value = this;
    return ToString_N0(value)
};