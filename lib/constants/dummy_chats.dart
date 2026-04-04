import 'package:chatbot_app/models/chat_message.dart';
import 'package:chatbot_app/models/user_chat.dart';

final List<UserChat> dummyChats = [
  UserChat(
    id: '1',
    title: 'Explain Quantum Computing',
    createdAt: DateTime.now().subtract(const Duration(days: 1)),
    updatedAt: DateTime.now().subtract(const Duration(minutes: 5)),
    lastUsedModel: 'gpt-4o',
    messages: const [
      ChatMessage(
        id: 'msg_1_1',
        text: 'Can you explain quantum computing to a 5 year old?',
        isUserMessage: true,
      ),
      ChatMessage(
        id: 'msg_1_2',
        text:
            'Imagine you have a magic coin. A regular coin can only be Heads or Tails. But this magic coin can be spinning, so it\'s kind of both Heads and Tails at the same time until you catch it! Quantum computers use "magic coins" (called qubits) to solve some puzzles much faster than regular computers.',
        isUserMessage: false,
      ),
      ChatMessage(
        id: 'msg_1_3',
        text: 'That makes sense! So what kind of puzzles are they good at?',
        isUserMessage: true,
      ),
      ChatMessage(
        id: 'msg_1_4',
        text:
            'Great question! They are really good at puzzles that have many paths or combinations to check all at once. For example, if you need to find the absolute best path through a giant maze, a regular computer might try paths one by one, while a quantum computer can explore many paths simultaneously.',
        isUserMessage: false,
      ),
    ],
  ),
  UserChat(
    id: '2',
    title: 'Python Factorial Script',
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
    updatedAt: DateTime.now().subtract(const Duration(hours: 3)),
    lastUsedModel: 'gpt-4-turbo',
    messages: const [
      ChatMessage(
        id: 'msg_2_1',
        text:
            'Write a python script to calculate the factorial of a number using recursion.',
        isUserMessage: true,
      ),
      ChatMessage(
        id: 'msg_2_2',
        text:
            '```python\ndef factorial(n):\n    if n == 0:\n        return 1\n    else:\n        return n * factorial(n-1)\n\nprint(factorial(5))\n```\nHere is a simple recursive function to calculate the factorial!',
        isUserMessage: false,
      ),
      ChatMessage(
        id: 'msg_2_3',
        text: 'Can you update it to handle negative number inputs gracefully?',
        isUserMessage: true,
      ),
      ChatMessage(
        id: 'msg_2_4',
        text:
            'Certainly! We can add a simple check at the beginning of the function to raise a `ValueError` if the input is negative, since factorials are only defined for non-negative integers.\n\n```python\ndef factorial(n):\n    if n < 0:\n        raise ValueError("Factorial is not defined for negative numbers.")\n    if n == 0:\n        return 1\n    else:\n        return n * factorial(n-1)\n\ntry:\n    print(factorial(-5))\nexcept ValueError as e:\n    print(e)\n```',
        isUserMessage: false,
      ),
    ],
  ),
  UserChat(
    id: '3',
    title: 'Japan Travel Itinerary',
    createdAt: DateTime.now().subtract(const Duration(days: 5)),
    updatedAt: DateTime.now().subtract(const Duration(days: 1)),
    lastUsedModel: 'claude-3-opus',
    messages: const [
      ChatMessage(
        id: 'msg_3_1',
        text:
            'I am planning a 7-day trip to Japan. Can you suggest an itinerary focusing on Tokyo and Kyoto?',
        isUserMessage: true,
      ),
      ChatMessage(
        id: 'msg_3_2',
        text:
            '### 7-Day Japan Itinerary: Tokyo & Kyoto\n\n**Days 1-3: Tokyo**\n*   **Day 1:** Arrive in Tokyo. Explore Shinjuku and Shibuya.\n*   **Day 2:** Visit the historic Asakusa district and Senso-ji Temple.\n*   **Day 3:** Take a day trip to Nikko or explore Harajuku.\n\n**Days 4-7: Kyoto**\n*   **Day 4:** Take the Shinkansen to Kyoto. Visit Fushimi Inari Shrine.\n*   **Day 5:** Explore the Arashiyama Bamboo Grove.\n*   **Day 6:** Walk through the Gion district.\n*   **Day 7:** Short trip to Nara before heading home.\n\nLet me know if you would like me to adjust this!',
        isUserMessage: false,
      ),
    ],
  ),
  UserChat(
    id: '4',
    title: 'Chocolate Chip Cookie Recipe',
    createdAt: DateTime.now().subtract(const Duration(days: 10)),
    updatedAt: DateTime.now().subtract(const Duration(days: 10)),
    lastUsedModel: 'gemini-1.5-pro',
    messages: const [
      ChatMessage(
        id: 'msg_4_1',
        text: 'How do I make chewy chocolate chip cookies?',
        isUserMessage: true,
      ),
      ChatMessage(
        id: 'msg_4_2',
        text:
            'To make **chewy** chocolate chip cookies, the secret is in the moisture and flour ratio. Here are a few key tips:\n\n1.  **More brown sugar than white sugar:** Brown sugar contains molasses, which adds moisture.\n2.  **Melted butter:** Using melted butter leads to a denser, chewier cookie.\n3.  **An extra egg yolk:** This adds richness without making the dough cakey.\n4.  **Chill the dough:** Chilling the dough prevents the cookies from spreading too much.\n\nWould you like a full recipe with exact measurements?',
        isUserMessage: false,
      ),
      ChatMessage(
        id: 'msg_4_3',
        text: 'Yes please. Also what temperature should the oven be?',
        isUserMessage: true,
      ),
      ChatMessage(
        id: 'msg_4_4',
        text:
            'You should preheat your oven to 325°F (165°C). Here\'s the recipe:\n\n**Ingredients:**\n- 2 1/4 cups all-purpose flour\n- 1/2 tsp baking soda\n- 1 cup unsalted butter, melted and slightly cooled\n- 1 cup packed brown sugar\n- 1/2 cup granulated sugar\n- 1 tbsp vanilla extract\n- 1 whole egg + 1 egg yolk\n- 2 cups chocolate chips\n\n**Instructions:**\n1. Whisk flour and baking soda together.\n2. Mix melted butter, brown sugar, and white sugar.\n3. Add vanilla, the egg, and the yolk, beating well.\n4. Fold in the dry ingredients and chocolate chips.\n5. Chill dough for at least 2 hours.\n6. Bake for 11-14 minutes!',
        isUserMessage: false,
      ),
      ChatMessage(
        id: 'msg_4_5',
        text: 'Should I chill the dough in the fridge or freezer?',
        isUserMessage: true,
      ),
      ChatMessage(
        id: 'msg_4_6',
        text:
            'The fridge is perfect! If you chill it for about 2 to 24 hours in the refrigerator, the flour has a chance to hydrate fully, which greatly improves the texture. If you want to store it longer, you can freeze the dough balls in an airtight container for up to 3 months.',
        isUserMessage: false,
      ),
    ],
  ),
  UserChat(
    id: '5',
    title: 'Debug Flutter Layout',
    createdAt: DateTime.now().subtract(const Duration(days: 15)),
    updatedAt: DateTime.now().subtract(const Duration(days: 15)),
    lastUsedModel: 'gpt-3.5-turbo',
    messages: const [
      ChatMessage(
        id: 'msg_5_1',
        text:
            'Why am I getting a "RenderFlex overflowed" error in my Flutter Row?',
        isUserMessage: true,
      ),
      ChatMessage(
        id: 'msg_5_2',
        text:
            'A `RenderFlex overflowed` error in a `Row` typically happens when the children of the `Row` require more horizontal space than the `Row` has available.\n\nTo fix this, you often need to wrap the widget that is causing the overflow (like a long `Text` widget) with an **`Expanded`** or **`Flexible`** widget. This tells the child to take up only the remaining available space.',
        isUserMessage: false,
      ),
    ],
  ),
];
