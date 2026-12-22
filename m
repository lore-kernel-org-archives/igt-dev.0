Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2DA606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 09:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DrEUpGJQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7C9A10E950;
	Tue, 22 Dec 2026 09:24:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 282FF10F913
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 09:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797931392; x=1829467392;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=Ikn+HM08dYr3BB2Hc4eImniBvmUAajtVLM97qq4iUys=;
 b=DrEUpGJQ9Ifcd9DtdRxDH9NvPO1CQx9OvBKnb64yK6S/R9UZ9ZZHIYmt
 PvJofEiecxEemOdrF2IllupPGMbhjHKavus4dUu8Pz7SxeuQAAY7fIY3t
 hRytGjcSf5y9F81eiY2O74Bln+a2QAdWR0/pu/dQNzExD0yOrurnFfhtw
 Vm3n15gykqZDxn3iobnpdxanyRLvWmVdUMiTL/V7luA3W+525s5cJLIKG
 +J9cerlq5sxQOXumXCLaPAov7wjVSbZyFiWA818o9a8WuRRIbyVQCDURL
 VssCKKlXBs1zqKxlB0WiToD3vkEbFMmCj5Wdk0pXSstFF/SAPb/KbBcBs w==;
X-CSE-ConnectionGUID: 1QUv4FSUR6GeN2qurH6udQ==
X-CSE-MsgGUID: WroSQ/lqR7iaGDCp3XyUHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6916888"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6916888"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:23:11 -0800
X-CSE-ConnectionGUID: dO7CdcbCSmO63zMKsraQGw==
X-CSE-MsgGUID: AKak859fSjinEaAvRledOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19097690"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:23:10 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 01:23:10 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 01:23:10 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.31) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 01:23:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fZfPQrzJsepwHy8manXfAeVc+M7KHgSrsE0jfPZrsbGgToSILvVd1XadOjZadJoKsAEeCrxIwBT1b1cxnJwlq47cu+VN/eiQJwggJGK1UWCF70fF6YVrdXL7VU4AwwUSzttP4AlGeSs0IFL+GTNzjo3pnfD2Fh2avjP1Ul6K99+EvHwfIFeD6FV4ORg9W/xBLY8npd7KrSzHidxDyW67YrQNjhH5APvrMaBqecQcSXog+hRliGfmf89rlKW/rrqL9/anRjKR5qNlM4vaB9olu3aK73xCbEayXmuH9fwv7DWgh8or6s/9JhgWmBljONjCQ+nJID3+0oN+XuuYBDionA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ikn+HM08dYr3BB2Hc4eImniBvmUAajtVLM97qq4iUys=;
 b=kMCM5XrSxlp6NgV/xG526PQLH1ihQzXoZc2cDjzbN3be7OZ6DFXZ2vwXh1JsYmqKjFQ0uyiCPnVmMA7r2/eUwxf0zLJdozSxC7ra58RR1Rh1+hhMIpyOPWUOfZD7rgB3iOwVh4FQBAsAVsUPQjpJXKfEEnCJXuVPEvhjCI5vWbr1ZTlBjJ48ZCMAyMXa6MVfZUC+HFaf+J3TjP4oTj4XTb4+vocI3wdqC79cm6J/Yn2yIvLtDN5daLl6fCgsJw0vuy4i3pXh0IiOZWIXw1z7gPzBeuXhY290Vt2tPX6JruQsWKORR6pXfU6H/F/wUon3GaUFWYZ1U4fCnR/cUVVrgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 DS7PR11MB7859.namprd11.prod.outlook.com (2603:10b6:8:da::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Tue, 22 Dec 2026 09:23:07 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:23:07 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>, "B,
 Jeevan" <jeevan.b@intel.com>
CC: "B S, Karthik" <karthik.b.s@intel.com>
Subject: Re: [PATCH i-g-t v2 3/3] tests/intel/kms_psr: Add PSR1 force joiner
 toggle and invalid pipe tests
Thread-Topic: [PATCH i-g-t v2 3/3] tests/intel/kms_psr: Add PSR1 force joiner
 toggle and invalid pipe tests
Thread-Index: AQHdkVjH55Fp/uSyRU+MwKNUyWNZQ7doyWeA
Date: Tue, 22 Dec 2026 09:23:07 +0000
Message-ID: <e047d6c832718baef35156a00e5beec57f7f7626.camel@intel.com>
References: <20261221143616.1579260-1-jeevan.b@intel.com>
 <20261221143616.1579260-4-jeevan.b@intel.com>
In-Reply-To: <20261221143616.1579260-4-jeevan.b@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|DS7PR11MB7859:EE_
x-ms-office365-filtering-correlation-id: 479dc846-681b-469a-f69c-08df600d304c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|261102123227099003|10067099003|261026140227099003|261009223027099003|261022105027099003|261022075727099003|261021121427099003|38070700021|261028144727099003|6133799003|11063799006|56012099006|4143699003|5023799004|3023799007;
x-microsoft-antispam-message-info: 84+hjJODhQK1PIlUwrGDPdmIDmaRTGrnELtw6L9HWlWLV01HmLms4InHhzxZzIvhvlTiGE4i3UF9af9or9j3DpIX/q67qOPqUT6eNWBBqnG2KKlB93XwUbj32G579rukVYeU2H9GQNIh+gkN3JhuV6/96GmGTeK+WNKGYilzcZFjS2KYSJTZFMbtK5TC611BghAgvRoJysMozuCDiVfloumHq5m4oWOtWgzZTnDITfQuSUb0wGNZrv4jZ2I7kYIOs/HFVYrUFEnqVButHxOWTvd6zJRIyKtLIqoXQzw1J9PpjG6oeqDtehQc/KQCW+8Wdo4PE9Kd9agZZYt+we0KSqOd2qvNh2UZK6TnKZCUBOSRdnNEiP3YMi1SzDiWk5oIW6qp6+ld5iT12SpfopRrwfOOsDcAqrVvB2fvJMkDo3+vYiGpbY7w7+9G3XfZYFsZHLjQzUxqnywHJsjaWLey/LuK8atD/deIsxB+mKslqaXQgR1tiiD0T3XiJ6IuHzd2LL/XHXD16TiYt4VpA2qC7vPpWgTdJavbJQyR9sWl4P9Ys2c7egIV07H2cGz/vmNSnoTWDuextZHn7sNLTjZFZucrMl2NNq+hmvta9ej478rHkSJw7ocqkxNMRsHOf1Dyz7zyqCMLM01/AcPTyKdNRDsu84//BVz4iR+IDLQ8cxuttPv6MzH1pdoIYAnlsCE5XSBGIDQ39wBwl7KUpzgKjofqOG37P2/kXU6rLnTAQuA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(261026140227099003)(261009223027099003)(261022105027099003)(261022075727099003)(261021121427099003)(38070700021)(261028144727099003)(6133799003)(11063799006)(56012099006)(4143699003)(5023799004)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dXNLSDA1d0ErT2pCSklORGhhem03TmZ1WlRQM2dzZzMreGRwK01tZjJFUGhG?=
 =?utf-8?B?WjhaRk1tWWxiOU9ybmhmS24vcWg5R3E3bVNVZkhHUWVJVFhFZGVWc0xUdW9h?=
 =?utf-8?B?RlB1TXA1ZE1CUWRQUEkrNkdkRlhlVERUTExUMUtaL3U3NE9VUFZJYkFqRy9F?=
 =?utf-8?B?Vlp5bWlJaHl6Qjc4d0Ftd05OWXkxRTc2UTRDbElJcDZjUUxxNFVZUHc5ZWhm?=
 =?utf-8?B?V3psZVpRYUxldTdzWlVIU1RYSEdWekVyTXdTbUNvbWtVSjZXaENNbXpNblc3?=
 =?utf-8?B?dnNwVjlJVmZQVGY0RjhxNS9UcVFpY3phRkNJaFMxd0l4N2FrY1VqbDl2YTk4?=
 =?utf-8?B?S3hKV0JJT1NRSU04dXUzVDFqdzhPT0UyaENqZjJ5Q0QxdllFekRSTVh1bGFp?=
 =?utf-8?B?Qml2OEdpeDhaR2xuanM2TVZDZzVJMkFSdjRGRFJ1SVViTkNDbkh1UGJjVElT?=
 =?utf-8?B?eS9tODdzSUxDL2poNHFmbUtOTFlkTzh1STYvUi8vUk5QMWZFUjVIMDQ3clRz?=
 =?utf-8?B?ekd2VDlRZjFNMzhsRjZ6VE5saUs2YngrME1mbmdzaUE3ZXZscFJoZC90VjZm?=
 =?utf-8?B?T3ZyYXc3eVF3T1NFK1lseXRMNlhTdkRGRFNSbEpaUlF4WXlmaFpCZmlWZWdn?=
 =?utf-8?B?bFZBVXIzZUpDRlRKR29YNDg5N2FTRkZod28wNjBHWExBMVpWT1VKNG1SYzQ4?=
 =?utf-8?B?bzVyNHRUczVrNUlRTXlZWmNkZTNJT005bEhNWm55MW5WNmlEdUhPVENZL3pj?=
 =?utf-8?B?MnlVQ0QyMXBybWM2bEQwZ1I5RlRCOTllc2V4WmZaa2NwRW42UDQzanF1YjF4?=
 =?utf-8?B?M0IyQVNtMks4TkxocUIyOGxENXJXN0tEL1BHcDVyY1M5MjVkWXBFSk1TTWhN?=
 =?utf-8?B?bFE5VHlKMjFwQlZzalpxSFJYZVFZZWFnVXQ1bnVpK25LbjZmQXdoVFZCOTh6?=
 =?utf-8?B?ZUtpZEU4cGdOZmtXMCtzL211K2dDbDd3anpZRWZ5VDNVVzZIVklycy9oRkFn?=
 =?utf-8?B?R2t5VVo3OFVMZmY0cTNCc1c5MStKU0ZSL2pFenUvMFY2dm8zaEwvT2ZQU0Qw?=
 =?utf-8?B?S2dOZVVSSlc2RXlYMTBXTnJzbkZIeDFWU2JhT2VpQS9CYlRyOXViOGRaUGUw?=
 =?utf-8?B?bGoxbXEweHZDN1Z6RW81RHpFeFRsTHlCZGJ4dHROYjZWVC8rZVA2Ky93RVZa?=
 =?utf-8?B?ZkxBY1lVdW14K0FUdTNXWHhadG5LTnBvd01ZV2NIMDVONFBZNVNsWGc2dXAw?=
 =?utf-8?B?YVlBaUN3QzFIWTdBak10MisvRGFRenVKR0xBNUFidzJQR2xyQmZIK2UzWFV2?=
 =?utf-8?B?L0ZENDF5dkp0bHg1ZFc4Q3JIczBlT3VxMnJYbU9RdEVhdllkTW9icmNCNWhX?=
 =?utf-8?B?aU55ZS9vRk1Eb0g5OFFmMElsSEd2SGxMU1k4bmJjeUlONXlBM1ViL3JESXFR?=
 =?utf-8?B?MmNqV2VVbGtTWVAyME1KMzEzemhyTjhWaUdkaFNOZ0FBYzVUWGdGU2t5ajl0?=
 =?utf-8?B?ZGRXanhjZXdVakZKRUhmYXE0eVc1cHgyY2FqVXpKUnpOYlNxalBEc005Tys5?=
 =?utf-8?B?UzhxZmIyZm9na2xQUWdNWnlyZ1NUeWlxV2hqTkJJV3p0YXhCMDVUcmZxWlVx?=
 =?utf-8?B?MGtlZG50U2pQN2FpU3RCdXBrdWxnZSt3TUtzVmpuUjI0aERhRFVwdnZjaXYz?=
 =?utf-8?B?Wjk5eFBTd0xxRUdqVFBFSWViSU5SdWRKMFNweGpFclN6cGNMZFVqNDNGc0xQ?=
 =?utf-8?B?bVlPa0FHaXdiTElqOSthTTFGMlBrNWpza0g4dWZxTFNmbllqeXNEVnhUaTNn?=
 =?utf-8?B?dytIekJsMzVhYi9ZcTgvYlk1M1pMbjVraFR6SVg0YzV4angxVCs2QWMwdXFF?=
 =?utf-8?B?Tm1xZFBrV2VBUUprNFZ5Qkx1ZnpBamhDYnorOUswSkZ2Rm1OM1VTNEx1OXlx?=
 =?utf-8?B?dG5HcWE5QUNlYVNnSGhLZU01YWx2SUxTTlNZU0FxeWJkWmNyTmUyWVp2Wmxv?=
 =?utf-8?B?MG9IZS9LVEJRb1hkaEpBVWNoQzJ1THBSUUxmV0ZPME85bTRlTHdQUUMvTkdl?=
 =?utf-8?B?SDVoY3Y5UUtnWW1vM01RVHp3Uk0xK0FyYWRlUzY4aXBadEJPNnBadUhpVTFt?=
 =?utf-8?B?Mnh6a2hHaFNlakFEMmE4WjgzWS8wSGhHMXJsanVyL3lncXRDTFFhWncraGNl?=
 =?utf-8?B?SXhJYVdMekhGd0Vxa0xFbjhPcDd3em03OHIwY3gwemU2L0J0dlFJc1YwZTB3?=
 =?utf-8?B?NHJoSHZXTWhoS3NQeUVqZU1YeHdIWkZKZU8rOUZRUmVTdDY1eU56UlNlMGUv?=
 =?utf-8?B?STJjMG1xK09BZUMraXNRWHE1azZWOFYxUndnWHdJb2FRQTNacWNlMkVkRm05?=
 =?utf-8?Q?ohTSE4ayu5PL0iSI=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <7234FFDE27653344A17A7A814185262D@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Tc5e7rRkj58cvG651AiDdV4l4HSXwQ8/PKy8zej7cJLxLg9p3HQfh/fvnOnQ2Zpy1D5ysI47oLGbbgsaEHcvhBes9cqmkweVlsqZ5TP09DEuqseTs72cP7gwTv9Ej22DeLc6fzh9H1ilixown8sMGnSdMAV4nS1i+hz2hQuZSXtTOwn1MuuEaTy8/gD8Fh+2S555x0lZ8JWPp+0vECjst+ejBPiKwy6X1Po1ZqQ7LyTjJLBfWlwq/eMYt6Fpuf2soQsknwUqW+b8Y5+nb8ftKd3jx946Jtit4PZPBR+iQBPapK6p0e1FAM5y+Ot1QtpDp7l5IG9HR4XvXHMa0AQ1iQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 479dc846-681b-469a-f69c-08df600d304c
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 09:23:07.0568 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ZpMMefHcNYu2prwQeZL++Nji8Vk3/8qRNl8m5aSsOIXM6SjeKAhc7Fa7ZqnrjRRVeCUXK/qI3F9k86ruLpKQZOYVKVM+zGBe4Cc/qST7HpI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB7859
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

T24gTW9uLCAyMDI2LTEyLTIxIGF0IDIwOjA2ICswNTMwLCBKZWV2YW4gQiB3cm90ZToNCj4gQWRk
IHBzci1mb3JjZS1qb2luZXItdG9nZ2xlIHRvIHZlcmlmeSBQU1IxIHJlLWVudHJ5IHdoZW4gc3dp
dGNoaW5nDQo+IGJldHdlZW4gam9pbmVkIGFuZCBub24tam9pbmVkIGNvbmZpZ3VyYXRpb25zLCBh
bmQNCj4gcHNyLWZvcmNlLWpvaW5lci1pbnZhbGlkLXBpcGUgdG8gdmVyaWZ5IFBTUjEgc3RheXMg
ZGlzYWJsZWQgd2l0aA0KPiBqb2luZXINCj4gb24gcGlwZXMgb3RoZXIgdGhhbiBBIGFuZCBCLCBh
cyB0aGUgUFNSMSBwb3J0IG11c3QgYmUgb24gcGlwZSBBIG9yIEIuDQoNCkFmdGVyIHRoaW5raW5n
IHRoaXMgbW9yZTogSXMgdGhlcmUgYW55IHJlYXNvbiB3aHkgdG9nZ2xlIHRlc3QgY291bGRuJ3QN
CmJlIHBhcnQgb2YgdGhlIG1haW4gbG9vcD8gWW91IGNvdWxkIGp1c3QgY2hlY2sgVE9HR0xFIGZs
YWcgaW4gcnVuX3Rlc3QNCmFuZCBwZXJmb3JtIHRvZ2dsaW5nIHRoZXJlLiBUb2dnbGUgdGVzdCB3
b3VsZCBiZSB1c2FibGUgZm9yIFBTUjEsIFBTUjINCmFuZCBQUi4gQWxzbyBwc3ItZm9yY2Utam9p
bmVyLWludmFsaWQtcGlwZSBjb3VsZCBiZSBjb25zaWRlcmVkIGJlaW5nDQptZXJnZSBpbnRvIG1h
aW4gbG9vcC4gVGhhdCBuZWVkcyBxdWl0ZSBkaWZmZXJlbnQgc2V0dXAgc28gaGF2aW5nIGl0IGFz
DQpzZXBhcmF0ZSB0ZXN0IGlzIGFyZ3VhYmxlLg0KDQpCUiwNCkpvdW5pIEjDtmdhbmRlcg0KDQo+
IA0KPiBTaWduZWQtb2ZmLWJ5OiBKZWV2YW4gQiA8amVldmFuLmJAaW50ZWwuY29tPg0KPiAtLS0N
Cj4gwqB0ZXN0cy9pbnRlbC9rbXNfcHNyLmMgfCAxMDYNCj4gKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrDQo+IMKgMSBmaWxlIGNoYW5nZWQsIDEwNiBpbnNlcnRpb25z
KCspDQo+IA0KPiBkaWZmIC0tZ2l0IGEvdGVzdHMvaW50ZWwva21zX3Bzci5jIGIvdGVzdHMvaW50
ZWwva21zX3Bzci5jDQo+IGluZGV4IDhmZWExNTJlMi4uYmMzNTM2YjkyIDEwMDY0NA0KPiAtLS0g
YS90ZXN0cy9pbnRlbC9rbXNfcHNyLmMNCj4gKysrIGIvdGVzdHMvaW50ZWwva21zX3Bzci5jDQo+
IEBAIC0zNjQsNiArMzY0LDE2IEBADQo+IMKgICogQHBsYW5lLW1vdmU6wqDCoMKgwqDCoMKgwqDC
oCBNb3ZlIHBsYW5lIHBvc2l0aW9uDQo+IMKgICovDQo+IMKgDQo+ICsvKioNCj4gKyAqIFNVQlRF
U1Q6IHBzci1mb3JjZS1qb2luZXItdG9nZ2xlDQo+ICsgKiBEZXNjcmlwdGlvbjogQ2hlY2sgaWYg
cHNyMSBpcyByZS1lbnRlcmVkIHdoZW4gdG9nZ2xpbmcgZm9yY2UgYmlnDQo+IGpvaW5lcg0KPiAr
ICrCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBvZmYgYW5kIG9uDQo+ICsgKg0KPiArICogU1VC
VEVTVDogcHNyLWZvcmNlLWpvaW5lci1pbnZhbGlkLXBpcGUNCj4gKyAqIERlc2NyaXB0aW9uOiBD
aGVjayB0aGF0IHBzcjEgaXMgbm90IGVuYWJsZWQgd2l0aCBmb3JjZSBiaWcgam9pbmVyDQo+IG9u
DQo+ICsgKsKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHBpcGVzIG90aGVyIHRoYW4gQSBhbmQg
Qg0KPiArICovDQo+ICsNCj4gwqAjZGVmaW5lIFNVU1BFTkRfT1VUUFVUX0xJTUlUIDINCj4gwqAN
Cj4gwqBlbnVtIG9wZXJhdGlvbnMgew0KPiBAQCAtOTU2LDYgKzk2Niw5MiBAQCBzdGF0aWMgdm9p
ZCBkcG1zX29mZl9vbihkYXRhX3QgKmRhdGEpDQo+IMKgCQkJCcKgwqAgRFJNX01PREVfRFBNU19P
Tik7DQo+IMKgfQ0KPiDCoA0KPiArZW51bSBqb2luZXJfZmxhZ3Mgew0KPiArCUpPSU5FUl9UT0dH
TEUJCT0gMSA8PCAwLA0KPiArCUpPSU5FUl9JTlZBTElEX1BJUEUJPSAxIDw8IDEsDQo+ICt9Ow0K
PiArDQo+ICtzdGF0aWMgdm9pZCBqb2luZXJfdG9nZ2xlKGRhdGFfdCAqZGF0YSwgaWd0X2NydGNf
dCAqY3J0YywgYm9vbA0KPiBlbmFibGUpDQo+ICt7DQo+ICsJaWd0X3BsYW5lX3QgKnByaW1hcnkg
PSBpZ3Rfb3V0cHV0X2dldF9wbGFuZV90eXBlKGRhdGEtDQo+ID5vdXRwdXQsDQo+ICsJCQkJCQkJ
DQo+IERSTV9QTEFORV9UWVBFX1BSSU1BUlkpOw0KPiArDQo+ICsJaWd0X3BsYW5lX3NldF9mYihw
cmltYXJ5LCBOVUxMKTsNCj4gKwlpZ3Rfb3V0cHV0X3NldF9jcnRjKGRhdGEtPm91dHB1dCwgTlVM
TCk7DQo+ICsJaWd0X2Rpc3BsYXlfY29tbWl0MigmZGF0YS0+ZGlzcGxheSwgQ09NTUlUX0FUT01J
Qyk7DQo+ICsNCj4gKwlpZ3RfYXNzZXJ0KGttc3Rlc3RfZm9yY2VfY29ubmVjdG9yX2pvaW5lcihk
YXRhLT5kcm1fZmQsDQo+ICsJCQkJCQnCoCBkYXRhLT5vdXRwdXQtDQo+ID5jb25maWcuY29ubmVj
dG9yLA0KPiArCQkJCQkJwqAgZW5hYmxlID8NCj4gSk9JTkVEX1BJUEVTX0JJR19KT0lORVIgOg0K
PiArCQkJCQkJwqANCj4gSk9JTkVEX1BJUEVTX0RFRkFVTFQpKTsNCj4gKw0KPiArCWlndF9vdXRw
dXRfc2V0X2NydGMoZGF0YS0+b3V0cHV0LCBjcnRjKTsNCj4gKwlpZ3RfcGxhbmVfc2V0X2ZiKHBy
aW1hcnksICZkYXRhLT5mYl9ncmVlbik7DQo+ICsJaWd0X2Rpc3BsYXlfY29tbWl0MigmZGF0YS0+
ZGlzcGxheSwgQ09NTUlUX0FUT01JQyk7DQo+ICt9DQo+ICsNCj4gK3N0YXRpYyB2b2lkIHRlc3Rf
cHNyX2ZvcmNlX2pvaW5lcihkYXRhX3QgKmRhdGEsIGlndF9jcnRjX3QgKmNydGMsDQo+ICsJCQkJ
wqAgdW5zaWduZWQgaW50IGZsYWdzKQ0KPiArew0KPiArCWpvaW5lcl90ZXN0X3NldHVwKGRhdGEs
IGNydGMpOw0KPiArDQo+ICsJaWYgKGZsYWdzICYgSk9JTkVSX0lOVkFMSURfUElQRSkgew0KPiAr
CQlpZ3RfYXNzZXJ0X2YoIXBzcl93YWl0X2VudHJ5X2lmX2VuYWJsZWQoZGF0YSksDQo+ICsJCQnC
oMKgwqDCoCAiUFNSMSBlbnRlcmVkIG9uIHBpcGUgJXNcbiIsDQo+IGlndF9jcnRjX25hbWUoY3J0
YykpOw0KPiArCQlnb3RvIGNsZWFudXA7DQo+ICsJfQ0KPiArDQo+ICsJaWd0X2Fzc2VydChwc3Jf
d2FpdF9lbnRyeV9pZl9lbmFibGVkKGRhdGEpKTsNCj4gKw0KPiArCWlmIChmbGFncyAmIEpPSU5F
Ul9UT0dHTEUpIHsNCj4gKwkJam9pbmVyX3RvZ2dsZShkYXRhLCBjcnRjLCBmYWxzZSk7DQo+ICsJ
CWFzc2VydF9qb2luZXIoZGF0YSwgY3J0YywgZmFsc2UpOw0KPiArCQlpZ3RfYXNzZXJ0KHBzcl93
YWl0X2VudHJ5X2lmX2VuYWJsZWQoZGF0YSkpOw0KPiArDQo+ICsJCWpvaW5lcl90b2dnbGUoZGF0
YSwgY3J0YywgdHJ1ZSk7DQo+ICsJCWFzc2VydF9qb2luZXIoZGF0YSwgY3J0YywgdHJ1ZSk7DQo+
ICsJfQ0KPiArDQo+ICsJcnVuX3Rlc3QoZGF0YSk7DQo+ICsNCj4gK2NsZWFudXA6DQo+ICsJdGVz
dF9jbGVhbnVwKGRhdGEpOw0KPiArfQ0KPiArDQo+ICtzdGF0aWMgdm9pZCBydW5fcHNyX2ZvcmNl
X2pvaW5lcihkYXRhX3QgKmRhdGEsIHVuc2lnbmVkIGludCBmbGFncykNCj4gK3sNCj4gKwlpZ3Rf
b3V0cHV0X3QgKm91dHB1dDsNCj4gKwlpZ3RfY3J0Y190ICpjcnRjOw0KPiArDQo+ICsJaWYgKGZs
YWdzICYgSk9JTkVSX1RPR0dMRSkNCj4gKwkJaWd0X3JlcXVpcmUoZGF0YS0+ZGlzcGxheS5pc19h
dG9taWMpOw0KPiArDQo+ICsJZGF0YS0+b3BfcHNyX21vZGUgPSBQU1JfTU9ERV8xOw0KPiArCWRh
dGEtPmZlYXR1cmUgPSBGRUFUVVJFX0ZPUkNFX0pPSU5FUjsNCj4gKwlkYXRhLT5vcCA9IFBBR0Vf
RkxJUDsNCj4gKwlkYXRhLT50ZXN0X3BsYW5lX2lkID0gRFJNX1BMQU5FX1RZUEVfUFJJTUFSWTsN
Cj4gKw0KPiArCWZvcl9lYWNoX2Nvbm5lY3RlZF9vdXRwdXQoJmRhdGEtPmRpc3BsYXksIG91dHB1
dCkgew0KPiArCQlpZiAoIXBzcl9zaW5rX3N1cHBvcnQoZGF0YS0+ZHJtX2ZkLCBkYXRhLQ0KPiA+
ZGVidWdmc19mZCwNCj4gKwkJCQnCoMKgwqDCoMKgIFBTUl9NT0RFXzEsIG91dHB1dCkpDQo+ICsJ
CQljb250aW51ZTsNCj4gKw0KPiArCQlmb3JfZWFjaF9jcnRjKCZkYXRhLT5kaXNwbGF5LCBjcnRj
KSB7DQo+ICsJCQlpZiAoIWlndF9jcnRjX2Zvcl9waXBlKCZkYXRhLT5kaXNwbGF5LA0KPiArCQkJ
CQnCoMKgwqDCoMKgwqAgY3J0Yy0+aGFyZHdhcmVfcGlwZSArDQo+IDEpIHx8DQo+ICsJCQnCoMKg
wqAgam9pbmVyX3BpcGVfdmFsaWQoZGF0YSwgY3J0YykgPT0NCj4gKwkJCcKgwqDCoCAhIShmbGFn
cyAmIEpPSU5FUl9JTlZBTElEX1BJUEUpKQ0KPiArCQkJCWNvbnRpbnVlOw0KPiArDQo+ICsJCQlp
Z3RfZGlzcGxheV9yZXNldCgmZGF0YS0+ZGlzcGxheSk7DQo+ICsJCQlkYXRhLT5vdXRwdXQgPSBv
dXRwdXQ7DQo+ICsJCQlpZ3RfZHluYW1pY19mKCJwaXBlLSVzLSVzIiwNCj4gaWd0X2NydGNfbmFt
ZShjcnRjKSwNCj4gKwkJCQnCoMKgwqDCoMKgIG91dHB1dC0+bmFtZSkNCj4gKwkJCQl0ZXN0X3Bz
cl9mb3JjZV9qb2luZXIoZGF0YSwgY3J0YywNCj4gZmxhZ3MpOw0KPiArCQl9DQo+ICsJfQ0KPiAr
fQ0KPiArDQo+IMKgc3RhdGljIGludCBvcHRfaGFuZGxlcihpbnQgb3B0LCBpbnQgb3B0X2luZGV4
LCB2b2lkICpvcHRfZGF0YSkNCj4gwqB7DQo+IMKgCWRhdGFfdCAqZGF0YSA9IG9wdF9kYXRhOw0K
PiBAQCAtMTE5MCw2ICsxMjg2LDE2IEBAIGludCBpZ3RfbWFpbl9hcmdzKCJvIiwgTlVMTCwgaGVs
cF9zdHIsDQo+IG9wdF9oYW5kbGVyLCAmZGF0YSkNCj4gwqAJCX0NCj4gwqAJfQ0KPiDCoA0KPiAr
CWlndF9kZXNjcmliZSgiQ2hlY2sgaWYgcHNyMSBpcyByZS1lbnRlcmVkIHdoZW4gdG9nZ2xpbmcN
Cj4gZm9yY2UgYmlnICINCj4gKwkJwqDCoMKgwqAgImpvaW5lciBvZmYgYW5kIG9uIik7DQo+ICsJ
aWd0X3N1YnRlc3Rfd2l0aF9keW5hbWljKCJwc3ItZm9yY2Utam9pbmVyLXRvZ2dsZSIpDQo+ICsJ
CXJ1bl9wc3JfZm9yY2Vfam9pbmVyKCZkYXRhLCBKT0lORVJfVE9HR0xFKTsNCj4gKw0KPiArCWln
dF9kZXNjcmliZSgiQ2hlY2sgdGhhdCBwc3IxIGlzIG5vdCBlbmFibGVkIHdpdGggZm9yY2UgYmln
DQo+IGpvaW5lciBvbiAiDQo+ICsJCcKgwqDCoMKgICJwaXBlcyBvdGhlciB0aGFuIEEgYW5kIEIi
KTsNCj4gKwlpZ3Rfc3VidGVzdF93aXRoX2R5bmFtaWMoInBzci1mb3JjZS1qb2luZXItaW52YWxp
ZC1waXBlIikNCj4gKwkJcnVuX3Bzcl9mb3JjZV9qb2luZXIoJmRhdGEsIEpPSU5FUl9JTlZBTElE
X1BJUEUpOw0KPiArDQo+IMKgCWlndF9maXh0dXJlKCkgew0KPiDCoA0KPiDCoAkJY2xvc2UoZGF0
YS5kZWJ1Z2ZzX2ZkKTsNCg==
