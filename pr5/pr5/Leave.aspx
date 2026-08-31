<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Leave.aspx.cs" Inherits="pr5.Leave" %>


<!DOCTYPE html>
<html>
<head runat="server">
    <title>Leave Management</title>
</head>
<body>

<form id="form1" runat="server">

<h2>Employee Leave Management System</h2>

<asp:Label ID="lblWelcome"
runat="server"></asp:Label>

<br /><br />

<asp:Label ID="lblLeaveType"
runat="server"
Text="Select Leave Type:"></asp:Label>

<br />

<asp:DropDownList ID="ddlLeaveType"
runat="server">

<asp:ListItem Value="">
-- Select Leave Type --
</asp:ListItem>

<asp:ListItem>Casual Leave</asp:ListItem>
<asp:ListItem>Sick Leave</asp:ListItem>
<asp:ListItem>Earned Leave</asp:ListItem>
<asp:ListItem>Emergency Leave</asp:ListItem>

</asp:DropDownList>

<br /><br />

<asp:Label ID="lblDate"
runat="server"
Text="Select Date"></asp:Label>

<br />

<asp:Calendar ID="Calendar1"
runat="server"
OnSelectionChanged="Calendar1_SelectionChanged">
</asp:Calendar>

<br />

<asp:Label ID="lblSelectedDate"
runat="server"
Text="Selected Date: Not Selected">
</asp:Label>

<br /><br />

<asp:Button ID="btnApplyLeave"
runat="server"
Text="Apply Leave"
OnClick="btnApplyLeave_Click"/>

<br /><br />

<asp:Label ID="lblResult"
runat="server"></asp:Label>

<br /><br />

<asp:Button ID="btnLogout"
runat="server"
Text="Logout"
OnClick="btnLogout_Click"/>

</form>

</body>
</html>
