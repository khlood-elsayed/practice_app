# practice_app

A small Flutter app that fetches posts from the DummyJSON API and shows them in a scrollable list. Tapping any post opens a detail screen with the full text.

## Screenshots

![List screen](screenshots/1.png)

![Detail screen](screenshots/2.png)

## Features

- Fetches data from a REST API using the http package
- Custom post cards built with Row and Container instead of the default ListTile
- Detail screen for every post, opened with Navigator.push
- Loading and error states

## Built with

- Flutter
- Dart
- http

## Getting started

flutter pub get

flutter run

## API

Data from https://dummyjson.com/posts
