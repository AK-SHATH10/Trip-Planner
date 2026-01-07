function TripList() {
  const trips = ["Goa", "Manali", "Coorg"];

  return (
    <div>
      <h2>Your Trips</h2>
      <ul>
        {trips.map((trip, index) => (
          <li key={index}>{trip}</li>
        ))}
      </ul>
    </div>
  );
}

export default TripList;
