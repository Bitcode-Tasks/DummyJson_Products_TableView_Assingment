//
//  ViewController.swift
//  DummyJson_Products_TableView_Assingment
//
//  Created by Mac on 30/09/25.
//

import UIKit
import SDWebImage

class ViewController: UIViewController {

    @IBOutlet weak var productTableView: UITableView!
    var url : URL?
    var urlRequest : URLRequest?
    var urlSession : URLSession?
    
    var products : [Products] = []
    var reviewArr : [Review] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        initiateTable()
        registerCell()
        jsonSerialization()
    }
    
    func initiateTable(){
        productTableView.dataSource = self
        productTableView.delegate = self
    }
    
    func registerCell(){
        let uiNib = UINib(nibName: "ProductTableViewCell", bundle: nil)
        productTableView.register(uiNib, forCellReuseIdentifier: "ProductTableViewCell")
    }
    
    func jsonSerialization(){
        url = URL(string: Constant.apiUrl)
        
        urlRequest = URLRequest(url: url!)
        urlRequest?.httpMethod = "GET"
        
        urlSession = URLSession(configuration: .default)
        let dataTask = urlSession?.dataTask(with: urlRequest!) { data, res, err in
            print(data!)
            print(res!)
            print(err as Any)
            
            let apiResponse = try! JSONSerialization.jsonObject(with: data!) as! [String : Any]
            
            let productResponce = apiResponse["products"] as! [[String : Any]]
            for eachProduct in productResponce{
                let productId = eachProduct["id"] as! Int
                let productTitle = eachProduct["title"] as! String
                let productDescription = eachProduct["description"] as! String
                let productCategory = eachProduct["category"] as! String
                let productPrice = eachProduct["price"] as! Double
                let productDiscount = eachProduct["discountPercentage"] as! Double
                let productRating = eachProduct["rating"] as! Double
                let productStock = eachProduct["stock"] as! Int
                let productTag = eachProduct["tags"] as! [String]
                let productBrand = eachProduct["brand"] as? String ?? ""
                let productSku = eachProduct["sku"] as! String
                let productWeight = eachProduct["weight"] as! Double
               
                let productDimension = eachProduct["dimensions"] as! [String : Any]
                    let productWidth = productDimension["width"] as! Double
                    let productHeight = productDimension["height"] as! Double
                    let productDepth = productDimension["depth"] as! Double
               
                let productWarranty = eachProduct["warrantyInformation"] as! String
                let productShipping = eachProduct["shippingInformation"] as! String
                let productAvailability = eachProduct["availabilityStatus"] as! String
               
                let productReview = eachProduct["reviews"] as! [[String : Any]]
                for eachReview in productReview{
                    let reviewRating = eachReview["rating"] as! Int
                    let reviewComment = eachReview["comment"]as! String
                    let reviewDate = eachReview["date"] as! String
                    let reviewsName = eachReview["reviewerName"] as! String
                    let reviewEmail = eachReview["reviewerEmail"] as! String
                
                    let reviewObj = Review(rating: reviewRating,
                                           comment: reviewComment,
                                           date: reviewDate,
                                           reviewerName: reviewsName,
                                           reviewerEmail: reviewEmail)
                    
                    self.reviewArr.append(reviewObj)
                }
                
                let productPolicy = eachProduct["returnPolicy"] as! String
                let productMinimumOrder = eachProduct["minimumOrderQuantity"] as! Int
                
                let productMeta = eachProduct["meta"] as! [String : Any]
                    let productCreated = productMeta["createdAt"] as! String
                    let productUpdated = productMeta["updatedAt"] as! String
                    let productBarcode = productMeta["barcode"] as! String
                    let productQrcode = productMeta["qrCode"] as! String
               
                let productImage = eachProduct["images"] as! [String]
                let productThumbnail = eachProduct["thumbnail"] as! String
            
                var apiTotal = apiResponse["total"] as! Int
                var apiSkip = apiResponse["skip"] as! Int
                var apiLimit = apiResponse["limit"] as! Int
                
                let dimensionObj = Dimensions(width: productWidth, height: productHeight, depth: productDepth)
                
                let metaObj = Meta(createdAt: productCreated, updatedAt: productUpdated, barcode: productBarcode, qrCode: productQrcode)
                
                let productArr = Products(id: productId,
                                   title: productTitle,
                                   description: productDescription,
                                   category: productCategory,
                                   price: productPrice,
                                   discountPercentage: productDiscount,
                                   rating: productRating,
                                   stock: productStock,
                                   tags: productTag,
                                   brand: productBrand,
                                   sku: productSku,
                                   weight: productWeight,
                                   dimensions: dimensionObj,
                                   warrantyInformation: productWarranty,
                                   shippingInformation: productShipping,
                                   availabilityStatus: productAvailability,
                                   reviews: self.reviewArr,
                                   returnPolicy: productPolicy,
                                   minimumOrderQuantity: productMinimumOrder,
                                   meta: metaObj,
                                   image: productImage,
                                   thumbnail: productThumbnail)
                
                self.products.append(productArr)
                
                print(self.products)
            }
            DispatchQueue.main.async {
                self.productTableView.reloadData()
            }
        }
    dataTask?.resume()
    }
}

extension ViewController : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.products.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = productTableView.dequeueReusableCell(withIdentifier: "ProductTableViewCell", for: indexPath) as! ProductTableViewCell
        
        cell.productIdLbl.text = "\(self.products[indexPath.row].id)"
        cell.productCategoryLbl.text = self.products[indexPath.row].category
        cell.productTitleLbl.text = self.products[indexPath.row].title
        cell.priceLbl.text = "\(self.products[indexPath.row].price)"
        cell.discountLbl.text = "\(self.products[indexPath.row].discountPercentage)%"
        
        let thumbnailImg = URL(string: self.products[indexPath.row].thumbnail)
        cell.thumbnailImgView.sd_setImage(with: thumbnailImg, placeholderImage: UIImage(named: "bitcode"))
        
        cell.moreDetailed = {
            let sv = self.storyboard?.instantiateViewController(identifier: "DetailedViewController") as! DetailedViewController
            
            sv.productContainer = self.products[indexPath.row]
            
            self.navigationController?.pushViewController(sv, animated: true)
        }
        
        return cell
    }
}

extension ViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 225.0
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let detailVC = self.storyboard?.instantiateViewController(withIdentifier: "DetailedViewController") as! DetailedViewController
        detailVC.productContainer = self.products[indexPath.row]
                self.navigationController?.pushViewController(detailVC, animated: true)
    }
}
