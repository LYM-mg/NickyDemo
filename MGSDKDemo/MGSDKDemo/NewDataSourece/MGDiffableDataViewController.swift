//
//  MGDiffableDataViewController.swift
//  MGSDKDemo
//
//  Created by 刘远明 on 4/25/24.
//  Copyright © 2024 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

class MGDiffableDataViewController: UIViewController {

    lazy var scrollView: UIScrollView = {
        let view = UIScrollView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.showsHorizontalScrollIndicator = false
        view.showsVerticalScrollIndicator = false
        return view
    }()
    
    lazy var containerStackView: UIStackView = {
        let view = UIStackView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.axis = .vertical
        view.alignment = .top
        view.alignment = .fill
        view.distribution = .fill
        view.backgroundColor = .clear
        view.isLayoutMarginsRelativeArrangement = true
        view.layoutMargins = .init(top: 8, left: 16, bottom: 8, right: 16)
        view.spacing = 8
        return view
    }()
    
    private lazy var tableView: UITableView = {
        let view = UITableView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .clear
        view.separatorStyle = .none
        view.delegate = self
        view.sectionHeaderHeight = UITableView.automaticDimension
        view.setContentHuggingPriority(.init(1000), for: .vertical)
        view.register(DiffableDataTableViewCell.self, forCellReuseIdentifier: DiffableDataTableViewCell.description())
        return view
    }()
    
    enum TableViewSection: Int, CaseIterable {
        case main = 0
    }
    
    private var dataSource: UITableViewDiffableDataSource<TableViewSection, DiffableDataModel>?

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = MGColor.TopBarColor1
        setupSubviews()
        setupConstraints()
        setupData()
        getData()
    }
    
    func setupSubviews() {
        scrollView.addSubview(containerStackView)
        self.view.addSubview(scrollView)
        containerStackView.addArrangedSubview(tableView)
    }
    
    func setupConstraints() {
        scrollView.makeViewConstraints(toFitSuperView: view, edgeInsets: UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0))
        containerStackView.makeViewConstraints(toFitSuperView: scrollView, edgeInsets: .zero)
        
        NSLayoutConstraint.activate([
            containerStackView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            tableView.heightAnchor.constraint(equalTo: view.heightAnchor)
        ])
    }
    
    func setupData() {
        let tableViewDateSource = UITableViewDiffableDataSource<TableViewSection, DiffableDataModel>(tableView: tableView) { tableView, indexPath, model in
            guard let cell: DiffableDataTableViewCell = tableView.dequeueReusableCell(withIdentifier: DiffableDataTableViewCell.description(), for: indexPath) as? DiffableDataTableViewCell else { return UITableViewCell() }
            cell.config(model: model)
            return cell
        }
        
        self.dataSource = tableViewDateSource
    }
    
    func getData() {
        var snapshot = NSDiffableDataSourceSnapshot<TableViewSection, DiffableDataModel>()
        snapshot.appendSections(TableViewSection.allCases)
        
        // mockdata replace get api
        let models = [
            DiffableDataModel(name: "小米", age: 12, heigt: 155, habbit: "跳绳🤵"),
            DiffableDataModel(name: "小明", age: 12, heigt: 175, habbit: "篮球🏀"),
            DiffableDataModel(name: "小光", age: 12, heigt: 168, habbit: "足球⚽️"),
            DiffableDataModel(name: "小宾", age: 12, heigt: 164, habbit: "乒乓球🏓"),
            DiffableDataModel(name: "小彤", age: 12, heigt: 166, habbit: "羽毛球🏸")
        ]
        
        snapshot.appendItems(models, toSection: .main)
        self.dataSource?.apply(snapshot, animatingDifferences: false)
    }
}


extension MGDiffableDataViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = UIView(frame: CGRect(x: 0, y: 0, width: tableView.bounds.width, height: 50))
        headerView.backgroundColor = .lightGray
        let label = UILabel(frame: headerView.bounds)
        label.text = "Section \(section) Header"
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        headerView.addSubview(label)
        label.makeViewConstraints(toFitSuperView: headerView,edgeInsets: UIEdgeInsets(top: 10, left: 0, bottom: -10, right: 0))
        return headerView
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        UITableView.automaticDimension
    }
}


open class DiffableDataTableViewCell: UITableViewCell {
    public override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
    }
    
    required public init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public func config(model: DiffableDataModel) {
        self.textLabel?.text = model.name
    }
}

public struct DiffableDataModel: Hashable {
    public var name: String
    public var age: Int
    public var heigt: CGFloat
    public var habbit: String
}
