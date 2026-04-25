import 'package:flutter/material.dart';
import 'package:untitled/components/button.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  String input = "";

  void onButtonTap(String value) {
    setState(() {
      if (value == "C") {
        input = "";
      } else if (value == "⌫") {
        if (input.isNotEmpty) {
          input = input.substring(0, input.length - 1);
        }
      } else if (value == "%") {
        if (input.isNotEmpty) {
          double num = double.tryParse(input) ?? 0;
          input = (num / 100).toString();
        }
      } else if (value == "=") {
        input = calculate(input);
      } else {
        input += value;
      }
    });
  }

  String calculate(String input) {
    try {
      // Replace symbols if needed
      input = input.replaceAll('×', '*');
      input = input.replaceAll('÷', '/');

      List<String> tokens = [];
      String number = "";

      // Step 1: Convert string into tokens
      for (int i = 0; i < input.length; i++) {
        String ch = input[i];

        if ("0123456789.".contains(ch)) {
          number += ch;
        } else {
          if (number.isNotEmpty) {
            tokens.add(number);
            number = "";
          }
          tokens.add(ch);
        }
      }
      if (number.isNotEmpty) tokens.add(number);

      // Step 2: Handle *, /
      for (int i = 0; i < tokens.length; i++) {
        if (tokens[i] == "*" || tokens[i] == "/") {
          double a = double.parse(tokens[i - 1]);
          double b = double.parse(tokens[i + 1]);

          double res = tokens[i] == "*" ? a * b : a / b;

          tokens[i - 1] = res.toString();
          tokens.removeAt(i); // operator
          tokens.removeAt(i); // next number
          i--;
        }
      }

      // Step 3: Handle +, -
      double result = double.parse(tokens[0]);

      for (int i = 1; i < tokens.length; i += 2) {
        String op = tokens[i];
        double num = double.parse(tokens[i + 1]);

        if (op == "+") {
          result += num;
        } else if (op == "-") {
          result -= num;
        }
      }

      // Remove .0 if integer
      if (result % 1 == 0) {
        return result.toInt().toString();
      } else {
        return result.toString();
      }
    } catch (e) {
      return "Error";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculator"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          // 🔥 DISPLAY
          Container(
            height: 200,
            width: double.infinity,
            alignment: Alignment.bottomRight,
            padding: const EdgeInsets.all(16),
            color: Colors.black,
            child: Text(
              input.isEmpty ? "0" : input,
              style: const TextStyle(
                fontSize: 40,
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // 🔥 BUTTONS
          Expanded(
            child: GridView.count(
              crossAxisCount: 4,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              padding: const EdgeInsets.all(8),

              children: [
                CustomButton(text: "C", onTap: () => onButtonTap("C"), color: Colors.red),
                CustomButton(text: "⌫", onTap: () => onButtonTap("⌫"), color: Colors.orange),
                CustomButton(text: "%", onTap: () => onButtonTap("%"), color: Colors.orange),
                CustomButton(text: "/", onTap: () => onButtonTap("/"), color: Colors.orange),

                CustomButton(text: "7", onTap: () => onButtonTap("7")),
                CustomButton(text: "8", onTap: () => onButtonTap("8")),
                CustomButton(text: "9", onTap: () => onButtonTap("9")),
                CustomButton(text: "*", onTap: () => onButtonTap("*"), color: Colors.orange),

                CustomButton(text: "4", onTap: () => onButtonTap("4")),
                CustomButton(text: "5", onTap: () => onButtonTap("5")),
                CustomButton(text: "6", onTap: () => onButtonTap("6")),
                CustomButton(text: "-", onTap: () => onButtonTap("-"), color: Colors.orange),

                CustomButton(text: "1", onTap: () => onButtonTap("1")),
                CustomButton(text: "2", onTap: () => onButtonTap("2")),
                CustomButton(text: "3", onTap: () => onButtonTap("3")),
                CustomButton(text: "+", onTap: () => onButtonTap("+"), color: Colors.orange),

                CustomButton(text: "0", onTap: () => onButtonTap("0")),
                CustomButton(text: ".", onTap: () => onButtonTap(".")),
                CustomButton(text: "=", onTap: () => onButtonTap("="), color: Colors.green),
                CustomButton(text: "S", onTap: () => onButtonTap("Saqib") ,  color: Colors.red),
              ],
            ),
          ),
        ],
      ),
    );
  }
}