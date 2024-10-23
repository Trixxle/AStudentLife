String platformCollision(Monster r1, Platform r2){
  if(r1.vy < 0) return "none";
  if(r1.y + r1.halfHeight > r2.y + r2.halfHeight) return "none";
  
  float dx = (r1.x + r1.halfWidth) - (r2.x + r2.halfWidth);
  float dy = (r1.y + r1.halfHeight) - (r2.y + r2.halfHeight);
  
  float combinedHalfWidths = r1.halfWidth + r2.halfWidth;
  float combinedHalfHeights = r1.halfHeight + r2.halfHeight;
  
  if(abs(dx) < combinedHalfWidths) {
    if(abs(dy) < combinedHalfHeights){
      float overlapX = combinedHalfWidths - abs(dx);
      float overlapY = combinedHalfHeights - abs(dy);
      
      if(overlapX >= overlapY){
        if(dy > 0 && r1.y - r1.halfHeight > r2.y + r2.halfHeight){
          r1.y += overlapY;
          return "top";
        }
        if(dy < 0){
          r1.y -= overlapY;
          return "bottom";
        }
      }
      else{
        if(dx > 0){
          r1.x += overlapX;
          return "left";
        }
        if(dx < 0){
          r1.x -= overlapX;
          return "right";
        }
      }
    }
    else{
      // No collision on Y
      return "none";
    }
  }
  else{
    // No collision on X
    return "none";
  }
  return "";
}


String platformCollision(Student r1, Platform r2){
  if(r1.vy < 0) return "none";
  if(r1.y + r1.halfHeight > r2.y + r2.halfHeight) return "none";
  
  float dx = (r1.x + r1.halfWidth) - (r2.x + r2.halfWidth);
  float dy = (r1.y + r1.halfHeight) - (r2.y + r2.halfHeight);
  
  float combinedHalfWidths = r1.halfWidth + r2.halfWidth;
  float combinedHalfHeights = r1.halfHeight + r2.halfHeight;
  
  if(abs(dx) < combinedHalfWidths) {
    if(abs(dy) < combinedHalfHeights){
      float overlapX = combinedHalfWidths - abs(dx);
      float overlapY = combinedHalfHeights - abs(dy);
      
      if(overlapX >= overlapY){
        if(dy > 0 && r1.y - r1.halfHeight > r2.y + r2.halfHeight){
          r1.y += overlapY;
          return "top";
        }
        if(dy < 0){
          r1.y -= overlapY;
          return "bottom";
        }
      }
      else{
        if(dx > 0){
          r1.x += overlapX;
          return "left";
        }
        if(dx < 0){
          r1.x -= overlapX;
          return "right";
        }
      }
    }
    else{
      // No collision on Y
      return "none";
    }
  }
  else{
    // No collision on X
    return "none";
  }
  return "";
}

Platform closestPlatform(Student r1, ArrayList<Platform> platforms){//Platform[] plaforms){
  int i = 0;
  int closest = 0;
  float distanceX = 0; 
  float distanceY = 0;
  float combinedDistance = 0;
  float previousDistance = 9999999; // Random big number to give the algorithm something to work with
    for(Platform platform : platforms){
      distanceX = abs((r1.x + r1.halfWidth) - (platform.x + platform.halfWidth));
      distanceY = abs((r1.y + r1.halfHeight) - (platform.y + platform.halfHeight));
      combinedDistance = distanceY + distanceX;
      if(abs(combinedDistance) < previousDistance){
        closest = i;
        previousDistance = combinedDistance;
      }
      ++i;
    }
    
    r1.closestPlatformDistance = previousDistance;
    
   //return platforms[closest];
   return platforms.get(closest);
}

Platform closestPlatform(Monster r1, ArrayList<Platform> platforms){//Platform[] plaforms){
  int i = 0;
  int closest = 0;
  float distanceX = 0; 
  float distanceY = 0;
  float combinedDistance = 0;
  float previousDistance = 9999999; // Random big number to give the algorithm something to work with
    for(Platform platform : platforms){
    distanceX = abs((r1.x + r1.halfWidth) - (platform.x + platform.halfWidth));
    distanceY = abs((r1.y + r1.halfHeight) - (platform.y + platform.halfHeight));
    combinedDistance = distanceY + distanceX;
    if(combinedDistance < previousDistance){
      closest = i;
      previousDistance = combinedDistance;
    }
    ++i;
  }
  //return platforms[closest];
  return platforms.get(closest);
}
