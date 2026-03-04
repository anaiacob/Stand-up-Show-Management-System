document.addEventListener("DOMContentLoaded", () => {
    loadShows();
});

async function loadShows() {
    try {
        const response = await fetch("/api/shows/");
        const shows = await response.json();

        const tableBody = document.getElementById("showsTableBody");
        tableBody.innerHTML = "";

        shows.forEach(show => {
            const row = document.createElement("tr");
            row.innerHTML = `
                <td>${show.show_id}</td>
                <td>${show.title}</td>
                <td>${show.subtitle || "-"}</td>
                <td>${show.date_time || "-"}</td>
                <td>${show.duration_minutes || "-"}</td>
                <td>${show.status || "-"}</td>
                <td>${show.ticket_type || "-"}</td>
                <td>${show.ticket_price || "-"}</td>
            `;
            tableBody.appendChild(row);
        });
    } catch (err) {
        console.error("Eroare listare:", err);
    }
}

async function addShow(event) {
    event.preventDefault();

    const payload = {
        title: add_title.value,
        subtitle: add_subtitle.value,
        venue_id: Number(add_venue_id.value),
        date_time: add_date_time.value,
        duration_minutes: Number(add_duration.value),
        capacity_override: Number(add_capacity.value),
        status: add_status.value,
        staff_id: Number(add_staff_id.value),
        ticket_policy: add_policy.value,
        ticket_type: add_ticket_type.value,
        ticket_price: Number(add_ticket_price.value)
    };

    await fetch("/api/shows/", {
        method: "POST",
        headers: {"Content-Type": "application/json"},
        body: JSON.stringify(payload)
    });

    loadShows();
}

async function updateShow(event) {
    event.preventDefault();

    const id = edit_show_id.value;

    const payload = {
        title: edit_title.value,
        subtitle: edit_subtitle.value,
        date_time: edit_date_time.value,
        duration_minutes: Number(edit_duration.value),
        capacity_override: Number(edit_capacity.value),
        status: edit_status.value,
        staff_id: Number(edit_staff_id.value),
        ticket_policy: edit_policy.value,
        ticket_type: edit_ticket_type.value,
        ticket_price: Number(edit_ticket_price.value)
    };

    await fetch(`/api/shows/${id}`, {
        method: "PUT",
        headers: {"Content-Type": "application/json"},
        body: JSON.stringify(payload)
    });

    loadShows();
}

async function deleteShow() {
    const title = delete_title.value.trim();
    if (!title) return alert("Introdu titlul exact!");

    if (!confirm(`Ștergi "${title}"?`)) return;

    const res = await fetch(`/api/shows/by-title/${encodeURIComponent(title)}`, {
        method: "DELETE"
    });

    if (!res.ok) {
        const err = await res.text();
        console.error("DELETE show failed:", err);
        alert("Nu s-a putut șterge (titlu greșit sau FK).");
        return;
    }

    delete_title.value = "";
    loadShows();
}
