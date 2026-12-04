using System;
using System.Configuration;
using System.Web;

public partial class Global : HttpApplication
{
    protected void Application_BeginRequest(object sender, EventArgs e)
    {
        if (!Request.IsSecureConnection)
        {
            string host = Request.Url.Host;
            string puertoHttps = ConfigurationManager.AppSettings["PuertoHttps"];
            string sufijoPuerto = (!string.IsNullOrEmpty(puertoHttps) && puertoHttps != "443")
                ? ":" + puertoHttps
                : string.Empty;

            string urlSegura = "https://" + host + sufijoPuerto + Request.RawUrl;
            Response.Status = "301 Moved Permanently";
            Response.RedirectLocation = urlSegura;
            Response.End();
        }
    }
}