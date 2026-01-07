import Header from "./Header";
import TripList from "./TripList";
import AddTrip from "./AddTrip";

function App() {
  return (
    <div>
      <Header title="Travel Companion Planner" />
      <AddTrip />
      <TripList />
    </div>
  );
}

export default App;
