/// Body of every error response and of simple success responses.
class ApiMessage {
  const ApiMessage({required this.result, required this.statusCode});

  final String result;
  final int statusCode;

  bool get isError => statusCode >= 400;

  factory ApiMessage.fromJson(Map<String, dynamic> json) => ApiMessage(
        result: json['result'] as String,
        statusCode: json['statusCode'] as int,
      );

  Map<String, dynamic> toJson() => {'result': result, 'statusCode': statusCode};
}
