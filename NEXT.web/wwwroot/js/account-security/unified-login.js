"use strict";
(() => {
    window.addEventListener("pagehide", () => {
        document.querySelectorAll("form[data-unified-login-url] input[name=Password]").forEach(field => { field.value = ""; });
    });
    function localUrl(value) {
        const url = new URL(value, location.origin);
        if (url.origin !== location.origin || url.username || url.password || url.hash) throw new Error("Invalid login destination");
        return url;
    }
    document.addEventListener("submit", async event => {
        const form = event.target;
        if (!(form instanceof HTMLFormElement) || !form.dataset.unifiedLoginUrl) return;
        event.preventDefault();
        if (form.dataset.unifiedBusy || !form.reportValidity()) return;
        const error = form.querySelector("[data-unified-login-error]");
        form.dataset.unifiedBusy = "true";
        error.hidden = true;
        window.NextHttp.setBusy(form, true);
        try {
            const data = new FormData(form);
            // A shop login page can also accept a main administrator or an account from another shop.
            // Obtain the common entry point's own antiforgery token instead of reusing a shop token.
            if (form.dataset.unifiedTokenUrl) {
                const entryTokenResponse = await window.NextHttp.request(localUrl(form.dataset.unifiedTokenUrl), { cache: "no-store" });
                const entryToken = await entryTokenResponse.json();
                if (!entryTokenResponse.ok || typeof entryToken?.token !== "string") throw new Error(form.dataset.unifiedError);
                data.set("__RequestVerificationToken", entryToken.token);
            }
            const response = await window.NextHttp.request(localUrl(form.dataset.unifiedLoginUrl), {
                method: "POST", body: data, cache: "no-store"
            });
            const result = await response.json().catch(() => null);
            if (!response.ok) throw new Error(result?.userMessage ?? result?.message ?? form.dataset.unifiedError);
            const choices = result?.choices;
            if (!Array.isArray(choices) || choices.length !== 1) throw new Error(form.dataset.unifiedError);
            const choice = choices[0];
            const loginUrl = localUrl(choice.loginUrl);
            const tokenUrl = localUrl(choice.tokenUrl);
            if (!loginUrl.pathname.endsWith("/Account/Login") || !tokenUrl.pathname.endsWith("/Account/LoginToken") ||
                loginUrl.pathname.slice(0, -"Login".length) !== tokenUrl.pathname.slice(0, -"LoginToken".length))
                throw new Error(form.dataset.unifiedError);
            const tokenResponse = await window.NextHttp.request(tokenUrl, { cache: "no-store" });
            const token = await tokenResponse.json();
            if (!tokenResponse.ok || typeof token?.token !== "string") throw new Error(form.dataset.unifiedError);
            form.elements.namedItem("__RequestVerificationToken").value = token.token;
            form.elements.namedItem("UserName").value = form.elements.namedItem("UserName").value.trim();
            form.action = loginUrl.href;
            // A separate request preserves normal per-store authentication, lockout, activation and MFA behavior.
            // Passwords stay in form POST bodies and are never put in links or browser storage.
            HTMLFormElement.prototype.submit.call(form);
        } catch (failure) {
            error.textContent = failure instanceof Error ? failure.message : form.dataset.unifiedError;
            error.hidden = false;
        } finally {
            delete form.dataset.unifiedBusy;
            window.NextHttp.setBusy(form, false);
        }
    });
})();
