
let trips = [
    { name: "Goa", date: "Jan 2026" },
    { name: "Manali", date: "Feb 2026" }
];


function showGreeting() {
    let hour = new Date().getHours();
    let message = "";

    if (hour < 12) message = "Good Morning 👋";
    else if (hour < 18) message = "Good Afternoon 😎";
    else message = "Good Evening 🌙";

    document.getElementById("greeting").textContent = message;
}


function displayTrips(list) {
    let ul = document.getElementById("tripList");
    ul.innerHTML = "";

    list.forEach(t => {
        let li = document.createElement("li");
        li.textContent = `${t.name} - ${t.date}`;
        ul.appendChild(li);
    });

    document.getElementById("total").textContent = list.length;
    document.getElementById("upcoming").textContent = list.length;
}

document.getElementById("search").addEventListener("input", (e) => {
    let value = e.target.value.toLowerCase();
    let filtered = trips.filter(t => t.name.toLowerCase().includes(value));
    displayTrips(filtered);
});

document.getElementById("newTripBtn").addEventListener("click", () => {
    let place = prompt("Enter Trip Destination:");
    if (place) {
        trips.push({ name: place, date: "TBD" });
        displayTrips(trips);
    }
});


document.getElementById("saveNote").addEventListener("click", () => {
    localStorage.setItem("travelNote", document.getElementById("note").value);
    document.getElementById("status").textContent = "Note saved!";
});


if (localStorage.getItem("travelNote")) {
    document.getElementById("note").value = localStorage.getItem("travelNote");
}


showGreeting();
displayTrips(trips);
