import Cordova
import Cordova
import apptrove_ios_sdk

@objc(AppTroveCordovaPlugin) 
class AppTroveCordovaPlugin : CDVPlugin, DeepLinkListener {

    var deeplinkCallbackId: String?

    @objc(initializeSDK:)
    func initializeSDK(command: CDVInvokedUrlCommand) {
        var pluginResult = CDVPluginResult(
            status: CDVCommandStatus_ERROR
        )
        let msg = command.arguments[0] as? String ?? ""
        if (msg.count > 0){
            let dict = convertStringToDictionary(text: msg)
            let appToken = dict?["appToken"] as! String;
            let environment = dict?["environment"] as! String;
            let secretId = dict?["secretId"] as! String;
            let secretKey = dict?["secretKey"] as! String;
            let deeplinking = dict?["apptrove_deferredDeeplink"] as! Bool?
            _ = deeplinking 
            let config = AppTroveSDKConfig(appToken: appToken , env: environment)
            config.setAppSecret(secretId: secretId, secretKey: secretKey)
            config.setSDKType(sdkType: "cordova_sdk")
            config.setSDKVersion(sdkVersion: "2.1.6")
            config.setDeeplinkListerner(listener: self)

            if let regionStr = dict?["region"] as? String {
                if regionStr.uppercased() == "IN" {
                    config.setRegion(.IN)
                } else if regionStr.uppercased() == "GLOBAL" {
                    config.setRegion(.GLOBAL)
                } else {
                    config.setRegion(.NONE)
                }
            }

            config.setSSLPinningEnabled(dict?["sslPinningEnabled"] as? Bool ?? false)

            AppTroveSDK.initialize(config: config)

            pluginResult = CDVPluginResult(
                status: CDVCommandStatus_OK,
                messageAs: msg
            )
        }
        self.commandDelegate!.send(
            pluginResult, 
            callbackId: command.callbackId
        )
    }

    @objc(apptrove_deferredDeeplink:)
    func apptrove_deferredDeeplink(command: CDVInvokedUrlCommand) {
        self.deeplinkCallbackId = command.callbackId
        // return NO_RESULT so Cordova keeps callback alive
        let pluginResult = CDVPluginResult(status: CDVCommandStatus_NO_RESULT)
        pluginResult?.setKeepCallbackAs(true)
        self.commandDelegate!.send(pluginResult, callbackId: command.callbackId)
    }
        
