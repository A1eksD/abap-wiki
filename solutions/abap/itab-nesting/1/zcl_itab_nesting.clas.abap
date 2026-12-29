CLASS zcl_itab_nesting DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES: BEGIN OF artists_type,
             artist_id   TYPE string,
             artist_name TYPE string,
           END OF artists_type.
    TYPES artists TYPE STANDARD TABLE OF artists_type WITH KEY artist_id.
    TYPES: BEGIN OF albums_type,
             artist_id  TYPE string,
             album_id   TYPE string,
             album_name TYPE string,
           END OF albums_type.
    TYPES albums TYPE STANDARD TABLE OF albums_type WITH KEY artist_id album_id.
    TYPES: BEGIN OF songs_type,
             artist_id TYPE string,
             album_id  TYPE string,
             song_id   TYPE string,
             song_name TYPE string,
           END OF songs_type.
    TYPES songs TYPE STANDARD TABLE OF songs_type WITH KEY artist_id album_id song_id.


    TYPES: BEGIN OF song_nested_type,
             song_id   TYPE string,
             song_name TYPE string,
           END OF song_nested_type.
           TYPES songs_nested TYPE STANDARD TABLE OF song_nested_type WITH KEY song_id.
    TYPES: BEGIN OF album_song_nested_type,
             album_id   TYPE string,
             album_name TYPE string,
             songs      TYPE STANDARD TABLE OF song_nested_type WITH KEY song_id,
           END OF album_song_nested_type.
    TYPES: BEGIN OF artist_album_nested_type,
             artist_id   TYPE string,
             artist_name TYPE string,
             albums      TYPE STANDARD TABLE OF album_song_nested_type WITH KEY album_id,
           END OF artist_album_nested_type.
    TYPES nested_data TYPE STANDARD TABLE OF artist_album_nested_type WITH KEY artist_id.

    METHODS perform_nesting
      IMPORTING
        artists            TYPE artists
        albums             TYPE albums
        songs              TYPE songs
      RETURNING
        VALUE(nested_data) TYPE nested_data.

  PROTECTED SECTION.
  PRIVATE SECTION.
    METHODS get_song
      IMPORTING
        artist_box TYPE artist_album_nested_type
        album_box TYPE album_song_nested_type
        songs TYPE songs
      RETURNING
        VALUE(some_songs) TYPE songs_nested.
ENDCLASS.

CLASS zcl_itab_nesting IMPLEMENTATION.
  METHOD perform_nesting.
    loop at artists into data(artist).
      DATA(artist_box) = VALUE artist_album_nested_type(
        artist_id = artist-artist_id
        artist_name = artist-artist_name
      ).
      
      LOOP AT albums INTO DATA(album) WHERE artist_id = artist_box-artist_id.

        DATA(album_box) = VALUE album_song_nested_type(
          album_id = album-album_id
          album_name = album-album_name
        ).

        album_box-songs = get_song( artist_box = artist_box
                              album_box = album_box
                              songs = songs).
        APPEND album_box TO artist_box-albums.
        
       ENDLOOP.

      APPEND artist_box TO nested_data.  
    ENDLOOP.
  ENDMETHOD.

  METHOD get_song.
    loop at songs into DATA(song) where album_id = album_box-album_id and artist_id = artist_box-artist_id.
      APPEND Value #(
        song_id = song-song_id
        song_name = song-song_name
      ) to some_songs.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
