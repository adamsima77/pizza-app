(() => {
    'use strict';

    const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    const RULE_SELECTOR = [
        'data-required', 'data-min', 'data-max',
        'data-email', 'data-pattern', 'data-match'
    ].map((a) => `:is(input, select, textarea)[${a}]`).join(', ');

    function validate(input, form) {
        const d = input.dataset;
        const value = input.type === 'password' ? input.value : input.value.trim();

        if (d.required !== undefined && value === '') return d.required;
        if (value === '') return '';

        if (d.min && value.length < Number(d.min)) {
            return d.sizeMessage || `Minimálne ${d.min} znakov.`;
        }
        if (d.max && value.length > Number(d.max)) {
            return d.sizeMessage || `Maximálne ${d.max} znakov.`;
        }
        if (d.email !== undefined && !EMAIL_RE.test(value)) return d.email;
        if (d.pattern && !new RegExp(d.pattern).test(value)) {
            return d.patternMessage || 'Neplatná hodnota.';
        }
        if (d.match) {
            const other = form.elements[d.match];
            if (other && other.value !== input.value) {
                return d.matchMessage || 'Hodnoty sa nezhodujú.';
            }
        }
        return '';
    }

    function render(input, message) {
        const field = input.closest('.field');
        const errorEl = field && field.querySelector('[data-error-for]');
        input.classList.toggle('is-invalid', message !== '');
        input.setAttribute('aria-invalid', message !== '' ? 'true' : 'false');
        if (errorEl) errorEl.textContent = message;
    }

    function init(form) {
        const check = (input) => {
            const message = validate(input, form);
            render(input, message);
            return message === '';
        };

        const inputs = Array.from(form.querySelectorAll(RULE_SELECTOR));
        const touchedSet = new WeakSet();
        const submitBtn = form.querySelector('button[type="submit"]');

        const updateSubmitState = () => {
            if (!submitBtn) return;
            const ok = inputs.every((input) => validate(input, form) === '');
            submitBtn.setAttribute('aria-disabled', ok ? 'false' : 'true');
            submitBtn.classList.toggle('is-ready', ok);
        };

        inputs.forEach((input) => {
            if (input.classList.contains('is-invalid')) touchedSet.add(input);

            input.addEventListener('blur', () => {
                touchedSet.add(input);
                check(input);
            });

            input.addEventListener('input', () => {
                if (touchedSet.has(input)) check(input);
                inputs.forEach((other) => {
                    if (other.dataset.match === input.name && touchedSet.has(other)) {
                        check(other);
                    }
                });
                updateSubmitState();
            });
            input.addEventListener('change', updateSubmitState);
        });

        form.addEventListener('submit', (event) => {
            let firstInvalid = null;
            inputs.forEach((input) => {
                touchedSet.add(input);
                if (!check(input) && !firstInvalid) firstInvalid = input;
            });
            if (firstInvalid) {
                event.preventDefault();
                firstInvalid.focus();
            }
        });
        updateSubmitState();
    }

    document.querySelectorAll('form[data-live-validate]').forEach(init);
})();