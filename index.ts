import { Cordova, AwesomeCordovaNativePlugin, Plugin } from '@awesome-cordova-plugins/core';
import { Injectable } from '@angular/core';
import { Observable } from 'rxjs';

export enum AppTroveEnvironment {
	Development = 'development',
	Production = 'production',
	Testing = 'testing',
}

export enum AppTroveRegion {
	IN = 'IN',
	GLOBAL = 'GLOBAL',
	NONE = 'NONE'
}

export enum AppTroveEncryptionType {
	AES_GCM = 'AES_GCM'
}

export enum AppTroveCoarseValue {
	low = 'low',
	medium = 'medium',
	high = 'high'
}

export class AppTroveDeepLink {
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
	sdkParams?: { [key: string]: any };
	constructor(map: any) {
		this.url = map.url;
		this.isDeferred = map.isDeferred || false;
		this.deepLinkValue = map.deepLinkValue;
		this.partnerId = map.partnerId || map.pid;
		this.siteId = map.siteId || map.sid;
		this.subSiteId = map.subSiteId || map.ssid;
		this.campaign = map.campaign || map.camp;
		this.campaignId = map.campaignId || map.campId;
		this.ad = map.ad;
		this.adId = map.adId;
		this.adSet = map.adSet;
		this.adSetId = map.adSetId;
		this.channel = map.channel;
		this.clickId = map.clickId;
		this.message = map.message;
		this.p1 = map.p1;
		this.p2 = map.p2;
		this.p3 = map.p3;
		this.p4 = map.p4;
		this.p5 = map.p5;
		this.sdkParams = map.sdkParams;
	}
}

export class AppTroveConfig {
	private appToken: string;
	private environment: AppTroveEnvironment;
	private secretId: string = '';
	private secretKey: string = '';
	private manualMode: boolean = false;
	private disableOrganic: boolean = false;
	private facebookAppId: string = '';
	private androidId: string = '';
	private attributionParams: { [key: string]: string } = {};
	private region: string = '';
	private appId: string = '';
	private encryptionKey: string = '';
	private encryptionType: AppTroveEncryptionType | string = '';
	private apptrove_deferredDeeplink: boolean = false;
	private sslPinningEnabled: boolean = false;
	
	constructor(appToken: string, environment: AppTroveEnvironment) {
		this.appToken = appToken;
		this.environment = environment;
		this.secretId = this.secretId;
		this.secretKey = this.secretKey;
		this.manualMode = this.manualMode;
		this.disableOrganic = this.disableOrganic;
		this.androidId = this.androidId;
		this.facebookAppId = this.facebookAppId;
	}

	public setAppSecret(key: string, value: string): void {
		this.secretId = key;
		this.secretKey = value;
	}

	public setManualMode(value: boolean): void {
		this.manualMode = value
	}

	public disableOrganicTracking(value: boolean): void {
		this.disableOrganic = value
	}

	public setAttributionParams(params: { [key: string]: string }): void {
		this.attributionParams = { ...this.attributionParams, ...params };
	} 

	public setFacebookAppId(value: string): void {
		this.facebookAppId = value;
	}

	public setAndroidId(value: string): void {
		this.androidId = value;
	}

	public setRegion(region: AppTroveRegion): void {
		this.region = region;
	}

	public setAppID(value: string): void {
		this.appId = value;
	}

	public setEncryptionKey(value: string): void {
		this.encryptionKey = value;
	}

	public setEncryptionType(value: AppTroveEncryptionType | string): void {
		this.encryptionType = value;
	}

	public setDeferredDeeplink(value: boolean): void {
		this.apptrove_deferredDeeplink = value;
	}

	public setSSLPinningEnabled(value: boolean): void {
		this.sslPinningEnabled = value === true;
	}

}

export class AppTroveEvent {

	private eventId: string;
	private orderId: string;
	private productId: string;
	private currency: string;
	private couponCode: string;
	private discount: number
	private param1: string;
	private param2: string;
	private param3: string;
	private param4: string;
	private param5: string;
	private param6: string;
	private param7: string;
	private param8: string;
	private param9: string;
	private param10: string;
	private param11: string;
	private param12: string;
	private param13: string;
	private param14: string;
	private param15: string;
	private revenue: number;

	constructor(eventId: string) {
		this.eventId = eventId;
	}

	public setOrderId(orderId: string): void {
		this.orderId = orderId;
	}
	public setProductId(productId: string): void {
		this.productId = productId;
	}
	public setCurrency(currency: string): void {
		this.currency = currency;
	}
	public setCouponCode(couponCode: string): void {
		this.couponCode = couponCode;
	}
	public setDiscount(discount: number): void {
		this.discount = discount;
	}
	public setParam1(param1: string): void {
		this.param1 = param1;
	}
	public setParam2(param2: string): void {
		this.param2 = param2;
	}
	public setParam3(param3: string): void {
		this.param3 = param3;
	}
	public setParam4(param4: string): void {
		this.param4 = param4;
	}
	public setParam5(param5: string): void {
		this.param5 = param5;
	}
	public setParam6(param6: string): void {
		this.param6 = param6;
	}
	public setParam7(param7: string): void {
		this.param7 = param7;
	}
	public setParam8(param8: string): void {
		this.param8 = param8;
	}
	public setParam9(param9: string): void {
		this.param9 = param9;
	}
	public setParam10(param10: string): void {
		this.param10 = param10;
	}
	public setParam11(param11: string): void {
		this.param11 = param11;
	}
	public setParam12(param12: string): void {
		this.param12 = param12;
	}
	public setParam13(param13: string): void {
		this.param13 = param13;
	}
	public setParam14(param14: string): void {
		this.param14 = param14;
	}
	public setParam15(param15: string): void {
		this.param15 = param15;
	}
	public setRevenue(revenue: number): void {
		this.revenue = revenue;
	}

