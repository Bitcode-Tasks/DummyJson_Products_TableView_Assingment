//
//  DetailedViewController.swift
//  DummyJson_Products_TableView_Assingment
//
//  Created by Mac on 30/09/25.
//

import UIKit
import SDWebImage

class DetailedViewController: UIViewController {

    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var categoryLbl: UILabel!
    @IBOutlet weak var priceLbl: UILabel!
    @IBOutlet weak var discountLbl: UILabel!
    @IBOutlet weak var ratingLbl: UILabel!
    @IBOutlet weak var descriptionLbl: UILabel!
    @IBOutlet weak var warrantyInfoLbl: UILabel!
    @IBOutlet weak var shippingInfoLbl: UILabel!
    @IBOutlet weak var stockInfoLbl: UILabel!
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var reviewTableView: UITableView!
    
    var productContainer : Products?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        initiateTable()
        registerCell()
        bindData()
    }
 
    func initiateTable(){
        reviewTableView.dataSource = self
        reviewTableView.delegate = self
    }
    
    func registerCell(){
        let uiNib = UINib(nibName: "ReviewTableViewCell", bundle: nil)
        reviewTableView.register(uiNib, forCellReuseIdentifier: "ReviewTableViewCell")
    }
    
    func bindData(){
        titleLbl.text = self.productContainer!.title
        categoryLbl.text = self.productContainer!.category
        priceLbl.text = "\(self.productContainer!.price)"
        discountLbl.text = "\(self.productContainer!.discountPercentage)"
        ratingLbl.text = "\(self.productContainer!.rating)"
        descriptionLbl.text = self.productContainer!.description
        warrantyInfoLbl.text = self.productContainer!.warrantyInformation
        shippingInfoLbl.text = self.productContainer!.shippingInformation
        stockInfoLbl.text = "\(self.productContainer!.stock)"
        
        let image = productContainer!.image.first!
        let imageURL = URL(string: image)!
        imageView.sd_setImage(with: imageURL, placeholderImage: UIImage(named: "bitcode"))
    }
}

extension DetailedViewController : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return productContainer!.reviews.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = self.reviewTableView.dequeueReusableCell(withIdentifier: "ReviewTableViewCell", for: indexPath) as! ReviewTableViewCell
        
        let reviews = productContainer!.reviews[indexPath.row]
        cell.ratingLbl.text = "\(reviews.rating)"
        cell.commentLbl.text = reviews.comment
        cell.nameLbl.text = reviews.reviewerName
        cell.emailLbl.text = reviews.reviewerEmail
        
        return cell
    }
}

extension DetailedViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 190.0
    }
}
