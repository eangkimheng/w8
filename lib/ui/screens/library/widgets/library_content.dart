import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../theme/theme.dart';
import '../../../widgets/song/song_tile.dart';
import '../view_model/library_view_model.dart';

class LibraryContent extends StatelessWidget {
  const LibraryContent({super.key});

  @override
  Widget build(BuildContext context) {
    final mv = context.watch<LibraryViewModel>();

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 16),
          Text("Library", style: AppTextStyles.heading),
          const SizedBox(height: 50),

          Expanded(
            child: Builder(
              builder: (context) {

                if (mv.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (mv.error != null) {
                  return Center(
                    child: Text(mv.error!),
                  );
                }
                return ListView.builder(
                  itemCount: mv.songs.length,
                  itemBuilder: (context, index) {
                    final song = mv.songs[index];
                    final playing = mv.isSongPlaying(song);

                    return SongTile(
                      song: song,
                      isPlaying: playing,
                      onTap: () {
                        playing ? mv.stop() : mv.start(song);
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}