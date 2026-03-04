let allShows = [];

document.addEventListener("DOMContentLoaded", loadShows);

async function loadShows() {
    const res = await fetch("/api/customer_dashboard");
    allShows = await res.json();

    allShows.sort((a, b) => a.title.localeCompare(b.title));

    renderShows(allShows);
}

function renderShows(shows) {
    const grid = document.getElementById("showsGrid");
    grid.innerHTML = "";

    shows.forEach(show => {
        grid.innerHTML += `
            <div class="show-card">
                <h3>${show.title}</h3>
                <p><strong>Artist:</strong> ${show.artist}</p>
                <p>${new Date(show.date_time).toLocaleString()}</p>
                <span class="price">${show.ticket_price} RON</span>

                <button onclick="openShow(${show.show_id})">
                    Accesează
                </button>
            </div>
        `;
    });
}

document.getElementById("searchInput").addEventListener("input", e => {
    const q = e.target.value.toLowerCase();
    renderShows(allShows.filter(s => s.title.toLowerCase().includes(q)));
});

function openShow(id) {
    window.location.href = `/show_details/${id}`;
}
