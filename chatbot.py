# Simple Rule-Based Chatbot for Customer Support
# Developed in Python

import random

# Predefined responses
responses = {
    "hi": ["Hello! How can I help you today?", "Hi there! What can I do for you?"],
    "hello": ["Hi! How can I assist you?", "Hello! What brings you here?"],
    "how are you": ["I'm just a bot, but I'm doing great!", "I'm fine, thank you! How can I help you?"],
    "order": ["You can place your order by visiting our website.", "Please provide your order ID to check the status."],
    "price": ["The prices are listed on our website. Would you like me to show the link?"],
    "thank you": ["You're welcome!", "Glad I could help!"],
    "bye": ["Goodbye! Have a great day!", "See you again soon!"]
}

def chatbot_response(user_input):
    user_input = user_input.lower()
    for key in responses.keys():
        if key in user_input:
            return random.choice(responses[key])
    return "I'm sorry, I didn't understand that. Could you rephrase?"

# Main Program
print("🤖 Customer Support Chatbot\nType 'bye' to exit.\n")

while True:
    user_input = input("You: ")
    if user_input.lower() == "bye":
        print("Bot:", random.choice(responses["bye"]))
        break
    reply = chatbot_response(user_input)
    print("Bot:", reply)
