class Weather{
  String weatherState;
  String url;
  JSONObject response;
  JSONObject specificResponse;
  JSONArray arrayJSON;
  
  Weather(String newUrl){
    url = newUrl;
    //response = loadJSONObject(url);
    //saveJSONObject(response, "data/response.json");
    response = loadJSONObject("data/response.json");
    arrayJSON = response.getJSONArray("liveweer");
    specificResponse = arrayJSON.getJSONObject(0);
    weatherState = specificResponse.getString("image");
    printArray("Current weather: " + weatherState);
  }
}
