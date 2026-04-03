import 'dart:async';

class AiChatService {
  Stream<String> getResponse(String prompt, String model) {
    final controller = StreamController<String>();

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
        controller.add(chunk);
        index++;
      } else {
        timer.cancel();
        controller.close();
      }
    });

    controller.onCancel = () {
      timer.cancel();
      controller.close(); 
    };

    return controller.stream;
  }
}
