//
//  ViewController.swift
//  Math for kids
//
//  Created by diana on 30.10.2025.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var countButton: UIButton!
    @IBOutlet weak var matchButton: UIButton!
    @IBOutlet weak var patternButton: UIButton!
    @IBOutlet weak var settingsButton: UIButton!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    @IBAction func countPressed(_ sender: UIButton) {
        openNextScreen(identifier: "CountViewController")
        
        
    }
    
    
    @IBAction func matchPressed(_ sender: UIButton) {
        openNextScreen(identifier: "MatchViewController")
        
    }
    
    @IBAction func patternPressed(_ sender: UIButton) {
        openNextScreen(identifier: "PatternViewController")
    }
    
    @IBAction func settingsPressed(_ sender: UIButton) {
        openNextScreen(identifier: "SettingsViewController")
    }
    
    func openNextScreen(identifier: String) {
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let nextVC = storyboard.instantiateViewController(withIdentifier: identifier)
        nextVC.modalTransitionStyle = .crossDissolve
        nextVC.modalPresentationStyle = .fullScreen
        present(nextVC, animated:  true)
    }
}
