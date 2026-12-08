Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE17606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 13:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NeEpaBzk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE3EF10E13A;
	Tue,  8 Dec 2026 13:13:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D39F10E118
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 13:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796735335; x=1828271335;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=Pkt4qGmJ/QrxWb6JRsV+pdi5sZbbAU9ne2kcFNkqjek=;
 b=NeEpaBzkHMlW3Nu+11B3t/dqhsGMmFWTjgPfhK7ap3rWXpKjTZNzg+HC
 kTHskrGrHj9o98o5aT4EUYjm3mxN7rWHwyDpgIOuFS6jQfQ9Z31IEVNu4
 TM6woNwYNOsX95Z87DkixmplXXkj1dQ22wKRFumj/s6z8utHvHfhdAWTw
 io+D7weKFCC5bkN0fuf8kY6S2sZgS+NFzMOpb2JVJ73IqUZbeEaUNc/a/
 8Vtj4WnW7H/J0nbDiiV5TuaeFSiuQbfj4PekTNQHicmWSiFrrdaiVQleU
 Bl52rBMwG1EGL0mgA7ETIwZNZaTwbhVgn/kkODngMrUsowaR7vof/TrAp w==;
X-CSE-ConnectionGUID: jJOkWAZNQyWFijI7q7P+kg==
X-CSE-MsgGUID: JnM6Y2kWQuajVSqaY9vJqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5584844"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5584844"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:54 -0800
X-CSE-ConnectionGUID: FsB2CkmLSYmN4Gte2ZhKBQ==
X-CSE-MsgGUID: xKgSbpABTPuNJeHamORIHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15189447"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:54 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:53 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:08:53 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.69) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QVFTxxE64G+8tVLpB5vHDpw7HJv3IM9zljZvv9/YYHyaJPvnES1zjDIh4l8eNpTRrDQ+dCbtktvAodMLI0EKojf++Nl2Ng6MeC4x/695xYk79re/MKzMs2jx0hSGFoOMPDAwPEeMEckohWxXPcSWEzeifbM656CfIq4iebrvpDvQ7jfEuWFfKV/K6bTv/9q98U1Se9AgCcqXFZsVepYGp3QNtnDAJV4XazhEjCGazwA5uHpXykKAKVpfy8E8deGSR6bYjSfI4EcA0uwpFwFb3vUCfH+Y8TkP786ayqcBya+s1Xa1Liy5mR4mMI8mS2RlaoIkxjKb5MnUeFe3oTD5pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Pkt4qGmJ/QrxWb6JRsV+pdi5sZbbAU9ne2kcFNkqjek=;
 b=Jr2P7v9O0Ez+gQsE8syBr0pcNoUHYHLdbkuB2flXEgD1TzXvIUPhbD12vHm4x62eVF7fdJwN6JMTeQqj5AyMLzOuYGfh8bqb2xJDFgkzxumB8pzi5MPHTqb5HQbUzAwkH7dJt9VIff/asgI+YBEuX1rgYqrTLrdG4Oekkdlrt0KUnnLV+54UtL0V00+hz2S/DUtwVdiTfacCdRxyTwthkom1kQQBUGLpQBPlaIOdsA/hj8VUOle1t44x+cBN3W7zNIHkelsSplE5bz5YbV2Us8y9nRfNYU3kQle9UxbNOTcv8iMGSYnzb0GnxAPKw3KuYLxa+/H3z8VX1QiDZph6Gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SA0PR11MB4688.namprd11.prod.outlook.com (2603:10b6:806:72::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:08:45 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:08:45 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: [PATCH i-g-t v3 08/12] tools/gputop/xe_gputop: query engines without
 xe_query
Date: Tue,  8 Dec 2026 14:08:32 +0100
Message-ID: <514e2bb29f34cc289113f9d27895cc67981ed302.1796734916.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796734916.git.sebastian.brzezinka@intel.com>
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA2PEPF000008A0.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::64d) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|SA0PR11MB4688:EE_
X-MS-Office365-Filtering-Correlation-Id: 4cefb6a7-d7c2-46d6-f029-08df552c63f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261026140227099003|261021121427099003|261102123227099003|261026121527099003|261021123027099003|261022105027099003|261022113327099003;
X-Microsoft-Antispam-Message-Info: CaZ/UmlwlqnGt8LgNBPRmoI1Hk8e8tWycjBF+npk+rO34VT8rYf8xBKOwrO0a2aw3lLmd5SRW9WGWTmhIWG+I+uSD8jpZG9g9K+sCytCO9oMM3P/YtNcjjt2VLe0xEsGIWSTDoyezKNVdcbkjbD4tXKK7oQHkLFUcpgGKMbDuNPy79yPOt4fSIb3UpKK3ALKkJ6WqURvCXwLk8h6wgjz0I4FfV5nD6WEnTjRybGSKtLPDf6XnuCZGtssAitg30xwWiTtsnGRfCT9OtGwuWE7mwCHQ4rbcwF3mKqdOioMJo/86a9oZRmiGRewxQ/+oUVYb4eTD/W7CfeKorKKBxVPJirDIKbCq7qlW2WNKmXyOwBuW+JSuyIPxnWWk1lJjMftGzziF3hrYkxL1x8GW1uw0DHwQR2TRaMs+4dRCC6wwphAEn7cIpfNtcvEsz42j1JsUgXXDUKWWt3Au9u7wgU5xw7dNf1Ey9INfjtC0vw/BujIJTIp8psZuGCZ/8GThytnrCPyxFEMl2zvGgCiDZ69GDcUiA18BdgrVawRoD3/ZsaumHKqYEl0CxJZ5hrMsSCRmIG683xrESLXLnEu4XVNVOIZyTaHYT1ClJvts8nFwFXCedoGykt1LM24mMVBUmpWsdw/C9w5oiJoqW0AN96f7GsX21Gsi/GF3IwokMb4OVE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261022113327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TE9CTkJoRDNsZmRxQ2lsOStUYnBlVU5UZHRFbkFFc0d5eWRjSCtkaENkNWgz?=
 =?utf-8?B?TTV5NDJjRXVobVhWQW1rWHhPM25QUHRXT1pGUWp5YzJtV1JkOXNaaFBLNFlG?=
 =?utf-8?B?NUdML3FSb2J1R05uZmlnMzdjcnlzdklsbm1EYzJ5S2ZGMEJ5QjZTMkI2TytE?=
 =?utf-8?B?VS9yNXhaWjNML1p1NXFUSWxSNGZBTzdyOGU3SDFXWHIzNmNiNUFNUDd6c2Rk?=
 =?utf-8?B?U0lLMmpjWGYzRjBYQVAzblp2UDdFK3V4YWh3blBtdW5UYlNlOVhDVFk4cTJm?=
 =?utf-8?B?cy9seEpPWWtrbXgrN1U5WUVrV0ZtMS93OHkzTUFXN0hwdHZyUWlFRzE1TDRt?=
 =?utf-8?B?REozb1lPcHNRS2tHcm91OStXWFgvR0dZUHcwc0ZKUVR2S0lUZXl3SkZXZEJv?=
 =?utf-8?B?ZDNyVnEzd1llMGZCbGdSbnJ6TW9ydFk5akRVSzhhdVhkTjArT0x6bHVOUmJv?=
 =?utf-8?B?eW5uRng3UTIvTHZsK2UrdnVVa3hETHB3NlJUWlRtSzU1MDg4dHVpUGU1akhu?=
 =?utf-8?B?Z1E3YmpOM3pSUmtMSUlKZHRpcTFBSFN3TXJJYjFCeUZWaEJreUtiNWd1Rndl?=
 =?utf-8?B?ZzAwYnVGR082d09aeHdqcEJubUprM05QQ2pHRndQNjRhTEp4UC9zQmJyR3l3?=
 =?utf-8?B?cnVIRkI4ZC9nQ0NlT1RyZG1JSkVzVzkxdDQxVGdjRmU2R3EyM3VqbXZqVWpj?=
 =?utf-8?B?dTZqMDRPcTRBanF3RW0zYm5mVkhudEFXZU5tdVFZZE1SR1VzUDdOWTdJNkNy?=
 =?utf-8?B?VXdXd3o2TjR2dlJ0NHJvSkhTMnIyRXpoek5hNEprbk4rSnNmMUQ5UGNOa1gz?=
 =?utf-8?B?TU15L3NLaEpDRlFuNGJNamZ6blhhZmZ0RS92WkplZjNDakxpb2tWQUxOU2Fz?=
 =?utf-8?B?OFNzK0hjNGtKdUhlaVM5SUdBUy95aDRXTU5RVmpuQUhHTC9zQmF2eEpET3ZH?=
 =?utf-8?B?UVFEaCs5aitRMmREUjh6QnF1SXZTRUVhTUF1Qk4zZGJPelNMTVc5Y1l0MEZ2?=
 =?utf-8?B?NnVmKytiT0dEWlVTajlSV1drSWJHeVFUTE5UTDhGMWN4NUxDaDlPV2R0bHNN?=
 =?utf-8?B?cGJ5TzJVV1Nqa0dqQnBLNDVnelN1eDlIWXpHSC8wT1lnSlBUWFFqMncrRjAy?=
 =?utf-8?B?TXR4dUk1LzBqaXE0T2ZsQ0JXNWxmdzVRWThsc0cxTVozV0x1b29OcklaZVRV?=
 =?utf-8?B?ZkZSY1BCcUxSMUZnVlZ2VGVUV25ueFNiTWhKcUFnRExzY1pwZlc4dkF5RHZk?=
 =?utf-8?B?b1E5RlRsVURMRERsU3VpNEJjODBYUWtUSFRrQWhsV1JJTm5SRkxPTmRuNTc0?=
 =?utf-8?B?R3BXVXdsaE0rQUZ5QkttM01zZ0xjek1yQk41WHlJZTI4YVlTMS9CQU0yRk5F?=
 =?utf-8?B?QXlZL1J2K2NKNHZrVi9xY0V0djBJVE5UOWZHVlBjb09zSmt6Snk1TTNSeFJl?=
 =?utf-8?B?OWl5UDVtcUczcTdCeFBRQU02Rmh2WEQvR0xja3JnS2xUcGlPbjNWRmI1MGg3?=
 =?utf-8?B?UmZUSUFwcWFOZkErbDQ2N2NseWhSdWxPbnAwQTh5U2dVWnhLdW02Uk9jQzZw?=
 =?utf-8?B?eFRYYm8weDBLYllQTjFJZkV2eWJ0ODJBWGt0d05IdjBkbzI3c3ZwUWhmUjAv?=
 =?utf-8?B?MmkxdjBSZTZSVjBwbk9vbXh0THdFU0M0d0VEYTJPWkRTaHUzRmE4ZHpzY3VJ?=
 =?utf-8?B?M3ZzZVFDdnlJaFdYTkNCK0tycWVZclNFam9MZ2V3eVFTbVR1MWRYOUpLdzha?=
 =?utf-8?B?TjdLcGJWZDdvZ3V4VUNjYkVyVm1ERUNmTlJOdHFYL1FiZTE0M1dRbVBpRlhw?=
 =?utf-8?B?VzdQQVVYMmlnMFA4azk3cnVDdG5nSlJhdnN1UEFxT29xL1dXR2tRblBSbS9k?=
 =?utf-8?B?dVBLMndRZXprYTQxV0FXZHErSnFxZmRMdFhXcVZNZU1OOUl1b044L3YzRGhF?=
 =?utf-8?B?Z0wxUFVrQmpXdGVRb0htUk1OTFpza0dWbUxMdUFPRWJjcE1IOTg3REdWdVQ3?=
 =?utf-8?B?eFBjZlkxc0NWTG9zSFk0dUxLSTFjeGZ3cGNkekRCbFBmcnU5UkN5NUZRanJp?=
 =?utf-8?B?WlBOTytiSWJGVUR3UWo5by8ybThRRUE3ZUVuNy9DUi9USE9lT1lNdXRxOWJE?=
 =?utf-8?B?amcycVBzN2dhcW9HV3pxeDBRU2wrdDFablROakZXcW5oMU5ucVAwK0VscENH?=
 =?utf-8?B?eWs5eE9keElzeWhEWi95Q3FiZGRBY045S3ZiblVyRVVLdHlGNitNY1doa2V6?=
 =?utf-8?B?Mjl2cDRBZE43SmRVVnVnSmVvR3NKUFdTaGkvRkFhYVNJYmU1VWNhMksxdHVP?=
 =?utf-8?B?WDRTLzFxVU1TL2I5Y0VxdXQ1OWxUV0FaMGt6RUZoU2VtODZ0QThNM2ZlcUx6?=
 =?utf-8?Q?2WDjhF2jB6mOjt5E=3D?=
