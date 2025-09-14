//
//  DraftViewModel.swift
//  Fonts
//
//  Created by Mikita on 10.01.25.
//

import UIKit

class DraftModel {
    var id: String
    var image: UIImage?
    var date: String
    
    init(id: String, image: UIImage?, date: String) {
        self.id = id
        self.image = image
        self.date = date
    }
}

class DraftViewModel {
    var data: [DraftModel] {
        return DataManager.shared.getDrafts()
    }
}
