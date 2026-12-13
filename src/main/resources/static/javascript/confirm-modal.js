(function () {
    if (window.confirmModalReady) {
        return;
    }
    window.confirmModalReady = true;

    function setText(el, value) {
        if (!el) {
            return;
        }
        if (el.dataset.default === undefined) {
            el.dataset.default = el.textContent;
        }
        el.textContent = value !== undefined ? value : el.dataset.default;
    }

    document.addEventListener('click', function (e) {
        var trigger = e.target.closest('[data-modal-open]');
        if (trigger) {
            var dialog = document.getElementById(trigger.dataset.modalOpen);
            if (!dialog) {
                return;
            }
            var form = dialog.querySelector('.confirm-modal__form');
            var field = dialog.querySelector('.confirm-modal__field');
            var submit = dialog.querySelector('button[type="submit"]');

            if (trigger.dataset.modalAction) {
                form.action = trigger.dataset.modalAction;
            }
            if (trigger.dataset.modalName) {
                field.name = trigger.dataset.modalName;
                field.value = trigger.dataset.modalValue || '';
            } else {
                field.removeAttribute('name');
            }

            setText(dialog.querySelector('.confirm-modal__title'), trigger.dataset.modalTitle);
            setText(dialog.querySelector('.confirm-modal__text'), trigger.dataset.modalText);

            submit.disabled = false;
            dialog.showModal();
            return;
        }

        var closer = e.target.closest('[data-modal-close]');
        if (closer) {
            closer.closest('dialog').close();
            return;
        }

        if (e.target.matches('dialog.confirm-modal')) {
            e.target.close();
        }
    });

    document.addEventListener('submit', function (e) {
        if (e.target.classList.contains('confirm-modal__form')) {
            e.target.querySelector('button[type="submit"]').disabled = true;
        }
    });
})();