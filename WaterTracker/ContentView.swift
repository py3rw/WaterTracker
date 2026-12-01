//
//  ContentView.swift
//  WaterTracker
//
//  Created by Ryan Wu on 2026-11-30.
//

import SwiftUI

enum Stage {
    case choosingWeight
    case choosingEnvironment
    case choosingExercise
    case calculatingTarget
}

enum Environments {
    case cold
    case warm
    case hot
}

func waterAlgorithm(weight: Int, env: Environments, exercise: Int) -> Float {
    // weight is in Kg, and exercise is in hours
    var waterNeeded: Int = 0 // in milliletres (mL) btw, covert to L later
    
    waterNeeded += weight * 30
    waterNeeded += Int((exercise/60)*750) // reccomended 750mL per hour of exercise
    
    switch env {
    case .cold:
        waterNeeded += 0
    case .warm:
        waterNeeded = Int(1.15 * Float(waterNeeded)) // increase by 15%
    case .hot:
        waterNeeded = Int(1.25 * Float(waterNeeded)) // increase by 25%
    }
    
    return Float(waterNeeded/1000) // convert to Litres
    
}

struct ContentView: View {
    @State private var currentStage: Stage = .choosingWeight
    @State private var weightTextfield = ""
    @State private var selectedEnvironment: Environments = .cold
    @State private var exerciseTextfield = ""
    @State private var targetWater = 0
    
    var body: some View {
        ScrollView {
            VStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(.blue)
                    .frame(width: 90, height: 28)
                
                Capsule()
                    .fill(.blue.opacity(0.6))
                    .frame(width: 105, height: 10)
                
                Path { path in
                    path.move(to: CGPoint(x: 135, y: 0))
                    path.addLine(to: CGPoint(x: 225, y: 0))
                    path.addLine(to: CGPoint(x: 360, y: 165))
                    path.addLine(to: CGPoint(x: 0, y: 165))
                }
                .fill(.blue.opacity(0.15))
                .frame(width: 360, height: 165)
                .clipShape(UnevenRoundedRectangle(bottomLeadingRadius: 16, bottomTrailingRadius: 16))
                
                
                HStack {
                    TextField("Enter your weight (Kg)", text:$weightTextfield)
                        .font(.title2)
                        .keyboardType(.numberPad)
                        .padding(12)
                        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
                    
                    Button("", systemImage: "arrow.turn.down.left"){
                        currentStage = .choosingEnvironment
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                }
                .tint(.blue)
                .padding(20)
                .background(.blue.opacity(0.15), in: RoundedRectangle(cornerRadius: 16))
                
                VStack {
                    Text("Select the weather you're feeling today")
                        .multilineTextAlignment(.center)
                        .font(.title)
                        .padding()
                    
                    HStack {
                        Button("Cool", systemImage: "snowflake") {
                            selectedEnvironment = .cold
                            currentStage = .choosingExercise
                        }
                        Button("Warm", systemImage: "sun.max.fill") {
                            selectedEnvironment = .warm
                            currentStage = .choosingExercise
                        }
                        Button("Hot", systemImage: "flame.fill") {
                            selectedEnvironment = .hot
                            currentStage = .choosingExercise
                        }
                    }
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                }

                .buttonStyle(.bordered)
                .tint(.blue)
                .padding(.horizontal, 47)
                .padding(.vertical, 20)
                .background(.blue.opacity(0.15), in: RoundedRectangle(cornerRadius: 16))
                
                HStack {
                    TextField("Enter daily exercise (mins)", text:$exerciseTextfield)
                        .font(.title3)
                        .keyboardType(.numberPad)
                        .padding(12)
                        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
                    
                    Button("", systemImage: "arrow.turn.down.left"){
                       currentStage = .calculatingTarget
       
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                }
                .tint(.blue)
                .padding(20)
                .background(.blue.opacity(0.15), in: RoundedRectangle(cornerRadius: 16))
                
                Text("        ")
                    .font(.title2.bold())
                    .padding(20)
                    .frame(maxWidth: .infinity)
                    .background(.blue.opacity(0.25), in: RoundedRectangle(cornerRadius: 16))
                
                Button {
                    targetWater = Int(waterAlgorithm(
                        weight: Int(weightTextfield) ?? 0,
                        env: selectedEnvironment,
                        exercise: Int(exerciseTextfield) ?? 0
                    ))
                    
                } label: {
                    Text("ESTIMATE GOAL")
                        .font(.system(size: 38, weight: .bold))
                        .frame(maxWidth: .infinity)
                        .padding(20)
                }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.roundedRectangle(radius: 16))
                .tint(Color.blue.opacity(0.55))
                
            }
            .padding(.horizontal, 20)
            // background
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.blue.opacity(0.15))
        
    }
    
}

#Preview {
    ContentView()
}
