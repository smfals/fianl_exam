// 每日格言
class Quote {
  final String text;
  final String from;

  const Quote({required this.text, required this.from});

  factory Quote.fromJson(Map<String, dynamic> json) => Quote(
    text: (json['text'] ?? json['hitokoto'] ?? '') as String,
    from: (json['from'] ?? json['from_who'] ?? '') as String,
  );

  Map<String, dynamic> toJson() => {'text': text, 'from': from};
}
