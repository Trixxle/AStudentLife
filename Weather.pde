class Weather{
  String weatherState;
  String url;
  JSONObject response;
  JSONObject specificResponse;
  JSONArray arrayJSON;
  
  Weather(String newUrl){
    url = newUrl;
    response = loadJSONObject(url);
    saveJSONObject(response, "response.json");
    //response = loadJSONObject("response.json");
    arrayJSON = response.getJSONArray("liveweer");
    saveJSONArray(arrayJSON, "arrayJSON.json");
    specificResponse = arrayJSON.getJSONObject(0);
    weatherState = specificResponse.getString("image");
    printArray(weatherState);
  }
}
