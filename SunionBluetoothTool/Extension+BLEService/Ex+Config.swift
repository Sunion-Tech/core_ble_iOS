//
//  Ex+Config.swift
//  SunionBluetoothTool
//
//  Created by Cthiisway on 2024/3/26.
//

import Foundation


extension BluetoothService {
    
    
    func V3getConfig() {
        guard let peripheral = connectedPeripheral, let characteristic = writableCharacteristic, let aes2key = sessionKey() else {
            return
        }
        action = .v3
        let command =  CommandService.shared.createAction(with: .N80, key: aes2key)
        peripheral.writeValue(command!, for: characteristic, type: .withoutResponse)
    }
    
    func V3setConfig(model: DeviceSetupModelN81) {
        guard let peripheral = connectedPeripheral, let characteristic = writableCharacteristic, let aes2key = sessionKey() else {
            return
        }
        action = .v3
        let command =  CommandService.shared.createAction(with:  .N81(model), key: aes2key)
        peripheral.writeValue(command!, for: characteristic, type: .withoutResponse)
    }
}
