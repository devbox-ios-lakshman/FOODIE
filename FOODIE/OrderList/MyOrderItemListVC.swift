//
//  MyOrderItemListVC.swift
//  FOODIE
//
//  Created by Apple on 09/03/26.
//

import UIKit

class MyOrderItemListVC: UIViewController {
    
    @IBOutlet weak var orderListTableView: UITableView!
    @IBOutlet weak var totalAmountLbl: UILabel!
    @IBOutlet weak var placeOrderBtn: UIButton!
    
    // Property to receive selected items from MenuVC
       var selectedItems: [OrderItem] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()

        self.placeOrderBtn.layer.cornerRadius = 10

        self.orderListTableView.delegate = self
        self.orderListTableView.dataSource = self
        self.orderListTableView.separatorStyle = .none
        
        self.orderListTableView.showsVerticalScrollIndicator = false
        self.orderListTableView.showsHorizontalScrollIndicator = false
        
        orderListTableView.register(UINib(nibName: "OrderDetailsListCell", bundle: nil), forCellReuseIdentifier: "OrderDetailsListCell")
        
    }

    @IBAction func backBtn_Tapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }

    @IBAction func placeOrderBtn_Tapped(_ sender: Any) {
        
    }
    
    
}

extension MyOrderItemListVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return selectedItems.count
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "OrderDetailsListCell",for: indexPath) as! OrderDetailsListCell
        
        let item = selectedItems[indexPath.row]
        
            cell.itemImg.image = UIImage(named: item.image)
            cell.itemNameLbl.text = item.name
            cell.itemCountLbl.text = "\(item.quantity)"
            cell.itemPriceLbl.text = "₹\(item.price)"
              
              return cell
    }
    
    
}
