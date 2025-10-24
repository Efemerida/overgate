class HistoryEvent{

  int id;
  String header;
  String text;
  DateTime timestamp;

  HistoryEvent(this.id, this.header, this.text, this.timestamp);

  @override
  String toString() {
    return 'HistoryEvent{id: $id, header: $header, text: $text, timestamp: $timestamp}';
  }
}