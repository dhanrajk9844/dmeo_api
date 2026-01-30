
class DemoVenue {
  final String id;
  final String name;
  final String location;

  DemoVenue({
    required this.id,
    required this.name,
    required this.location,
  });

  
  factory DemoVenue.fromJson(Map<String, dynamic> json) {
    return DemoVenue(
      id: json['id'],
      name: json['name'],
      location: json['location'],
    );
  }
}

class VenueApiDemo {

  
  Future<List<DemoVenue>> getVenues() async {

    await Future.delayed(const Duration(seconds: 1));

    List<Map<String, dynamic>> response = [
      {
        "id": "1",
        "name": "Arena 21",
        "location": "Pune"
      },
      {
        "id": "2",
        "name": "City Turf",
        "location": "Mumbai"
      }
    ];

    return response
        .map((json) => DemoVenue.fromJson(json))
        .toList();
  }
}


/*  Full Api Demo Code 


Future<List<DemoVenue>> getVenues() async {
  final response =
      await http.get(Uri.parse("https://api.myapp.com/venues"));

  final List data = jsonDecode(response.body);

  return data
      .map((e) => DemoVenue.fromJson(e))
      .toList();
}

*/