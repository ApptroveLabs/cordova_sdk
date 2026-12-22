import { AwesomeCordovaNativePlugin } from '@awesome-cordova-plugins/core';
import { Observable } from 'rxjs';
export declare enum AppTroveEnvironment {
    Development = "development",
    Production = "production",
    Testing = "testing"
}
export declare enum AppTroveRegion {
    IN = "IN",
    GLOBAL = "GLOBAL",
    NONE = "NONE"
}
export declare enum AppTroveEncryptionType {
    AES_GCM = "AES_GCM"
}
export declare enum AppTroveCoarseValue {
    low = "low",
    medium = "medium",
    high = "high"
}
export declare class AppTroveConfig {
    private appToken;
    private environment;
    private secretId;
    private secretKey;
    private manualMode;
    private disableOrganic;
    private facebookAppId;
    private androidId;
    private attributionParams;
    private region;
    private appId;
    private encryptionKey;
    private encryptionType;
    private apptrove_deferredDeeplink;
    private sslPinningEnabled;
    constructor(appToken: string, environment: AppTroveEnvironment);
    setAppSecret(key: string, value: string): void;
    setManualMode(value: boolean): void;
    disableOrganicTracking(value: boolean): void;
    setAttributionParams(params: {
        [key: string]: string;
    }): void;
    setFacebookAppId(value: string): void;
    setAndroidId(value: string): void;
    setRegion(region: AppTroveRegion): void;
    setAppID(value: string): void;
    setEncryptionKey(value: string): void;
    setEncryptionType(value: AppTroveEncryptionType | string): void;
    setDeferredDeeplink(value: boolean): void;
    setSSLPinningEnabled(value: boolean): void;
}
export declare class AppTroveEvent {
    private eventId;
    private orderId;
    private productId;
    private currency;
    private couponCode;
    private discount;
    private param1;
    private param2;
    private param3;
    private param4;
    private param5;
    private param6;
    private param7;
    private param8;
    private param9;
    private param10;
    private param11;
    private param12;
    private param13;
    private param14;
    private param15;
    private revenue;
    constructor(eventId: string);
    setOrderId(orderId: string): void;
    setProductId(productId: string): void;
    setCurrency(currency: string): void;
    setCouponCode(couponCode: string): void;
    setDiscount(discount: number): void;
    setParam1(param1: string): void;
    setParam2(param2: string): void;
    setParam3(param3: string): void;
    setParam4(param4: string): void;
    setParam5(param5: string): void;
    setParam6(param6: string): void;
    setParam7(param7: string): void;
    setParam8(param8: string): void;
    setParam9(param9: string): void;
    setParam10(param10: string): void;
    setParam11(param11: string): void;
    setParam12(param12: string): void;
    setParam13(param13: string): void;
    setParam14(param14: string): void;
    setParam15(param15: string): void;
    setRevenue(revenue: number): void;
    setEventValue: (key: string, value: string) => void;
}
export declare class AppTroveDeepLink {
    url?: string;
    isDeferred: boolean;
    deepLinkValue?: string;
    partnerId?: string;
    siteId?: string;
    subSiteId?: string;
    campaign?: string;
    campaignId?: string;
    ad?: string;
    adId?: string;
    adSet?: string;
    adSetId?: string;
    channel?: string;
    clickId?: string;
    message?: string;
    p1?: string;
    p2?: string;
    p3?: string;
    p4?: string;
    p5?: string;
    sdkParams?: {
        [key: string]: any;
    };
    constructor(map: any);
}
export declare class AppTroveCordovaPluginOriginal extends AwesomeCordovaNativePlugin {
    initializeSDK(config: AppTroveConfig): Promise<void>;
    trackEvent(event: AppTroveEvent): Promise<any>;
    setUserId(userId: string): Promise<string>;
    setUserEmail(userEmail: any): Promise<string>;
    setUserName(userName: any): Promise<string>;
    setUserPhone(userPhone: any): Promise<string>;
    setDOB(dob: any): Promise<string>;
    setGender(gender: any): Promise<string>;
    setUserAdditionalDetails(details: {
        [key: string]: any;
    }): Promise<string>;
    parseDeepLink(uri: any): Promise<string>;
    fireInstall(): Promise<string>;
    getAppTroveId(): Promise<string>;
    isAppTroveIdReady(): Promise<boolean>;
    getAd(): Promise<string>;
    getAdID(): Promise<string>;
    getCampaign(): Promise<string>;
    getCampaignID(): Promise<string>;
    getAdSet(): Promise<string>;
    getAdSetID(): Promise<string>;
    getChannel(): Promise<string>;
    getP1(): Promise<string>;
    getP2(): Promise<string>;
    getP3(): Promise<string>;
    getP4(): Promise<string>;
    getP5(): Promise<string>;
    getClickId(): Promise<string>;
    getDlv(): Promise<string>;
    getPid(): Promise<string>;
    getIsRetargeting(): Promise<string>;
    updateAppleAdsToken(token: any): Promise<string>;
    createDynamicLink(value: any): Promise<string>;
    setMacAddress(value: any): Promise<string>;
    setIMEI(value: any): Promise<string>;
    resolveDeeplinkUrl(url: string): Promise<{
        url: string;
        dlv: string;
        sdkParams: {
            [key: string]: any;
        };
    }>;
    sendFcmToken(token: string): Promise<string>;
    sendAPNToken(token: string): Promise<string>;
    subscribeAttributionlink(): Promise<string>;
    updatePostbackConversion(conversionValue: number, coarseValue?: AppTroveCoarseValue, lockWindow?: boolean): Promise<string>;
    waitForATTUserAuthorization(timeoutInterval: number): Promise<string>;
    setDeferredDeeplinkCallbackListener(): Observable<AppTroveDeepLink>;
    storeRetargetting(dob: any): Promise<string>;
}

export declare const AppTroveCordovaPlugin: AppTroveCordovaPluginOriginal;