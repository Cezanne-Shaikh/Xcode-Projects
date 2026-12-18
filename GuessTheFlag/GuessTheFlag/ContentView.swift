//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by cezanne shaikh on 16/12/26.
//

import SwiftUI

struct ContentView: View {
    @State private  var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
    
    @State private  var correctAnswer = Int.random(in: 0...2)
    
    @State private var showingScore = false
    @State private var scoreTitle = ""
    @State private var totalScore = 0
    @State private var gamePlayed = 0
    @State private var showFinalAlert = false
    let totalRounds = 8
    
    var body: some View {
        ZStack{
            RadialGradient(stops: [
                .init(color: Color(red: 0.1, green: 0.2, blue: 0.45), location: 0.3),
                .init(color: Color(red: 0.76, green: 0.15, blue: 0.26), location: 0.3),
            ], center: .top, startRadius: 200, endRadius: 400)
            .ignoresSafeArea()
            
            VStack{
                Spacer()
                Text("Guess the Flag")
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(.white)
                
                VStack(spacing: 15){
                    VStack{
                        Text("Tap the flag of").foregroundStyle(.secondary).font(.subheadline.weight(.heavy))
                        Text(countries[correctAnswer]).foregroundStyle(.white).font(.largeTitle.weight(.semibold))
                    }
                    ForEach(0..<3){number in Button{
                        flagTapped(number)
                    }
                        label:{
                            Image(countries[number])
                                .clipShape(.capsule).shadow(radius: 8)
                        }
                    }
                }.frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                    .background(.ultraThinMaterial)
                    .clipShape(.rect(cornerRadius: 20))
                
                Spacer()
                Spacer()
                
                Text("Score: \(totalScore)")
                    .foregroundStyle(.white)
                    .font(.title.bold())
                Spacer()
            }
            .padding()
            
        }.alert(scoreTitle, isPresented: $showingScore){
            Button("Continue", action: askQuestion)
        }message: {
            Text("Your score is \(totalScore)")
        }.alert("Game completed", isPresented: $showFinalAlert){
            Button("Restart", action: restartGame)
        }message: {
            Text("Your final score is \(totalScore)!!")
        }
    }
    
    func flagTapped(_ number:Int){
        gamePlayed += 1
        if number == correctAnswer{
            scoreTitle = "Correct"
            totalScore += 1
        }
        else{
            scoreTitle = "Wrong! That’s the flag of \(countries[number])"
            totalScore = 0
        }
        if gamePlayed == totalRounds {
            showFinalAlert = true
        } else {
            showingScore = true
        }
    }
    
    func askQuestion() {
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
    }
    
    func restartGame() {
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
        totalScore = 0
        gamePlayed = 0
    }
}


#Preview {
    ContentView()
}
