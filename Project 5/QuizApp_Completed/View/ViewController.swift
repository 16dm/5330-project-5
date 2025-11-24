//
//  ViewController.swift
//  LetsGoToTheMountain
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet weak var background: UIImageView!
    @IBOutlet weak var buttonOne: UIButton!
    @IBOutlet weak var buttonTwo: UIButton!
    @IBOutlet weak var scoreLabel: UILabel!   // we'll reuse this as a status label
    
    var quizlogic = QuizLogic()

    override func viewDidLoad() {
        super.viewDidLoad()
        styleButtons()
        updateUI()
    }
    
    private func styleButtons() {
        [buttonOne, buttonTwo].forEach { button in
            button?.layer.cornerRadius = 10
            button?.titleLabel?.numberOfLines = 0
            button?.titleLabel?.textAlignment = .center
        }
    }
    
    @IBAction func answerSubmitted(_ sender: UIButton) {
        // Figure out which choice was tapped
        let choiceNumber = (sender == buttonOne) ? 1 : 2
        
        // Advance the adventure based on the choice
        quizlogic.goToNextStep(choiceNumber: choiceNumber)
        
        // Update UI after a short delay so you see feedback
        Timer.scheduledTimer(timeInterval: 0.15,
                             target: self,
                             selector: #selector(updateUI),
                             userInfo: nil,
                             repeats: false)
    }
    
    @objc func updateUI() {
        // Story text and choices
        questionLabel.text = quizlogic.getCurrentText()
        buttonOne.setTitle(quizlogic.getChoiceOne(), for: .normal)
        buttonTwo.setTitle(quizlogic.getChoiceTwo(), for: .normal)
        
        // Background image (expects images named "1", "2", "3", etc.)
        background.image = UIImage(named: String(quizlogic.getImageName() + 1))
        
        // Reset button backgrounds
        buttonOne.backgroundColor = UIColor.clear
        buttonTwo.backgroundColor = UIColor.clear
        
        // Status / “score” label is now used for adventure status
        if quizlogic.isAtEnding() {
            if quizlogic.didUserSucceed() {
                scoreLabel.text = "You made it safely down!"
            } else {
                scoreLabel.text = "Tough day in the mountains..."
            }
        } else {
            scoreLabel.text = "Let’s go to the mountain"
        }
    }
}

