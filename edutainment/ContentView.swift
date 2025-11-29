//
//  ContentView.swift
//  edutainment
//
//  Created by Mohit Sengar on 22/11/25.
//

import SwiftUI

struct ContentView: View {
    let numberOfQuestionsList = [5, 10, 20]
    @State private var selectTablesEndRange = 5
    @State private var numberOfQuestions = 5
    
    var startTableNumber : Int {
        return Int.random(in: 2...selectTablesEndRange)
    }
    
    var endTableNumber: Int {
        return Int.random(in: 1...10)
    }
    
    var body: some View {
        NavigationStack{
            ZStack{
                Color(.systemGroupedBackground).ignoresSafeArea()
                VStack{
                    Form {
                        VStack(alignment: .leading){
                            Text("Select the tables to learn from 2 to ...")
                                .font(.headline)
                                .foregroundStyle(.secondary)
                            Stepper("\(selectTablesEndRange)", value: $selectTablesEndRange, in:  2...10)
                        }
                        
                        VStack(alignment: .leading){
                            Text("Select the numbers of questions to be asked ?")
                                .font(.headline)
                                .foregroundStyle(.secondary)
                            Picker("Numbers of questions", selection: $numberOfQuestions){
                                ForEach(numberOfQuestionsList,id:\.self){
                                    Text("\($0)")
                                }
                            }.labelsHidden()
                            .pickerStyle(.segmented)
                        }
                        
                    }
                    
                    NavigationLink("Start Learning Game"){
                        // n
                        let questions = generateQuestionBank()
                        ShowTableQuestionView(questions:questions, selectedTablesEndRange: selectTablesEndRange)
                        
                    }.padding(15)
                        .buttonStyle(.borderedProminent)
                }
                .padding()
                .navigationTitle("Education + Entertainment")
                .navigationBarTitleDisplayMode(.inline)
            }
        }
    }
    
    func generateQuestionBank()->[DataModel]{
        var questionBank: [DataModel] = []
        for i in 0..<numberOfQuestions{
            questionBank.insert(generateQuestion(questions:questionBank), at:i)
            print(questionBank[i])
        }
        return questionBank
    }
    
    func generateQuestion(questions:[DataModel])->DataModel{
        let start = startTableNumber
        let end = endTableNumber
        let q = "\(start) x \(end)"
        let correctAnswer = start * end
        if(questions.contains(where: { dataModel in
            if(dataModel.question == q){
                true
            }else{
                false
            }
        })){
            return generateQuestion(questions:questions)
        }
        
        return DataModel(question: q, correctAnswer: correctAnswer)
    }
}

#Preview {
    ContentView()
}
