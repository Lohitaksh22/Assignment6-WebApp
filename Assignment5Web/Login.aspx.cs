using System;
using System.Xml;
using System.Web.UI;

namespace Assignment5Web
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // nothing needed here for now
        }

        // simple hash function for password
        public string HashPassword(string input)
        {
            int hash = input.GetHashCode();
            return hash.ToString();
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUser.Text;
            string password = txtPass.Text;

            // check if fields are empty
            if (username == "" || password == "")
            {
                lblMessage.Text = "Enter username and password";
                return;
            }

            // load XML file
            string filePath = Server.MapPath("~/Member.xml");
            XmlDocument doc = new XmlDocument();
            doc.Load(filePath);

            // get all users
            XmlNodeList users = doc.SelectNodes("//User");

            bool valid = false;

            // loop through users to find a match
            foreach (XmlNode user in users)
            {
                if (username == user["Username"].InnerText &&
                    HashPassword(password) == user["Password"].InnerText)
                {
                    valid = true; // found correct login
                    break;
                }
            }

            // if login is correct
            if (valid)
            {
                Session["user"] = username; // store user in session
                Response.Redirect("Member.aspx"); // go to member page
            }
            else
            {
                lblMessage.Text = "Invalid login";
            }
        }
    }
}