//
//  QuizLogic.swift
//  LetsGoToTheMountain
//

import Foundation

struct QuizLogic {
    
    // Current step in the adventure
    var questionIndex: Int = 0
    
    // Our adventure steps (at least 3 "layers" deep)
    // 0 -> 1/2 -> 3/4/5 -> 6/7 (endings)
    let question = [
        // 0 – Trailhead (Layer 1)
        Question(
            "You arrive at the trailhead on a clear morning. Ahead of you is a fork in the trail: a shaded forest path to the left and a rocky ridge trail to the right. Where do you go?",
            "Take the forest path",
            "Take the ridge trail",
            nextOne: 1,
            nextTwo: 2
        ),
        
        // 1 – Forest path (Layer 2)
        Question(
            "The forest is quiet and cool. You reach a fast-flowing river with a narrow log acting as a bridge. You also see a longer, well-marked trail that follows the river. What do you do?",
            "Carefully cross the log",
            "Follow the longer marked trail",
            nextOne: 3,
            nextTwo: 4
        ),
        
        // 2 – Ridge trail (Layer 2)
        Question(
            "The ridge is beautiful but exposed. Dark clouds roll in and strong winds pick up. The summit is close, but the wind is getting worse. What do you do?",
            "Push on to the summit",
            "Drop back down into the forest",
            nextOne: 5,
            nextTwo: 1
        ),
        
        // 3 – Log crossing (Layer 3)
        Question(
            "Halfway across the slippery log, you lose your footing and get soaked in the icy water. Shivering, you spot an old cabin a short distance away on the far bank. What next?",
            "Head to the cabin for shelter",
            "Stay by the river and try to warm up",
            nextOne: 6,
            nextTwo: 7
        ),
        
        // 4 – Long marked trail (Layer 3)
        Question(
            "You follow the well-marked trail along the river. After a steady climb, you reach a scenic overlook with a flat, safe campsite and a clear view of the mountains.",
            "Set up camp and enjoy the view",
            "Keep hiking as daylight fades",
            nextOne: 6,
            nextTwo: 7
        ),
        
        // 5 – Summit push on ridge (Layer 3)
        Question(
            "You push toward the summit, but the wind becomes dangerously strong. A gust knocks you off balance and you twist your ankle. You manage to call for help.",
            "Wait for rescue and try again another day",
            "Try to hobble back down alone",
            nextOne: 7,   // rescue comes, but it's not a 'win'
            nextTwo: 7,
            isEnding: true,
            isSuccess: false
        ),
        
        // 6 – Safe ending (Layer 4, SUCCESS)
        Question(
            "You find safe shelter, stay warm, and watch the sunset paint the mountains gold. In the morning, you hike back down feeling refreshed and proud of your choices.",
            "Start the adventure again",
            "Tell your friends about the trip",
            nextOne: 0,
            nextTwo: 0,
            isEnding: true,
            isSuccess: true
        ),
        
        // 7 – Risky ending (Layer 4, UNSUCCESSFUL)
        Question(
            "Cold, tired, and off the main trail, you end up needing help from rescuers who find you late in the night. You’re safe, but it was a scary lesson in mountain safety.",
            "Learn from it and restart",
            "Maybe stick to easier hikes",
            nextOne: 0,
            nextTwo: 0,
            isEnding: true,
            isSuccess: false
        )
    ]
    
    // MARK: - Adventure Navigation
    
    /// Call this when the user taps a choice button.
    /// Pass in the button title (or distinguish which choice they tapped).
    mutating func goToNextStep(withUserChoice choiceText: String) {
        let current = question[questionIndex]
        
        // Determine which choice they made based on the button title
        let choseFirst = (choiceText == current.option_one)
        
        let nextIndex = choseFirst ? current.nextIndexOptionOne : current.nextIndexOptionTwo
        questionIndex = nextIndex
    }
    
    /// Convenience: call this if your buttons are wired as "choice 1" / "choice 2"
    mutating func goToNextStep(choiceNumber: Int) {
        let current = question[questionIndex]
        
        switch choiceNumber {
        case 1:
            questionIndex = current.nextIndexOptionOne
        case 2:
            questionIndex = current.nextIndexOptionTwo
        default:
            break
        }
    }
    
    // MARK: - Helpers for the ViewController
    
    func getCurrentText() -> String {
        return question[questionIndex].question
    }
    
    func getChoiceOne() -> String {
        return question[questionIndex].option_one
    }
    
    func getChoiceTwo() -> String {
        return question[questionIndex].option_two
    }
    
    func isAtEnding() -> Bool {
        return question[questionIndex].isEnding
    }
    
    func didUserSucceed() -> Bool {
        return question[questionIndex].isSuccess
    }
    
    /// You can still use this for images if you have an image named "mountain0", "mountain1", etc.
    func getImageName() -> Int {
        return questionIndex
    }
}

