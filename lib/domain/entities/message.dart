enum Origin { local, external }

class Message {
  final String text;
  final String? imageUrl;
  final Origin origin;

  Message({
    required this.text,
    required this.origin,
    this.imageUrl
  });
}