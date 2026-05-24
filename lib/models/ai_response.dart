import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class AiResponse {
  const AiResponse({required this.answer, this.sources});

  factory AiResponse.fromJson(Map<String, dynamic> json) {
    return AiResponse(
      answer: json['answer'] as String,
      sources: (json['sources'] as List?)?.map((e) => e as String).toList(),
    );
  }

  final String answer;

  final List<String>? sources;

  Map<String, dynamic> toJson() {
    return {'answer': answer, 'sources': sources};
  }
}