X-Exchange-RoutingPolicyChecked: nZ+/Vy6AZstURLZ0ydzsxgU4YPb7ubfypgtl0YCFOluhahv0cWdJQogzX8Ylj8h5FxP6bd6ka15mXx4ekjfB0KXulxV8pKsFdoj3nazw+fZM8lQ7h0qtDItKPE4PY7cy2vp4bQLCLLnhNnlQnfGJ+ObQYfYVcXE+08aAaUqIQolmfqZ3qjuAV13WPsaIQswm71uWzGw269VC3qvjGRnUpPJkw989BfmU+bkraSvR78mUD43Lve8djhJ73INvqHVJlKBKB3/uXgLKKhobmD1lboxKPYssUn2i2O7lz/DGJBiL5f56Mse24CbURFnv+dJxOLUGDqxEJXuV/5IfDmCFXA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cefb6a7-d7c2-46d6-f029-08df552c63f0
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:08:45.4794 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DW9DdDSfjqVKdGvOixvbP5NdX0sUzo12P3HAvxelWT3gRacncTX+vpOSE27mZxlSjwXt321YzWPcdIe7RMzhRjeenOh7FJ1CdIlhLOhOFIQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4688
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_populate_engines() only used the xe_query cache (xe_device_get(),
xe_number_engines() and xe_for_each_engine()) to list the engines of
the device. That code lives in lib_igt, a shared library that drags in
cairo, X11, kmod, libdrm_nouveau and libdrm_amdgpu among others, none
of which gputop otherwise needs.

