using Microsoft.Owin;
using Owin;

[assembly: OwinStartupAttribute(typeof(Cifrado_Cesar.Startup))]
namespace Cifrado_Cesar
{
    public partial class Startup {
        public void Configuration(IAppBuilder app) {
            ConfigureAuth(app);
        }
    }
}
