document.addEventListener("DOMContentLoaded", renderCart);

function renderCart() {
    const cart = JSON.parse(localStorage.getItem("cart") || "[]");
    const body = document.getElementById("cartTable");

    let total = 0;
    body.innerHTML = "";

    cart.forEach(item => {
        total += item.qty * item.price;
        body.innerHTML += `
            <tr>
                <td>${item.title}</td>
                <td>${item.qty}</td>
                <td>${item.qty * item.price} RON</td>
            </tr>
        `;
    });

    document.getElementById("total").innerText = `Total: ${total} RON`;
}

async function checkout() {
    const cart = JSON.parse(localStorage.getItem("cart") || "[]");

    await fetch("/api/customer/order", {
        method: "POST",
        headers: {"Content-Type": "application/json"},
        body: JSON.stringify(cart)
    });

    localStorage.removeItem("cart");
    alert("Comanda a fost plasată!");
    window.location.href = "/customer_dashboard";
}
