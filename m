Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD4C606A32E
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 08:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OSRiZfhM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F068A112DA6;
	Fri, 18 Dec 2026 08:36:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0D1A112C04
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797582931; x=1829118931;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=wTcX8h1P7PlmxX3js2VDxRb6hnv19G8pYVo7N9gDItA=;
 b=OSRiZfhMQO0coeuaadA/dB3BtGPjXCAmHitGGXH1iDqdiXnirTj3hXJq
 NITFD4OKtM+hLphlhlIV7lrfRA/OETdcQ8NIBsOzGrx2FdQQo7WJWfhnx
 dJ1m2awVR1htLHrKODJ0VhKdGwzsaK3qv/OKfr5kzk+AqJ+j/k2Y6d6Ki
 rRQQVW0fSYHnPI6YSsOZI2R3y1VNndo3z2dxmFuhdZz+X6HcAA9a4mU16
 vCLI4/qsXnOtv3qgihGn8zHM3a0nqT1J4+kJdVxvNxTClatd+BGa/Q2yc
 rS0rgauXXPGbR8G1xCau9lvUUz06ksEsfydKujOZv2D3MogNFj27d3f3N Q==;
X-CSE-ConnectionGUID: 0OPb8OpZRTSwljStgYjeOQ==
X-CSE-MsgGUID: 8AIr3jTfSmyTHbL0xB+oHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6690131"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6690131"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:35:31 -0800
X-CSE-ConnectionGUID: SML6zgLcRp66euHtnomIrg==
X-CSE-MsgGUID: nQVZ5jNFTrOogAoEAdGCRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17957762"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:35:30 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:35:29 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 00:35:29 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.27) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:35:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QKtYkYfJMOmG/ITb1AP6S0KDaPXUvQgIBUunUowPbgMXwgH2CdK53Bqd+tri7jFJ2Jy9sTHOiGs8XIVhuX776VlX+ncd0napYZ2UdgI0govD74cR/u8f5Gb2bATfzlETyF1vMDnuj7bh+cWAglizUx2QZuwrdFz0O0FONAgs4FE8S5oWySJlRZC2sojQd3OURCNPH7XmK92GMR5pG/N5g2HhWjhPkkmZpih5EH6Oo6UD8ZgjzPrf4VJVDNPFo0RrrDAXwK/e+rOIdeCEulFvqIdtd0nPDo21ZgRZAtfebustlmIVqxJv3xCSmjNziaQ98+OL0C7FwdVSJInzS6kViQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wTcX8h1P7PlmxX3js2VDxRb6hnv19G8pYVo7N9gDItA=;
 b=k54RLu4eaVz/KEQKDslIaCHSAK/hGlTUHhnxMol2woiBdvwB70D4nLXmLmqyUG/kIzhga7dZcRD7B/3vSlgM8pPe+qlnqn2m8Wkof0yoZvWsAmzGq2oYAMJsFgHLx7BdYjODOx/cQtOUmv5D9ukjf1P4HK4+tYs1bStKLiL9Sn7IW/+vvMmUxiUfFab/YMff1F22M6qeW/6HNvuGVtBrqt1Jt2613m7KZBhKh+ALfNbUlZLcbUJcuG/Q0tKEze+YLvqtaEHv0VarvTukt+COKEKK4UZETle4lVKanxytcCIC+gY0AYR2kYXtNNrv30gUFDJnleXp4iidfAZ9X+yZ6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB5325.namprd11.prod.outlook.com (2603:10b6:5:390::19)
 by SJ2PR11MB7646.namprd11.prod.outlook.com (2603:10b6:a03:4c3::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 08:35:26 +0000
Received: from DM4PR11MB5325.namprd11.prod.outlook.com
 ([fe80::a1ba:c191:333b:b6a0]) by DM4PR11MB5325.namprd11.prod.outlook.com
 ([fe80::a1ba:c191:333b:b6a0%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 08:35:26 +0000
From: "B, Jeevan" <jeevan.b@intel.com>
To: "Hogander, Jouni" <jouni.hogander@intel.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: RE: [PATCH i-g-t] tests/intel/kms_psr2_sf: Fix Early Transport check
 conditions
Thread-Topic: [PATCH i-g-t] tests/intel/kms_psr2_sf: Fix Early Transport check
 conditions
Thread-Index: AQHdjq85pI9Jblm+fUiGrcyD5KbGyrdidoOAgAABLFA=
Date: Fri, 18 Dec 2026 08:35:26 +0000
Message-ID: <DM4PR11MB5325F8FB26D0014620C4FF16905C2@DM4PR11MB5325.namprd11.prod.outlook.com>
References: <20261218051739.1178797-1-jeevan.b@intel.com>
 <741ba75bb97f2a0924b974e49d8aa540fece48d5.camel@intel.com>
In-Reply-To: <741ba75bb97f2a0924b974e49d8aa540fece48d5.camel@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB5325:EE_|SJ2PR11MB7646:EE_
x-ms-office365-filtering-correlation-id: 7b149a12-2683-468b-1ba0-08df5ce1dd6c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|22082099003|261022075727099003|38070700021|18002099003|261028144727099003|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261102123227099003|11063799006|56012099006|4143699003|261009223027099003|3023799007;
x-microsoft-antispam-message-info: lwQsTt+egugEJ81MeuJ8qUDpb/ZgL7QX7Wq00SH6cKVI/M4uTMSRKpZJxLgJ+1TLYkL8La4glBd/Wa55E2DsTbbhUXvq4jGND8+dWHD3hxM2lqw4wukSCGuT5zhNlujywjmjc8gEeeoUhi5qtquQ/nHWBFljLSAgqLuhePznUveQWdLQ1auGlcuYmruEVWqxIE5WHiXZIdF5UX0EID77A1Y+Qmwi8g6nLHy9xMpWgdaEFbB6jz+p0g8H3s5nLiWsE4/LFA0hTM53B8vds3Il+6tkupFua7FCAthg5KWsT87JYn4Bwv8JW6ThdQZZ7Q2f7llfMnka4u349t7m3FKxGjtjSj7eOyo2/7eaZQf3ALDaRd3qAwwwcTuFNOY5FsAYbq7O8HX9P56eYNgDOefgLLD6a7jFShSaestJ/hQ64IIwtEzc2Puub542m8CeS5Ld5PlYWuIjrDrDy7FfzQd6UYJEo7LAR3nHZXSZ4wUm8TZPek9NkG+01UoHs1NquEhdzC6f1/0JdS0Ff7AfWwQsN5pIa3qCsr1QG1OnpT1P/S66VuKp/Nz/NI8s8fEdTOBG9vel1/AbnMnLlrnnziRMUFUMtA46sTrVBhS8rHkvhs4haQMrfj2wARspv78W8hTL9J4vkj67vgpc1oznVDN9ClceM8UNoi8ugMMQM9ccBYOUCpsKY423ORnm0XRWuJpmjNUANaUIucDJtyE+uE4282sVNFzMg16IeNOyQAWpqjg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB5325.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(261022075727099003)(38070700021)(18002099003)(261028144727099003)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(11063799006)(56012099006)(4143699003)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?U29udEIweW9ieEorMnhvR2xNUEJGcDFhVzlzbjBrdXBvV29ieG1wa0ppRTBR?=
 =?utf-8?B?KzJHOEViQlR1TjdKVWtLdUpPQ0YrZ01QSFdMWXpES2FzTEh2VStubUVVcWJM?=
 =?utf-8?B?VFhURlQvNzR6WmdFVjhIdlhRQmhDYU9FT0xhN0NOMDJZa09ENkkzUDR2eWJs?=
 =?utf-8?B?Z3hUMC82K0srOHlPVW9tQVBUditYTlBiajNxbHNBOTBLc3dnaVBWdWpYR2o3?=
 =?utf-8?B?NU9sYW9EME96cEJ1N1AvTlVLNEVWbkR6eGRodzAwU3Jha0xjRXRZNUxaYml1?=
 =?utf-8?B?VUdNYys0OEd3ZENJbUhWdTJWaEtIQlFVWTlQNmNydjhWUnBpQm9XVWJORjVQ?=
 =?utf-8?B?TW5zTUJ6NlBsZmk4Uncxa2NpWi90OWFQTDBnaTdqcUlYUS9TQjRBUFdIV3ZX?=
 =?utf-8?B?NHFENVdIOG9GODhKREJVSm8xT2NVb0JyelBlaEl4TW5HOWNsMUJMa2pCV2J2?=
 =?utf-8?B?eEhPeHNQNlRNZXBNNkFuOXA0Qk5qRHlWeVVWSW1pVWdVWENqQ1lpWHJpVyt1?=
 =?utf-8?B?RUNwbnlyN2VKMlArL09ySlpQRWRHMllGaEJwTFJDU3RiMXpJVk5rY3NKSVhk?=
 =?utf-8?B?c1lEbDRUN1RTaXJ0T1hMU2hVODFiaS9CUnoyT3J6TGVGYlRCeFVwY1ZzL2ps?=
 =?utf-8?B?Zzd2UzhsNDc5b2NZQ1JHNm9TZ1JjUFJKWTY0R0VQb0Z1aHozNnJYMHRjNFBJ?=
 =?utf-8?B?TTFRc1FGSUNoNHhndlhDNEtwYUg4ZkRUb0lPUHcxb3E2Y2JhVGV1aFVpVHNB?=
 =?utf-8?B?YUNPZFVVUU9LZlcyZTdXYjdiQ2ZkT1pyT3RHN1doZ1pveDRMZ0lpSUhaT3Mw?=
 =?utf-8?B?MGNuZlJha3YyZy81ZHBpMk9tUEp6UnFNTXZvK1gxZk92K2hCeHJyZHI2U3Z6?=
 =?utf-8?B?TlJ1azlKQ0pRcXgxd1NmSWQ2bXFkeHhIL2c3WWpmVktjNWpzQXlNODVvbkQ0?=
 =?utf-8?B?cGVlQXZBSkpwaUVrRWliOWlmcmhvTTdoTnU2V21VdFpoZWlaKzdROFgzdWRm?=
 =?utf-8?B?NGxMd1VPRnB1OWNDUU9mdk1tRkcvdGMwZlRQNnVNeUpwUUtmbkxtTUcwWW02?=
 =?utf-8?B?RFE5alJUZWV1QWFENnVGUElsRkZYNlZabllXQWJMNTBvQjUwcDRGTXkwNDhY?=
 =?utf-8?B?bG5wdEFpZVZhUXJVc3BxKzZTTS9DUm01blU3SDZhRnlUeCtmd0ZKYlYvMGFG?=
 =?utf-8?B?Y0EzcS8rWGpqYjZNTUlzbnMrWFROY1FvNGhwR1ZNSEtEWmxaOGhyZXdDNWd5?=
 =?utf-8?B?L2lsTWo0bW9XallFYStxaXpZbGtjSExUTy9NL0ZidkV0YkYzSmJ2byt2eXda?=
 =?utf-8?B?V2VSeGdBRFpxL1htWjJ6YU1DQUE0Y2tZUERGalB3VXJlQmtjRkJLbU1BZlNr?=
 =?utf-8?B?TlpjNXNiUDJOV2JOR085RERzRCtsdDg2THR3NWdKUkVDVkh1TGE0MWJPQTk4?=
 =?utf-8?B?N3FJaGl3ZWU1Zmh4ZlAwejVxb2dCSzRqWjAxMUZ5aFJ2RTQ0Nm5HYUU3OVAw?=
 =?utf-8?B?STVWa29VaGFlSkNrL1hIL25GZXpUaUlyNlZKdGRDOEV6ejFDbEN3NWR6WmtN?=
 =?utf-8?B?aU8vbHh6R1NVMXM4TGpLMUJFWVI5dER5czZkUW5uYTdxWTdNaUNiSkF5N2l6?=
 =?utf-8?B?c2J3YjQrQlNKb2F6VE42Q3MyUnJsOGVoNG4wNVlBejVORUdvQ0NoK3NPUGhM?=
 =?utf-8?B?WE4zYnlYTEYwa2FvSEdpVlZKNE02blhJcnhoRzJtQzY0MzZkWlJpdGlTZkg3?=
 =?utf-8?B?TzJnZHdrWG9qS3d0aHNWbkovcmlxanNXNUM4cGx6ZEdEUHdIRU9xMzkvMmZ6?=
 =?utf-8?B?VHNyT09SWEpEMVJMYUlScG9QS2UzZDY0Nmdob0NHUHJaOTFCQXY4SkRNVkRJ?=
 =?utf-8?B?TjdqMWh5V0h1cWF0U3hBMnlsSllyMFl1aEVJMjNNbDhkWHF2SXRjOGpMMVpP?=
 =?utf-8?B?eS9QUC9GczMyTUlyRURBN0ZmZlVqK2xma0RiQUNKNU92cEtpTWhKcHJxdlN4?=
 =?utf-8?B?TGJ5WXI3YitRSmRuZk04UERJSGgxbnZ1emxaQVF4dHhZK1FlTG5aNkVRcEdh?=
 =?utf-8?B?bENXNEx1Z3lnUjRRVFFQUDkwWGRuS2lyRElwWGIydGNTajc2VHpzbFdFSXpS?=
 =?utf-8?B?eGNsUjE0YTh5UDlUbjcvY2dNZ2dZajlOVnZsRWtvSUt4UzBaR1A0WkJZRG8x?=
 =?utf-8?B?bFdyeGE1ZWZ1VUxmQjIwbmU3VTQ1SVc4OE95NkJIUlExYXcrcnE0Mktwa1ZB?=
 =?utf-8?B?VlFIb1NRVVZDZzBXekZSNHFnOXlGSVJqYWVTZEV4K2o2aytIUlJ4M1VPR3NV?=
 =?utf-8?Q?rEiA/SMwP6UzYA3WBn?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: K8zEEHoQFBN7pnq3I5nKr11cqhdwG1Hv8m03TVuH9LkcCRIQExCoFTOUPi/r0oQkXgdFXNyL8F/jq6xYtoOEkMzD+lkfSrEkeQQGx3xc2pddyTC0sVhpbx1a0jTS6LMm9Ol5bAq4fCzckk0cHoZmwOcMKwvNBPuIg+HqgL6JTOH2av8R8E8fkvYrcnf/mqtPkzRFHxJCjUuCu6dirAz8WELPIw/pEUFWtdKDyQ0qLsFsE/2uCEb1579tqBU/G8dmvkksGFlCocvcx2Ry62sLRwbxP/vtnu+8fOm1m8amO8m9ahuLFC5r8GaKXxtkIAT3Rh2L+uNtW0OWmLnMvwXjRA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB5325.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b149a12-2683-468b-1ba0-08df5ce1dd6c
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 08:35:26.0959 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0P9zz8p+EQMaJ7uo8rhdpfOKv4/qRIx63xl5Fnb9miR4ZkcG5YTNS40oOa36RGcwyJpLVN0TwAayKSh7c/HS+A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7646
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

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogSG9nYW5kZXIsIEpvdW5p
IDxqb3VuaS5ob2dhbmRlckBpbnRlbC5jb20+DQo+IFNlbnQ6IEZyaWRheSwgRGVjZW1iZXIgMTgs
IDIwMjYgMjowMCBQTQ0KPiBUbzogaWd0LWRldkBsaXN0cy5mcmVlZGVza3RvcC5vcmc7IEIsIEpl
ZXZhbiA8amVldmFuLmJAaW50ZWwuY29tPg0KPiBTdWJqZWN0OiBSZTogW1BBVENIIGktZy10XSB0
ZXN0cy9pbnRlbC9rbXNfcHNyMl9zZjogRml4IEVhcmx5IFRyYW5zcG9ydCBjaGVjaw0KPiBjb25k
aXRpb25zDQo+IA0KPiBPbiBGcmksIDIwMjYtMTItMTggYXQgMTA6NDcgKzA1MzAsIEplZXZhbiBC
IHdyb3RlOg0KPiA+IFRoZSBrZXJuZWwgZW5hYmxlcyBFYXJseSBUcmFuc3BvcnQgb25seSBvbiBk
aXNwbGF5IHZlcnNpb24gMjArIGFuZCwNCj4gPiBmb3IgUGFuZWwgUmVwbGF5LCBvbmx5IHdoZW4g
dGhlIHNpbmsgc3VwcG9ydHMgaXQuIGlzX2V0X2NoZWNrX25lZWRlZCgpDQo+ID4gY2hlY2tzIG5l
aXRoZXIgZm9yIFBSIGFuZCBza2lwcyB0aGUgZGlzcGxheSB2ZXJzaW9uIGNoZWNrIGZvciBQU1Iy
LCBzbw0KPiA+IHRoZSB0ZXN0IGZhaWxzIG9uIHBhbmVscy9wbGF0Zm9ybXMgd2hlcmUgRVQgaXMg
bm90IGV4cGVjdGVkLg0KPiA+DQo+ID4gRml4ZXM6IDBhZTg1MmNiNTBlYiAoInRlc3RzL2ludGVs
L2ttc19wc3IyX3NmOiBEcm9wIEVhcmx5IFRyYW5zcG9ydA0KPiA+IGZsYWcgZnJvbSBkYXRhX3Qi
KQ0KPiA+IFNpZ25lZC1vZmYtYnk6IEplZXZhbiBCIDxqZWV2YW4uYkBpbnRlbC5jb20+DQo+ID4g
LS0tDQo+ID4gwqB0ZXN0cy9pbnRlbC9rbXNfcHNyMl9zZi5jIHwgOCArKysrKy0tLQ0KPiA+IMKg
MSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkNCj4gPg0KPiA+
IGRpZmYgLS1naXQgYS90ZXN0cy9pbnRlbC9rbXNfcHNyMl9zZi5jIGIvdGVzdHMvaW50ZWwva21z
X3BzcjJfc2YuYw0KPiA+IGluZGV4IGZhNzA5MGNlOC4uMzJhYjQ5NzI5IDEwMDY0NA0KPiA+IC0t
LSBhL3Rlc3RzL2ludGVsL2ttc19wc3IyX3NmLmMNCj4gPiArKysgYi90ZXN0cy9pbnRlbC9rbXNf
cHNyMl9zZi5jDQo+ID4gQEAgLTIzOSwxNiArMjM5LDE4IEBAIHR5cGVkZWYgc3RydWN0IHsNCj4g
PiDCoHN0YXRpYyBib29sIGlzX2V0X2NoZWNrX25lZWRlZChkYXRhX3QgKmRhdGEpDQo+ID4gwqB7
DQo+ID4gwqAJLyoNCj4gPiAtCSAqIEVUIGlzIHN1cHBvcnRlZCBvbmx5IG9uIGVEUC4NCj4gPiAr
CSAqIEVUIGlzIHN1cHBvcnRlZCBvbmx5IG9uIGVEUCB3aXRoIGRpc3BsYXkgdmVyc2lvbiAyMCsu
DQo+ID4gwqAJICovDQo+ID4gwqAJaWYgKGRhdGEtPm91dHB1dC0+Y29uZmlnLmNvbm5lY3Rvci0+
Y29ubmVjdG9yX3R5cGUgIT0NCj4gPiAtCcKgwqDCoCBEUk1fTU9ERV9DT05ORUNUT1JfZURQKQ0K
PiA+ICsJwqDCoMKgIERSTV9NT0RFX0NPTk5FQ1RPUl9lRFAgfHwNCj4gPiArCcKgwqDCoCBpbnRl
bF9kaXNwbGF5X3ZlcihkYXRhLT5kZXZpZCkgPCAyMCkNCj4gPiDCoAkJcmV0dXJuIGZhbHNlOw0K
PiA+DQo+ID4gwqAJc3dpdGNoIChkYXRhLT5wc3JfbW9kZSkgew0KPiA+IMKgCWNhc2UgUFJfTU9E
RV9TRUxfRkVUQ0g6DQo+ID4gwqAJY2FzZSBQUl9NT0RFX1NFTF9GRVRDSF9FVDoNCj4gPiAtCQly
ZXR1cm4gdHJ1ZTsNCj4gPiArCQlyZXR1cm4gcHNyX3Npbmtfc3VwcG9ydChkYXRhLT5kcm1fZmQs
IGRhdGEtDQo+ID4gPmRlYnVnZnNfZmQsDQo+ID4gKwkJCQkJUFJfTU9ERV9TRUxfRkVUQ0hfRVQs
IGRhdGEtDQo+ID4gPm91dHB1dCk7DQo+IA0KPiBlRFAgUGFuZWwgUmVwbHkgaXMgbm90IHN1cHBv
c2VkIHRvIGJlIGVuYWJsZWQgaWYgRWFybHkgVHJhbnNwb3J0IGlzIG5vdA0KPiBzdXBwb3J0ZWQg
LT4gSSB0aGluayB0aGlzIHNob3VsZG4ndCBiZSBjb25kaXRpb25hbCB0byBkaXNwbGF5IHN1cHBv
cnQuDQo+IA0KVGhhbmtzIEpvdW5pLCBhZ3JlZWQuIA0KVGhlIGtlcm5lbCBkb2Vzbid0IGVuYWJs
ZSBlRFAgUGFuZWwgUmVwbGF5IHdpdGhvdXQgRVQgc2luayBzdXBwb3J0LCBzbyB0aGUgUFIgY2hl
Y2sgd2FzIHJlZHVuZGFudC4gDQpTaGFsbCBzZW5kIHYyIHRoYXQgZHJvcHMgaXQgYW5kIG9ubHkg
YWRkcyB0aGUgZGlzcGxheSB2ZXJzaW9uIDIwKyBjaGVjayBmb3IgUFNSMiBFVC4NCg0KVGhhbmtz
IA0KSmVldmFuIEIgDQo+IEJSLA0KPiBKb3VuaSBIw7ZnYW5kZXINCj4gDQo+ID4gwqAJY2FzZSBQ
U1JfTU9ERV8yOg0KPiA+IMKgCWNhc2UgUFNSX01PREVfMl9TRUxfRkVUQ0g6DQo+ID4gwqAJY2Fz
ZSBQU1JfTU9ERV8yX0VUOg0K
