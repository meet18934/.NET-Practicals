//using System;
//using System.Collections.Generic;
//using System.Linq;
//using System.Web;
//using System.Web.UI;
//using System.Web.UI.WebControls;
//using System.Xml.Linq;

//namespace pr5
//{
//    public partial class employee : System.Web.UI.Page
//    {
//        protected void Page_Load(object sender, EventArgs e)
//        {

//        }
//    }
//}


using System;
using System.Web;
using System.Web.UI;

namespace pr5
{
    public partial class employee : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.Cookies["EmployeeUser"] != null)
                {
                    Response.Redirect("Leave.aspx");
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (name == "" || password == "")
            {
                lblMessage.Text = "Please enter Name and Password.";
                return;
            }

            Session["UserName"] = name;

            HttpCookie userCookie =
                new HttpCookie("EmployeeUser");

            userCookie.Value = name;
            userCookie.Expires =
                DateTime.Now.AddMinutes(30);

            userCookie.HttpOnly = true;

            Response.Cookies.Add(userCookie);

            Response.Redirect("Leave.aspx");
        }
    }
}