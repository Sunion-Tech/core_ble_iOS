//
//  Ex+OTA.swift
//  SunionBluetoothTool
//
//  Created by Cthiisway on 2024/3/26.
//

import Foundation

extension BluetoothService {
    
    func V3otaStatus(req: OTAStatusRequestModel) {
        guard let peripheral = connectedPeripheral, let characteristic = writableCharacteristic, let aes2key = sessionKey() else {
            return
        }
        action = .v3
        let command =  CommandService.shared.createAction(with: .C3(req), key: aes2key)
        peripheral.writeValue(command!, for: characteristic, type: .withoutResponse)
    }
    
    func V3otaData(req: OTADataRequestModel) {
        guard let peripheral = connectedPeripheral, let characteristic = writableCharacteristic, let aes2key = sessionKey() else {
            return
        }
        action = .v3
        let command =  CommandService.shared.createAction(with: .C4(req), key: aes2key)
        peripheral.writeValue(command!, for: characteristic, type: .withoutResponse)
    }
}
