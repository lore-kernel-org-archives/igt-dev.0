Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FBB2606A33C
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 08:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hqMV/J7W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30ACC10E338;
	Fri, 18 Dec 2026 08:32:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94FE7112002
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797582692; x=1829118692;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-id:content-transfer-encoding:mime-version;
 bh=kjjwKEuaw1bt/U02p1BoB8GUqsG9hL6C4pnE9TlM3aY=;
 b=hqMV/J7Whi8hjzduDgm9ovFRkh6ZsWK4+xDnhWahTBsJqPRVEfCjJ2Eo
 7Xba5dJtnxhnnGkGxPr16/s03Qh6wcqtGqc8Q5/8nPY9cyWL5Mz/w8H5/
 HI8HD6XloQ4NUIK7Etn27RTQzPf/sJKHGu3E66p66Z/ZOssSxBrtNYZOU
 LWl0WxRWtPkNfntZ/I0n/1Xf+Yt0UjqD1ft4BSfAGtyW+J8MHXhOOyYoQ
 yGf+VJR3dM02Xz39Ka5LFwn1NCgdR5wB2zmfXTwDjWKH4rcrcdJdc5n64
 N8Dm9bLbf9kJ48uh6wFmf+9Uk0kMm9goOmDKj/lQNFff1td2Uy0GSx81d w==;
X-CSE-ConnectionGUID: XmTQ+J2nTZibSJyLkIHc3A==
X-CSE-MsgGUID: M8kAyGjpSSSrrEO2dv1OQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6726891"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6726891"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:31:31 -0800
X-CSE-ConnectionGUID: 8P4vLDSSSqeQr5ZtXDoO9A==
X-CSE-MsgGUID: zPc9jvvFTiOdh/j53Luo9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18202775"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:31:31 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:31:30 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 00:31:30 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.68)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:31:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A7LOnrn/kGEolXTTMwHApiNNQcytRPaLNdzb8041Av/K4eOlPc8hRpeG+Ic+p6hkWU3KYTZgujF6lyZ4rtf5LoYSbcxMaZlSRWzEgzu7K/bY9cOnNTMdfd1VqGNocMcFUevxQ5epnQr6v0eNEtSyX3aVgZNvKj3RUGN7PxCgXQLrfXqf8Uhl5BqpEl83yGIkqh6W2mRa4NVWjt6RKZCdOLnKWFfC68IZzSaGjglGOBqlG3pS6o5mE6GoM9aew9IukalPOp0A4a5o9ubsbg36iBbKy3t3s94S9FmeXQVIqTJ9T5+aTPne7PF5xfMbif2vsUHr6fd7e6iRBh6G4aQx3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kjjwKEuaw1bt/U02p1BoB8GUqsG9hL6C4pnE9TlM3aY=;
 b=fc0fFoIjVpLO1IuGjqfUcmq6r62zpCfCe4/sCvizj9E9UwyeqwSXymtJTVHyV9N2KSkbjLLota9GK27gSXq//rrGykiDu68EkEwdrC7sOh6HawKYnem1ZVXcNYnsrMswSmlbZpUwVjRMHrDvqUVSIlDP+piCLNxlk59x/HlmuEuHzG/TLXgjrGqCgMhZJ+CJl/QXZIGLUZsRa2qPRWZparVFZrPsDlvJpKRA2/JHmMG/tKZoqqRzt+MWHgpakUZe11memaO6B+vrt3XnHIMoJ6VPja9fJYMOlrEE4mNFsLSXQz5A4voID5vPFFg9ohXWvXj2HcCPNu0QxRaMwLVtBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 SJ5PPF1FF629472.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::818)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 08:31:20 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 08:31:18 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>, "B,
 Jeevan" <jeevan.b@intel.com>
Subject: Re: [PATCH i-g-t] tests/intel/kms_psr2_sf: Compare display version,
 not devid
Thread-Topic: [PATCH i-g-t] tests/intel/kms_psr2_sf: Compare display version, 
 not devid
