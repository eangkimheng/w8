import 'package:flutter/material.dart';
import '../../../../data/repositories/songs/song_repository.dart';
import '../../../states/player_state.dart';
import '../../../../model/songs/song.dart';

class LibraryViewModel extends ChangeNotifier {
  final SongRepository songRepository;
  final PlayerState playerState;

  List<Song> songs = [];
  bool isLoading = true;
  String? error;

  LibraryViewModel({required this.songRepository, required this.playerState}) {
    loadSongs();
  }

  Future<void> loadSongs() async {
    try {
      isLoading = true;
      notifyListeners();

      songs = await songRepository.fetchSongs();

      error = null;
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  bool isSongPlaying(Song song) => playerState.currentSong == song;

  void start(Song song) => playerState.start(song);

  void stop() => playerState.stop();
}
