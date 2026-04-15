//
//  UIImageView+Alamofire.swift
//  facettes
//
//  Created by Vitaliy on 03.12.2024.
//

import UIKit
import AlamofireImage

extension UIImageView {
    func afSetSmallImage(url: URL, size: CGSize, imageTransition: UIImageView.ImageTransition) {
        
        let filter = AspectScaledToFillSizeFilter(size: size)
        af.setImage(withURL: url,
                    cacheKey: url.absoluteString + "small",
                    filter: filter,
                    imageTransition: imageTransition)
    }
    
    class func getSmallFromCache(url: URL) -> UIImage? {
        UIImageView.af.sharedImageDownloader.imageCache?.image(withIdentifier: url.absoluteString + "small")
    }
    
    class func downloadSmallToCache(url: URL, size: CGSize) -> RequestReceipt? {
        guard getSmallFromCache(url: url) == nil else { return nil }
        
        let filter = AspectScaledToFillSizeFilter(size: size)
        return UIImageView.af.sharedImageDownloader
            .download(URLRequest(url: url),
                      cacheKey: url.absoluteString + "small",
                      filter: filter)
    }
}
