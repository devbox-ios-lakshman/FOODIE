//
//  HomeVC.swift
//  FOODIE
//
//  Created by Apple on 06/03/26.
//

import UIKit

class HomeVC: UIViewController {
    
    
    @IBOutlet weak var searchView: UIView!
    @IBOutlet weak var searchTF: UITextField!
    @IBOutlet weak var popularItemsCV: UICollectionView!
    @IBOutlet weak var myScrollView: UIScrollView!
    @IBOutlet weak var scrollViewInnerView: UIView!
    @IBOutlet weak var tabBarView: UIView!
    @IBOutlet weak var homeTabView: UIView!
    @IBOutlet weak var chatTabView: UIView!
    @IBOutlet weak var cartTabView: UIView!
    @IBOutlet weak var profileTabView: UIView!
    @IBOutlet weak var bannersCV: UICollectionView!
    @IBOutlet weak var pageControl: UIPageControl!
    @IBOutlet weak var categoryCV: UICollectionView!
    @IBOutlet weak var sectionTitleLabel: UILabel?

    // Passing Var
    var imageName = ""
    var itemName = ""
    var itemPrice = ""
    var rating = ""
    var category = ""
    var descriptions = ""

    // MARK: - Rating
    var ratingArray = ["4", "3", "5", "4", "5", "3", "4", "3", "5", "4", "3", "4"]

    // MARK: - Categories
    var categoriesnamesArray = ["Popular Menu", "Desserts", "Soft Drinks", "IceCreams"]
    var categoryImg = ["Chicken", "chocolate", "cafe - con ", "chocolatechip"]

    // MARK: - Popular Items
    var popularItemsImagesArray = ["Chicken", "longBurger", "roll", "sandwich", "Hamburger", "longBurger", "Cheeseburger", "Chicken", "double-Beef", "FriedChicken", "Hamburger", "longBurger"]
    var popularItemsNamesArray  = ["Burger", "Longburger", "Roll", "Sandwich", "Sandbread", "Longburger", "Cheeseburger", "Friedchicken", "Doublebeef", "Chickenburger", "Hamburger", "Sandwich"]
    var pricesArray             = ["260", "409", "209", "429", "399", "529", "299", "390", "288", "350", "299", "199"]

    // MARK: - Desserts
    var dessertsImagesArray     = ["cheery", "cross_donut", "loveNut", "donuts", "o_donut", "staberry", "box_donut", "chocolate", "blueberry", "icecream", "tridonut", "chocolate"]
    var dessertsItemsNamesArray = ["Cherry", "Crossdonut", "Lovnute", "Donuts", "Odonut", "Staberry", "Boxdonut", "Chocolate", "Blueberry", "Icecream", "Tridonut", "Chocolate"]
    var dessertpricesArray      = ["260", "409", "209", "429", "399", "529", "299", "345", "388", "299", "288", "425"]

    // MARK: - Soft Drinks
    var softDrinkImagesArray    = ["cafe - con ", "cafe'bomb", "latte", "macchaito", "mocha", "ristero", "blueBerr", "Fanta_Orange", "Fanta_Strawberry", "Mango", "raspBerry", "cafe'bomb"]
    var softDrinkNamesArray     = ["Cafe - con", "Cafe bomb", "Latte", "Macchaito", "Mocha", "Risterro", "blueBerr", "Mango", "raspberry", "Fantastraw", "cafecon", "Fantaorange"]
    var softDrinkpricesArray    = ["260", "409", "209", "429", "399", "529", "220", "250", "300", "299", "199", "299"]

    // MARK: - Ice Creams
    var iceCreamsItemsImagesArray = ["chocolate Brownie Sundae", "chocolatechip", "classicvenilla", "minichocolate chip cone", "strawberry chocolate", "strawberry Sundae", "Balsamic", "classicGelato", "Gelato", "Pistachio", "StrawGelato", "Hazelnut"]
    var iceCreamsItemsNamesArray  = ["Chocolate", "chocolatechip", "ClassicVenilla", "MiniChocolate", "Strawberry", "Grace", "Balsamic", "ClassicGelat", "Pistachio", "Gelato", "StrawGelat", "Hazelnut"]
    var iceCreamspricesArray      = ["260", "409", "209", "429", "399", "529", "430", "300", "244", "245", "499", "199"]

