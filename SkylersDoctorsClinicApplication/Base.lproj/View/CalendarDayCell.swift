import UIKit

class CalendarDayCell: UICollectionViewCell {

    private let dayLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        lbl.textAlignment = .center
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()

    private let dotView: UIView = {
        let v = UIView()
        v.layer.cornerRadius = 3
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let circleView: UIView = {
        let v = UIView()
        v.layer.cornerRadius = 16
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(circleView)
        contentView.addSubview(dayLabel)
        contentView.addSubview(dotView)

        NSLayoutConstraint.activate([
            circleView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            circleView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor, constant: -3),
            circleView.widthAnchor.constraint(equalToConstant: 32),
            circleView.heightAnchor.constraint(equalToConstant: 32),

            dayLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            dayLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor, constant: -3),

            dotView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            dotView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -2),
            dotView.widthAnchor.constraint(equalToConstant: 6),
            dotView.heightAnchor.constraint(equalToConstant: 6),
        ])
    }

    required init?(coder: NSCoder) { fatalError() }

    func configure(date: Date?, isSelected: Bool, isToday: Bool, hasAppointment: Bool) {
        guard let date = date else {
            dayLabel.text = ""
            circleView.backgroundColor = .clear
            dotView.backgroundColor = .clear
            return
        }

        let comp = Calendar.current.component(.day, from: date)
        dayLabel.text = "\(comp)"

        let accentColor = UIColor(red: 0.25, green: 0.47, blue: 1.0, alpha: 1)

        if isSelected {
            circleView.backgroundColor = accentColor
            dayLabel.textColor = .white
        } else if isToday {
            circleView.backgroundColor = accentColor.withAlphaComponent(0.15)
            dayLabel.textColor = accentColor
        } else {
            circleView.backgroundColor = .clear
            dayLabel.textColor = .label
        }

        dotView.backgroundColor = hasAppointment ? accentColor : .clear
    }
}

