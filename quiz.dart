import 'dart:io';

void main() {

  print("Welcome to the Dart CLI Quiz!");
  print("Type the correct option letter (A, B, C, or D)\n");

List<String> questions = [
    "1. What keyword is used in Dart to declare a constant variable whose value won’t change?",
    "2. Which keyword is used to declare a block-scoped variable in JavaScript?",
    "3. What is the default data type in Dart if you don’t specify any type?",
    "4. What does URL stand for?",
    "5. What is the correct way to define a function in Dart?"
];

List options = [
    ["A. var", 'B. final', 'C. const', 'D. static'],
    ["A. var", 'B. const', 'C. let', 'D. All of the Above'],
    ["A. int", 'B. String', 'C. var', 'D. dynamic'],
    ["A. Unique Resource Locator", 'B. Uniform Resource Locator', 'C. Universal Resource Link', 'D. Unified Routing Link'],
    ["A. function greet() {}", 'B. void greet() {}', 'C. def greet() {}', 'D. fun greet() {}']
];

List<String> answers = ['C', 'D', 'D', 'B', 'B'];

int score = 0;

for (int i=0; i<questions.length; i++)
{
   print(questions[i]);
   for (String option in options[i]){
   print(option);
   }

print("Your answer: ");
String userAnswer = stdin.readLineSync()?.toUpperCase() ?? "";

if(userAnswer==answers[i])
{
print("Correct!\n");
score++;
}
else
{
 print("Wrong!\n Correct Answer: ${answers[i]}\n");
}
}

print("You have scored $score out of ${questions.length}\n");

}