    // MARK: - Banners
    var bannerArray = ["foodie_main_banner 1", "burger_clean", "icecream_clean", "softdrinks_clean"]
    var bannerTimer: Timer?

    // MARK: - Currently Selected Category Index
    var selectedCategoryIndex: Int = 0

    // MARK: - Currently Displayed Items (drives popularItemsCV)
    var currentImages: [String]      = []
    var currentNames:  [String]      = []
    var currentPrices: [String]      = []
    var currentCategoryType: String  = ""

    // MARK: - viewDidLoad
    override func viewDidLoad() {
        super.viewDidLoad()
        loadCategory(at: 0)     // Load Popular Items by default
        setupUI()
        setupCollectionViews()
        setupBanner()
    }

    // MARK: - Load Category into popularItemsCV
    func loadCategory(at index: Int) {
        selectedCategoryIndex = index

        switch index {
        case 0:
            currentImages        = popularItemsImagesArray
            currentNames         = popularItemsNamesArray
            currentPrices        = pricesArray
            currentCategoryType  = "Popular Item"
        case 1:
            currentImages        = dessertsImagesArray
            currentNames         = dessertsItemsNamesArray
            currentPrices        = dessertpricesArray
            currentCategoryType  = "Desserts"
        case 2:
            currentImages        = softDrinkImagesArray
            currentNames         = softDrinkNamesArray
            currentPrices        = softDrinkpricesArray
            currentCategoryType  = "Soft Drink"
        case 3:
            currentImages        = iceCreamsItemsImagesArray
            currentNames         = iceCreamsItemsNamesArray
            currentPrices        = iceCreamspricesArray
            currentCategoryType  = "Ice Cream"
        default:
            break
        }

        sectionTitleLabel?.text = categoriesnamesArray[index]

        // Reload both CVs — category highlights update + items refresh
        categoryCV.reloadData()
        popularItemsCV.reloadData()

    }

    // MARK: - UI Setup
    func setupUI() {
        tabBarView.layer.cornerRadius = 20

        searchView.layer.cornerRadius  = 8
        searchView.layer.shadowColor   = UIColor.black.cgColor
        searchView.layer.shadowOffset  = CGSize(width: 0, height: 2)
        searchView.layer.shadowOpacity = 0.4
        searchView.layer.shadowRadius  = 4
        searchView.layer.masksToBounds = false
    }

    // MARK: - CollectionView Setup
    func setupCollectionViews() {

        // Category CV
        if let layout = categoryCV.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection         = .horizontal
            layout.minimumLineSpacing      = 10
            layout.minimumInteritemSpacing = 10
            layout.sectionInset            = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
            layout.estimatedItemSize       = .zero
        }
        categoryCV.delegate   = self
        categoryCV.dataSource = self
        categoryCV.showsHorizontalScrollIndicator = false
        categoryCV.register(UINib(nibName: "categoryCVCell", bundle: nil),
                            forCellWithReuseIdentifier: "categoryCVCell")

