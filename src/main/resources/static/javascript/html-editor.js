(function () {
    const input = document.getElementById('htmlDescription');
    const editorEl = document.getElementById('html-editor');

    if (!input || !editorEl || typeof Quill === 'undefined') {
        console.error('Quill editor sa nepodarilo inicializovať', {
            hasInput: Boolean(input),
            hasEditorEl: Boolean(editorEl),
            hasQuill: typeof Quill !== 'undefined'
        });
        return;
    }

    const quill = new Quill('#html-editor', {
        theme: 'snow',
        modules: {
            toolbar: [
                [{ header: [2, 3, 4, false] }],
                ['bold', 'italic', 'underline', 'strike'],
                [{ list: 'ordered' }, { list: 'bullet' }],
                ['blockquote', 'link'],
                ['clean']
            ]
        }
    });

    if (input.value) {
        quill.clipboard.dangerouslyPasteHTML(input.value);
    }

    if (input.form) {
        input.form.addEventListener('submit', function () {
            input.value = quill.getSemanticHTML();
        });
    }
})();