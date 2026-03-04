const showId = window.location.pathname.split("/").pop();
let currentShow = null;
let selectedSeats = [];

document.addEventListener("DOMContentLoaded", async () => {
    await loadShowDetails();
    await loadSeats();
});

async function loadShowDetails() {
    const res = await fetch(`/api/customer/show/${showId}`);
    currentShow = await res.json();

    document.getElementById("showTitle").innerText = currentShow.title;
    document.getElementById("showInfo").innerHTML = `
        <strong>Artist:</strong> ${currentShow.artist}<br>
        <strong>Gen:</strong> ${currentShow.genre}<br>
        <strong>Data:</strong> ${new Date(currentShow.date_time).toLocaleString()}<br>
        <strong>Pret:</strong> ${currentShow.ticket_price} RON
    `;
}

async function loadSeats() {
    const res = await fetch(`/api/customer/show/${showId}/seats`);
    const seats = await res.json();

    const grid = document.getElementById("seatsGrid");
    grid.innerHTML = "";

    seats.forEach(seat => {
        const div = document.createElement("div");
        div.className = "seat";
        div.innerText = seat.seat_label;
        div.onclick = () => toggleSeat(seat, div);
        grid.appendChild(div);
    });
}

function toggleSeat(seat, el) {
    if (selectedSeats.includes(seat.seat_id)) {
        selectedSeats = selectedSeats.filter(s => s !== seat.seat_id);
        el.classList.remove("selected");
    } else {
        selectedSeats.push(seat.seat_id);
        el.classList.add("selected");
    }
}

function addToCart() {
    const qty = Number(document.getElementById("ticketQty").value);

    const cart = JSON.parse(localStorage.getItem("cart") || "[]");
    cart.push({
        show_id: showId,
        title: currentShow.title,
        price: currentShow.ticket_price,
        qty: qty,
        seats: selectedSeats
    });

    localStorage.setItem("cart", JSON.stringify(cart));
    alert("Adaugat in cos");
}
