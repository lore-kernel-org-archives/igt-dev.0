Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D2F606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 09:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JORmj3vh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4440310EA6A;
	Tue, 22 Dec 2026 09:38:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48ECC10E46E
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 09:37:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797932265; x=1829468265;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=0kYfdz0sK0MZp+Z6/slLmVFdNVHDEo2Xa0VPnR/ZWlw=;
 b=JORmj3vhLTScnbCUxJlwbFUazDsWRywr6BL8nuyjbVB7/iYntGi48dOk
 shPn70gAkGfBWOFAicIMkRtohOyzNG6wK/Ht1NQzwUpYIDf1yzQgUNSTy
 lZ9vMHoSR+3vTOMzjP6WJljPi1oaO5MV9QolTdZE8VPFo8ZT8RCHt+zHd
 nPv8EwRc+lEjR5lNj0fa7F3OyRSPCeD1PWt8UuIqNmqjaHWCwRgICoeWF
 3KjxhsmjXSJ4IwK6bHKjq9qDBzoAmaPOd3bqMrcGb6sRBGZPd+y5fScvn
 aPMOkwRkRR9tAlzcOusGwhE/ePEBwkgxky7PnbFXS5r8xSzH97kITAp4y Q==;
X-CSE-ConnectionGUID: 8q5LXAYDTH+kEcZSO6pZxQ==
X-CSE-MsgGUID: 3AJFVCwjSnuzt6OvMLDIug==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7060231"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7060231"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:37:43 -0800
X-CSE-ConnectionGUID: S8qvHjEJQbGQbvzZiDdxoQ==
X-CSE-MsgGUID: +vouHbAWS7ScKDTAbgVEtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19040185"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:36:06 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 01:36:05 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 01:36:05 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.67) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 01:36:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cBqtlrHiJY7fC6jP98DAEbxtvtm5Gn+xQyiGw384rCI5LxNdw0znNlMvYzrLYM2HFRcxJsBJWahvCxXr+p+1R/kXHvxBSZA6fT6J7Xqm6AYfhLXLADjuoPx6rvhhrHzs8VutLwBxdiWSFZ4NbuE9ISS9glW+OJejsJYgaGxr01/wyQ9EbxIqyzY07yspznr+s5oBcsURH95KCw1Y9j0Lzw6yJTkOQHTVjN/zMaxkfwDHXJ4nqF0AgLP6dgjarCHubiS3vRos+h3FuEiVwWXNF4uQClHfNRGjGZu7fGnOS7UyPk+lX1qV3R9QA+ejg99y3xGpUA2myBaS5TOesoyNYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0kYfdz0sK0MZp+Z6/slLmVFdNVHDEo2Xa0VPnR/ZWlw=;
 b=zSV9B3O8ENObCtmjJKQIanp3QFnYOIwGUw9/jJtIg8y+504/gJnqrirO776qvae6DwsDyjH8UOSiCimojCOc4fqj1I21CkwGGJMkZfcnhG+VjpbcuWuTZkwcRwn9ILoXw27VVInr80LhnX+78kHdkCHnTZeXfCpbstGlXIm0HSfxmLyBSf0pwWep7ko6xbo1yJnb/B7hh8ms0FhM+wxnBeXNXP5qSQvbNuMLe5bmLODSoo+IiiPhumKqJQXQNjpHnmReUjrj23dBcsAr/gmBE7ciQN2vWIors7yXts4f5WRyJPqiVluFsWF4Cgv5UwiyQ8IIwI11dgF3hmKK6Bm/fA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB5325.namprd11.prod.outlook.com (2603:10b6:5:390::19)
 by IA0PR11MB7281.namprd11.prod.outlook.com (2603:10b6:208:43b::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 09:36:02 +0000
Received: from DM4PR11MB5325.namprd11.prod.outlook.com
 ([fe80::a1ba:c191:333b:b6a0]) by DM4PR11MB5325.namprd11.prod.outlook.com
 ([fe80::a1ba:c191:333b:b6a0%5]) with mapi id 15.21.0709.015; Tue, 22 Dec 2026
 09:36:01 +0000
From: "B, Jeevan" <jeevan.b@intel.com>
To: "Hogander, Jouni" <jouni.hogander@intel.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
CC: "B S, Karthik" <karthik.b.s@intel.com>
Subject: RE: [PATCH i-g-t v2 3/3] tests/intel/kms_psr: Add PSR1 force joiner
 toggle and invalid pipe tests
Thread-Topic: [PATCH i-g-t v2 3/3] tests/intel/kms_psr: Add PSR1 force joiner
 toggle and invalid pipe tests
Thread-Index: AQHdkVjHypgfBZkNC02nG3HUyZpbi7doyWmAgAADXsA=
Date: Tue, 22 Dec 2026 09:36:01 +0000
Message-ID: <DM4PR11MB532534C74200EDD2E9F2ABF99058A@DM4PR11MB5325.namprd11.prod.outlook.com>
References: <20261221143616.1579260-1-jeevan.b@intel.com>
 <20261221143616.1579260-4-jeevan.b@intel.com>
 <e047d6c832718baef35156a00e5beec57f7f7626.camel@intel.com>
In-Reply-To: <e047d6c832718baef35156a00e5beec57f7f7626.camel@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB5325:EE_|IA0PR11MB7281:EE_
x-ms-office365-filtering-correlation-id: f76ae8ae-d01f-4c26-0fa8-08df600efe13
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|4143699003|5023799004|56012099006|6133799003|22082099003|18002099003|261022105027099003|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|38070700021|10067099003;
x-microsoft-antispam-message-info: jwyEt4BHZo6n96T26Gs8t3ziiiU5mfv35o2lZ0HJWRhdFCCftbpEk8mX/LJOFbTNn+V08wiy9C8bCS8mes8u+PqU37564s1S1Mq2SzmxKO2Wm2nx3u9irSt5VXosnUrIBAd5HyPVfQH/tGMVvuC9sqp2Emf4EJlxS24IIW7wSAYgrQsxYekZGv1X62y6dbH1y+fW6LoGXLcdtSJyPlX31iy3NCck/8OShlVRKJVpdDuscB5vEM51ggZRVxiKTvuRhIGtv6qm8O6G0LQd6nRLj37gwNcdcSz/ynrTbVauFUf/bOlXKvjIJJM9udTi3TYXB3GJx7erSNLR6w8sv1qUDdUlcRfGnOtMMqih880rlmNrMNUY4UhqqQK9HmO5VSlm75OiaUdFTT/pGOZ0gZjsQ8eNRJupU8syNDgiQRofxmxMZN+Ls4aBC2EocQQ0mHoUgizwGIBCVxPuuNACAamnFIJNSPyFv+ZwG8hPDgLfCTe6dfa4qbeAGM0QqjVDQgpFqNX4Qv8CzCixyx455h5o/DJozaLDD2eYY47DLFEep3mUNxnygTeu7160Hs33tBpSHXEwJwcO9c2L6zcSZ+4uCssARltxFuVECq8cxIj6udshFbZ+HMe79SAokHyXIv6EmipI4XyOYbthBh+cZVhfnxIki+WXPWZ9K0nOue8FhipWMPojMxW3jqdh7Ij9sUv34TVELyJy/CMNsfWYBHMDukPXgRX7MxxVFrvCOqV17ZU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB5325.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(4143699003)(5023799004)(56012099006)(6133799003)(22082099003)(18002099003)(261022105027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(38070700021)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?amdPKzVWMjFtV3FGaU1vdU43cHRtNGMxSjJaRUtBVittMTBGNWhtOUp2NWRP?=
 =?utf-8?B?ZE1BNzk2WlNEbDRxTjV2RldIeDZ3a0FSQUozOURmSVJVeDJmVmswY25FRWo5?=
 =?utf-8?B?aXk0NS8rZy9HLzArWXVOVS9CNEQxYXpDaGtVd2RYdUY2SEpKdnpld2xla3Zn?=
 =?utf-8?B?YllEalN4YURmUVIyVm94aUV4YnNWK0xJWHl6dlFRdDF3b1l4aTU4SHBSVTR1?=
 =?utf-8?B?eGNKdmlQWlF5cEI3VTM1aXVyZlRWVThneGczT2FySnJ3M0Ntd0ZxckJyekRv?=
 =?utf-8?B?UXFId3pWM2Z0ODN6Q2JEWDExSzdLVjJMdnBpRjhMcEUzQW55Q0ZaVGFPWVFx?=
 =?utf-8?B?dm9JeDBNUzhadVFWZGpVSG4yRnNlMjZRa01TS0hIYzNCMlRaUG4wUDJHdDNi?=
 =?utf-8?B?cjV4YXN3aFp2SEJTbkRkeWk0K0RKaVd4Smt4eEZ6cmhwdUMrS3JTL0lSb212?=
 =?utf-8?B?V0NQc0xJUkQyRHNjTGdscllPVndJNFBHTjZaUGs2SmxuUmNtdE5tWmxoRldu?=
 =?utf-8?B?d2c1MzJBWTBnTTRhYVBFZ2FtWktvbVJKN0JMR3B2eG9rMCtva1p5QWtQUjl5?=
 =?utf-8?B?SUhZbDVmSTY3UXA5dm95Tytrejgwc2JjOEsvM2FaQjhlZHh5eTg0NW5uV21v?=
 =?utf-8?B?RjVITXl0NEQwOWJvZ3pjWDMyTnZJdnlnSFNIK1ZwMHhZa3VrY1VzWTdTSzNu?=
 =?utf-8?B?QkJ1RFU0aVdrZmw3dzFtV3ZwbGZWS29MWDZISGNvaDB3QXhweSsrSTk4eHM3?=
 =?utf-8?B?dDBwT3o2QjRIdGhZcFZUYm9QS3VWZHFGb1ZSRjZTRHd0QWc4UUd5L0FhQjU5?=
 =?utf-8?B?MGFmMW5TUUM0M2dZTGh4RDFQczFHcjcrZEc0NVJkWUJsZDl2cUdwczFpRGdv?=
 =?utf-8?B?MTc4YVZ4SG1jU2hKaUpmVjZWQ0hoblpYc3pFK2VSL09ZL2V3czlQWkNnODRw?=
 =?utf-8?B?WTBkNTdWWHNTMWw3RytQbTFwbmo5RkZVUHJrVUhuTyticG9rNkpzcFdKQmlq?=
 =?utf-8?B?anptbEpNaFhTR253ZlF2N3VYcVpoNDhSdFUzOFpYcHRWcU0wNkVHNW9jZGNQ?=
 =?utf-8?B?b0xMdU4xSmNxY1dPd1JocG9FU3FPbmxsVDcvcVk5cExwcW5QdTVPZ0JEWGtp?=
 =?utf-8?B?WUVNRjN0MmE5aDQ4UE5QNFF5RndseXNWdUM1eGJnamxmNFNTc0lpY2FDRFVM?=
 =?utf-8?B?aERPcFpzcWhvb2VrM1NiWlc5dGpUNkVWcCtHMjBISkpYL0RzaWkzeVAvaGV1?=
 =?utf-8?B?WFphRXRLb3VBWkZkVTBWUlFMZm8xNFNZUlhmUE5kVlRSM0hIZXF2TGlSb0w3?=
 =?utf-8?B?YUZYZVlGZjVXZWM1SlRMWjFvMlZDMC9TZTQrMUZMVnUwem9vanEyQmlWQ3ZH?=
 =?utf-8?B?VTE2N3RscHBiUmlSN3RIYXRFMFZLNEFMRm1QOFE3SGJ5RTA3TzYzUjJsR2Uy?=
 =?utf-8?B?QUI1Y1FrQm5ua0g3Z1BrbjhiK0ErbTNxQm80SHU4MWdKY0dObVFXNytaeUZn?=
 =?utf-8?B?cHByNGpYYUZZN3FJaDlHSVYwRXV4dzhVVlRmSEgxQWViS0NiVXBMMVJxRzdU?=
 =?utf-8?B?N0ovUUZPYUU2TlJNdEtQajJNWnJBR0QyT1NlMy85aW1uY3VCanZldW1hYzhB?=
 =?utf-8?B?dWtiSVc2NCtSazZJN2tmUXpSRXZvQzJNNjlWakwxem9oQld3clhTNmtDb2cw?=
 =?utf-8?B?akYrd2RYYzNVQkZmU0lVMmdUdklKQWxzdE5wdkprcTdCYWtOb3drYnd5TFRQ?=
 =?utf-8?B?YVR5ZUJaQ2Q2SDRzYVNSMVQ1QmZUb3NNOHJzaVpZREdIei9ISlFSQ2szYXpr?=
 =?utf-8?B?cnJxWmpWakVhZXluUm1wNXptNzhueTVPcEZEZ0tQOU5WemFWaGZtK25KKzVY?=
 =?utf-8?B?OXF4TE1jY0Q3bGlSNXB5ZWlVayszMFZCYnVmVjhYZW1MWFRuNUJpLzlMK2tX?=
 =?utf-8?B?ZVFCWVgxSzVCUHJ3WXo0SDBQaDF1d3pKK3BadVdzSVNnMEFtT1AxRlVQVHV1?=
 =?utf-8?B?OHVydHJ2cm0xQ3ZkNUZxMFVWUmd2N1FmcFIxOW1pcWNYUzl6dFpxb0dDVzNz?=
 =?utf-8?B?YTZGWjM4VWJXVU9rd0ZWNTRwYm5UVTYvK0xIQmFLZ2tGVDRNSTBKUldrck1N?=
 =?utf-8?B?cUliTEdadndHYktRTVJSOW10bUJlZWNCeVhsaC8rV3NOTWtOU0QvdHlIZWN1?=
 =?utf-8?B?QWJjcU0vd0dFUkljZWdUVWxGTDRGMG9HZERDYTB3L2REMlkwSlBiS3FHVGY4?=
 =?utf-8?B?S0hvZkRuN3crem9Sd1dFaFlSWFkxdzdtWXhmWjkrV1U1a1hzcEYzQTJsU1VK?=
 =?utf-8?Q?g0FNafvH8dMNxqfnw0?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: U16GSHAvX22u53whKuteXFenp6id29oGcFIiGZRm2grELkIZ4qFeuSacr73lKTWezCgsKbIbiia20yNp1XU2SQrPvCtqYzsbRtk7B0NGneKdHl7UGin+/TtcjS44ERzUeBL67w9W0myE7XLiBBdYmhCgXvBUE2xk+kNrw0xTqsLxQEahXdmTUv673uctum0HCcvMHIVjX1gGro3HvtyfHDi9ZR9OwdUCEpa4v9UrTTsiXKOgSwhwor3xBcPC1EtcESSTmeS6flUWpoecTxt1sbMzN2Cq8yoMqpKGe3196RSLL7FQ23Kfe3+whD41TkrzEuGSJrfjg/JzDHT6BzJq+g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB5325.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f76ae8ae-d01f-4c26-0fa8-08df600efe13
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 09:36:01.8334 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BfMsJ0PlT8c40ytg7WQAjLUIeEzJ+3kJKND7wfmBvMdXPI+1z2+L2dR3puwT4PmmrXFDJ8NbQOtE/z1aP0iy0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7281
X-OriginatorOrg: intel.com
X-BeenThere: igt-dev@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Development mailing list for IGT GPU Tools
 <igt-dev.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/igt-dev>
List-Post: <mailto:igt-dev@lists.freedesktop.org>
List-Help: <mailto:igt-dev-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/igt-dev>,
 <mailto:igt-dev-request@lists.freedesktop.org?subject=subscribe>
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogSG9nYW5kZXIsIEpvdW5p
IDxqb3VuaS5ob2dhbmRlckBpbnRlbC5jb20+DQo+IFNlbnQ6IFR1ZXNkYXksIERlY2VtYmVyIDIy
LCAyMDI2IDI6NTMgUE0NCj4gVG86IGlndC1kZXZAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBCLCBK
ZWV2YW4gPGplZXZhbi5iQGludGVsLmNvbT4NCj4gQ2M6IEIgUywgS2FydGhpayA8a2FydGhpay5i
LnNAaW50ZWwuY29tPg0KPiBTdWJqZWN0OiBSZTogW1BBVENIIGktZy10IHYyIDMvM10gdGVzdHMv
aW50ZWwva21zX3BzcjogQWRkIFBTUjEgZm9yY2Ugam9pbmVyDQo+IHRvZ2dsZSBhbmQgaW52YWxp
ZCBwaXBlIHRlc3RzDQo+IA0KPiBPbiBNb24sIDIwMjYtMTItMjEgYXQgMjA6MDYgKzA1MzAsIEpl
ZXZhbiBCIHdyb3RlOg0KPiA+IEFkZCBwc3ItZm9yY2Utam9pbmVyLXRvZ2dsZSB0byB2ZXJpZnkg
UFNSMSByZS1lbnRyeSB3aGVuIHN3aXRjaGluZw0KPiA+IGJldHdlZW4gam9pbmVkIGFuZCBub24t
am9pbmVkIGNvbmZpZ3VyYXRpb25zLCBhbmQNCj4gPiBwc3ItZm9yY2Utam9pbmVyLWludmFsaWQt
cGlwZSB0byB2ZXJpZnkgUFNSMSBzdGF5cyBkaXNhYmxlZCB3aXRoDQo+ID4gam9pbmVyIG9uIHBp
cGVzIG90aGVyIHRoYW4gQSBhbmQgQiwgYXMgdGhlIFBTUjEgcG9ydCBtdXN0IGJlIG9uIHBpcGUg
QQ0KPiA+IG9yIEIuDQo+IA0KPiBBZnRlciB0aGlua2luZyB0aGlzIG1vcmU6IElzIHRoZXJlIGFu
eSByZWFzb24gd2h5IHRvZ2dsZSB0ZXN0IGNvdWxkbid0IGJlIHBhcnQNCj4gb2YgdGhlIG1haW4g
bG9vcD8gWW91IGNvdWxkIGp1c3QgY2hlY2sgVE9HR0xFIGZsYWcgaW4gcnVuX3Rlc3QgYW5kIHBl
cmZvcm0NCj4gdG9nZ2xpbmcgdGhlcmUuIFRvZ2dsZSB0ZXN0IHdvdWxkIGJlIHVzYWJsZSBmb3Ig
UFNSMSwgUFNSMiBhbmQgUFIuIEFsc28gcHNyLQ0KPiBmb3JjZS1qb2luZXItaW52YWxpZC1waXBl
IGNvdWxkIGJlIGNvbnNpZGVyZWQgYmVpbmcgbWVyZ2UgaW50byBtYWluIGxvb3AuIFRoYXQNCj4g
bmVlZHMgcXVpdGUgZGlmZmVyZW50IHNldHVwIHNvIGhhdmluZyBpdCBhcyBzZXBhcmF0ZSB0ZXN0
IGlzIGFyZ3VhYmxlLg0KPiANCj4gQlIsDQo+IEpvdW5pIEjDtmdhbmRlcg0KPiANCkFncmVlZCBm
b3IgdGhlIHRvZ2dsZSB0ZXN0LiBJbiB2MyBJJ2xsIG1vdmUgaXQgaW50byB0aGUgbWFpbiBsb29w
IGFzIGENCmZvcmNlLWpvaW5lci08bW9kZT4tdG9nZ2xlIHN1YnRlc3QsIHdpdGggdGhlIHRvZ2ds
aW5nIGRvbmUgaW4NCnJ1bl90ZXN0KCksIHNvIGl0IHJ1bnMgZm9yIFBTUjEgYW5kIFBTUjIuIEkn
dmUgbGVmdCBQUiBvdXQgb2YgdGhlDQpqb2luZXIgdGVzdHMgZm9yIG5vdy4NCg0KRm9yIHBzci1m
b3JjZS1qb2luZXItaW52YWxpZC1waXBlIEknZCBrZWVwIGl0IHNlcGFyYXRlIGl0IG5lZWRzIGEN
CmRpZmZlcmVudCBwaXBlIHNldHVwLCBleHBlY3RzIFBTUiBub3QgdG8gYmUgZW50ZXJlZCwgYW5k
IGlzIHNwZWNpZmljDQp0byB0aGUgUFNSMSBwaXBlIHJ1bGUuDQoNClRoYW5rcywNCkplZXZhbiBC
IA0K
