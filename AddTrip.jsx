import { useState } from "react";

function AddTrip() {
  const [trip, setTrip] = useState("");

  return (
    <div>
      <h2>Add New Trip</h2>
      <input
        type="text"
        placeholder="Enter destination"
        value={trip}
        onChange={(e) => setTrip(e.target.value)}
      />
      <button onClick={() => alert("Trip Added: " + trip)}>
        Add Trip
      </button>
    </div>
  );
}

export default AddTrip;
