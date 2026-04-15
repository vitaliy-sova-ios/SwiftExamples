//
//  HintView.swift
//  facettes
//
//  Created by Vitaliy on 24.07.2024.
//

import UIKit

class HintView: UIView {

    private let mainStackView = configureObject(UIStackView()) { object in
        object.axis = .horizontal
        object.alignment = .center
        object.distribution = .equalSpacing
        object.spacing = 13
    }
    
    private let iconStackView = configureObject(UIStackView()) { object in
        object.axis = .horizontal
        object.alignment = .center
        object.spacing = 13
    }
    
    private let label = configureObject(UILabel()) { object in
        object.font = .futura(size: 17, weight: .regular)
        object.textColor = .white
        object.numberOfLines = 0
    }
    
    private let icon = configureObject(UIImageView()) { object in
        object.isHidden = true
        object.snp.makeConstraints { make in
            make.width.height.equalTo(15)
        }
    }
    
    private let button = configureObject(UIButton()) { object in
        object.isHidden = true
        object.snp.makeConstraints { make in
            make.height.equalTo(44)
        }
    }
    
    private var bottomOffset: CGFloat = 120
    
    private var action: (() -> Void)?
    
    private var isClosed: Bool = false
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        initialSetup()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        initialSetup()
    }

    private func initialSetup() {
        
        backgroundColor = .fHint

        addSubviews(mainStackView)
        
        mainStackView.addArrangedSubview(iconStackView)
        mainStackView.addArrangedSubview(button)
        
        
        
        iconStackView.addArrangedSubview(icon)
        
        let view = UIView()
        view.addSubview(label)
        
        iconStackView.addArrangedSubview(view)
        
        label.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.top.equalTo(15)
            make.bottom.equalTo(-15)
        }
        
        mainStackView.snp.makeConstraints { make in
            make.top.equalTo(0)
            make.bottom.equalTo(0)
            make.left.equalTo(20)
            make.right.equalTo(-20)
        }
        
        button.titleLabel?.font = .futura(size: 16, weight: .medium)
        button.setTitleColor(.white, for: .normal)
        button.addTarget(self, action: #selector(buttonAction), for: .touchUpInside)
    }
    
    private func configure(text: String,
                           image: UIImage? = nil,
                           bottomOffset: CGFloat,
                           buttonTitle: String? = nil,
                           action: (() -> Void)? = nil,
                           withSwipe: Bool = false) {
        icon.image = image
        icon.isHidden = image == nil
        
        label.text = text
        
        self.bottomOffset = bottomOffset
        
        self.action = action
        button.setTitle(buttonTitle, for: .normal)
        button.isHidden = action == nil
        
        if withSwipe {
            let swipe = UISwipeGestureRecognizer(target: self, action: #selector(swipeAction(swipe:)))
            swipe.direction = .down
            addGestureRecognizer(swipe)
        }
    }
    
    static func createError(text: String, image: UIImage? = nil, inView: UIView, bottomOffset: CGFloat = 120) {
        
        let hint = HintView()
        hint.backgroundColor = .init(hexString: "#B43A3A")
        hint.configure(text: text, image: image, bottomOffset: bottomOffset)
        
        inView.addSubview(hint)
        hint.sizeToFit()
        
        hint.snp.makeConstraints { make in
            make.height.greaterThanOrEqualTo(50)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(hint.bounds.height + inView.safeAreaInsets.bottom)
        }
        
        inView.layoutIfNeeded()
        
        hint.show()
        
        DispatchQueue.main.asyncAfter(wallDeadline: .now() + 2) { [weak hint] in
            hint?.close()
        }
    }
    
    static func create(text: String,
                       image: UIImage? = nil,
                       inView: UIView,
                       bottomOffset: CGFloat = 120,
                       duration: Double = 2,
                       withSwipe: Bool = false) {
        
        let hint = HintView()
        hint.configure(text: text,
                       image: image,
                       bottomOffset: bottomOffset,
                       withSwipe: withSwipe)
        
        inView.addSubview(hint)
        hint.sizeToFit()
        
        hint.snp.makeConstraints { make in
            make.height.greaterThanOrEqualTo(50)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(hint.bounds.height + inView.safeAreaInsets.bottom)
        }
        
        inView.layoutIfNeeded()
        
        hint.show()
        
        DispatchQueue.main.asyncAfter(wallDeadline: .now() + duration) { [weak hint] in
            hint?.close()
        }
    }
    
    static func createWithButton(text: String,
                                 image: UIImage? = nil,
                                 inView: UIView,
                                 bottomOffset: CGFloat = 120,
                                 duration: Double = 2,
                                 buttonTitle: String? = nil,
                                 action: (() -> Void)? = nil) {
        let hint = HintView()
        hint.configure(text: text,
                       image: image,
                       bottomOffset: bottomOffset,
                       buttonTitle: buttonTitle,
                       action: action)
        
        inView.addSubview(hint)
        hint.sizeToFit()
        
        hint.snp.makeConstraints { make in
            make.height.greaterThanOrEqualTo(50)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(hint.bounds.height + inView.safeAreaInsets.bottom)
        }
        
        inView.layoutIfNeeded()
        
        hint.show()
        
        DispatchQueue.main.asyncAfter(wallDeadline: .now() + duration) { [weak hint] in
            hint?.close()
        }
    }
    
    private func show() {
        self.snp.updateConstraints { (make) in
            make.bottom.equalTo(-bottomOffset)
        }
        UIView.animate(withDuration: 0.6) {
            
            self.superview?.layoutIfNeeded()
        }
    }
    
    private func close() {
        guard !isClosed else { return }
        isClosed = true
        
        UIView.animate(withDuration: 0.4) {
            self.snp.updateConstraints { (make) in
                make.bottom.equalTo(self.bounds.height)
            }
            self.superview?.layoutIfNeeded()
        } completion: { isEnd in
            self.removeFromSuperview()
        }
    }
    
    //MARK: - ACTIONS
    
    @objc private func buttonAction() {
        action?()
    }
    
    @objc private func swipeAction(swipe: UISwipeGestureRecognizer) {
        if swipe.state == .ended {
            close()
        }
    }
}
