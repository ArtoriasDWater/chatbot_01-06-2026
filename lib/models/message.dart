class Message {
  final String textMessage;
  final bool isFromUser;
  final DateTime timeStamp;

  Message({
    required this.textMessage,
    required this.isFromUser,
    required this.timeStamp,
  });
}
