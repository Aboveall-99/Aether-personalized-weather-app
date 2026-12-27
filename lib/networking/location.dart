import 'package:geolocator/geolocator.dart';
import '../utilities/dialog.dart';

class GetLocation{

  double? lat;
  double? lon ;
  String _locationMessage = "";

  Future<dynamic> getPosition() async {

    LocationDialog dialog = LocationDialog();
    try{
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _locationMessage = "Location services are disabled.";
        dialog.showDialog(locationDesc: _locationMessage, locationMessage: 'Location disabled');
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _locationMessage = "Location permissions are denied.";
         dialog.showDialog(locationDesc: _locationMessage, locationMessage: "Permission denied");
          return;
        }
        return;
      }

      if (permission == LocationPermission.deniedForever) {
        _locationMessage = "Location permissions are permanently denied.  Enable them in settings.";
        dialog.showDialog(locationDesc: _locationMessage, locationMessage: "Permission permanently denied");
        return;
      }

      Position? position = await Geolocator.getLastKnownPosition();

      position ??= await Geolocator.getCurrentPosition(locationSettings: LocationSettings(
        accuracy: LocationAccuracy.low
      ));


      lat = position.latitude;
      lon = position.longitude;

    }
    catch(e){
     dialog.showDialog(locationDesc: "Error", locationMessage: "Error getting location services $e");
    }
}


}