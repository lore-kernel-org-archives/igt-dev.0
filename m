Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5A8606A69C
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 11:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gUTIspB0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2188C10EB2B;
	Tue, 22 Dec 2026 11:43:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E4EB10EE75
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 11:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797939614; x=1829475614;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=82Jf8N0wxlWeEYD+rLSYYg624iJSCo7q/Ok8UVD8mKc=;
 b=gUTIspB0a4GJIr9qY/4953tMYJ04NjvonjQaSTzznv0ThBNneuo34eBr
 41xq2OdWcKwNRj32MfG1F5cPgyK3hH0Fc0G7296bFj0AsoBeyZLgLg8mX
 AP1TqQ1mnET/+c/qXRGjPG7tfPbpAOOtwnnUoJ2B4RG0q1o0GZF6JI84b
 Y7LQvkJOQ9cBAuvg6G1mLWFZYS+Y9e24EXEM2I3lUomsNuhmRLpGvwGPH
 q3jO6iUlzRurfGo1omz51Sj+1AcZ/j42EPBn06SW827sQ0LtP4tks+UnB
 nXd7WbIX9Wn2IcnzvxVCQcIEI9XC7FaBHFeDXwAfDM3Y73l5Dp+Iyw5v+ w==;
X-CSE-ConnectionGUID: c5RPhzicSO+G5317WxkHQA==
X-CSE-MsgGUID: PSDo2NlDSCSdSccpV2acSg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6958895"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6958895"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 03:40:13 -0800
X-CSE-ConnectionGUID: u4PEhfvgTv6n/BYtqcbIdg==
X-CSE-MsgGUID: wlz+llO8T4Krc8O8miKI1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="16790369"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 03:40:11 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 03:40:11 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 03:40:11 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.66) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 03:40:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=abDOQg738GBAH2WuLBKLdqca2as3xYs2Cp0BfDV05LkZSc7yHwgmf241VrpoLKKWMq30ojOttLK746uucBTXxAiDnadomPve5Pa3QNcWR4jCWaBWxJQcdvZWmft96VWofRfwWH0WRL5BlRlW3FYpQ8EZB/3Z8juOf6J7oTR8oq6eVWFfNraBarYqBCkbXylYl0NRhjTMW9KKDcx6KpYGXXv9SJ3Kuk9nG42t0jkiWuSAM2SvsgY1EIRwfIz4ejXCCrLOd7HGQW9a8Ia68S6Yyn9WYKvA71KakZnKN1IPdemM6QW1JFgtRM5Ye1EJoc359435JA+UT3gFE5hyDxo36w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=82Jf8N0wxlWeEYD+rLSYYg624iJSCo7q/Ok8UVD8mKc=;
 b=eoPTEj1OtEv7cmEwj5mIzx3jpu0GFrhMEqIfk/ugNqF39PdivZOez7HB+DqI54rLvlrcsRe1tdVPn41vp157oUHYsew50wCPU26ki1Irm4TNSABJDCFr9YlMw/jnBjTFq+79D/M0eTYgMyV58MRDZqSZ+vZ6JJbMwGPSA8Oj0719ppsLs72PyRH9pTPGfBPgr5YVGbf73IlT6HO7d3zNaxK00FlbBDwg8emzuGHrGMfHXC1fZf+/bEtEMnfIGX2F6t1roOn0HrGv3xlRS43rwdIxbZ9ybxEjsMmlZuLbs1hglKT/W5uAp0mdgiVFcZwNtfInVCfCzAWGXM2FfF+LsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 DM6PR11MB237608.namprd11.prod.outlook.com (2603:10b6:5:82::30) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Tue, 22 Dec 2026 11:40:02 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:40:01 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>, "B,
 Jeevan" <jeevan.b@intel.com>
CC: "B S, Karthik" <karthik.b.s@intel.com>
Subject: Re: [PATCH i-g-t v4 3/3] tests/intel/kms_psr: Add force joiner toggle
 and invalid pipe tests
Thread-Topic: [PATCH i-g-t v4 3/3] tests/intel/kms_psr: Add force joiner
 toggle and invalid pipe tests
Thread-Index: AQHdkgjnfxgzzE5eaUKQoNZEeApVTbdo7keA
Date: Tue, 22 Dec 2026 11:40:01 +0000
Message-ID: <92c1d75befc4b5123b8ecedbadc24b70a9f183a9.camel@intel.com>
References: <20261222113706.2029187-1-jeevan.b@intel.com>
 <20261222113706.2029187-4-jeevan.b@intel.com>