        // DeepLinkListener callback
    func onDeepLinking(result: DeepLink) {
        if let callbackId = self.deeplinkCallbackId {
            var deepLinkData: [String: Any] = [:]
            let url = result.getUrl()
            deepLinkData["url"] = url
            
            deepLinkData["isDeferred"] = true 
            
            deepLinkData["deepLinkValue"] = result.getDlv()
            deepLinkData["partnerId"] = result.getPid()
            deepLinkData["pid"] = result.getPid()
            deepLinkData["campaign"] = result.getCamp()
            deepLinkData["camp"] = result.getCamp()
            deepLinkData["campaignId"] = result.getCampId()
            deepLinkData["campId"] = result.getCampId()
            deepLinkData["ad"] = result.getAd()
            deepLinkData["adId"] = result.getAdId()
            deepLinkData["adSet"] = result.getAdSet()
            deepLinkData["adSetId"] = result.getAdSetId()
            deepLinkData["channel"] = result.getChannel()
            deepLinkData["clickId"] = result.getClickId()
            deepLinkData["message"] = result.getMessage()
            deepLinkData["p1"] = result.getP1()
            deepLinkData["p2"] = result.getP2()
            deepLinkData["p3"] = result.getP3()
            deepLinkData["p4"] = result.getP4()
            deepLinkData["p5"] = result.getP5()
            
            let queryParams = self.getQueryParams(uri: url)
            deepLinkData["siteId"] = result.getQueryParamValue(key: "sid")
            deepLinkData["sid"] = result.getQueryParamValue(key: "sid")
            deepLinkData["subSiteId"] = result.getQueryParamValue(key: "ssid")
            deepLinkData["ssid"] = result.getQueryParamValue(key: "ssid")
            
            var sdkParams: [String: Any] = [:]
            for (key, value) in queryParams {
                sdkParams[key] = value
            }
            if let sdkParamsDict = result.getSDKParamsDictionary() {
                for (key, value) in sdkParamsDict {
                    sdkParams[key] = "\(value)"
                }
            }
            deepLinkData["sdkParams"] = sdkParams
            
            let pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: deepLinkData)
            pluginResult?.setKeepCallbackAs(true) // keep it alive for future deeplinks
            self.commandDelegate!.send(pluginResult, callbackId: callbackId)
        }
    }

    @objc(setUserId:)
    func setUserId(command: CDVInvokedUrlCommand){
        let msg = command.arguments[0] as? String ?? ""
        AppTroveSDK.setUserID(userId: msg)
    }

    @objc(setUserEmail:)
    func setUserEmail(command: CDVInvokedUrlCommand){
        let msg = command.arguments[0] as? String ?? ""
        AppTroveSDK.setUserEmail(userEmail: msg)
    }

    @objc(setUserName:)
    func setUserName(command: CDVInvokedUrlCommand){
        let msg = command.arguments[0] as? String ?? ""
        AppTroveSDK.setUserName(userName: msg)
    }

    @objc(setUserPhone:)
    func setUserPhone(command: CDVInvokedUrlCommand){
        let msg = command.arguments[0] as? String ?? ""
        AppTroveSDK.setUserPhone(userPhone: msg)
    }

    @objc(setDOB:)
    func setDOB(command: CDVInvokedUrlCommand){
        let msg = command.arguments[0] as? String ?? ""
        AppTroveSDK.setDOB(dob: msg)
    }
    
    @objc(setGender:)
    func setGender(command: CDVInvokedUrlCommand){
        let msg = command.arguments[0] as? String ?? ""
        switch msg {
            case "Male": AppTroveSDK.setGender(gender: .MALE)
            case "Female": AppTroveSDK.setGender(gender: .FEMALE)
            case "Others": AppTroveSDK.setGender(gender: .OTHERS)
            default: print("No Gender found")
        }
    }

    @objc(setUserAdditionalDetails:)
    func setUserAdditionalDetails(command: CDVInvokedUrlCommand){
        let msg = command.arguments[0] as? String ?? ""
        if let data = msg.data(using: .utf8) {
            do {
                if let userAdditionalDetails = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                    AppTroveSDK.setUserAdditionalDetails(userAdditionalDetails: userAdditionalDetails)
                    let pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: "User additional details set successfully")
                    self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
                } else {
                    let pluginResult = CDVPluginResult(status: CDVCommandStatus_ERROR, messageAs: "Invalid JSON format")
                    self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
                }
            } catch {
                let pluginResult = CDVPluginResult(status: CDVCommandStatus_ERROR, messageAs: "Error parsing user additional details: \(error)")
                self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
            }
        } else {
            let pluginResult = CDVPluginResult(status: CDVCommandStatus_ERROR, messageAs: "Invalid data format")
            self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
        }
    }

    @objc(getAppTroveId:)
    func getAppTroveId(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getAppTroveId())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }

    @objc(isAppTroveIdReady:)
    func isAppTroveIdReady(command: CDVInvokedUrlCommand){
        let pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.isAppTroveIdReady())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }

    @objc(subscribeAttributionlink:)
    func subscribeAttributionlink(command: CDVInvokedUrlCommand){
        if #available(iOS 13.0, *) {
            AppTroveSDK.subscribeAttributionlink()
        }
    }

    @objc(updatePostbackConversion:)
    func updatePostbackConversion(command: CDVInvokedUrlCommand){
        let conversionValue = command.arguments[0] as? Int ?? 0
        var coarseValue: AppTroveCoarseValue? = nil
        var lockWindow: Bool? = nil
        
        if command.arguments.count > 1, let cv = command.arguments[1] as? String {
            coarseValue = AppTroveCoarseValue(rawValue: cv)
        }
        
        if command.arguments.count > 2, let lw = command.arguments[2] as? Bool {
            lockWindow = lw
        }
        
        AppTroveSDK.updatePostbackConversion(conversionValue, coarseValue: coarseValue, lockWindow: lockWindow) { error in
            var pluginResult: CDVPluginResult?
            if let err = error {
                print("SKAN postback failed: \(err.localizedDescription)")
                pluginResult = CDVPluginResult(status: CDVCommandStatus_ERROR, messageAs: err.localizedDescription)
            } else {
                print("apptrovesdk postback", conversionValue)
                pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: "Success")
            }
            self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
        }
    }

    @objc(waitForATTUserAuthorization:)
    func waitForATTUserAuthorization(command: CDVInvokedUrlCommand){
        let timeoutInterval = command.arguments[0] as? Int ?? 0
        AppTroveSDK.waitForATTUserAuthorization(timeoutInterval: timeoutInterval)
        print("apptrovesdk time", timeoutInterval)

    }
    
    @objc(getAd:)
    func getAd(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getAd())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }
    
    @objc(getAdID:)
    func getAdID(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getAdID())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }
    
    @objc(getCampaign:)
    func getCampaign(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getCampaign())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }
    
    @objc(getCampaignID:)
    func getCampaignID(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getCampaignID())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }
    
    @objc(getAdSet:)
    func getAdSet(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getAdSet())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }
    
    @objc(getAdSetID:)
    func getAdSetID(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getAdSetID())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }
    
    @objc(getChannel:)
    func getChannel(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getChannel())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }
    
    @objc(getP1:)
    func getP1(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getP1())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }
    
    @objc(getP2:)
    func getP2(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getP2())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }
    
    @objc(getP3:)
    func getP3(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getP3())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }
    
    @objc(getP4:)
    func getP4(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getP4())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }
    
    @objc(getP5:)
    func getP5(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getP5())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }
    
    @objc(getClickId:)
    func getClickId(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getClickId())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }
    
    @objc(getDlv:)
    func getDlv(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getDlv())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }
    
    @objc(getPid:)
    func getPid(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getPid())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }
    
    @objc(getIsRetargeting:)
    func getIsRetargeting(command: CDVInvokedUrlCommand){
        var pluginResult: CDVPluginResult?
        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: AppTroveSDK.getIsRetargeting())
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }

    @objc(updateAppleAdsToken:)
    func updateAppleAdsToken(command: CDVInvokedUrlCommand){
        let msg = command.arguments[0] as? String ?? ""
        AppTroveSDK.updateAppleAdsToken(token: msg)
    }

    @objc(parseDeepLink:)
    func parseDeepLink(command: CDVInvokedUrlCommand){
        let msg = command.arguments[0] as? String ?? ""
        AppTroveSDK.parseDeepLink(uri: msg)
    }

    @objc(sendAPNToken:)
    func sendAPNToken(command: CDVInvokedUrlCommand){
        let token = command.arguments[0] as? String ?? ""
        print("Sending APN token: \(token)")
        AppTroveSDK.sendAPNToken(token: token)
        let pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: "APN Token sent successfully")
        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
    }

    // Dynamic Link Creation
    @objc(createDynamicLink:)
    func createDynamicLink(command: CDVInvokedUrlCommand){
        let msg = command.arguments[0] as? String ?? ""
        if let data = msg.data(using: .utf8) {
            do {
                if let dynamicLinkData = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {

                    // Create DynamicLink using Builder pattern (as in native SDK)
                    let builder = DynamicLink.Builder()

                    // Set basic properties
                    if let templateId = dynamicLinkData["templateId"] as? String {
                        _ = builder.setTemplateId(templateId)
                    }
                    if let link = dynamicLinkData["link"] as? String {
                        _ = builder.setLink(link)
                    }
                    if let domainUriPrefix = dynamicLinkData["domainUriPrefix"] as? String {
                        _ = builder.setDomainUriPrefix(domainUriPrefix)
                    }
                    if let deepLinkValue = dynamicLinkData["deepLinkValue"] as? String {
                        _ = builder.setDeepLinkValue(deepLinkValue)
                    }

                    // Set Android parameters
                    if let androidParams = dynamicLinkData["androidParameters"] as? [String: Any],
                       let redirectLink = androidParams["redirectLink"] as? String {
                        let androidParameters = AndroidParameters.Builder()
                            .setRedirectLink(redirectLink)
                            .build()
                        _ = builder.setAndroidParameters(androidParameters)
                    }

                    // Set iOS parameters
                    if let iosParams = dynamicLinkData["iosParameters"] as? [String: Any],
                       let redirectLink = iosParams["redirectLink"] as? String {
                        let iosParameters = IosParameters.Builder()
                            .setRedirectLink(redirectLink)
                            .build()
                        _ = builder.setIosParameters(iosParameters)
                    }

                    // Set Desktop parameters
                    if let desktopParams = dynamicLinkData["desktopParameters"] as? [String: Any],
                       let redirectLink = desktopParams["redirectLink"] as? String {
                        let desktopParameters = DesktopParameters.Builder()
                            .setRedirectLink(redirectLink)
                            .build()
                        _ = builder.setDesktopParameters(desktopParameters)
                    }

                    // Set SDK parameters
                    if let sdkParams = dynamicLinkData["sdkParameters"] as? [String: String] {
                        _ = builder.setSDKParameters(sdkParams)
                    }

                    // Set Social Meta Tag parameters
                    if let socialParams = dynamicLinkData["socialMetaTagParameters"] as? [String: Any],
                       let title = socialParams["title"] as? String,
                       let description = socialParams["description"] as? String,
                       let imageLink = socialParams["imageLink"] as? String {
                        let socialMetaTagParameters = SocialMetaTagParameters.Builder()
                            .setTitle(title)
                            .setDescription(description)
                            .setImageLink(imageLink)
                            .build()
                        _ = builder.setSocialMetaTagParameters(socialMetaTagParameters)
                    }

                    // Set Attribution parameters
                    if let attrParams = dynamicLinkData["attributionParameters"] as? [String: Any] {
                        let channel = attrParams["channel"] as? String ?? ""
                        let campaign = attrParams["campaign"] as? String ?? ""
                        let mediaSource = attrParams["mediaSource"] as? String ?? ""
                        let p1 = attrParams["p1"] as? String ?? ""
                        let p2 = attrParams["p2"] as? String ?? ""
                        let p3 = attrParams["p3"] as? String ?? ""
                        let p4 = attrParams["p4"] as? String ?? ""
                        let p5 = attrParams["p5"] as? String ?? ""

                        _ = builder.setAttributionParameters(
                            channel: channel,
                            campaign: campaign,
                            mediaSource: mediaSource,
                            p1: p1,
                            p2: p2,
                            p3: p3,
                            p4: p4,
                            p5: p5
                        )
                    }

                    // Build the DynamicLink
                    let dynamicLink = builder.build()

                    if #available(iOS 13.0, *) {
                        AppTroveSDK.createDynamicLink(
                            dynamicLink: dynamicLink,
                            onSuccess: { (result) in
                                var pluginResult: CDVPluginResult?
                                pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: result)
                                self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
                            },
                            onFailure: { (error) in
                                var pluginResult: CDVPluginResult?
                                pluginResult = CDVPluginResult(status: CDVCommandStatus_ERROR, messageAs: error)
                                self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
                            }
                        )
                    } else {
                        var pluginResult: CDVPluginResult?
                        pluginResult = CDVPluginResult(status: CDVCommandStatus_ERROR, messageAs: "Dynamic links require iOS 13.0+")
                        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
                    }
                }
            } catch {
                var pluginResult: CDVPluginResult?
                pluginResult = CDVPluginResult(status: CDVCommandStatus_ERROR, messageAs: "Error parsing dynamic link data: \(error)")
                self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
            }
        }
    }

    // Deeplink URL Resolution
    @objc(resolveDeeplinkUrl:)
    func resolveDeeplinkUrl(command: CDVInvokedUrlCommand){
        let url = command.arguments[0] as? String ?? ""
        if #available(iOS 13.0, *) {
            AppTroveSDK.resolveDeeplinkUrl(
                inputUrl: url,
                completion: { (result) in
                    switch result {
                    case .success(let dlData):
                        var pluginResult: CDVPluginResult?
                        let resultDict: [String: Any] = [
                            "url": dlData.url ?? "",
                            "dlv": dlData.dlv ?? "",
                            "sdkParams": dlData.sdkParams ?? [:]
                        ]
                        pluginResult = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: resultDict)
                        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
                    case .failure(let error):
                        var pluginResult: CDVPluginResult?
                        pluginResult = CDVPluginResult(status: CDVCommandStatus_ERROR, messageAs: error.localizedDescription)
                        self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
                    }
                }
            )
        } else {
            var pluginResult: CDVPluginResult?
            pluginResult = CDVPluginResult(status: CDVCommandStatus_ERROR, messageAs: "Deeplink resolution requires iOS 13.0+")
            self.commandDelegate.send(pluginResult, callbackId: command.callbackId)
        }
    }

    @objc(trackEvent:)
    func trackEvent(command: CDVInvokedUrlCommand) {
        var pluginResult = CDVPluginResult(
            status: CDVCommandStatus_ERROR
        )
        let msg = command.arguments[0] as? String ?? ""
        if (msg.count > 0) {
            let dict = convertStringToDictionary(text: msg)
            let orderId: String = dict?["orderId"] as? String ?? ""
            let currency: String = dict?["currency"] as? String ?? ""
            let revenue: Float64 = dict?["revenue"] as? Float64 ?? 0.0
            let discount: Float64 = dict?["discount"] as? Float64 ?? 0.0
            let couponCode: String = dict?["couponCode"] as? String ?? ""
            let eventId: String = dict?["eventId"] as! String
            let param1: String = dict?["param1"] as? String ?? ""
            let param2: String = dict?["param2"] as? String ?? ""
            let param3: String = dict?["param3"] as? String ?? ""
            let param4: String = dict?["param4"] as? String ?? ""
            let param5: String = dict?["param5"] as? String ?? ""
            let param6: String = dict?["param6"] as? String ?? ""
            let param7: String = dict?["param7"] as? String ?? ""
            let param8: String = dict?["param8"] as? String ?? ""
            let param9: String = dict?["param9"] as? String ?? ""
            let param10: String = dict?["param10"] as? String ?? ""
            let param11: String = dict?["param11"] as? String ?? ""
            let param12: String = dict?["param12"] as? String ?? ""
            let param13: String = dict?["param13"] as? String ?? ""
            let param14: String = dict?["param14"] as? String ?? ""
            let param15: String = dict?["param15"] as? String ?? ""
            var ev:Dictionary<String,Any> = dict?["ev"] as? Dictionary<String,Any> ?? [:]
            for (key, value) in ev {
                ev[key] = value
            }
            let event = AppTroveEvent(id: eventId)
            event.setRevenue(revenue: revenue, currency: currency)
            event.orderId = orderId
            event.setCouponCode(couponCode: couponCode)
            event.setDiscount(discount: discount)
            event.param1  = param1
            event.param2  = param2
            event.param3  = param3
            event.param4  = param4
            event.param5  = param5
            event.param6  = param6
            event.param7  = param7
            event.param8  = param8
            event.param9  = param9
            event.param10 = param10
            event.param11 = param11
            event.param12 = param12
            event.param13 = param13
            event.param14 = param14
            event.param15 = param15
            for (key, value) in ev {
                event.addEventValue(prop: key, val: value)
            }
            AppTroveSDK.trackEvent(event: event)

            pluginResult = CDVPluginResult(
                status: CDVCommandStatus_OK,
                messageAs: msg
            )
        }
        self.commandDelegate!.send(
            pluginResult, 
            callbackId: command.callbackId
        )

    }

    func convertStringToDictionary(text: String) -> [String:AnyObject]? {
        if let data = text.data(using: .utf8) {
            do {
                let json = try JSONSerialization.jsonObject(with: data, options: .mutableContainers) as? [String:AnyObject]
                return json
            } catch {}
        }
        return nil
    }

    private func getQueryParams(uri: String) -> [String: String] {
        var map = [String: String]()
        guard let url = URL(string: uri),
              let components = URLComponents(url: url, resolvingAgainstBaseURL: false),
              let queryItems = components.queryItems else {
            return map
        }
        for item in queryItems {
            map[item.name] = item.value ?? ""
        }
        return map
    }
}
