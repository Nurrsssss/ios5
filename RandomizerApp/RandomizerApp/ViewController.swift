import UIKit

struct Item {
    let title: String
    let imageName: String
    let description: String? // optional bonus
    // Add more attributes if you like (origin, year, rating...)
}

class ViewController: UIViewController {
    
    // MARK: - IBOutlets
    @IBOutlet weak var itemImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel! // connect only if you added one
    
    @IBOutlet weak var randomizeButton: UIButton!
    
    // MARK: - Data
    private let items: [Item] = [
        Item(title: "Rose", imageName: "rose", description: "Classic garden flower, often red and fragrant."),
        Item(title: "Tulip", imageName: "tulip", description: "Spring-blooming bulbs with bright cup-shaped flowers."),
        Item(title: "Sunflower", imageName: "sunflower", description: "Tall, cheerful flowers that track the sun."),
        Item(title: "Lily", imageName: "lily", description: "Elegantly shaped blooms, often fragrant."),
        Item(title: "Orchid", imageName: "orchid", description: "Exotic and delicate — many varieties."),
        Item(title: "Daisy", imageName: "daisy", description: "Simple, friendly petals around a sunny center."),
        Item(title: "Peony", imageName: "peony", description: "Large, lush petals and gorgeous texture."),
        Item(title: "Lavender", imageName: "lavender", description: "Calming purple spikes with a soothing scent."),
        Item(title: "Marigold", imageName: "marigold", description: "Bold orange flowers often used in decorations."),
        Item(title: "Iris", imageName: "iris", description: "Striking shapes and vibrant color varieties.")
    ]
    
    private var lastIndex: Int?
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        styleUI()
        showInitialItem()
    }
    
    // MARK: - UI
    private func styleUI() {
        // Image view styling
        itemImageView.contentMode = .scaleAspectFit
        itemImageView.clipsToBounds = true
        itemImageView.layer.cornerRadius = 12
        
        // Button styling
        randomizeButton.layer.cornerRadius = 12
        randomizeButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        randomizeButton.layer.shadowColor = UIColor.black.cgColor
        randomizeButton.layer.shadowOpacity = 0.12
        randomizeButton.layer.shadowOffset = CGSize(width: 0, height: 2)
        randomizeButton.layer.shadowRadius = 4
        
        // Labels
        titleLabel.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        titleLabel.textAlignment = .center
        descriptionLabel?.font = UIFont.systemFont(ofSize: 15)
        descriptionLabel?.textAlignment = .center
        descriptionLabel?.numberOfLines = 0
    }
    
    private func showInitialItem() {
        // Show a random initial item (or first item)
        if let first = items.first {
            updateUI(with: first)
            lastIndex = 0
        }
    }
    
    private func updateUI(with item: Item) {
        titleLabel.text = item.title
        itemImageView.image = UIImage(named: item.imageName)
        if let descLabel = descriptionLabel {
            descLabel.text = item.description
        }
    }
    
    // MARK: - Actions
    
        @IBAction func randomizeTapped_senderUIButton(_ sender: UIButton) {
        guard !items.isEmpty else { return }
        
        var newIndex: Int
        repeat {
            newIndex = Int.random(in: 0..<items.count)
        } while items.count > 1 && newIndex == lastIndex
        
        let chosen = items[newIndex]
        lastIndex = newIndex
        
        // animate transition
        UIView.transition(with: itemImageView, duration: 0.45, options: .transitionCrossDissolve, animations: {
            self.itemImageView.image = UIImage(named: chosen.imageName)
        }, completion: nil)
        
        // animate label change
        UIView.transition(with: titleLabel, duration: 0.35, options: .transitionCrossDissolve, animations: {
            self.titleLabel.text = chosen.title
        }, completion: nil)
        
        if let descLabel = descriptionLabel {
            UIView.transition(with: descLabel, duration: 0.35, options: .transitionCrossDissolve, animations: {
                descLabel.text = chosen.description
            }, completion: nil)
        }
    }
}
