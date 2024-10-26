class Weather{
  float temperature;
  String url;
  JSONObject response;
  JSONObject specificResponse;
  JSONArray arrayJSON;
  
  Weather(String newUrl){
    url = newUrl;
    //response = loadJSONObject("https://weerlive.nl/api/weerlive_api_v2.php?key=c10ebe3ca6&locatie=Enschede");
    //saveJSONObject(response, "response.json");
    response = loadJSONObject("response.json");
    arrayJSON = response.getJSONArray("liveweer");
    saveJSONArray(arrayJSON, "arrayJSON.json");
    //specificResponse = arrayJSON.getJSONObject("image");
    String weatherState = arrayJSON.getString(0,"image");
    text(weatherState, 600, 500);
  }
}
