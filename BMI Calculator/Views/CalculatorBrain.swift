//
//  CalculatorBrain.swift
//  BMI Calculator
//
//  Created by bishanka k shrestha on 19/04/2024.
//  Copyright © 2024 Angela Yu. All rights reserved.
//

import UIKit

struct CalculatorBrain{
    var bmiValue: BMI?
    
    mutating func calculateBMI(weightChoosen: Float, heightChoosen:Float) {
        let bmiCalc = weightChoosen/(pow(heightChoosen, 2))
        if bmiCalc<18.5{
            bmiValue = BMI(value: bmiCalc, adivce: "Eat more pies", color: .blue)
        }
        else if bmiCalc<24.5{
            bmiValue = BMI(value: bmiCalc, adivce: "Fit as fiddle", color: .green)
        }
        else{
            bmiValue = BMI(value: bmiCalc, adivce: "Eat less pies", color: .red)
        }
    }
    func getValue() -> String {
        return String(format: "%.1f", bmiValue?.value ?? "0.00")
    }
    func getadvice() -> String {
        return bmiValue?.adivce ?? "No advice"
    }
    func getcolor() -> UIColor {
        return bmiValue?.color ?? UIColor.white
    }
}
