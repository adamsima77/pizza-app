(() => {
    const box = document.getElementById('ko-live');
    if (!box) return;

    const INTERVAL = 5000;
    const url = box.dataset.url + window.location.search;
    const firstPage = Number(new URLSearchParams(window.location.search).get('page') || 1) <= 1;

    let lastHtml = null;
    let timer = null;
    let running = false;

    const ticketIds = root =>
        new Set([...root.querySelectorAll('.ko__ticket')].map(a => a.getAttribute('href')));

    async function poll() {
        if (running) return;
        running = true;
        clearTimeout(timer);

        try {
            const res = await fetch(url, {
                cache: 'no-store',
                headers: {'X-Requested-With': 'XMLHttpRequest'}
            });

            if (res.redirected || res.status === 401) {
                window.location.reload();
                return;
            }
            if (!res.ok) return;

            const html = await res.text();
            if (html === lastHtml) return;

            const tpl = document.createElement('template');
            tpl.innerHTML = html;
            const fresh = tpl.content.querySelector('#ko-live');
            if (!fresh) return;

            if (firstPage) {
                const known = ticketIds(box);
                fresh.querySelectorAll('.ko__ticket').forEach(a => {
                    if (!known.has(a.getAttribute('href'))) a.classList.add('is-new');
                });
            }

            box.replaceChildren(...fresh.childNodes);
            lastHtml = html;
        } catch (e) {
            console.warn('Polling zlyhal', e);
        } finally {
            running = false;
            if (!document.hidden) timer = setTimeout(poll, INTERVAL);
        }
    }

    document.addEventListener('visibilitychange', () => {
        if (document.hidden) clearTimeout(timer);
        else poll();
    });

    timer = setTimeout(poll, INTERVAL);
})();