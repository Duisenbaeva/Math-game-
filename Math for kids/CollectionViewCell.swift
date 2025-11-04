//
//  CollectionViewCell.swift
//  Math for kids
//
//  Created by diana on 30.10.2025.
//

import UIKit

class CollectionViewCell: UICollectionViewCell {
    
    static let identifier: String = "CollectionViewCell"

    @IBOutlet weak var imageView: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    
    func setup(onboardingModel: OnboardingModel){
        imageView.image = UIImage(named: onboardingModel.imageName)
    }
}
