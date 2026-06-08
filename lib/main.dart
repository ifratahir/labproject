import 'dart:async';
import 'dart:math';

Future<int> checkApiResponse() async {
  // Wait for 2 seconds
  await Future.delayed(Duration(seconds: 2));

  // Randomly select a status code
  List<int> statusCodes = [200, 404, 500];
  Random random = Random();

  return statusCodes[random.nextInt(statusCodes.length)];
}

void main() async {
  print("Checking API response...");

  int statusCode = await checkApiResponse();

  switch (statusCode) {
    case 200:
      print("Success: Request completed successfully.");
      break;

    case 404:
      print("Error: Resource not found.");
      break;

    case 500:
      print("Error: Internal Server Error.");
      break;

    default:
      print("Unknown status code.");
  }
}