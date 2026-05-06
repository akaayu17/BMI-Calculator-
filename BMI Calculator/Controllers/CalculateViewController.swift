//
//  ViewController.swift
//  BMI Calculator
//
//

import UIKit

class CalculateViewController: UIViewController {
    var calculatorBrain = CalculatorBrain()
    
    @IBOutlet weak var heightSlider: UISlider!
    
    @IBOutlet weak var weightSlider: UISlider!
    @IBOutlet weak var weightLabel: UILabel!
    @IBOutlet weak var heightLabel: UILabel!
    @IBAction func heightSlider(_ sender: UISlider) {
        let heightValue = sender.value
        let heightString = String(format: "%.2f",heightValue)
        heightLabel.text = " \(heightString) m"
    }
    
    @IBAction func weightSlider(_ sender: UISlider) {
        let weightValue = sender.value
        let weightString = String(format: "%.0f",weightValue)
        weightLabel.text = " \(weightString) kg"
    }
     
    
    @IBAction func calculatePressed(_ sender: UIButton) {
        let heightChoosen = heightSlider.value
        let weightChoosen = weightSlider.value
        calculatorBrain.calculateBMI(weightChoosen: weightChoosen, heightChoosen: heightChoosen)
        
        self.performSegue(withIdentifier: "goToResult", sender: self)
        
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToResult" {
            let destinationVC = segue.destination as! ResultViewController
            destinationVC.bmiValueFinal = calculatorBrain.getValue()
            destinationVC.advicetext = calculatorBrain.getadvice()
            destinationVC.color = calculatorBrain.getcolor()
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

