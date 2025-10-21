//
//  ContentView.swift
//  Multiply
//
//  Created by Bohdan on 20/10/2025.
//

import SwiftUI

struct ContentView: View {
    
    @State private var practiceRange: Int = 2
    @State private var questionAmount = 5
    
    @State private var x: Int = 2
    @State private var y: Int = 2
    @State private var answerString: String = ""
    @State private var questionCounter: Int = 1
    @State private var questions: [Question] = []
    @State private var showResults = false
    
    var body: some View {
        NavigationStack {
            VStack {
                List {
                    
                    Section {
                        Stepper("Include tables 2 ... \(practiceRange)", value: $practiceRange, in: 2...12)
                        Stepper("Amount of questions: \(questionAmount)", value: $questionAmount, in: 5...20, step: 5)
                        Button(action: {
                            startGame()
                        }) {
                            HStack {
                                Text("Start Practice")
                                Image(systemName: "arrow.clockwise.circle")
                            }
                            .foregroundStyle(.teal)
                        }
                    }
                    
                    Section ("Question #\(questionCounter)"){
                        Text("What is \(x) x \(y)")
                        TextField("Enter your answer", text: $answerString)
                        Button(action: {
                            nextQuesstion(answerString)
                        }) {
                            HStack {
                                if questionCounter < questionAmount {
                                    Text("Next Question")
                                } else {
                                    Text("See Results")
                                }
                                Image(systemName: "arrow.forward.circle")
                            }
                            .foregroundStyle(.teal)
                        }
                    }
                    
                    if showResults {
                        let correctAnswersCount = questions.filter { $0.isCorrect }.count
                        Section ("Results \(correctAnswersCount)/\(questionAmount)") {
                            ForEach(questions) { question in
                                HStack {
                                    let answerText = question.userAnswer.map(String.init) ?? "No answer"
                                    Text(String("\(question.x) x \(question.y) = \(answerText)"))
                                        .foregroundStyle(question.userAnswer == question.correctAnswer
                                                         ? Color.green
                                                         : Color.red)
                                    
                                    Spacer()
                                    
                                    if !question.isCorrect {
                                        Text("Correct: \(question.correctAnswer)")
                                            .foregroundStyle(.green)
                                    }
                                }
                            }
                        }
                    }
                }
                
                
            }
            .navigationTitle(Text("Practice Multiplication"))
        }
        
    }
    
    func startGame() {
        questions = []
        questionCounter = 1
        answerString = ""
        showResults = false
        generateQuestion()
    }
    
    func generateQuestion() {
        let newX = Int.random(in: 2...practiceRange)
        let newY = Int.random(in: 1...12)
        x = newX
        y = newY
        
        let q = Question(x: newX, y: newY, correctAnswer: newX * newY, userAnswer: nil)
        questions.append(q)
    }
    
    func nextQuesstion(_ answer: String) {
        let parsed = Int(answer.trimmingCharacters(in: .whitespacesAndNewlines))
        
        if let lastIndex = questions.indices.last {
            questions[lastIndex].userAnswer = parsed
        }
        
        answerString = ""
        
        if questionCounter < questionAmount {
            questionCounter += 1
            generateQuestion()
        } else {
            showResults.toggle()
        }
    }
    
}

struct Question: Identifiable, Hashable {
    let id = UUID()
    let x: Int
    let y: Int
    let correctAnswer: Int
    var userAnswer: Int?
    
    var isCorrect: Bool {
        guard let userAnswer else { return false }
        return userAnswer == correctAnswer
    }
}

#Preview {
    ContentView()
}