Issue DRM_XE_DEVICE_QUERY_ENGINES directly instead, using the usual
two step size/data query, and walk the returned array. The engine list
is the same one xe_query would have provided.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 tools/gputop/xe_gputop.c | 65 +++++++++++++++++++++++++++++++++-------
 tools/gputop/xe_gputop.h |  2 +-
 2 files changed, 55 insertions(+), 12 deletions(-)

diff --git a/tools/gputop/xe_gputop.c b/tools/gputop/xe_gputop.c
index f0d729311..fdd83f778 100644
--- a/tools/gputop/xe_gputop.c
+++ b/tools/gputop/xe_gputop.c
@@ -3,6 +3,11 @@
  * Copyright © 2025 Intel Corporation
  */
 
+#include <errno.h>
+#include <string.h>
+#include <unistd.h>
+#include <xf86drm.h>
+
 #include "xe_gputop.h"
 
 #define engine_ptr(pmu_device, n) (&(pmu_device)->engine[(n)])
@@ -77,16 +82,51 @@ static int engine_cmp(const void *__a, const void *__b)
 					b->drm_xe_engine.engine_instance);
 }
 
+/*
+ * Query the engines of the device. Returns a malloc'ed reply that the caller
+ * must free, or NULL with errno set.
+ */
+static struct drm_xe_query_engines *query_engines(int fd)
+{
+	struct drm_xe_device_query query = {
+		.query = DRM_XE_DEVICE_QUERY_ENGINES,
+	};
+	struct drm_xe_query_engines *qe;
+
+	if (drmIoctl(fd, DRM_IOCTL_XE_DEVICE_QUERY, &query))
+		return NULL;
+
+	if (!query.size) {
+		errno = ENODEV;
+		return NULL;
+	}
+
+	qe = calloc(1, query.size);
+	if (!qe)
+		return NULL;
+
+	query.data = (uintptr_t)qe;
+	if (drmIoctl(fd, DRM_IOCTL_XE_DEVICE_QUERY, &query)) {
+		int err = errno;
+
+		free(qe);
+		errno = err;
+		return NULL;
+	}
+
+	return qe;
+}
+
 void *xe_populate_engines(const void *obj, int index)
 {
 	struct xe_gputop *ptr = ((struct xe_gputop *)obj) + index;
 	struct igt_device_card *card = ptr->card;
 	uint64_t engine_active_config, engine_total_config;
 	uint64_t engine_class, engine_instance, gt_shift;
-	struct drm_xe_engine_class_instance *hwe;
+	struct drm_xe_query_engines *qe = NULL;
 	struct xe_pmu_device *engines = NULL;
 	char device[30];
-	unsigned int i;
+	unsigned int i, n;
 	int ret = 0;
 	int card_fd;
 
@@ -106,18 +146,19 @@ void *xe_populate_engines(const void *obj, int index)
 	if (card_fd < 0)
 		return NULL;
 
-	xe_device_get(card_fd);
-	engines = malloc(sizeof(struct xe_pmu_device) +
-			 xe_number_engines(card_fd) * sizeof(struct xe_engine));
+	qe = query_engines(card_fd);
+	if (!qe) {
+		ret = errno;
+		goto out;
+	}
+
+	engines = calloc(1, sizeof(struct xe_pmu_device) +
+			 qe->num_engines * sizeof(struct xe_engine));
 	if (!engines) {
 		ret = ENOMEM;
 		goto out;
 	}
 
-	memset(engines, 0, sizeof(struct xe_pmu_device) +
-	       xe_number_engines(card_fd) * sizeof(struct xe_engine));
-
-	engines->num_engines = 0;
 	gt_shift = pmu_format_shift(card_fd, "gt");
 	engine_class = pmu_format_shift(card_fd, "engine_class");
 	engine_instance = pmu_format_shift(card_fd, "engine_instance");
@@ -140,7 +181,9 @@ void *xe_populate_engines(const void *obj, int index)
 		goto out;
 	}
 
-	xe_for_each_engine(card_fd, hwe) {
+	for (n = 0; n < qe->num_engines; n++) {
+		const struct drm_xe_engine_class_instance *hwe =
+			&qe->engines[n].instance;
 		uint64_t  param_config;
 		struct xe_engine *engine;
 
@@ -182,7 +225,7 @@ void *xe_populate_engines(const void *obj, int index)
 	}
 
 out:
-	xe_device_put(card_fd);
+	free(qe);
 	close(card_fd);
 
 	if (ret) {
diff --git a/tools/gputop/xe_gputop.h b/tools/gputop/xe_gputop.h
index c29412afc..3e8a41b26 100644
--- a/tools/gputop/xe_gputop.h
+++ b/tools/gputop/xe_gputop.h
@@ -8,11 +8,11 @@
 
 #include <dirent.h>
 
+#include "drm-uapi/xe_drm.h"
 #include "igt_device_scan.h"
 #include "igt_gputop.h"
 #include "igt_perf.h"
 #include "utils.h"
-#include "xe/xe_query.h"
 
 struct xe_engine {
 	const char *name;
-- 
2.56.1

