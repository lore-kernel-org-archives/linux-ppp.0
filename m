Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798550541;
	b=YHsSgL7GlNhUY0jD1NSheX21eq92fWoT6/GzxWFletSFBL4eBrM30O+Ol2f7/Gy4E3F2
	 LlVlxW39xeav3YYocs4LFCxrickZmnvoz5CL8ROaG2ZA+FuNw8vKBZQhS1JFhY3h00ZSz
	 PRo6dH88jTIbAzSsRW9iCm70WIDOpnfzl/iD2X6SskZMaPa82aCwFNA+dYlM8HFe6sGjB
	 vsJIpnnjGgYV/LjPUrddjWvALntfpIRxK6ckO8AiGtJGNeN97lbABX1hw+40QR7NFW1fu
	 LbHmOxqeYznWXgzKdGZ0e1I1zubYDvBGnvd5tsYpSqhO3lAEz+lNdqx2/LxuacO/7wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550541;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=uzfZojp/s3hjtdBlarQvB67+WmyRYbciW6pQN3qZNJU=;
	b=yjiijU+hj/r9Wfe2BwmQS4PubDde/CEwAo6jFv3l6EbVLGPtWY+JDDKvqkJPpYF9ogaL
	 eJMk+wBPj5xsxx9B6DyW+oqu7twAUmS/ZbXN31R2x0DLemJzo57RCCdmMniLaDNWgzyGs
	 6zx5GglF6vsA3OhHQNtjIhBim2fRStY8oyHbZZ6vZFHKz4dI+7xVas4ErrtvGTw8Ixr26
	 jweez3j9m28ZiQHa8ZBH+qn3MIpTiN1+yOopFAy8mQGDhAxylID9voVCt5TiNSrlfzZrq
	 6PcN6e/k9BDq674zi/4zYI7HMzGoIiRMt5WoPf6w4+F1m0Aat3lhx2IZuFejWHdSRMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="Ejl/moE8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.34
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazolkn19011034.outbound.protection.outlook.com [52.103.32.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADBD606A31F;
	Tue, 29 Dec 2026 13:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ADBD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Ejl/moE8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OHw7jpJYab8IhE3ZgzF/yHbfTu4fQ1Nptdn/2Hmn1PcnhwdbmVsIS9e//8ma3lsEKBc1gux5DsGKO3I1glzVJ+CbuIq6Gdfy8zNIRNSkhdHF/1eVQ39fuDyoWdolK4AgHNA9+n1vHhZDn630MMwM3edpM+gxoaXm+DJml+K4bgwRLrt6TvAT/pk+abvpdtaVe2EaKHfSdmpS3CSKvKy/gZp/maBujDOCHQIB53goSgThuK5EtnnzcRhVpIFi39iTpG8ZA8yj2F3yKib2WhNsabDR4pKC82xet+6ZnATcBKqlAgewx/dRhSMfwq7GRzPuDpKbhEzwYpLXgzxE5GPBAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uzfZojp/s3hjtdBlarQvB67+WmyRYbciW6pQN3qZNJU=;
 b=ecccdAZgdLQuO/igPN4lQ+xxBFhn+MBOsAAiqWLpbhFvoYFWrDQO8FCva4ldU4yU0GcEuazcd60husd8fgWuxfRtHlLzhmuX4rQpz+UCRWVvAEWZP1B04d/GJRUyEjbJiTTYhUgPaxF/7/R136J1K0JKCaKG0abH9OKFkP2TxTRUcXzwU1e4uvWkw1oFoYx0kx7g9TArKwaRbGWNkhXH831fGvGwpzLQSNr2ZR0ddxY9GwyMoq3LC1D3kz1iVG9Lgv02GSMYR0gaMYqcHCqwYbxw2lzEjUG7sX2GtiZSLNWbzjQskbNrJ7SL7eG5Zn1sTeNBaimmqIa3K6Kh23X3iQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uzfZojp/s3hjtdBlarQvB67+WmyRYbciW6pQN3qZNJU=;
 b=Ejl/moE8qDeEPzG19FoYoPWlMrau4e4lLQzYDOJ+Q35cRQfX6txBu1ArAOP0ROx86mqOL4lW1m4fNCRGnuA2q4ZHwuG4jPfRes9SzkwIwXX8AZixNIlG1+ZaPwxvb0RI4tOqV3d4TPF7qO8CjR4ZYVi5EWshaWcZC+XIiBrSYTJ2cSXaply22EsxqM23HlZJK+qcJmYKalx2t4LlbfF7FOYkK9JLjphnWPt04yrMvlUuK2UBLpJqt3+NQqTGrk0RfPElpZWzppp0gb9o3dSEAKqsMFxJrJshAySiB2sX6ClmT+7hcOb5KMOXikaag2zV+xuRew6j0+Qb/yOxqcam6Q==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by DB9P194MB2007.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 29 Dec 2026
 13:22:18 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 13:22:18 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Paul Mackerras
	<paulus@ozlabs.org>, Qingfang Deng <qingfang.deng@linux.dev>,
	"linux-ppp@vger.kernel.org" <linux-ppp@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: Re: [PATCH net] ppp: do not overwrite the frag_list of multilink
 fragments
Thread-Topic: [PATCH net] ppp: do not overwrite the frag_list of multilink
 fragments
Thread-Index: AQHdl5eg7h8LeG/bY0elr6S+7ULfJg==
Date: Tue, 29 Dec 2026 13:22:18 +0000
Message-ID:
 <DU4P194MB2971A826E0D59A9EEA3E8CBFA721A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261224-ppp-mp-v1-1-87254b45932a@jamessawyer.co.uk>
 <179844971018.179043.15342045624587635919@kernel.org>
In-Reply-To: <179844971018.179043.15342045624587635919@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|DB9P194MB2007:EE_
x-ms-publictraffictype: Email
client-request-id: d5b113be-c723-4176-a63d-3fdcfdd855ee
request-id: 7f5bfab4-7cad-4743-0e48-08df65aec32d
x-ms-office365-filtering-correlation-id: 7f5bfab4-7cad-4743-0e48-08df65aec32d
x-ms-exchange-slblob-mailprops:
 Vs63Iqe4sQkGaLwEdeYxLY7yqos8lGqVbmWF0RTADOfMnMRFlXic6VYOE/gJQatvOu7zuTEN8UZAkvqNkl77PjfhEvWryYM9xC+lz4dJBp2fHCNCgCUIWDyaTjaQ8KqUJwmAF1g5Xu6ak6qykcfsZ3sqsyztvFA/xTviv5qvgQR+BO25+kRVAQb4T71fgk12YGmTDHGAekYcfg7eK7Pxt7zhSKZSQ9yO1aG0eAEnxIX+iFUzkuNRM2azViAJi7NpcWiHG1Eb+/+CCQqw+SL4kqIZ28zD7u2qxr+4GHtx8FopnHxcxLYz5i/s8w+ADHYja5kvRDiMPrl3lE6+GCi7eix1YbLlEujTUu6KjULuWE0ir24BybOrnjbVUt/DtrUFYdtlN3dq7INFrMNSX81VFX1YewAriaQsbrWu8b8Eq/kI3+fz/fkPjNYEbVhbnh6s7p+oKzYO6S6LBZm3dStFdSVhgv4iVMKQ6avLqJutmxkq6TQt13eWKVOYm2xGdSN0UDkXMZJEEb232NZIuq4XvAIaEqprmQyTNslTpmkx7QwGFW7r1gWyx3bNcMD1A1xttJFSRNjnAqCS59cpB6lrTt5xCZ9mo9Ru9qER6bexNJMuPCFe4/XtLcII3KPxbAiNN6PEXZ5E1yzBnWNuLPkEyxOmEUPo8ONIUOw3dHeQhS235eo7aa5XQ/HSB4JdAIKme3yjVknQgz82CJmrAuPhPUXbPS3O7aNoY0ezE+KtqdY=
x-microsoft-antispam:
 BCL:0;ARA:14566002|55001999006|24021099003|12121999013|8062599012|38102599003|25010399006|4140399003|31061999003|19110799012|8060799015|24121999003|37011999003|15080799012|25031999004|22091999003|261223233016899003|40105399003|52005399003|12091999003|3412199025|440099028|102099032;
x-microsoft-antispam-message-info:
 =?utf-8?B?MlVSQlQvM2ZMZXBhbTBSaUZNZThBaUpoRUtOTHVadmZaV2daenVKa1AxRm5v?=
 =?utf-8?B?TEJncng1cksxL0N4QWt6ZnNhK01PemN6eHQ2S2R6NHRQV0pRUGhUNjVrNGZy?=
 =?utf-8?B?a214SkgrUWIzUTNpa2dlN3VyOVpoSWdYcVc1SzVwRjBxc1MvM0UxTjdXTXZ0?=
 =?utf-8?B?MUs2NzZHRUpEd1lJdXQvRHlEbzl2M0RzY0c1VEZqV01aaU5kNGsxTjFsbktL?=
 =?utf-8?B?emNoWGVYaE9mcC9obXhRdnRJMUt4OVVoY0pram90SFJwbGZwVnpCR2JmM0lH?=
 =?utf-8?B?MmZ2dWk5MkpoWW9jaUpwNWl2ZlUxUERBSG9hMnpnZmxCRGdBUEFBTFYzV1lm?=
 =?utf-8?B?dGhpdEVhc0dDcVJpK3I0V29IRnU5UnB5SlBaT2JDMDV3dXY4OUd3cFRyRExU?=
 =?utf-8?B?L05rQzQxUzQyTTZEeEh3OUJLMkRZakVDZjJ0UHR4SzMzaGVhTEQzU1lLQmRN?=
 =?utf-8?B?WG5YMWlmckg0cVE0T3k5d091TzJvTFFiOHdxSVR2OHdMV3h2SE9MaUtlVGMw?=
 =?utf-8?B?N3JNTzY0V29HYUI5a0pGNzNhSkQwdVpHSk15YUh0YlExbTBZdlVuOVhzWGtv?=
 =?utf-8?B?TTJzcXVmRTdVUUZtcXJDQ0pLb2JoMlE5RWNRMzM0TUMvQXhIclVYek9rRE1r?=
 =?utf-8?B?cWtrdzJUTG0weXNPVmhiWjZieEIybUQrTXBhU1VUTm1ZSVZ2cWZxeXZLMi81?=
 =?utf-8?B?NEMwWU5pOWZVWm9kMkJwNUVDWG9sWVBCbUkzOGtMaGlNSTc0VEpDUjNCbEhB?=
 =?utf-8?B?cG55dk1hMHZXTjl6RXFDNnVtNWtRS0tRSXE4eXRweDhaREJmMGVGOFQ1OVhR?=
 =?utf-8?B?Q1orQXQ3MWJnM1FBSmpTblhvdG1ZN0krYkNnUjE5WjNBdUN0OXg4ekJJaFQv?=
 =?utf-8?B?bEpxU0pYT1E3MVkrS3dYMDhmL1k3ZFRQOEVTWmpoNDlGRXZ2OElNakRHWkxw?=
 =?utf-8?B?T1dULzdraTJydjV2d1RnNko0aERVNEJzM1Z0Z28vVjUyVE1LeGpWRHcvdmRn?=
 =?utf-8?B?NktFaDEvQ29pSG9yR1QraldQQS80SU1zdW5nR3ZrOEgyVDZTWmtaNW1jTEtU?=
 =?utf-8?B?cnJOejFlUU4xSmdhYlBsSDYyZ1B2b3F5c1E1M3NUTXpwb0NHQ2FHODBmZ3hy?=
 =?utf-8?B?YUVzalJ5WTlKT1dacU1hc1pTbUQrWUZ1dUIwZmZUT3RIMnZPazJnaDY2aFdL?=
 =?utf-8?B?MGM2ZEtncUp6SjVBYy90My9SNUFNUTNFVVFZa2hidWxjb2dYVlh5cDIyTG1S?=
 =?utf-8?B?VmFPczVVUGttSWQ4Ty84R2N5M3ljL25lQzdaVFY1M2c0WjlQM2RGamZlOEg0?=
 =?utf-8?B?dTBZeEZvRGlSb3FxaDJHcWRPbldObVlGSEl2MWlBcjEvV0U0SlViWkVRVFBW?=
 =?utf-8?B?L3VpdWx0enNyZEgxcUw5Zm5GcVVaSmorbURtYWplSTY0QmMzUll1OVcreGpZ?=
 =?utf-8?B?ZkxTN2NsTmR6K0hZSFFEZTltWWwzTm40NXI0RlZYM0pwQnozRWZMS1VqOWxo?=
 =?utf-8?B?RXJpejhraTFCMjdnTy9USEV6eDZKZjhTNnFBSjJ5eDRuNnRmSlUyd2tzcVlU?=
 =?utf-8?Q?Xnf+X2WOL5S1vyKfqN0h6w7GKQdAzluxDi4LHXR7Q4Z7/T?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VjdqczBKN0lLQTRXN2plcW5BQkF4dnYvNUJrY1R5a29XbFpqRzk3UHZ2bnBl?=
 =?utf-8?B?ZnRGajRBSThoU3o0VGxkdEZRUkVMNzI4MXRiRUJMU3NJLzkxdmlVREp1cEJ6?=
 =?utf-8?B?ei9kVHlHcm5tNEFXeUJROERKWVlMWk1wOHA4NGt6cVJoWkZEWVR6b2JKU2N0?=
 =?utf-8?B?UjZOR080cm80UzlQY2V0blNyenBOb3ZHUTB2ZWJmbFpDbHAydlhEYTJQK2da?=
 =?utf-8?B?bTYyQ2JSV1BxK05hdUwrczRXMzFNUDJDZzA2TmpCU2tWTmRzMDV4Y09CZVdx?=
 =?utf-8?B?aWdMTGhSamRmRGFURXBKcmt1VnVpby9EM2pQS0wrMGhMSEtYWVBrVCsraG9F?=
 =?utf-8?B?Q0VNWk9vS09uL0RFUzVvc3FqbExRU2drZXJNMWQ3eHlwbXJaNUZudk82dDVV?=
 =?utf-8?B?N00yZ2pRUnZJdnFsT0JhNTU0RDYwZXgwN2dmcXdJb29VaVdUQ01GY3BjOVZ0?=
 =?utf-8?B?SmJnU2FKSDg4amNKQ3NjSElLbVZoQms3Zmlqa2haajFxeGE3OTFaRlp1SGdX?=
 =?utf-8?B?UGplL0MvS3k0RHowcnJKOUFDNnFKdTlUUzZhQmJNd3Jzd3JFajZvQ0M0OWJw?=
 =?utf-8?B?MFZsWlJpYytXa1JmS3hjNFZldUwwZmRHVjJab3pzeTJOWXZtbGJhdlF4YTNG?=
 =?utf-8?B?NllpdEwvcEt0NlNNSGJSSFRBSWR5b3BXM29hU3NqTTY5eVkybjdCcUk0cHRZ?=
 =?utf-8?B?MXo5V1hzaTl6cG1qeG5ZSUU4NjVGTnM1RHJoM2E3VjFQZ0hjYUtlbmFqei8y?=
 =?utf-8?B?Rk9rSWJUU1NHbjNqVWV4Z1JvZzNlYXVQZm5BREYzcWZFcXJpeTFKRVFidzEx?=
 =?utf-8?B?MXFueVRjdUFtb2pIM29YNnM0ditxL1AySkJjUE92cFpXQm1EUDdpOU83UUMr?=
 =?utf-8?B?a1ZIaUJEZnBPZ1M3TUl2WHhPVHRSU0h6WTVDY1hoNzczSFR1T1BkeTdXQm4w?=
 =?utf-8?B?UVV0b3F2QzF2QmpLWVJZN2NhWFZqbUNYVnByQXR0ZXh4NG9DUjcrVE0yNUcr?=
 =?utf-8?B?SEFDcVU1U0JoSmxzc0V3OUtIZUJwN2lUVWZCd0hhNE9hc3ByQXZFVWFxZ25w?=
 =?utf-8?B?UWFNbmtFZEZMa29vakF2aWFKeUxIc0NrMUc4MVB3S0VkU3BmN3NqM2dYQkN6?=
 =?utf-8?B?bTM0WlovYTZNVW00aGIzSXV3VS96Um01bWRSK0VSbUFpZ2ZjL09iNmZZMFFS?=
 =?utf-8?B?UDJGNEtadTFDZXVPZk1oSmh5WWsrU0VXU3ZMMWpUeXdoNGcrc0tSTUovSFFs?=
 =?utf-8?B?NlpUcTBIeDN1SDEvTnd3MjJZaTlCZlZ1ZUk1OUlGZnVCVk1yUUYvVmZ0Rk5n?=
 =?utf-8?B?VllrV09JaHZORm1yeE5jVlFzaUZFbWprTlgrc1dkL1BVZlh2VVZPTkJsWFZF?=
 =?utf-8?B?SHExa0Vrc21GYjIzSDEzaGdEd3JEMXpRZWp3WUY3QytaeE85WWZXK0RPLy8z?=
 =?utf-8?B?blJtSENPeXAySzU2aHVsemJnUzkybHFvcG4vVTNjZzNteWhkWS95SDZWaS91?=
 =?utf-8?B?U1k5d2gydVcxc09MQTVzYVZJLy9TaHpGMnZHQzlYb3RpRTNKY1hnNHpyZjNt?=
 =?utf-8?B?K1BiMWw4TEo4dkZEN2hQenNVb3BycTdUeFZUcEFWL0hOOGhiTzlyM1JIUklO?=
 =?utf-8?B?Wk90TWNKVW1pRi9YOXhRb2NmQmVPZWNLKzl6ekNmN3ZPMitPU1A3ZkhCaXpV?=
 =?utf-8?B?NnF2N1FRaXh5R2p6N3puVTNNYnRHSHVCNHY4S3U2RGlJVy9kNUFPanpma2lh?=
 =?utf-8?B?Tk5TWUo0dW9RV1A1Tk5KcWMzTFlwZWV1OUZ6M25xVlllYktHWVpMdEtVQ3VV?=
 =?utf-8?B?ZUM5b0tFZUhSN1haaEhjV1hOa0s2TmtpMjZraGlEbEd5alppWm5KQjBKWkw5?=
 =?utf-8?Q?l05EEK9Tietvg?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <8E9987405D0FB046944D92D969EA49F2@EURP194.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f5bfab4-7cad-4743-0e48-08df65aec32d
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 13:22:18.2561
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9P194MB2007

T24gTW9uLCAyOCBEZWMgMjAyNiAwOToyMTo1MCArMDAwMCwgbmV0ZGV2LWJvdCtzYXNoaWtvQGtl
cm5lbC5vcmcgd3JvdGU6DQo+IC0gW01lZGl1bV0gcHBwOiB1bmNvbmRpdGlvbmFsIHVuY2xvbmUv
bGluZWFyaXplIG9uIEJ8RSwgc3RhbGUsIGFuZCAhQiBNUA0KPiAgIGZyYW1lcw0KDQpWYWxpZC4g
SW4gdjIgdGhlIGNoZWNrIG1vdmVzIGFmdGVyIHRoZSBzZXFfYmVmb3JlKCkgdGVzdCBhbmQgc2tp
cHMNCmZyYW1lcyB3aXRoIGJvdGggQiBhbmQgRSBzZXQuIE9ubHkgZnJhZ21lbnRzIHdpdGggQiBz
ZXQgYXJlIHVuY2xvbmVkLg0KRnJhZ21lbnRzIHRoYXQgY2FycnkgYSBmcmFnX2xpc3QgYXJlIHN0
aWxsIGxpbmVhcml6ZWQsIHdpdGggb3Igd2l0aG91dA0KQiwgc28gdGhhdCBmcmFnX2xpc3RzIGRv
IG5vdCBuZXN0Lg0KDQpJIHRlc3RlZCB0aGF0IHZlcnNpb24gd2l0aCBLQVNBTi4gUGFja2V0cyB3
aG9zZSBmaXJzdCBvciBzZWNvbmQNCm11bHRpbGluayBmcmFnbWVudCBhcnJpdmVkIElQLWZyYWdt
ZW50ZWQgd2VyZSBkZWxpdmVyZWQgaW50YWN0Lg0KDQo+IC0gW0xvd10gcHBwOiBza2JfdW5jbG9u
ZSgpIGJlZm9yZSBza2JfbGluZWFyaXplKCkgY2F1c2VzIGRvdWJsZSBoZWFkDQo+ICAgZXhwYW5z
aW9uDQoNCkFsc28gdmFsaWQuIHYyIGNhbGxzIG9ubHkgb25lIG9mIHRoZSB0d28uDQoNCj4gVGhp
cyBpcyBhIHByZS1leGlzdGluZyBpc3N1ZSwgYnV0IGNhbiBwcHBfbXBfcmVjb25zdHJ1Y3QoKSBr
ZWVwIHVzaW5nIGhlYWQNCj4gYWZ0ZXIgZnJlZWluZyBpdCB3aGVuIHRoZSBmaXJzdCBza2Igb24g
cHBwLT5tcnEgaGFzIGEgc2VxdWVuY2UgbnVtYmVyIGJlZm9yZQ0KPiBwcHAtPm5leHRzZXE/DQoN
Clllcy4gSSB0ZXN0ZWQgdGhlIGR1cGxpY2F0ZSBzZXF1ZW5jZSBudW1iZXIgY2FzZSBvbiBhIDcu
NCBrZXJuZWwgd2l0aA0KS0FTQU4sIHdpdGggdHdvIGNoYW5uZWxzIGluIHRoZSBidW5kbGUuIEl0
IHByaW50cyAiYmFkIHNlcSIsIHRoZW4gS0FTQU4NCnJlcG9ydHMgYSB1c2UtYWZ0ZXItZnJlZSBp
biBwcHBfaW5wdXQoKSwgd2hlcmUgcHBwX21wX3JlY29uc3RydWN0KCkgaXMNCmlubGluZWQsIGFu
ZCB0aGUga2VybmVsIHBhbmljcy4gVGhpcyBoYXBwZW5lZCBpbiAyIG9mIDIgcnVucy4gVGhlIHNh
bWUgZnJhZ21lbnRzIHdpdGhvdXQgdGhlIGR1cGxpY2F0ZQ0KYXJlIGRlbGl2ZXJlZCBub3JtYWxs
eS4gVGhlIFBQUCBwZWVyIGNhbiB0cmlnZ2VyIGl0Lg0KDQpVcGRhdGluZyBoZWFkIHdoZW4gdGhl
IGZyZWVkIHNrYiBpcyB0aGUgaGVhZCBzdG9wcyBpdCBpbiBteSB0ZXN0IChvbmUNCnJ1biksIGFu
ZCBsYXRlciBwYWNrZXRzIHN0aWxsIGFycml2ZS4gSSB3aWxsIHNlbmQgdGhhdCBhcyBhIHNlcGFy
YXRlDQpwYXRjaCBpbiB2Mi4NCg0KQW4gQUkgYXNzaXN0YW50IChDbGF1ZGUpIGhlbHBlZCB3aXRo
IHRoZSB0ZXN0aW5nLCB0aGUgYW5hbHlzaXMgYW5kIHRoaXMNCm1haWwuDQoNClRoYW5rcywNCkph
bWVzDQoNCnB3LWJvdDogY3INCg==
