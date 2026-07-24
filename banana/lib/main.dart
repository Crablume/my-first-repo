import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart'; //←追加

void main(){
  AudioPlayer player = AudioPlayer();
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('My Grape🍇'), backgroundColor: Colors.green),
        body: Align(
          alignment: Alignment.bottomLeft,
          child: Text('ぶどう🍇',
            style: TextStyle(fontSize: 64, color: Colors.purple),
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            print('Grape button pressed');
            player.play(AssetSource('click.mp3'));
          },
          label: const Text('Like'),
          icon: const Icon(Icons.thumb_up),
          backgroundColor: Colors.green,
        ),
      ),
    ),
  );
}