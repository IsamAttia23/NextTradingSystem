using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.Http;
using NEXT.Application.Abstractions.Context;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.AspNetCore.DataProtection;
using System.Security.Cryptography;

namespace NEXT.Infrastructure.Stores;

public sealed class StoreCookieManager : ICookieManager
{
    private readonly ChunkingCookieManager cookies = new();
    private static string Name(HttpContext context, string key)
    {
        var store = context.RequestServices.GetRequiredService<ICurrentStore>();
        return store.IsDefault ? key : key + "." + store.Key;
    }
    private static void Scope(HttpContext context, CookieOptions options)
        => options.Path = context.Request.PathBase.HasValue ? context.Request.PathBase.Value : "/";
    private static IDataProtector Protector(HttpContext context, string key) =>
        context.RequestServices.GetRequiredService<IDataProtectionProvider>().CreateProtector("NEXT.StoreCookie.v1",
            context.RequestServices.GetRequiredService<ICurrentStore>().Key, key);
    public string? GetRequestCookie(HttpContext context, string key)
    {
        var value = cookies.GetRequestCookie(context, Name(context, key));
        if (string.IsNullOrEmpty(value) || context.RequestServices.GetRequiredService<ICurrentStore>().IsDefault) return value;
        try { return Protector(context, key).Unprotect(value); }
        catch (Exception error) when (error is CryptographicException or FormatException) { return null; }
    }
    public void AppendResponseCookie(HttpContext context, string key, string? value, CookieOptions options)
    {
        Scope(context, options);
        if (value is not null && !context.RequestServices.GetRequiredService<ICurrentStore>().IsDefault)
            value = Protector(context, key).Protect(value);
        cookies.AppendResponseCookie(context, Name(context, key), value, options);
    }
    public void DeleteCookie(HttpContext context, string key, CookieOptions options)
    { Scope(context, options); cookies.DeleteCookie(context, Name(context, key), options); }
}
