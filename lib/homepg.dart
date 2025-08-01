/*import 'package:flutter/material.dart';
import 'package:ticket_booking/controllers/controllers.dart';
import 'package:ticket_booking/models/eventmodel.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final EventController _eventController=EventController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

fetchdata();    
  }

  fetchdata()async{
    await _eventController.fetchuser(context);
    setState(() {
      
    });
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Text("\uD83C\uDF10", style: TextStyle(fontSize: 18)),
        ),
        title: const Text(
          'MovieTix',
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.person_outline),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Search for movies, theaters, or events',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  categoryChip("All", true),
                  categoryChip("Movies"),
                  categoryChip("Events"),
                  categoryChip("Sports"),
                  categoryChip("Theater"),
                ],
              ),
            ),
            sectionHeader("Hot Offers"),
            offerCard("50% OFF", "On your first booking", "WELCOME50"),
            offerCard("Weekend Deal", "Buy 1 Get 1", "WEEKEND1"),
            sectionHeader("Now Playing"),
            movieList([
              Movie("Dune: Part Two", 4.8, "English"),
              Movie("Poor Things", 4.5, "French"),
              Movie("The Zone of Interest", 4.6, "Russian"),
            ]),
            sectionHeader("Shows Near You"),
            // showList([
            //   Show("AMC Empire 25", "0.8 mi", "14:30", 12),
            //   Show("Regal E-Walk", "1.2 mi", "15:15", 10),
            //   Show("Angelika Film Center", "1.5 mi", "16:00", 8),
            //   Show("Landmark Sunshine", "1.8 mi", "16:45", 15),
            // ]),

            ListView.builder(
              itemCount: _eventController.userList.length,
              itemBuilder: (context,index)
              
              {
                EventModel eventModel=_eventController.userList[index];
                return         showList([
              Show(eventModel.title, "${eventModel.dateTime}", eventModel.location, 12),
                
            
            ]);

              }
              
              
              
              ),


            sectionHeader("Recommended For You"),
            movieList([
              Movie("The Zone of Interest", 4.6, "Drama"),
              Movie("Poor Things", 4.5, "Comedy"),
              Movie("Dune: Part Two", 4.8, "Sci-Fi"),
            ], showBookNow: true),
            sectionHeader("Popular Events"),
            eventList([
              Event("Broadway: The Lion King", "Feb 15", "Minskoff Theatre", 89),
              Event("NBA: Knicks vs Lakers", "Feb 18", "Madison Square Garden", 120),
              Event("Classical Concert", "Feb 20", "Carnegie Hall", 65),
            ]),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: "Explore"),
          BottomNavigationBarItem(icon: Icon(Icons.confirmation_num), label: "Tickets"),
          BottomNavigationBarItem(icon: Icon(Icons.local_offer), label: "Offers"),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: "Wallet"),
        ],
      ),
    );
  }

  Widget categoryChip(String label, [bool selected = false]) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: Chip(
        backgroundColor: selected ? Colors.blue : Colors.grey[200],
        label: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text("View All", style: TextStyle(color: Colors.blue[600])),
        ],
      ),
    );
  }

  Widget offerCard(String title, String desc, String code) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(colors: [Colors.blue, Colors.lightBlueAccent]),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          Text(desc, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 8),
          Chip(label: Text(code, style: const TextStyle(color: Colors.white)), backgroundColor: Colors.black26),
        ],
      ),
    );
  }

  Widget movieList(List<Movie> movies, {bool showBookNow = false}) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return Container(
            width: 140,
            margin: const EdgeInsets.only(right: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.blue[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                const SizedBox(height: 8),
                Text(movie.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text("⭐ ${movie.rating} - ${movie.language}", style: TextStyle(color: Colors.grey[700])),
                if (showBookNow)
                  TextButton(
                    onPressed: () {},
                    child: const Text("Book Now"),
                  )
              ],
            ),
          );
        },
      ),
    );
  }

  Widget showList(List<Show> shows) {
    return Column(
      children: shows.map((show) {
        return Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.symmetric(vertical: 4),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(show.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text("${show.distance} • ${show.movies} movies"),
              ]),
              Text(show.time),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget eventList(List<Event> events) {
    return Column(
      children: events.map((event) {
        return ListTile(
          leading: Container(width: 50, height: 50, color: Colors.blue[100]),
          title: Text(event.title),
          subtitle: Text("${event.date} • ${event.venue}"),
          trailing: Text("From \$${event.price}", style: const TextStyle(color: Colors.red)),
        );
      }).toList(),
    );
  }
}

class Movie {
  final String title;
  final double rating;
  final String language;

  Movie(this.title, this.rating, this.language);
}

class Show {
  final String name;
  final String distance;
  final String time;
  final int movies;

  Show(this.name, this.distance, this.time, this.movies);
}

class Event {
  final String title;
  final String date;
  final String venue;
  final double price;

  Event(this.title, this.date, this.venue, this.price);
}
*/