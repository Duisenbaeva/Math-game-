//
//  MatchViewController.swift
//  Math for kids
//
//  Created by diana on 31.10.2025.
//

import UIKit

class MatchViewController: UIViewController {
    
    @IBOutlet weak var triangleButton: UIButton!
    @IBOutlet weak var circleButton: UIButton!
    @IBOutlet weak var startButton: UIButton!
    @IBOutlet weak var rectangleButton: UIButton!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        addPanGesture(to: triangleButton)
        addPanGesture(to: circleButton)
        addPanGesture(to: startButton)
        addPanGesture(to: rectangleButton)

    
    }
    
    func addPanGesture(to button: UIButton){
        let pan = UIPanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
        button.addGestureRecognizer(pan)
    }
    
    @objc func handlePan (_ gesture: UIPanGestureRecognizer) {
        
        guard let button =  gesture.view else {return}
        let translation = gesture.translation(in: view)
        button.center = CGPoint(x: button.center.x + translation.x, y: button.center.y + translation.y)
        gesture.setTranslation(.zero, in: view)
    }

    @IBAction func backPressed(_ sender: UIButton) {
        dismiss(animated: true, completion: nil)
    }
}
