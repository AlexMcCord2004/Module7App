import UIKit

final class CoffeeDetailViewController: UIViewController {

    var spot: CoffeeSpot?

    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var locationLabel: UILabel!
    @IBOutlet private weak var hoursLabel: UILabel!
    @IBOutlet private weak var noteLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Details"
        configureUI()
    }

    private func configureUI() {
        guard let spot else { return }

        nameLabel.text = spot.name
        locationLabel.text = "Location: \(spot.location)"
        hoursLabel.text = "Hours: \(spot.hours)"
        noteLabel.text = spot.note

        noteLabel.numberOfLines = 0
        nameLabel.numberOfLines = 0
    }
}
