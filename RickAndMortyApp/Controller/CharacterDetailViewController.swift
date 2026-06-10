import UIKit

class CharacterDetailViewController: UIViewController {

    // MARK: - Outlets
    
    @IBOutlet weak var characterImage: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var genderLabel: UILabel!
    @IBOutlet weak var typeLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!

    // MARK: - Variables
    
    var character: CharacterModel?

    // MARK: - Life Cycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupCharacterDetails()
    }

    // MARK: - Setup Details
    
    func setupCharacterDetails() {
        guard let character = character else {
            nameLabel.text = "No Character Data"
            genderLabel.text = "Gender: Not Available"
            typeLabel.text = "Type: Not Available"
            descriptionLabel.text = "Status: Not Available"
            return
        }
        nameLabel.text = character.name
        genderLabel.text = "Gender: \(character.gender)"
        descriptionLabel.text = "Status: \(character.status)"
        if character.type.isEmpty {
            typeLabel.text = "Type: Not Available"
        } else {
            typeLabel.text = "Type: \(character.type)"
        }
        loadImage(imageUrl: character.image)
    }

    // MARK: - Image Loading
    
    func loadImage(imageUrl: String) {
        guard let url = URL(string: imageUrl) else {
            print("Invalid Image URL")
            return
        }
        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            if let error = error {
                print("Image Error: \(error.localizedDescription)")
                return
            }
            guard let data = data else {
                print("No image data found")
                return
            }
            DispatchQueue.main.async {
                self?.characterImage.image = UIImage(data: data)
                self?.characterImage.layer.cornerRadius = 12
                self?.characterImage.clipsToBounds = true
                self?.characterImage.contentMode = .scaleAspectFill
            }
        }.resume()
    }
}