In-Reply-To: <20261222113706.2029187-4-jeevan.b@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|DM6PR11MB237608:EE_
x-ms-office365-filtering-correlation-id: 11db21b2-0682-4ed4-6015-08df6020504c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|38070700021|4143699003|11063799006|5023799004|56012099006|18002099003|22082099003|3023799007|10067099003|261022105027099003|261009223027099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003;
x-microsoft-antispam-message-info: hp1fKJVwF7MWXN+6IYPotfDhfm32beI8NT2U078Bhw1IHCj4GuO77RYUHqKJFbW8pYUORhuOq0d18eBSQqsp17xT+aBly8OmQKS4D3PBxi6AWHOYNrfT4ot6lBxZUcBIX1zIRFCrZvfA7tbmrqTXa2tqCs6y7HfXQjUmi6ZLyIVj9u7jj7tcF+GkUcRIAprOIlnv0XPXP6wpCDGnOJBOgp78DUlhBetxZcESAmaJy8u1XUhujzyjajlw7v10cEh02HfQOGTN7lnX62oLOvoBMtKevEsJ6rJPphbF0FRhTDXaz4pvjdYkFCOQxNXnh+DkZFo4V9BplZ0au2rCAqwEhOtBa8/KlANoZdqR7GJwlzrFwZKAjYUUE3cG5lBIv8plBh02XaBCUux/vo2S3D7SNtmpljkH8DlKJww7snxsxMszLiCtnUNPnrUa82423gmR5nNgJkmY0YHkP/w5Bqc4GtHbCXd7jp6TrSWBJnQlgBaUFYw35m7EsYUCic3NWJ5OROOA9gJRB10aBDx4wxhxxTPP0MeDzLcMdNjFKhZ1d6iza/7ErHN6eGj1v6+pGm4gpmLPB6w4W8CH/k9Gyx2qHGOLrdBIMYvyORE2cVl13RrplUfFvY45G4XfepAA4xWCR97sKVIsEpqVVCmhbMo+wTEThtpGQJGz4JzC7e23nzbPrsB9C1FD/zDWhrt+i4ALMditfTXHFCrSJI7IOP36elyTmZ7yAuu+Ow2Tp+n6QuI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(38070700021)(4143699003)(11063799006)(5023799004)(56012099006)(18002099003)(22082099003)(3023799007)(10067099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WTB3alh2QXloaXJEVnIvTTVmczIrdE53Um01RmhjdG1hSmZ3eVVZR2ZBVS85?=
 =?utf-8?B?amxOWlA0UzY0MC8ycVZablF3RnNZUm9OZFMxMDJsbTNrb3FrNDFNTVhpbnh0?=
 =?utf-8?B?YUxNV3g1R2dkelc1V0tsUVFxaWgyOGF4STZqWHljYThvSUlRWHdDcDZ1a1po?=
 =?utf-8?B?TWdoZS9Qc1Fjd0xFNkVhWkpQaWQ3WFEyYUgyWVJUYnFBbzFIMFVmak9qdXR6?=
 =?utf-8?B?aXpqSTcxZWYvY0J4cnRldXhSWExSWUUvMWtFYUhEalVkNjB3UmpvVk03eEFk?=
 =?utf-8?B?OE1FUzYvQVhDVHRGb0pDQXpKaUZBK3hXOG9zNFRvSy82WWljM0dLSGpUelha?=
 =?utf-8?B?VVMwd3VxaDIxZXBtRFdEdDRUeFFCU2lPRkZGdWFUQytQOWkyUi80MW03R2Vx?=
 =?utf-8?B?UUdjVE1IenUwVVFwZ2I5RjJoTDN3emlFUEhHQ3oyTHV6OGdsbkVmMFNVRHlN?=
 =?utf-8?B?cEpsd201T2FnWm5GUE02RFlWbkRPYmFnWWJudVhCRHlUZFZGVk1GZFR1MHI0?=
 =?utf-8?B?RGF1cU5QSXAxQ1JzRnM5c2dQOVdzeForWnVCclZIdzNtME9QWEdjSUJyM1Nx?=
 =?utf-8?B?aVdaZU1sdUFqZ1Fqb290UDA2UUhLSkZ2TGMyTTJ1UHZkVFNpbFRxNHZqZEQy?=
 =?utf-8?B?Zm04Y055dmZUdk1LZWs1S0ZURjdCTmRNZUhNVjd1bmJGOTRTaWt6L1JDb0Mx?=
 =?utf-8?B?N21oZGJKNTZmOTRXdmhpTkVFaU5qVTRzRnEwR2VMNDJOeVpkUGxwNHNIcjFs?=
 =?utf-8?B?RzJqbksyell6aHdUZXkyd1EzK09LVStMcTR4TmtEQVFreCtDc1dJU1JUcG16?=
 =?utf-8?B?aUt5UVdlKzZpY3ZZZmxCdHJoK0pSb01nMjhVWXl5UVUzdTJ4NXdyY2thcjJC?=
 =?utf-8?B?YXV1eHVQT1ZjS3NZNmlYVmthUVRBKzdmTzlzMkxrekVobmllNWJGSzcwenR2?=
 =?utf-8?B?Q2FmU3NWRGZaT3h5VHl2R3BYSmVrTGJpNTNCWndnOURpL1ZlZXBGY2ZDTDIy?=
 =?utf-8?B?SGJRRC85VlFPQlJEbzFNWE05T1FrMzFjTnNkZTdoTlE2K0NXSmw1NEdqTE0x?=
 =?utf-8?B?aXpkcFhES3dWUVlnWE1ZcW91ZXRLWm9qckxVSU5EWVJLSTRuQlFDRWg0STdm?=
 =?utf-8?B?MGt0TlRPSWdQKzFlUk9oSXhMeDk5cW56Mmg0cm1PQXpZYmRpSzFRTURVVzRz?=
 =?utf-8?B?YytldXhuMWhHbE5kd3Y0MTVpRkFhcmk1YXFoQ0RjL0s4a2t4cHl3dU1wWjky?=
 =?utf-8?B?ZjBld3pWcitaYlNzSldkMGcveTN1VktnejU0L2QydFVEelhmblJXa1M1aWpC?=
 =?utf-8?B?RzRHNFRIeER6eEVjRFgwdGVxdUsrZitIY2NuZmh0NnNZZkdBaHBWSndVOVdK?=
 =?utf-8?B?ejhIcmY4TFJRaVVselh0L3FEbEVoTitRY1VjRmN0Uy9Mc3R0U0VDK2hpUkJz?=
 =?utf-8?B?ME5jdGd6UCtnb0JlQlZjTmJJWEVhY1djVVIrUktuTTRZM2hFeEhlN1ZNSXE2?=
 =?utf-8?B?V1U2ckZYS01DUXV6K042dm9sQTN1UHI4KzRyb2xCRXA3T0N4WWM1dHl1blBy?=
 =?utf-8?B?cUp2WUpXa0dqRXZ3a2hkd0hnQzhYNkM5TU1LbHV1TzBtTVBJZC9iTUlRNlpR?=
 =?utf-8?B?RGU0VUw5dGN4a0JtRVprRGkxTm5MTDZ1ZWk2dUFZS2QwQXpCak1vK3VseGN3?=
 =?utf-8?B?YUltOTBnZXNUSWUzTldlakk2bk5KRVk3emtWc3h3elNJOGFhaVllamRkeFhZ?=
 =?utf-8?B?dkJ5aERSeXVPRDlrQ1ZzRVdIeFZFK09SMnVrY0lsUTZ6RTk0U2hxQmVNWElr?=
 =?utf-8?B?TGcyUjE4ekNzdXZyZ25lSm1wNmlnTlN0Tnc5NEFZNWpyRGYvNlY5cXkxUlVQ?=
 =?utf-8?B?cDJBWHFWRHRITGRqL0FVZDRucitoek5FczRDai8yQUduM2pOTHJlQ1NJakFI?=
 =?utf-8?B?WjdxSlpGRDdIOVdOS1JTdzloNjMzZ0Q5R2dta25DUXBrdStXWUw2QWt2U2FK?=
 =?utf-8?B?VnVZU2FCc3A4TEhOZ3hPUEVvVzB1QXNQYWNZaHFVY3lhY3NsdG9QeDNYSDZ3?=
 =?utf-8?B?SFYxc3VjZ2RqZWhwWmtJcEprbG8wNzdNTjlwLy8xa21QMVBYWlpZL2NaUWlM?=
 =?utf-8?B?UlRMdUMvUGU2bnJzVVgyL1FtbWpScEhONU5tVTlGVGo1K05iVUFEa2lmbW1K?=
 =?utf-8?B?ZXpibE1TV2s4emtmT2lkNUd5c09qVVM0dG9sZFJDWExXUm12UG40aEJZQm92?=
 =?utf-8?B?akhCbE9iVnBxWDJqVkZVY3IxZkdyTFFrTFdPTytWT3E1TTB5dEhHbkN4aTZG?=
 =?utf-8?B?WUNVWVRKTzJKUnFyc3pSbTY5cFZ2NUR3RVMwcFQ5emJ1cmJOKzh1UXNkN245?=
 =?utf-8?Q?iW3aqKjFBZY/gUgw=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B82E43ADDBF2DE4D80908FA314047B98@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: GcXq6L40Rp7O4hRkz7NL+xvmvF/+zpFRzhB5qvjnbPmWn4VUp0pSNUPtAon84dJennsZFkLa0BcQvlf8DGUC4iB3S49MTeAubGpyJcwRxDPTsAuvQjd++3vOCitWp7JiolIbUA4wh849CFxaEFnvVbGFdDx1HjDiRUkN3R21Z8EMw1Ez/BRISozILmSId0eFZjXt7zKEIZBuUM+xXQgotLlARnypIEvPimiLDoebWy1MVlzBEzhQlKyxqr088IbuEMOmnR6ntPgACii3A+bW6QCWSEO3Ugz4C/a03Ushj0K96G5tfjQIj6skFotwmQONBJrS+TgOrh394S3tJcPXPg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11db21b2-0682-4ed4-6015-08df6020504c
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 11:40:01.1698 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hztn1z6ebnHraD094LiQTzeJuTchW0krLIMflNhQEdkUeXwt0CVQYs+XDR78DxQ4BjApZTcEmxz+dxP+l5U1HcG3pdx6Lx4lzm4Lh9EX5vs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB237608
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTEyLTIyIGF0IDE3OjA3ICswNTMwLCBKZWV2YW4gQiB3cm90ZToNCj4gQWRk
IGZvcmNlLWpvaW5lci08bW9kZT4tdG9nZ2xlIHN1YnRlc3RzIHRvIHRoZSBtYWluIGxvb3AgdG8g
dmVyaWZ5DQo+IFBTUg0KPiByZS1lbnRyeSB3aGVuIHN3aXRjaGluZyBmb3JjZSBqb2luZXIgb2Zm
IGFuZCBvbiwgZm9yIFBTUjEsIFBTUjIgYW5kDQo+IFBSLg0KPiANCj4gQWRkIHBzci1mb3JjZS1q
b2luZXItaW52YWxpZC1waXBlIHRvIHZlcmlmeSBQU1IxIHN0YXlzIGRpc2FibGVkIHdpdGgNCj4g
am9pbmVyIG9uIHBpcGVzIG90aGVyIHRoYW4gQSBhbmQgQiwgYXMgdGhlIFBTUjEgcG9ydCBtdXN0
IGJlIG9uIHBpcGUNCj4gQQ0KPiBvciBCLg0KPiANCj4gdjM6IE1vdmUgdGhlIHRvZ2dsZSB0ZXN0
IGludG8gdGhlIG1haW4gbG9vcCAoSm91bmkpDQo+IHY0OiBSdW4gdGhlIHRvZ2dsZSB0ZXN0IGZv
ciBQUiBhcyB3ZWxsIChKb3VuaSkNCj4gDQo+IFNpZ25lZC1vZmYtYnk6IEplZXZhbiBCIDxqZWV2
YW4uYkBpbnRlbC5jb20+DQoNClJldmlld2VkLWJ5OiBKb3VuaSBIw7ZnYW5kZXIgPGpvdW5pLmhv
Z2FuZGVyQGludGVsLmNvbT4NCj4gLS0tDQo+IMKgdGVzdHMvaW50ZWwva21zX3Bzci5jIHwgMTI5
DQo+ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKw0KPiDCoDEgZmls
ZSBjaGFuZ2VkLCAxMjkgaW5zZXJ0aW9ucygrKQ0KPiANCj4gZGlmZiAtLWdpdCBhL3Rlc3RzL2lu
dGVsL2ttc19wc3IuYyBiL3Rlc3RzL2ludGVsL2ttc19wc3IuYw0KPiBpbmRleCBmOWY0ZjIzNTIu
LmY3ZDAwYzFmZSAxMDA2NDQNCj4gLS0tIGEvdGVzdHMvaW50ZWwva21zX3Bzci5jDQo+ICsrKyBi
L3Rlc3RzL2ludGVsL2ttc19wc3IuYw0KPiBAQCAtNDgxLDYgKzQ4MSwzMCBAQA0KPiDCoCAqIEBw
bGFuZS1tb3ZlOsKgwqDCoMKgwqDCoMKgwqAgTW92ZSBwbGFuZSBwb3NpdGlvbg0KPiDCoCAqLw0K
PiDCoA0KPiArLyoqDQo+ICsgKiBTVUJURVNUOiBmb3JjZS1qb2luZXItJXMtdG9nZ2xlDQo+ICsg
KiBEZXNjcmlwdGlvbjogQ2hlY2sgaWYgJWFyZ1sxXSBpcyByZS1lbnRlcmVkIHdoZW4gdG9nZ2xp
bmcgZm9yY2UNCj4gYmlnIGpvaW5lcg0KPiArICrCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBv
ZmYgYW5kIG9uDQo+ICsgKg0KPiArICogYXJnWzFdOg0KPiArICoNCj4gKyAqIEBwc3I6wqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHBzcjENCj4gKyAqIEBwc3IyOsKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqAgcHNyMg0KPiArICovDQo+ICsNCj4gKy8qKg0KPiArICogU1VCVEVTVDog
Zm9yY2Utam9pbmVyLXByLXRvZ2dsZQ0KPiArICogRGVzY3JpcHRpb246IENoZWNrIGlmIHByIGlz
IHJlLWVudGVyZWQgd2hlbiB0b2dnbGluZyBmb3JjZSBiaWcNCj4gam9pbmVyDQo+ICsgKsKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgIG9mZiBhbmQgb24NCj4gKyAqIE1lZ2EgZmVhdHVyZTogUGFu
ZWwgUmVwbGF5DQo+ICsgKi8NCj4gKw0KPiArLyoqDQo+ICsgKiBTVUJURVNUOiBwc3ItZm9yY2Ut
am9pbmVyLWludmFsaWQtcGlwZQ0KPiArICogRGVzY3JpcHRpb246IENoZWNrIHRoYXQgcHNyMSBp
cyBub3QgZW5hYmxlZCB3aXRoIGZvcmNlIGJpZyBqb2luZXINCj4gb24NCj4gKyAqwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqAgcGlwZXMgb3RoZXIgdGhhbiBBIGFuZCBCDQo+ICsgKi8NCj4gKw0K
PiDCoCNkZWZpbmUgU1VTUEVORF9PVVRQVVRfTElNSVQgMg0KPiDCoA0KPiDCoGVudW0gb3BlcmF0
aW9ucyB7DQo+IEBAIC01NDAsNiArNTY0LDggQEAgdHlwZWRlZiBzdHJ1Y3Qgew0KPiDCoAlpZ3Rf
b3V0cHV0X3QgKm91dHB1dDsNCj4gwqAJYm9vbCBmYmNfZmxhZzsNCj4gwqAJYm9vbCBhbGxfb3V0
cHV0czsNCj4gKwlib29sIGpvaW5lcl90b2dnbGU7DQo+ICsJaWd0X2NydGNfdCAqam9pbmVyX2Ny
dGM7DQo+IMKgfSBkYXRhX3Q7DQo+IMKgDQo+IMKgc3RhdGljIHZvaWQgY3JlYXRlX2N1cnNvcl9m
YihkYXRhX3QgKmRhdGEpDQo+IEBAIC03NTQsNiArNzgwLDggQEAgc3RhdGljIHZvaWQgZmJfZGly
dHlfZmJfaW9jdGwoZGF0YV90ICpkYXRhLA0KPiBzdHJ1Y3QgaWd0X2ZiICpmYikNCj4gwqAJaWd0
X2Fzc2VydChyZXQgPT0gMCB8fCByZXQgPT0gLUVOT1NZUyk7DQo+IMKgfQ0KPiDCoA0KPiArc3Rh
dGljIHZvaWQgam9pbmVyX3RvZ2dsZV9vZmZfb24oZGF0YV90ICpkYXRhKTsNCj4gKw0KPiDCoHN0
YXRpYyB2b2lkIHJ1bl90ZXN0KGRhdGFfdCAqZGF0YSkNCj4gwqB7DQo+IMKgCXVpbnQzMl90IGhh
bmRsZSA9IGRhdGEtPmZiX3doaXRlLmdlbV9oYW5kbGU7DQo+IEBAIC03NjEsNiArNzg5LDkgQEAg
c3RhdGljIHZvaWQgcnVuX3Rlc3QoZGF0YV90ICpkYXRhKQ0KPiDCoAl2b2lkICpwdHI7DQo+IMKg
CWNvbnN0IGNoYXIgKmV4cGVjdGVkID0gIiI7DQo+IMKgDQo+ICsJaWYgKGRhdGEtPmpvaW5lcl90
b2dnbGUpDQo+ICsJCWpvaW5lcl90b2dnbGVfb2ZmX29uKGRhdGEpOw0KPiArDQo+IMKgCS8qIENv
bmZpcm0gdGhhdCBzY3JlZW4gYmVjYW1lIEdyZWVuICovDQo+IMKgCW1hbnVhbCgic2NyZWVuIEdS
RUVOIik7DQo+IMKgDQo+IEBAIC0xMDAwLDYgKzEwMzEsNyBAQCBzdGF0aWMgdm9pZCBqb2luZXJf
dGVzdF9zZXR1cChkYXRhX3QgKmRhdGEsDQo+IGlndF9jcnRjX3QgKmNydGMpDQo+IMKgCWlndF9y
ZXF1aXJlKGludGVsX3BpcGVfb3V0cHV0X2NvbWJvX3ZhbGlkKCZkYXRhLT5kaXNwbGF5KSk7DQo+
IMKgDQo+IMKgCWRhdGEtPmNydGNfaWQgPSBjcnRjLT5jcnRjX2lkOw0KPiArCWRhdGEtPmpvaW5l
cl9jcnRjID0gY3J0YzsNCj4gwqAJc2V0dXBfdGVzdF9wbGFuZShkYXRhLCBkYXRhLT50ZXN0X3Bs
YW5lX2lkKTsNCj4gwqAJYXNzZXJ0X2pvaW5lcihkYXRhLCBjcnRjLCB0cnVlKTsNCj4gwqB9DQo+
IEBAIC0xMDc0LDYgKzExMDYsNzIgQEAgc3RhdGljIHZvaWQgZHBtc19vZmZfb24oZGF0YV90ICpk
YXRhKQ0KPiDCoAkJCQnCoMKgIERSTV9NT0RFX0RQTVNfT04pOw0KPiDCoH0NCj4gwqANCj4gK3N0
YXRpYyB2b2lkIGpvaW5lcl90b2dnbGUoZGF0YV90ICpkYXRhLCBpZ3RfY3J0Y190ICpjcnRjLCBi
b29sDQo+IGVuYWJsZSkNCj4gK3sNCj4gKwlpZ3RfcGxhbmVfdCAqcHJpbWFyeSA9IGlndF9vdXRw
dXRfZ2V0X3BsYW5lX3R5cGUoZGF0YS0NCj4gPm91dHB1dCwNCj4gKwkJCQkJCQkNCj4gRFJNX1BM
QU5FX1RZUEVfUFJJTUFSWSk7DQo+ICsNCj4gKwlpZ3RfcGxhbmVfc2V0X2ZiKHByaW1hcnksIE5V
TEwpOw0KPiArCWlndF9vdXRwdXRfc2V0X2NydGMoZGF0YS0+b3V0cHV0LCBOVUxMKTsNCj4gKwlp
Z3RfZGlzcGxheV9jb21taXQyKCZkYXRhLT5kaXNwbGF5LCBDT01NSVRfQVRPTUlDKTsNCj4gKw0K
PiArCWlndF9hc3NlcnQoa21zdGVzdF9mb3JjZV9jb25uZWN0b3Jfam9pbmVyKGRhdGEtPmRybV9m
ZCwNCj4gKwkJCQkJCcKgIGRhdGEtPm91dHB1dC0NCj4gPmNvbmZpZy5jb25uZWN0b3IsDQo+ICsJ
CQkJCQnCoCBlbmFibGUgPw0KPiBKT0lORURfUElQRVNfQklHX0pPSU5FUiA6DQo+ICsJCQkJCQnC
oA0KPiBKT0lORURfUElQRVNfREVGQVVMVCkpOw0KPiArDQo+ICsJaWd0X291dHB1dF9zZXRfY3J0
YyhkYXRhLT5vdXRwdXQsIGNydGMpOw0KPiArCWlndF9wbGFuZV9zZXRfZmIocHJpbWFyeSwgJmRh
dGEtPmZiX2dyZWVuKTsNCj4gKwlpZ3RfZGlzcGxheV9jb21taXQyKCZkYXRhLT5kaXNwbGF5LCBD
T01NSVRfQVRPTUlDKTsNCj4gK30NCj4gKw0KPiArc3RhdGljIHZvaWQgam9pbmVyX3RvZ2dsZV9v
ZmZfb24oZGF0YV90ICpkYXRhKQ0KPiArew0KPiArCWlndF9jcnRjX3QgKmNydGMgPSBkYXRhLT5q
b2luZXJfY3J0YzsNCj4gKw0KPiArCWpvaW5lcl90b2dnbGUoZGF0YSwgY3J0YywgZmFsc2UpOw0K
PiArCWFzc2VydF9qb2luZXIoZGF0YSwgY3J0YywgZmFsc2UpOw0KPiArCWlndF9hc3NlcnQocHNy
X3dhaXRfZW50cnlfaWZfZW5hYmxlZChkYXRhKSk7DQo+ICsNCj4gKwlqb2luZXJfdG9nZ2xlKGRh
dGEsIGNydGMsIHRydWUpOw0KPiArCWFzc2VydF9qb2luZXIoZGF0YSwgY3J0YywgdHJ1ZSk7DQo+
ICt9DQo+ICsNCj4gK3N0YXRpYyB2b2lkIHRlc3RfcHNyX2ZvcmNlX2pvaW5lcl9pbnZhbGlkX3Bp
cGUoZGF0YV90ICpkYXRhKQ0KPiArew0KPiArCWlndF9vdXRwdXRfdCAqb3V0cHV0Ow0KPiArCWln
dF9jcnRjX3QgKmNydGM7DQo+ICsNCj4gKwlkYXRhLT5vcF9wc3JfbW9kZSA9IFBTUl9NT0RFXzE7
DQo+ICsJZGF0YS0+ZmVhdHVyZSA9IEZFQVRVUkVfRk9SQ0VfSk9JTkVSOw0KPiArCWRhdGEtPm9w
ID0gUEFHRV9GTElQOw0KPiArCWRhdGEtPnRlc3RfcGxhbmVfaWQgPSBEUk1fUExBTkVfVFlQRV9Q
UklNQVJZOw0KPiArDQo+ICsJZm9yX2VhY2hfY29ubmVjdGVkX291dHB1dCgmZGF0YS0+ZGlzcGxh
eSwgb3V0cHV0KSB7DQo+ICsJCWlmICghcHNyX3Npbmtfc3VwcG9ydChkYXRhLT5kcm1fZmQsIGRh
dGEtDQo+ID5kZWJ1Z2ZzX2ZkLA0KPiArCQkJCcKgwqDCoMKgwqAgUFNSX01PREVfMSwgb3V0cHV0
KSkNCj4gKwkJCWNvbnRpbnVlOw0KPiArDQo+ICsJCWZvcl9lYWNoX2NydGMoJmRhdGEtPmRpc3Bs
YXksIGNydGMpIHsNCj4gKwkJCWlmICghaWd0X2NydGNfZm9yX3BpcGUoJmRhdGEtPmRpc3BsYXks
DQo+ICsJCQkJCcKgwqDCoMKgwqDCoCBjcnRjLT5oYXJkd2FyZV9waXBlICsNCj4gMSkgfHwNCj4g
KwkJCcKgwqDCoCBqb2luZXJfcGlwZV92YWxpZChkYXRhLCBjcnRjKSkNCj4gKwkJCQljb250aW51
ZTsNCj4gKw0KPiArCQkJaWd0X2Rpc3BsYXlfcmVzZXQoJmRhdGEtPmRpc3BsYXkpOw0KPiArCQkJ
ZGF0YS0+b3V0cHV0ID0gb3V0cHV0Ow0KPiArCQkJaWd0X2R5bmFtaWNfZigicGlwZS0lcy0lcyIs
DQo+IGlndF9jcnRjX25hbWUoY3J0YyksDQo+ICsJCQkJwqDCoMKgwqDCoCBvdXRwdXQtPm5hbWUp
IHsNCj4gKwkJCQlqb2luZXJfdGVzdF9zZXR1cChkYXRhLCBjcnRjKTsNCj4gKwkJCQlpZ3RfYXNz
ZXJ0X2YoIXBzcl93YWl0X2VudHJ5X2lmX2VuYWINCj4gbGVkKGRhdGEpLA0KPiArCQkJCQnCoMKg
wqDCoCAiUFNSMSBlbnRlcmVkIG9uIHBpcGUNCj4gJXNcbiIsDQo+ICsJCQkJCcKgwqDCoMKgIGln
dF9jcnRjX25hbWUoY3J0YykpOw0KPiArCQkJCXRlc3RfY2xlYW51cChkYXRhKTsNCj4gKwkJCX0N
Cj4gKwkJfQ0KPiArCX0NCj4gK30NCj4gKw0KPiDCoHN0YXRpYyBpbnQgb3B0X2hhbmRsZXIoaW50
IG9wdCwgaW50IG9wdF9pbmRleCwgdm9pZCAqb3B0X2RhdGEpDQo+IMKgew0KPiDCoAlkYXRhX3Qg
KmRhdGEgPSBvcHRfZGF0YTsNCj4gQEAgLTEzMDMsOSArMTQwMSw0MCBAQCBpbnQgaWd0X21haW5f
YXJncygibyIsIE5VTEwsIGhlbHBfc3RyLA0KPiBvcHRfaGFuZGxlciwgJmRhdGEpDQo+IMKgCQkJ
CQl9DQo+IMKgCQkJCX0NCj4gwqAJCQl9DQo+ICsNCj4gKwkJCWlmIChkYXRhLmZlYXR1cmUgIT0g
RkVBVFVSRV9GT1JDRV9KT0lORVIpDQo+ICsJCQkJY29udGludWU7DQo+ICsNCj4gKwkJCWlndF9k
ZXNjcmliZSgiQ2hlY2sgaWYgcHNyIGlzIHJlLWVudGVyZWQNCj4gd2hlbiB0b2dnbGluZyBmb3Jj
ZSBiaWcgIg0KPiArCQkJCcKgwqDCoMKgICJqb2luZXIgb2ZmIGFuZCBvbiIpOw0KPiArCQkJaWd0
X3N1YnRlc3Rfd2l0aF9keW5hbWljX2YoIiVzJXN0b2dnbGUiLA0KPiBhcHBlbmRfZmVhdHVyZV9z
dWJ0ZXN0W3ldLA0KPiArCQkJCQkJwqDCoA0KPiBhcHBlbmRfc3VidGVzdF9uYW1lW3pdKSB7DQo+
ICsJCQkJaWd0X3JlcXVpcmUoZGF0YS5kaXNwbGF5LmlzX2F0b21pYyk7DQo+ICsJCQkJZm9yX2Vh
Y2hfY29ubmVjdGVkX291dHB1dCgmZGF0YS5kaXNwDQo+IGxheSwgb3V0cHV0KSB7DQo+ICsJCQkJ
CWlmDQo+ICghcHNyX3Npbmtfc3VwcG9ydChkYXRhLmRybV9mZCwgZGF0YS5kZWJ1Z2ZzX2ZkLA0K
PiArCQkJCQkJCcKgwqDCoMKgwqANCj4gZGF0YS5vcF9wc3JfbW9kZSwgb3V0cHV0KSkNCj4gKwkJ
CQkJCWNvbnRpbnVlOw0KPiArCQkJCQlpZ3RfZGlzcGxheV9yZXNldCgmZGF0YS5kaXNwDQo+IGxh
eSk7DQo+ICsJCQkJCWRhdGEub3V0cHV0ID0gb3V0cHV0Ow0KPiArCQkJCQlpZ3RfZHluYW1pY19m
KCIlcyIsDQo+IGRhdGEub3V0cHV0LT5uYW1lKSB7DQo+ICsJCQkJCQlkYXRhLm9wID0gUEFHRV9G
TElQOw0KPiArCQkJCQkJZGF0YS50ZXN0X3BsYW5lX2lkID0NCj4gRFJNX1BMQU5FX1RZUEVfUFJJ
TUFSWTsNCj4gKwkJCQkJCWRhdGEuam9pbmVyX3RvZ2dsZSA9DQo+IHRydWU7DQo+ICsJCQkJCQl0
ZXN0X3NldHVwKCZkYXRhKTsNCj4gKwkJCQkJCXJ1bl90ZXN0KCZkYXRhKTsNCj4gKwkJCQkJCXRl
c3RfY2xlYW51cCgmZGF0YSk7DQo+ICsJCQkJCX0NCj4gKwkJCQl9DQo+ICsJCQl9DQo+ICsJCQlk
YXRhLmpvaW5lcl90b2dnbGUgPSBmYWxzZTsNCj4gwqAJCX0NCj4gwqAJfQ0KPiDCoA0KPiArCWln
dF9kZXNjcmliZSgiQ2hlY2sgdGhhdCBwc3IxIGlzIG5vdCBlbmFibGVkIHdpdGggZm9yY2UgYmln
DQo+IGpvaW5lciBvbiAiDQo+ICsJCcKgwqDCoMKgICJwaXBlcyBvdGhlciB0aGFuIEEgYW5kIEIi
KTsNCj4gKwlpZ3Rfc3VidGVzdF93aXRoX2R5bmFtaWMoInBzci1mb3JjZS1qb2luZXItaW52YWxp
ZC1waXBlIikNCj4gKwkJdGVzdF9wc3JfZm9yY2Vfam9pbmVyX2ludmFsaWRfcGlwZSgmZGF0YSk7
DQo+ICsNCj4gwqAJaWd0X2ZpeHR1cmUoKSB7DQo+IMKgDQo+IMKgCQljbG9zZShkYXRhLmRlYnVn
ZnNfZmQpOw0K
