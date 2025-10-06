//
//  Product.swift
//  DummyJson_Products_TableView_Assingment
//
//  Created by Mac on 30/09/25.
//

struct Meta {
    var createdAt : String
    var updatedAt : String
    var barcode : String
    var qrCode : String
}

struct Review{
    var rating : Int
    var comment : String
    var date : String
    var reviewerName : String
    var reviewerEmail : String
}

struct Dimensions{
    var width : Double
    var height : Double
    var depth : Double
}

struct Products{
    var id : Int
    var title : String
    var description : String
    var category : String
    var price : Double
    var discountPercentage : Double
    var rating : Double
    var stock : Int
    var tags : [String]
    var brand : String
    var sku : String
    var weight : Double
    var dimensions : Dimensions
    var warrantyInformation : String
    var shippingInformation : String
    var availabilityStatus : String
    var reviews : [Review]
    var returnPolicy : String
    var minimumOrderQuantity : Int
    var meta : Meta
    var image : [String]
    var thumbnail : String
}

struct APIResponse{
    var products : [Products]
    var total : Int
    var skip : Int
    var limit : Int
}
