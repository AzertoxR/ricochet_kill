class SoundManager {

    PApplet _parent;
    SoundFile _backgroundMusic;
    SoundFile _shootSound;
    SoundFile _enemyDeathSound;
    SoundFile _explosionSound;
    SoundFile[] _ricochetSounds;
    boolean _musicStarted = false;
    boolean _muted = false;

    SoundManager(PApplet parent) {
        _parent = parent;
        _backgroundMusic = loadSound("sound/Musique_fond.mp3");
        _shootSound = loadSound("sound/bruitage_tir.mp3");
        _enemyDeathSound = loadSound("sound/son_mort_ennemi.mp3");
        _explosionSound = loadSound("sound/bruitage_explosion.mp3");
        _ricochetSounds = new SoundFile[3];
        _ricochetSounds[0] = loadSound("sound/bruit_ricochet_1.mp3");
        _ricochetSounds[1] = loadSound("sound/bruit_ricochet_2.mp3");
        _ricochetSounds[2] = loadSound("sound/bruit_ricochet_3.mp3");
    }

    SoundFile loadSound(String path) {
        try {
            return new SoundFile(_parent, path);
        } catch (Exception e) {
            println("[Sound] Impossible de charger " + path + " : " + e.getMessage());
            return null;
        }
    }

    void playBackgroundMusic() {
        if (_backgroundMusic == null || _musicStarted || _muted) return;
        _backgroundMusic.loop();

        _backgroundMusic.amp(0.35);
        _musicStarted = true;
    }

    void playShoot() {
        playOneShot(_shootSound, 0.8);
    }

    void playEnemyDeath() {
        playOneShot(_enemyDeathSound, 0.9);
    }


    void playExplosion(){
        playOneShot(_explosionSound, 0.3);
    }

    void playRicochet() {
        ArrayList<SoundFile> availableSounds = new ArrayList<SoundFile>();

        for (SoundFile sound : _ricochetSounds) {
            if (sound != null) {
                availableSounds.add(sound);
            }
        }

        if (availableSounds.size() == 0) return;

        int index = floor(random(availableSounds.size()));
        playOneShot(availableSounds.get(index), 0.5);
    }

    void playOneShot(SoundFile sound, float volume) {
        if (sound == null || _muted) return;

        sound.amp(volume);
        sound.play();
    }

    void changeMutedState(boolean n_state){
        _muted = !n_state;
        if(_muted) _backgroundMusic.pause();
        else _backgroundMusic.play();
    }
}
