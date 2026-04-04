import 'dart:async';
import 'dart:developer';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AiChatService {
  final _secureStorage = const FlutterSecureStorage();
  
  // Future implementation: Fetch securely stored key instead of hardcoding.
  // ignore: unused_element
  Future<String?> _getApiKey() async {
    try {
      return await _secureStorage.read(key: 'openai_api_key');
    } catch (e) {
      log('Error reading secure storage: $e', name: 'AiChatService');
      return null;
    }
  }

  Stream<String> getResponse(String prompt, String model) {
    final controller = StreamController<String>();

    // Simulating a network request initialization
    Future.delayed(const Duration(milliseconds: 400), () async {
      // Security check simulation:
      /*
      final apiKey = await _getApiKey();
      if (apiKey == null || apiKey.isEmpty) {
        if (!controller.isClosed) {
          controller.addError(Exception("Unauthorized: Missing API Key"));
          controller.close();
        }
        return;
      }
      */

      const fullResponse =
          """Great question! This is one of the most common sources of bugs for JS beginners.

## The Short Answer

- `==` is the **loose equality** operator (does type coercion)
- `===` is the **strict equality** operator (no type coercion)

## Examples
```javascript
0 == "0"   // true  — string "0" is coerced to number
0 === "0"  // false — different types, no coercion

null == undefined   // true
null === undefined  // false

false == 0   // true
false === 0  // false
```

## When to Use Which

| Operator | Use when |
|----------|----------|
| `===` | Almost always — it's predictable |
| `==` | Rarely; only if you explicitly want coercion |

> **Rule of thumb:** Default to `===`. Use `==` only if you have a specific reason and you understand exactly what coercion will happen.

### Why Does Coercion Exist?

JavaScript was designed to be forgiving for non-programmers. The `==` operator tries to "help" by converting types before comparing. In practice, this leads to subtle bugs more often than it helps.

A famous example of how bad it can get:
```javascript
[] == ![]  // true 🤯
```

This evaluates to `true` because of a chain of coercions: `![]` becomes `false`, which becomes `0`, and `[]` coerces to `""`, then to `0`.""";

      final words = fullResponse.split(RegExp(r'[ ]+'));
      int index = 0;

      final timer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
        if (index < words.length) {
          final chunk = words[index] + (index < words.length - 1 ? ' ' : '');
          if (!controller.isClosed) {
            controller.add(chunk);
          }
          index++;
        } else {
          timer.cancel();
          if (!controller.isClosed) {
            controller.close();
          }
        }
      });

      controller.onCancel = () {
        timer.cancel();
        if (!controller.isClosed) {
          controller.close(); 
        }
      };
    }).catchError((e) {
      if (!controller.isClosed) {
        controller.addError(e);
        controller.close();
      }
    });

    return controller.stream;
  }
}
