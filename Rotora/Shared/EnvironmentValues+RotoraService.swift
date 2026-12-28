//
//  EnvironmentValues+RotoraService.swift
//  Rotora
//
//  Created by Alexandre Bevilacqua on 04.12.2026.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var rotoraService: RotoraService = RotoraServiceImpl()
}
