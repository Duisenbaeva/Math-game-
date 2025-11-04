//
//  CountViewController.swift
//  Math for kids
//
//  Created by diana on 30.10.2025.
//

import UIKit

class CountViewController: UIViewController {
    
    
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var oneButton: UIButton!
    @IBOutlet weak var twoButton: UIButton!
    @IBOutlet weak var threeButton: UIButton!
    @IBOutlet weak var fourButton: UIButton!
    
    
    var correctAnswers = 0
    
    let bearImages = [
        ("35464", 1),
        ("38827", 2),
        ("40996", 3),
        ("vvr5_2p2m_191023", 4)
    ]
    
    override func viewDidLoad() {
           super.viewDidLoad()
           showRandomImage()
       }
       
       func showRandomImage() {
           let randomIndex = Int.random(in: 0..<bearImages.count)
           let selectedImage = bearImages[randomIndex]
           imageView.image = UIImage(named: selectedImage.0)
           correctAnswers  = selectedImage.1
       }
       
       func checkAnswer(_ number: Int) {
           if number == correctAnswers {
               
               DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                   self.showRandomImage()
               }
           } else {
               let alert = UIAlertController(title: "Oops!", message: "Try again", preferredStyle: .alert)
               alert.addAction(UIAlertAction(title: "OK", style: .default))
               self.present(alert, animated: true)
           }
       }
    
    
    @IBAction func onePressed(_ sender: UIButton) {
        checkAnswer(2)
    }
    
    @IBAction func twoPressed(_ sender: UIButton) {
        checkAnswer(1)
    }
    
    @IBAction func threePressed(_ sender: UIButton) {
        checkAnswer(4)
    }
    
    @IBAction func fourPressed(_ sender: UIButton) {
        checkAnswer(3)
    }
    
    
    @IBAction func backPressed(_ sender: UIButton) {
        dismiss(animated: true, completion: nil)
    }
}

