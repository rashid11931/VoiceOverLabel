//
//  CustomTableViewCell.swift
//  VoiceOverLabels
//
//  Created by MD RASHID IQUBAL on 03/10/25.
//

import UIKit

class CustomTableViewCell: UITableViewCell {
    
    
    @IBOutlet weak var icon: UIImageView!
    @IBOutlet weak var textLabel1: UILabel!
    @IBOutlet weak var detailTextLabel1: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        print(#function)
        
        icon.isAccessibilityElement = true
        icon.accessibilityHint = "emoji represent of phone dailer"
        
        textLabel1.isAccessibilityElement = true
        textLabel1.accessibilityHint = "Name of the text Label"
        
        detailTextLabel1.isAccessibilityElement = true
        detailTextLabel1.accessibilityHint = "detailed text label"
        
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        print(#function)
    }

    func populate(data: [String]) {
        
        guard data.count > 2 else { return }
        
        self.icon.image = UIImage(systemName: data[0])
        self.textLabel1.text = data[1]
        self.detailTextLabel1.text = data[2]
    }

}
