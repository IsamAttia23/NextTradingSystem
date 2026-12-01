using Microsoft.AspNetCore.DataProtection;
using Microsoft.AspNetCore.Http;
using Microsoft.Extensions.DependencyInjection;
using NEXT.Application.Abstractions.Context;
using NEXT.Infrastructure.Stores;
using Xunit;

namespace NEXT.Tests;

public sealed class StoreCookieIsolationTests
{
    [Theory]
    [InlineData(".AspNetCore.Identity.Application")]
    [InlineData(".AspNetCore.Identity.TwoFactorRememberMe")]
    [InlineData(".AspNetCore.Identity.TwoFactorUserId")]
    public void RenamingAnyAuthenticationCookieCannotMoveItsTicketToAnotherStore(string schemeCookie)
    {
        var keys = new EphemeralDataProtectionProvider();
        var first = new TestStore(Guid.NewGuid());
        var second = new TestStore(Guid.NewGuid());
        using var servicesA = Services(first, keys);
        using var servicesB = Services(second, keys);
        var manager = new StoreCookieManager();
        var write = new DefaultHttpContext { RequestServices = servicesA };
        write.Request.PathBase = "/s/first";
        manager.AppendResponseCookie(write, schemeCookie, "valid-signed-authentication-ticket", new CookieOptions { HttpOnly = true });
        var cookie = write.Response.Headers.SetCookie.ToString().Split(';')[0];
        var own = new DefaultHttpContext { RequestServices = servicesA };
        own.Request.Headers.Cookie = cookie;
        Assert.Equal("valid-signed-authentication-ticket", manager.GetRequestCookie(own, schemeCookie));
        var other = new DefaultHttpContext { RequestServices = servicesB };
        other.Request.Headers.Cookie = cookie.Replace(first.Key, second.Key);
        Assert.Null(manager.GetRequestCookie(other, schemeCookie));
    }

    private static ServiceProvider Services(ICurrentStore store, IDataProtectionProvider keys) => new ServiceCollection()
        .AddSingleton(store).AddSingleton(keys).BuildServiceProvider();
    private sealed record TestStore(Guid Id) : ICurrentStore
    {
        public string Key => Id.ToString("N");
        public string? Slug => "test";
        public string? Name => "Test store";
        public bool IsDefault => false;
    }
}
