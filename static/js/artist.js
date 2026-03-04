document.addEventListener("DOMContentLoaded", () => {
    loadArtists();
});

async function loadArtists() {
    try {
        const response = await fetch("/api/artist/");
        const artists = await response.json();

        const tableBody = document.getElementById("artistsTableBody");
        tableBody.innerHTML = "";

        artists.forEach(artist => {
            const row = document.createElement("tr");
            row.innerHTML = `
                <td>${artist.name}</td>
                <td>${artist.stage_name || "-"}</td>
                <td>${artist.genre_name || "-"}</td>
                <td>${artist.bio || "-"}</td>
                <td>${artist.email || "-"}</td>
                <td>${artist.phone || "-"}</td>
            `;
            tableBody.appendChild(row);
        });
    } catch (err) {
        console.error("Eroare listare:", err);
    }
}

async function addArtist(event) {
    event.preventDefault();

    const payload = {
        name: add_name.value,
        stage_name: add_stage_name.value,
        bio: add_bio.value,
        email: add_email.value,
        phone: add_phone.value
    };

    await fetch("/api/artist/", {
        method: "POST",
        headers: {"Content-Type": "application/json"},
        body: JSON.stringify(payload)
    });

    loadArtists();
}

async function updateArtist(event) {
    event.preventDefault();

    const id = edit_artist_id.value;

    const payload = {
        name: edit_name.value,
        stage_name: edit_stage_name.value,
        bio: edit_bio.value,
        email: edit_email.value,
        phone: edit_phone.value
    };

    await fetch(`/api/artist/${id}`, {
        method: "PUT",
        headers: {"Content-Type": "application/json"},
        body: JSON.stringify(payload)
    });

    loadArtists();
}

async function deleteArtist() {
    const name = delete_id.value.trim();
    if (!name) return alert("Introdu numele artistului!");

    if (!confirm(`Stergi artistul "${name}"?`)) return;

    const res = await fetch(`/api/artist/by-name/${encodeURIComponent(name)}`, {
        method: "DELETE"
    });

    if (!res.ok) {
        const err = await res.text();
        console.error("DELETE failed:", err);
        alert("Nu s-a putut aterge (verifica numele exact / FK).");
        return;
    }

    delete_id.value = "";
    loadArtists();
}

