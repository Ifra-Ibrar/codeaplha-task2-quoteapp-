class Quote {
  final String id;
  final String text;
  final String author;

  Quote({required this.id, required this.text, required this.author});

  Map<String, dynamic> toJson() => {"id": id, "text": text, "author": author};

  factory Quote.fromJson(Map<String, dynamic> json) =>
      Quote(id: json["id"], text: json["text"], author: json["author"]);
}
