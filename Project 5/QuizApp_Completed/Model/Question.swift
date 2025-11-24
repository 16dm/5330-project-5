//
//  Question.swift
//  LetsGoToTheMountain
//

import Foundation

struct Question {
    
    init(_ ques: String,
         _ o_one: String,
         _ o_two: String,
         nextOne: Int,
         nextTwo: Int,
         isEnding: Bool = false,
         isSuccess: Bool = false) {
        
        question = ques
        option_one = o_one
        option_two = o_two
        nextIndexOptionOne = nextOne
        nextIndexOptionTwo = nextTwo
        self.isEnding = isEnding
        self.isSuccess = isSuccess
    }
    
    /// Story text for this step
    var question: String
    
    /// Button 1 text
    var option_one: String
    
    /// Button 2 text
    var option_two: String
    
    /// Index in the array to go to if user taps option_one
    var nextIndexOptionOne: Int
    
    /// Index in the array to go to if user taps option_two
    var nextIndexOptionTwo: Int
    
    /// Is this step an ending?
    var isEnding: Bool
    
    /// If it's an ending, is it a successful one?
    var isSuccess: Bool
}

