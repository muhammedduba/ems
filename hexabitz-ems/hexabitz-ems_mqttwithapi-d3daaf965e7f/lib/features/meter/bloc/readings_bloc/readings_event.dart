part of 'readings_bloc.dart';

abstract class ReadingEvent {
  const ReadingEvent();
}

class FetchReadingData extends ReadingEvent {
  FetchReadingData();
}
class RefreshReadingData extends ReadingEvent {
  RefreshReadingData();
}