Thread-Index: AQHdjrBeRYGz7k7k40WhddUboh5Q37diduoA
Date: Fri, 18 Dec 2026 08:31:18 +0000
Message-ID: <2221a4bd37e3106f0512edb75826318cc833a255.camel@intel.com>
References: <20261218052553.1183173-1-jeevan.b@intel.com>
In-Reply-To: <20261218052553.1183173-1-jeevan.b@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|SJ5PPF1FF629472:EE_
x-ms-office365-filtering-correlation-id: da6d2288-727f-45d6-6a5f-08df5ce149b3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|56012099006|11063799006|261009223027099003|3023799007|38070700021|18002099003|22082099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: UAWg0P9X68x6HgRWWBJt+kQjg5oPXDpSAuzZvXfJeJPlGfJXR2vOfNTGVJ9YxceYbNN30BdCE8QDc5HZuImV6FVwQSosIoCsIV634myjdvO2Y+zySQGpTEXAT17OFYCqXw7txd0sq5SXILogfbq9wGLb7fSfGsHwygPPYHDw+6CCqiPyWyGI58KZMdCWPldzoXHRz2eZkBkeDrw+0sNhaFqZO91nvBSfutfBYYLqMi4UTouFQ0mCKjQFPbJDySJBBuXml/qXYAK2+uId06WvY5G/mvBi35vkB053YFnYB7Idj0C1i06PExm2uQnYNFWQKW+a+ACiHe8EMr+ZAXXpD0xr5KDksarR7FagriYZVEy+HbTgBRPyX2P19egJH2eotUvVtkA4eZLKZzTxMJtGYtYMfZFtfYTdrg0B3OlYhNn1do/A7S5nhY9Hir91UHYYWJ6UahmGvFWi+LCW+00EKe1W0E07OLibftxrSo++c7RKURAxnF8qaFyRHdvrNgy6YRazqRdr/inwsoAj8OnEYlWvBFImLx0uuUfqguSjL9ld/lFUNWAefiV0Yo44RBR1GUfvSx4Veao8QzW0WMePfKcfFQMsi2YEG5Fyr7RowZXIbJH2zRAkq33Sc+8hewgMx76i6V6dUbZ2jHkJXt5zQOCa/ZttCZJgqTDpQOERz99CviOyZFqux+7H/oGJmsdI2+ncc97iS9bKvAPBaZmU3NvEZqDGrIUt4SIfUfqJGpQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(11063799006)(261009223027099003)(3023799007)(38070700021)(18002099003)(22082099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?aU52MFF0anlQdGdTVysva2dtVFZaOWw3MzNCTHpNK3NLSEM2eU1wbllkQlZM?=
 =?utf-8?B?YmpwZkx3K0t5di9lazRPbEtEKzdmcFYwRThpald1MVlZREpVdjJwcUFydGor?=
 =?utf-8?B?WEVTOGE5Q0RhcU1qVVlvN0V4Tm44emIwZi82bGQ0WVFzbWxBdXJmenRjb04x?=
 =?utf-8?B?L1lOazlsWHk1Q3FEanJyNVBycHVCVXZWSVhITVZiS3dkQndzdGlJbnJKTmE1?=
 =?utf-8?B?dWdVbW13WDZpdldOQXhNcjdwZXRSbVNSdUs3SXowdVA2NDhHMWVKRkhpNkxo?=
 =?utf-8?B?c1NXLzNLZSt3MEZqVmF1cTBzN1pxbzdOTUpJQzFHTndmbEFqZmxKdkxDYnd0?=
 =?utf-8?B?dm1WbTFpalNLTzN5QmkxcGFLQVpJcHpodGIvbWZDcEJKTE1mSThEWUlCK0lL?=
 =?utf-8?B?VHIzVWE5ZHo0MmR4MFBvQXkxSGE2WTAvWkdRRXhscmhRNHRldmF1MVp0Sjkw?=
 =?utf-8?B?VGUydUsvdlRDQnNzSlRQckJTVi9ZcFFZTTFUOXBlck00YUJiUGE5cWFyS0xZ?=
 =?utf-8?B?ODdjRFAzUVhodEUvZXkxUnhZRXhDT0kzU2NPT1k3b25lckM0bVpCUlMrMFJS?=
 =?utf-8?B?ZkNudDVGQ2w5KzZhNGFTZzRBNFFlL1ZSaHBnT2ppRk9QN05IYWRnR3BlekRa?=
 =?utf-8?B?amdkZTJyWXNZQU5FMU1KSGxlTXh2WjYvWjFxQmpWM2Z6ZTVLWVJDZWN4aVp6?=
 =?utf-8?B?a1BoOE1KYm1uWFBFYzUvTVZ2bEo4ek05eU1EZUMrd0haOUxTRzlsK0dOZlEy?=
 =?utf-8?B?K3RPRm1ZOHRYL0ZKUjdzWkx4Njg4cnZLSDlWN2xTa0dOMG5tSzdIQmNsbGp2?=
 =?utf-8?B?MU53TlhNb2FSNkZWdWg0RnRubHhjOG5Pa21YM3VvN1ZON255RTB5bmdkTzJi?=
 =?utf-8?B?b09ib2NoanZzWnFJM1RGcWRNUFk3Um5FcERBYnRsSXc4R0FUQkxhcDB6WUQr?=
 =?utf-8?B?bmhYVXFVZXZ0L3Bkem5PMERWR1pJUTlzYlZnWlA1Y2E0T3FHREk0d3AvWVho?=
 =?utf-8?B?alZoc3BIUit5Z0V0VHYrenVsQnVDQ0JHTm95TTJpWlROL2ZVMFg3TDVtL3Rx?=
 =?utf-8?B?YWZEMnZFa2k4UkY5WWVtS2Rjc2dBak1rOW5LNFhWQWNOVzcrR25BeGxReDFw?=
 =?utf-8?B?bzBCTkVQWDRLMVlQdTNjd0oyMThza0IzMjFTSU0rcXBZcUZsQjMwYW5XajhU?=
 =?utf-8?B?cjFpODdCMFJaaXlMaExrZG1jL2E1VUxqNDM4T1NBdDVnWWVZeFl6SU1Wd3ZI?=
 =?utf-8?B?OFk3TkluTkE2M2M3aVpEY25BVFNaSmlMWTZJdEdGY002NnByU2oxV1BwT3RM?=
 =?utf-8?B?Rm5kVEMyVzZXOU1vT1RWdE5uUTZZNGJvMmpOUlg0TmNsWjNxUjFGSmEwVjhR?=
 =?utf-8?B?cStrTVRyQ3BJMGs3TkhSRnhVQUtMc0dhSk9XTFphaVlwL0xjNDhqWlNMYVAv?=
 =?utf-8?B?VUlYY3h2RUlSUDFZSlR1N05WbmpDT0VKOE1OaTY3NHZmYk5BZk9DeXEzV0h3?=
 =?utf-8?B?MXBZZkJ0M2ZxdzhDNm9KMUs2eXp6ajB3WDM2UjFXc3RqM3FFQmZHdC8wbnps?=
 =?utf-8?B?cHFaQ2NQckdiRlR3RWVPWTFjYWRnbExTekMzSXhnakc5ZThLRGNZSnlFZ1dl?=
 =?utf-8?B?MHB5N09FZjBocTR5WW0rMGFUYnRTUXJIWndMZkFlYkl5dGg0TTRXWVJJQ2RS?=
 =?utf-8?B?dk80TFh1ejVWc3dQUThVR1JGQXVtaitmQ0pzdjNDcWF2SitiTTJSa3JYaER6?=
 =?utf-8?B?THBIZ2loWU1KdU5Qc1A2OGJNNjZhUWljVnJTd2dGbjRlTytsQXBxOXNIamNB?=
 =?utf-8?B?dGluR2gyQjkvS3B6S1dJM2dYNXhQTGUzZVBHeVEveHRrUk5ob09STEI3UDgz?=
 =?utf-8?B?ZzRNYU9BeXordTJuRG1NcDRDTnBmdWFsT2VmUTVZNDg3TkJESndyK0pYVEZJ?=
 =?utf-8?B?MjR0alRjOE5iM0lXWWNwczQ3SkZBZmFtNG51Ym5MWllEZWVZRTNiNHptS1Jn?=
 =?utf-8?B?S25VOWdOOW5lOE1yTmVycUE1NlNwZ1hOQ0Ezb2txSWxzOWYrQS9zT2N1WENm?=
 =?utf-8?B?akhwdmg1MlJYRnYvdVorVjRHZEJqSkZCVmZsY0l3VFBndENhVzVPb2RpVzZ5?=
 =?utf-8?B?aHRURi9MdnJDbHI0WC9GeXlSS3B2MVQ3eDRrbkgxcEYzUzE2VDc3RVBwZXJa?=
 =?utf-8?B?VUVlRFJxV3J3Vy8zcDJRcjBkbnpJellZWDNZdTcvaFl0TS9HdHcwMWlBR3pT?=
 =?utf-8?B?RGdraGs0anJvV3lEMjRFUy9tckRsMVIyRmpSYllaTUM3MWM0d3BoMEZtUk0y?=
 =?utf-8?B?TGRtZWtrWEVreVhySFJOdXoxY0xycUsybHhJTFo1eTJ4eTkwTEgrM3RscUpN?=
 =?utf-8?Q?2tijvrNyhD3cfLSs=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E397928314C18144AA6CFBF35A136924@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: HkfHgIL0bPk0zpggN3HPzH6Uvn4FkBJKQZ46Sib+Z0lMF4kMcyEQyhHxHO/NiPgyTziTYmpaeClj8MuOmyFi6dytzvDOA/X0bNBnhKfn6rQwydK7ATAyZwHeGEWK+yuA3SKCU5w7FlKx6GI8G1/1f9XeWramLkTB6MK8v1SRveq22Eum/+4DlBQrmLDo2JrPZEzs1n7B64i4enttaIok+dGbXb2Q7Q/yRfBNodxy882oYI21wIpvlTWRkmmBDpr1gCJdzFZCmUOeNT99mOxUHwesOMxvByAIImnJVRtizd8yteea5t6iAbRACB/BgvMWIAr86SAcGE5U0LjkZtLrrQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da6d2288-727f-45d6-6a5f-08df5ce149b3
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 08:31:18.3736 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: AkW8C048oRhT17w0kVtnXoG0uEDHdxalc0/C8PVWnu9LBXb6vuw6KT3H2QGcGrOAOUliscdtDu1rRFhjKR9uerYQnO0EJuEwz5VxYLb1iOQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF1FF629472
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyMDI2LTEyLTE4IGF0IDEwOjU1ICswNTMwLCBKZWV2YW4gQiB3cm90ZToNCj4gc2Vs
X2ZldGNoX3BpcGVfY29tYm9fdmFsaWQoKSBjb21wYXJlcyB0aGUgUENJIGRldmljZSBpZCBhZ2Fp
bnN0IDE0LA0KPiB3aGljaCBpcyBuZXZlciB0cnVlLCBzbyB0aGUgUFNSMiBwaXBlIEEgcmVzdHJp
Y3Rpb24gZm9yIGRpc3BsYXkgPCAxNA0KPiAoZXhjZXB0IEFETC1QKSBpcyBuZXZlciBhcHBsaWVk
LiBVc2UgaW50ZWxfZGlzcGxheV92ZXIoKSBpbnN0ZWFkLg0KPiANCj4gRml4ZXM6IGM0MTIwNjdh
N2I1NyAoInRlc3RzL2ludGVsL2ttc19wc3IyX3NmOiBDaGVjayBwaXBlIGFuZCBvdXRwdXQNCj4g
dmFsaWRpdHkgZm9yIFNlbGVjdGl2ZSBGZXRjaCB0ZXN0IikNCj4gU2lnbmVkLW9mZi1ieTogSmVl
dmFuIEIgPGplZXZhbi5iQGludGVsLmNvbT4NCg0KUmV2aWV3ZWQtYnk6IEpvdW5pIEjDtmdhbmRl
ciA8am91bmkuaG9nYW5kZXJAaW50ZWwuY29tPg0KDQo+IC0tLQ0KPiDCoHRlc3RzL2ludGVsL2tt
c19wc3IyX3NmLmMgfCAzICsrLQ0KPiDCoDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyks
IDEgZGVsZXRpb24oLSkNCj4gDQo+IGRpZmYgLS1naXQgYS90ZXN0cy9pbnRlbC9rbXNfcHNyMl9z
Zi5jIGIvdGVzdHMvaW50ZWwva21zX3BzcjJfc2YuYw0KPiBpbmRleCBmYTcwOTBjZTguLjNmOWEw
MmU0ZCAxMDA2NDQNCj4gLS0tIGEvdGVzdHMvaW50ZWwva21zX3BzcjJfc2YuYw0KPiArKysgYi90
ZXN0cy9pbnRlbC9rbXNfcHNyMl9zZi5jDQo+IEBAIC0xMDQ2LDcgKzEwNDYsOCBAQCBzdGF0aWMg
dm9pZCBjbGVhbnVwKGRhdGFfdCAqZGF0YSkNCj4gwqANCj4gwqBzdGF0aWMgYm9vbCBzZWxfZmV0
Y2hfcGlwZV9jb21ib192YWxpZChkYXRhX3QgKmRhdGEpDQo+IMKgew0KPiAtCWlmIChkYXRhLT5k
ZXZpZCA8IDE0ICYmICFJU19BTERFUkxBS0VfUChkYXRhLT5kZXZpZCkgJiYNCj4gZGF0YS0+Y3J0
Yy0+aGFyZHdhcmVfcGlwZSAhPSBQSVBFX0EpDQo+ICsJaWYgKGludGVsX2Rpc3BsYXlfdmVyKGRh
dGEtPmRldmlkKSA8IDE0ICYmDQo+ICFJU19BTERFUkxBS0VfUChkYXRhLT5kZXZpZCkgJiYNCj4g
KwnCoMKgwqAgZGF0YS0+Y3J0Yy0+aGFyZHdhcmVfcGlwZSAhPSBQSVBFX0EpDQo+IMKgCQlyZXR1
cm4gZmFsc2U7DQo+IMKgDQo+IMKgCWlmIChkYXRhLT5vdXRwdXQtPmNvbmZpZy5jb25uZWN0b3It
PmNvbm5lY3Rvcl90eXBlID09DQo+IERSTV9NT0RFX0NPTk5FQ1RPUl9lRFAgJiYNCg==
