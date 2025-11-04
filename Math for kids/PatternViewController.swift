//
//  PatternViewController.swift
//  Math for kids
//
//  Created by diana on 03.11.2025.
//

import UIKit

class PatternViewController: UIViewController {

    @IBOutlet weak var cartButton: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()

        
    }
    

   
    @IBAction func backPressed(_ sender: UIButton) {
        dismiss(animated: true, completion: nil)
    }
    
}