        // Popular Items CV
        if let layout = popularItemsCV.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection         = .horizontal
            layout.minimumLineSpacing      = 10
            layout.minimumInteritemSpacing = 10
            layout.sectionInset            = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
            layout.estimatedItemSize       = .zero
        }
        popularItemsCV.delegate   = self
        popularItemsCV.dataSource = self
        popularItemsCV.register(UINib(nibName: "poperItemsCVCell", bundle: nil),
                                forCellWithReuseIdentifier: "poperItemsCVCell")
    }

    // MARK: - Banner Setup
    func setupBanner() {
        
        if let layout = bannersCV.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection         = .horizontal
            layout.minimumLineSpacing      = 0
            layout.minimumInteritemSpacing = 0
            layout.sectionInset            = .zero
            layout.itemSize = CGSize(width: bannersCV.frame.width,
                                     height: bannersCV.frame.height)
        }
        bannersCV.isPagingEnabled    = true
        bannersCV.delegate           = self
        bannersCV.dataSource         = self
        bannersCV.layer.cornerRadius = 12
        bannersCV.register(UICollectionViewCell.self,
                           forCellWithReuseIdentifier: "bannerCell")

        pageControl.numberOfPages                 = bannerArray.count
        pageControl.currentPage                   = 0
        pageControl.currentPageIndicatorTintColor = .systemPink
        pageControl.pageIndicatorTintColor        = .lightGray

        startBannerTimer()
    }


    // MARK: - Banner Timer
    func startBannerTimer() {
        bannerTimer = Timer.scheduledTimer(timeInterval: 2.0,target: self,selector: #selector(scrollBanner),userInfo: nil,repeats: true)
    }

    @objc func scrollBanner() {
        guard !bannerArray.isEmpty else {
            return
        }
        let next = (pageControl.currentPage + 1) % bannerArray.count
        bannersCV.scrollToItem(at: IndexPath(item: next, section: 0),
                               at: .centeredHorizontally, animated: true)
        pageControl.currentPage = next
    }

    // MARK: - Navigate to Full Menu
    func navigateToMenuVC(with title: String, imagesArray: [String],namesArray: [String], pricesArray: [String], category:String) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        guard let menuVC = storyboard.instantiateViewController(withIdentifier: "MenuVC") as? MenuVC else { return }
        menuVC.menuTitle    = title
        menuVC.imagesArray  = imagesArray
        menuVC.namesArray   = namesArray
        menuVC.pricesArray  = pricesArray
        menuVC.ratingArray  = ratingArray
        menuVC.categoryType = category
        navigationController?.pushViewController(menuVC, animated: true)
    }

    // MARK: - IBActions
    @IBAction func notificationsBtn_Tapped(_ sender: Any) {
        let obj = storyboard?.instantiateViewController(withIdentifier: "NotificationsVC") as! NotificationsVC
        navigationController?.pushViewController(obj, animated: true)
    }

    @IBAction func popularMoreBtn_Tapped(_ sender: Any) {
        // View More → shows currently selected category full list
        navigateToMenuVC(with: categoriesnamesArray[selectedCategoryIndex],
                         imagesArray: currentImages,
                         namesArray:  currentNames,
                         pricesArray: currentPrices,
                         category:    currentCategoryType)
    }

    @IBAction func homeTabBtn_Tapped(_ sender: Any) {
        
    }

    @IBAction func profileTabBtn_Tapped(_ sender: Any) {
        let obj = storyboard?.instantiateViewController(withIdentifier: "ProfileVC") as! ProfileVC
        navigationController?.pushViewController(obj, animated: true)
    }

    @IBAction func cartTabBtn_Tapped(_ sender: Any) {
        
    }
    @IBAction func chatTabBtn_Tapped(_ sender: Any) {}
}

// MARK: - UICollectionView Delegate & DataSource
extension HomeVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    // MARK: Number of Items
    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        if collectionView == bannersCV {
            return bannerArray.count
        }
        if collectionView == categoryCV  {
            return categoriesnamesArray.count
        }
        if collectionView == popularItemsCV {
            return currentImages.count
        }
        return 0
    }

    // MARK: Cell For Item
    func collectionView(_ collectionView: UICollectionView,cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        //BannerCell
        if collectionView == bannersCV {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "bannerCell", for: indexPath)
            cell.contentView.subviews.forEach { $0.removeFromSuperview() }
            let imageView = UIImageView(frame: cell.contentView.bounds)
            imageView.image         = UIImage(named: bannerArray[indexPath.row])
            imageView.contentMode   = .scaleAspectFill
            imageView.clipsToBounds = true
            cell.contentView.addSubview(imageView)
            return cell
        }

        //CategoryChipCell
        if collectionView == categoryCV {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "categoryCVCell",
                                                          for: indexPath) as! categoryCVCell
            // Set name and image from your arrays
            cell.itemName.text = categoriesnamesArray[indexPath.row]
            cell.itemImg.image = UIImage(named: categoryImg[indexPath.row])

            // Highlight selected chip
            let isSelected = (indexPath.row == selectedCategoryIndex)
            cell.mainView.backgroundColor    = isSelected ? UIColor.systemPink : UIColor(red: 1, green: 0.96, blue: 0.94, alpha: 1)
            cell.itemName.textColor          = isSelected ? .white : .darkGray
            cell.mainView.layer.cornerRadius = 20
            cell.mainView.clipsToBounds      = true

            return cell
        }

        //Popular Items Cell (reflects current category)
        if collectionView == popularItemsCV {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "poperItemsCVCell",
            for: indexPath) as! poperItemsCVCell
            
            cell.itemImg.image           = UIImage(named: currentImages[indexPath.row])
            cell.itemNameLbl.text        = currentNames[indexPath.row]
            cell.itemPriceLbl.text       = "₹\(currentPrices[indexPath.row])"
            cell.itemAddingView.isHidden = true
            cell.ratingLbl.text          = indexPath.row < ratingArray.count ? ratingArray[indexPath.row] : "4"
            
            return cell
        }

        return UICollectionViewCell()
    }

    // MARK: Cell Size
