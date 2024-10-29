class WorldSounds{ 
  WorldSounds(){
  }
  
  void playMainSong(){
    mainSong.loop();
  }
  
  void playJumpSound(float volume){
    jumpSound.amp(volume);
    jumpSound.play();
  }
}
