//
//  JokeViewController.swift
//  ikid
//
//  Created by Joseph Tran on 2/5/26.
//

import UIKit

struct Joke {
    let question: String
    let punchline: String
}

final class JokeViewController: UIViewController {

    @IBOutlet weak var jokeLabel: UILabel!

    private var jokes: [Joke] = []
    private var jokeIndex = 0
    private var showingQuestion = true

    override func viewDidLoad() {
        super.viewDidLoad()
        loadJokesForThisTab()
        jokeLabel.text = jokes.first?.question
    }

    private func loadJokesForThisTab() {
        let title = tabBarItem.title ?? ""

        switch title {
        case "Good":
            jokes = [
                Joke(question: "Why did the scarecrow win an award?",
                     punchline: "Because he was outstanding in his field."),
                Joke(question: "Why don’t scientists trust atoms?",
                     punchline: "Because they make up everything.")
            ]

        case "Pun":
            jokes = [
                Joke(question: "I used to be addicted to soap.",
                     punchline: "But I’m clean now."),
                Joke(question: "I’m reading a book about anti-gravity.",
                     punchline: "It’s impossible to put down.")
            ]

        case "Dad":
            jokes = [
                Joke(question: "I ordered a chicken and an egg online.",
                     punchline: "I’ll let you know."),
                Joke(question: "Why can't you hear a pterodactyl go to the bathroom?",
                     punchline: "Because the P is silent.")
            ]

        default:
            jokes = [Joke(question: "No jokes found", punchline: "Oops")]
        }
    }

    // MARK: - Button
    @IBAction func nextTapped(_ sender: UIButton) {

        if showingQuestion {
            showingQuestion = false
            flip(to: jokes[jokeIndex].punchline)
        } else {
            showingQuestion = true
            jokeIndex = (jokeIndex + 1) % jokes.count
            flip(to: jokes[jokeIndex].question)
        }
    }

    // MARK: - Flip animation
    private func flip(to text: String) {
        UIView.transition(with: jokeLabel,
                          duration: 0.5,
                          options: .transitionFlipFromRight,
                          animations: {
            self.jokeLabel.text = text
        })
    }
}