//    func collectionView(_ collectionView: UICollectionView,
//                        layout collectionViewLayout: UICollectionViewLayout,
//                        sizeForItemAt indexPath: IndexPath) -> CGSize {
//        if collectionView == bannersCV {
//            return CGSize(width: collectionView.frame.width, height: collectionView.frame.height)
//        }
//        if collectionView == categoryCV {
//            return CGSize(width: 120, height: 38)
//        }
//        if collectionView == popularItemsCV {
//            return CGSize(width: 170, height: 200)
//        }
//        return CGSize(width: 170, height: 200)
//    }
    // MARK: Cell Size
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {

        if collectionView == bannersCV {
            return CGSize(width: collectionView.frame.width, height: collectionView.frame.height)
        }
        
        if collectionView == categoryCV {
            let name      = categoriesnamesArray[indexPath.row]
            let font      = UIFont.systemFont(ofSize: 13, weight: .semibold)
            let textWidth = (name as NSString).size(withAttributes: [.font: font]).width
            let cellWidth = 28 + 10 + textWidth + 40  // 28(icon) + 10(gap) + text + 40(padding)
            return CGSize(width: cellWidth, height: 50)
        }

        if collectionView == popularItemsCV {
            return CGSize(width: 170, height: 200)
        }

        return CGSize(width: 170, height: 200)
    }

    // MARK: Did Select
    func collectionView(_ collectionView: UICollectionView,
                        didSelectItemAt indexPath: IndexPath) {

        // ── Category chip tapped → switch items in popularItemsCV ──
        if collectionView == categoryCV {
            guard indexPath.row != selectedCategoryIndex else { return }
            loadCategory(at: indexPath.row)
            return
        }

        // ── Popular item tapped → go to Item Details ──
        if collectionView == popularItemsCV {
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            guard let detailsVC = storyboard.instantiateViewController(
                withIdentifier: "ItemsDetailsVC") as? ItemsDetailsVC else { return }

            detailsVC.itemImageName = currentImages[indexPath.row]
            detailsVC.itemName      = currentNames[indexPath.row]
            detailsVC.itemPrice     = currentPrices[indexPath.row]
            detailsVC.itemRating    = indexPath.row < ratingArray.count ? ratingArray[indexPath.row] : "4"
            detailsVC.itemCategory  = currentCategoryType

            switch currentCategoryType {
            case "Popular Item":
                detailsVC.itemdescription = """
                    This is one of our most popular items. Crafted with fresh ingredients. Perfectly cooked to bring out flavor.
                    Loved by foodies worldwide. A must-try in our menu. Crispy outside, juicy inside. Served hot and fresh. Great for lunch or dinner. Balanced taste with spices.
                    """
            case "Desserts":
                detailsVC.itemdescription = """
                    Sweet and delightful dessert. Made with love and care. Rich in flavor and texture. Perfect dessert after meal.
                    A treat for your sweet tooth. Freshly baked and served. Smooth and creamy taste. Popular among kids and adults. Crafted with premium ingredients.
                    """
            case "Soft Drink":
                detailsVC.itemdescription = """
                    Refreshing soft drink served chilled. Perfect companion for meals. Boosts energy instantly. Loved by youngsters.
                    Crafted with authentic flavors. Smooth and satisfying taste. Great for summer days. Affordable and premium quality. Highly rated by customers.
                    """
            case "Ice Cream":
                detailsVC.itemdescription = """
                    Creamy and delightful ice cream. Made with fresh milk. Rich and smooth texture. Perfect dessert for summer.
                    Loved by kids and adults. Crafted with premium flavors. Sweet and refreshing taste. Served chilled and delightful. Affordable yet premium quality.
                    """
            default:
                detailsVC.itemdescription = "Delicious item crafted with love and fresh ingredients."
            }

            FoodieRippleLoader.shared.showAndNavigate(from: self, to: detailsVC)
        }
    }
}