	setEventValue: (key: string, value: string) => void
}


@Plugin({
	pluginName: 'AppTroveCordovaPlugin',
	plugin: 'com.apptrove.cordova_sdk', // npm package name, example: cordova-plugin-camera
	pluginRef: 'cordova.plugins.AppTroveCordovaPlugin', // the variable reference to call the plugin, example: navigator.geolocation
	repo: 'https://github.com/ApptroveLabs/cordova_sdk', // the github repository URL for the plugin
	//install: '', // OPTIONAL install command, in case the plugin requires variables
	//installVariables: [], // OPTIONAL the plugin requires variables
	platforms: ['Android', 'iOS'] // Array of platforms supported, example: ['Android', 'iOS']
})
@Injectable()
export class AppTroveCordovaPlugin extends AwesomeCordovaNativePlugin {

	@Cordova()
	initializeSDK(config: AppTroveConfig): Promise<void> {
		return;
	}
 
	 
	@Cordova()
	trackEvent(event: AppTroveEvent): Promise<any> {
		return;
	}

	@Cordova()
	setUserId(userId: string): Promise<string> {
		return;
	}

	@Cordova()
	setUserEmail(userEmail: any): Promise<string> {
		return;
	}

	@Cordova()
	setUserName(userName: any): Promise<string> {
		return;
	}

	@Cordova()
	setUserPhone(userPhone: any): Promise<string> {
		return;
	}

	@Cordova()
	setDOB(dob: any): Promise<string> {
		return;
	}

	@Cordova()
	setGender(gender: any): Promise<string> {
		return;
	}

	@Cordova()
	setUserAdditionalDetails(details: { [key: string]: any }): Promise<string> {
		return;
	}

	@Cordova()
	parseDeepLink(uri: any): Promise<string> {
		return;
	}

	@Cordova()
	fireInstall(): Promise<string> {
		return;
	}

	@Cordova()
	getAppTroveId(): Promise<string> {
		return;
	}

	@Cordova()
	isAppTroveIdReady(): Promise<boolean> {
		return;
	}

	@Cordova()
	getAd(): Promise<string> {
		return;
	}

	@Cordova()
	getAdID(): Promise<string> {
		return;
	}

	@Cordova()
	getCampaign(): Promise<string> {
		return;
	}

	@Cordova()
	getCampaignID(): Promise<string> {
		return;
	}

	@Cordova()
	getAdSet(): Promise<string> {
		return;
	}

	@Cordova()
	getAdSetID(): Promise<string> {
		return;
	}

	@Cordova()
	getChannel(): Promise<string> {
		return;
	}

	@Cordova()
	getP1(): Promise<string> {
		return;
	}

	@Cordova()
	getP2(): Promise<string> {
		return;
	}

	@Cordova()
	getP3(): Promise<string> {
		return;
	}

	@Cordova()
	getP4(): Promise<string> {
		return;
	}

	@Cordova()
	getP5(): Promise<string> {
		return;
	}

	@Cordova()
	getClickId(): Promise<string> {
		return;
	}

	@Cordova()
	getDlv(): Promise<string> {
		return;
	}

	@Cordova()
	getPid(): Promise<string> {
		return;
	}

	@Cordova()
	getIsRetargeting(): Promise<string> {
		return;
	}

	@Cordova()
	updateAppleAdsToken(token: any): Promise<string> {
		return;
	}

	@Cordova()
	createDynamicLink(value: any): Promise<string> {
		return;
	}

	@Cordova()
	setMacAddress(value: any): Promise<string> {
		return;
	}

	@Cordova()
	setIMEI(value: any): Promise<string> {
		return;
	}

	@Cordova()
	resolveDeeplinkUrl(url: string): Promise<{
		url: string;
		dlv: string;
		sdkParams: { [key: string]: any };
	}> {
		return;
	}

	@Cordova()
	sendFcmToken(token: string): Promise<string> {
		return;
	}

	@Cordova()
	sendAPNToken(token: string): Promise<string> {
		return;
	}

	@Cordova()
	subscribeAttributionlink(): Promise<string> {
		return;
	}

	@Cordova()
	updatePostbackConversion(conversionValue: number, coarseValue?: AppTroveCoarseValue, lockWindow?: boolean): Promise<string> {
		return;
	}

	@Cordova()
	waitForATTUserAuthorization(timeoutInterval: number): Promise<string> {
		return;
	}

	@Cordova({
		observable: true // This allows callback-based events
	  })
	  setDeferredDeeplinkCallbackListener(): Observable<AppTroveDeepLink> {
		return new Observable((observer) => {
		  cordova.exec(
			(res: any) => {
			observer.next(new AppTroveDeepLink(res));
			},
			(error: any) => {
			observer.error(error);
			},
			"AppTroveCordovaPlugin",
			"apptrove_deferredDeeplink",
			[]
		  );
		});
	}

	@Cordova()
	storeRetargetting(dob: any): Promise<string> {
		return;
	}
}
