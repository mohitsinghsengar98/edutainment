//
//  ShowTableQuestionView.swift
//  edutainment
//
//  Created by Mohit Sengar on 22/11/25.
//

import SwiftUI

struct ShowTableQuestionView: View {
    @Environment(\.dismiss) var dismiss
    @State var questions:[DataModel]
    @State private var txtFieldValue: String = ""
    @FocusState private var txtFocusState: Bool
    @State private var showAlert : Bool = false
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var currentQuestionNumber = 0
    let selectedTablesEndRange : Int
    
    var startTableNumber : Int {
        return Int.random(in: 2...selectedTablesEndRange)
    }
    
    var endTableNumber: Int {
        return Int.random(in: 1...10)
    }
    
    var currentQuestionText :String {
        txtFocusState = true
        return questions[currentQuestionNumber].question
    }
    
    var body: some View {
        NavigationStack{
            ZStack{
                if(currentQuestionNumber < questions.count){
                    LinearGradient(colors: [Color.accentColor,Color.indigo], startPoint: .topLeading, endPoint: .bottomTrailing).ignoresSafeArea()
                }else{
                    Color(.systemGroupedBackground).ignoresSafeArea()
                }
                
                VStack{
                        Spacer()
                        if(currentQuestionNumber < questions.count){
                            VStack(alignment: .center,spacing:60){
                                
                                Text("Can you Solve this ?")
                                    .font(.largeTitle)
                                    .foregroundStyle(.black)
                                
                                HStack{
                                    Text("\(currentQuestionText) = ")
                                        .font(.title)
                                        .fontWeight(.semibold)
                                    TextField("XXX", text: $txtFieldValue)
                                        .frame(width: 100)
                                        .keyboardType(.numberPad)
                                        .focused($txtFocusState)
                                        .font(.title)
                                        .fontWeight(.semibold)
                                        .foregroundStyle(.blue)
                                        .underline(color:.black)
                                }.padding()
                                
                                Button("Submit Answer"){
                                    btnSubmitAnswer()
                                }.padding()
                                    .foregroundStyle(.white)
                                .background(
                                    RoundedRectangle(cornerRadius: 25)
                                        .fill(.black)
                                )
                            }.padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 25)
                                        .fill(.ultraThinMaterial)
                                        .shadow(radius: 5)
                                )
                            
                        }else{
                            // views for the result
                            Text("Result - \(getCorrectAnswersCount()) out of \(questions.count)").font(.largeTitle).fontWeight(.semibold)
                            Spacer()
                            Form{
                                ForEach(questions.indices, id: \.self) { index in
                                    let isCorrect = questions[index].correctAnswer == Int(questions[index].userAnswer!)
                                    
                                    HStack(spacing:15){
                                        Text("\(questions[index].question) = \(questions[index].userAnswer!)")
                                            .padding(15)
                                        Spacer()
                                       
                                        Group {
                                            if !isCorrect {
                                                Text("\(questions[index].correctAnswer)")
                                                    .padding(10)
                                                    .fontWeight(.semibold)
                                                    .foregroundStyle(.white)
                                                    .background(
                                                        RoundedRectangle(cornerRadius: 15)
                                                            .fill(.green)
                                                            .shadow(radius: 4)
                                                    )
                                            }
                                        }
                                        
                                        Text(isCorrect ? "Correct" :"Wrong")
                                            .padding(10)
                                            .fontWeight(.semibold)
                                            .foregroundStyle(.white)
                                            .background(
                                                RoundedRectangle(cornerRadius: 15)
                                                    .fill(isCorrect ? .green : .red)
                                                    .shadow(radius: 4)
                                            )
                                    }
                                }
                            }
                            Spacer()
                            Button("Restart the game"){
                                dismiss()
                            }.padding()
                                .buttonStyle(.borderedProminent)
                        }
                        Spacer()
                }.padding()
            }
            .alert(alertTitle, isPresented: $showAlert, actions: {}, message: {Text(alertMessage)})
        }
        
    }
    
    func getCorrectAnswersCount()->Int{
        var correctAnswersCount = 0
        for index in questions.indices{
            if questions[index].correctAnswer == Int(questions[index].userAnswer!){
                correctAnswersCount += 1
            }
        }
        return correctAnswersCount
    }
    
    //dynamic runtime question generate previously used for generating at runtime.
//    func askMoreQuestion() {
//        txtFocusState = true
//        
//        if question.count > 0 && question[0].userAnswer == nil {
////            currentQuestionText = question[0].question
//            return
//        }
//        
//        let start = startTableNumber
//        let end = endTableNumber
//        let q = "\(start) x \(end)"
//        
//        if(question.contains(where: { dataModel in
//            if(dataModel.question == q){
//                
//                true
//            }else{
//                false
//            }
//        })){
//            askMoreQuestion()
//            return
//        }
//        
//        question.insert(DataModel(question: q, userAnswer: nil, correctAnswer: start*end), at: 0)
//    }
    
    func btnSubmitAnswer(){
        txtFocusState = false
        
        guard !txtFieldValue.isEmpty else{ showAlert = true; alertTitle = "Invalid Answer"; alertMessage = "Please enter the answer!!"; return }
        questions[currentQuestionNumber].userAnswer = txtFieldValue
        txtFieldValue = ""
        currentQuestionNumber += 1
    }
}

struct DataModel{
    var question:String
    var userAnswer:String? = nil
    var correctAnswer:Int
}

#Preview {
    ShowTableQuestionView(questions: [DataModel(question: "2 x 3", correctAnswer: 6),DataModel(question: "4 x 3", correctAnswer: 12),DataModel(question: "5 x 3", correctAnswer: 15),DataModel(question: "3 x 3", correctAnswer: 9),DataModel(question: "2 x 7", correctAnswer: 14)],selectedTablesEndRange: 10)
}
