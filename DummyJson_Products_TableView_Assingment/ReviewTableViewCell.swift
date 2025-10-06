//
//  ReviewTableViewCell.swift
//  DummyJson_Products_TableView_Assingment
//
//  Created by Mac on 03/10/25.
//

import UIKit

class ReviewTableViewCell: UITableViewCell {

    @IBOutlet weak var ratingLbl: UILabel!
    @IBOutlet weak var commentLbl: UILabel!
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var emailLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
