async function req(url, method="GET") {
    const r = await fetch(url,{method});
    return r.json();
}

function out(data){ document.getElementById("out").textContent =
    JSON.stringify(data,null,2); }

function createOrder(){
    req(`/api/orders?customer_id=${cid.value}&total_amount=${amount.value}`,"POST")
    .then(out);
}
function updateOrder(){
    req(`/api/orders/${oid.value}?status=PAID`,"PUT").then(out);
}
function deleteOrder(){
    req(`/api/orders/${oid.value}`,"DELETE").then(out);
}

function createShow(){
    req(`/api/shows?venue_id=${vid.value}&title=${title.value}&date_time=2025-01-01&duration_minutes=60&status=ACTIVE&staff_id=1`,"POST")
    .then(out);
}
function updateShow(){
    req(`/api/shows/${sid.value}?status=CANCELLED`,"PUT").then(out);
}
function deleteShow(){
    req(`/api/shows/${sid.value}`,"DELETE").then(out);
}

function addReview(){
    req(`/api/reviews?show_id=${sid.value}&customer_id=1&rating=${rating.value}`,"POST")
    .then(out);
}

function load(url){ req(url).then(out); }
const COLUMN_LABELS = {
    order_id: "ID Comanda",
    status: "Status comanda",
    first_name: "Prenume",
    last_name: "Nume",
    email: "Email",
    title: "Spectacol",
    artist: "Artist",
    venue_name: "Locatie",
    tickets_sold: "Bilete vandute",
    total_revenue: "Venit total (RON)",
    avg_rating: "Rating mediu",
    customer_count: "Nr. clienti",
    show_count: "Nr. spectacole",
    seat_count: "Nr. locuri",
    promotion_code: "Cod promo",
    discount_value: "Discount",
    year: "An",
};

function runQuery(type) {
    let url = "/api/analytics/" + type;
    let params = {};

    if (type === "tickets-shows" || type === "reviews-customers") {
        const showId = document.getElementById("showIdInput").value;
        if (!showId) {
            alert("Introdu Show ID");
            return;
        }
        params.show_id = showId;
    }

    if (type === "top-customers") {
        params.year = document.getElementById("yearInput").value;
    }

    if (type === "inactive-customers") {
        params.since_date = document.getElementById("sinceDateInput").value;
    }

    if (type === "artists-min-shows") {
        params.min_shows = document.getElementById("minShowsInput").value;
    }

    const query = new URLSearchParams(params).toString();
    if (query) url += "?" + query;

    fetch(url)
        .then(r => {
            if (!r.ok) throw new Error("Eroare la interogare");
            return r.json();
        })
        .then(data => renderTable(data))
        .catch(err => {
            document.getElementById("table-container").innerHTML =
                `<p style="color:red"><b>${err.message}</b></p>`;
        });
}


function renderTable(data) {
    if (!data || data.length === 0) {
        document.getElementById("table-container").innerHTML =
            "<p><b>Nu exista date pentru aceasta interogare.</b></p>";
        return;
    }

    const columns = Object.keys(data[0]);

    let html = "<div class='table-wrapper'>";
    html += "<table class='analytics-table'><thead><tr>";

    columns.forEach(c => {
        const label = COLUMN_LABELS[c] || c.replaceAll("_", " ").toUpperCase();
        html += `<th>${label}</th>`;
    });

    html += "</tr></thead><tbody>";

    data.forEach((row, index) => {
        html += `<tr class="${index % 2 === 0 ? 'even' : 'odd'}">`;
        columns.forEach(c => {
            html += `<td>${row[c] ?? "-"}</td>`;
        });
        html += "</tr>";
    });

    html += "</tbody></table></div>";
    document.getElementById("table-container").innerHTML = html;
}

