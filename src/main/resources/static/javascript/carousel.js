const track = document.getElementById('carousel');
const prev = document.getElementById('carousel-prev');
const next = document.getElementById('carousel-next');

const update = () => {
    prev.disabled = track.scrollLeft <= 0;
    next.disabled = track.scrollLeft + track.clientWidth >= track.scrollWidth - 1;
};

prev.onclick = () => track.scrollBy({ left: -track.clientWidth, behavior: 'smooth' });
next.onclick = () => track.scrollBy({ left: track.clientWidth, behavior: 'smooth' });

track.addEventListener('scroll', update);
update();