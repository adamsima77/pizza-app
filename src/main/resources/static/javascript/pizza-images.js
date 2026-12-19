(function () {
    const main = document.getElementById('pizza-main-img');
    const thumbs = document.querySelectorAll('.pizza-detail__thumb');
    if (!main || !thumbs.length) return;

    thumbs.forEach(function (btn) {
    btn.addEventListener('click', function () {
    main.src = btn.dataset.src;
    thumbs.forEach(function (t) { t.classList.remove('is-active'); });
    btn.classList.add('is-active');
});
});
})();
