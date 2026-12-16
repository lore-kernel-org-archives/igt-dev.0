Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DBE606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 09:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HpG4dqEj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 286E410E124;
	Wed, 16 Dec 2026 09:48:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4227510E124
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 09:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797414421; x=1828950421;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=0qVTDRXuDMlrsH2zShob5KgwF/15GPxqEmbXnvNEBY8=;
 b=HpG4dqEjRyg08VfqicxzpTHTXFrRrwzcM8GM22+H3foEhnDXzxw4Zh+i
 fSHOFatdVclAZG51xxT8zdCMK1NUwn0bBBm2dmSEVnF3b85aafBNuzUF1
 DfpIRoax200nJ67jsI+cqfPYJ2hvyIadJ6wApU6d1TnbOFpf7UE3GVwlC
 lDN7Mw45KblRTfujpj8jjaHn33xnxT/3DxKeLyeZ+zG8dMZRePDRwOm16
 uCy4Lu6CpbTBK265PidpyuqHDTvhos6++1/TxTMAb+whLO2t30oLmmfsi
 s7lJQ9DutiCqPFARy6N6n29p1FtPzQUJGf87QGOHaX/e34BUmoMFnN8ud w==;
X-CSE-ConnectionGUID: l9ZqkXq6QAOXxlIebWVKiQ==
X-CSE-MsgGUID: XCHeGs15Qh2Tt8oNFnDrhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6505507"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6505507"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:47:01 -0800
X-CSE-ConnectionGUID: QGWo2zzDTn+/WKda5mlYMw==
X-CSE-MsgGUID: nq38s/dwTdOTAOWfWh2/eQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17459635"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:47:01 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:47:00 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 01:47:00 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.69) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:46:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hs7ybd5Jzw1hZpa+0unUoQqshLulyNYXBx4q3IreL/8Y2SdE9j0UmHRMPEluGs2BdydsLk9/vDzgTzjX8KQcZ8Y4QGSz9IWylQ97LKwgrFqLq3CjfovYRP/wi3rq+3uSUN41U3uKix7UgA+T9v24BdwnMdJ4kmjZaq3gB4arnwgsyoQv+INq52pMhBrbl7lNv5hH6DPw5fLqGvSMD62BuwzFQiwc5DuC6WFm7KD5FkxX17m7O15gV6qkkNhjSEVrpm0liGkGF9TqheZkX6arOMsmm+OqVnjKcmGKPBA6HdytobJ2LWs5JPlo9INm/jCr1t9wYDtMjtZxTvtIpkV0/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0qVTDRXuDMlrsH2zShob5KgwF/15GPxqEmbXnvNEBY8=;
 b=YKnCdyxtOll6Acps8milzUB+d9sBJVV0G4y9rY88A/Uwv1LKgErsyFOnBnDXzFUkan7VwoJDZurIFsRAiM+kuudqz31OVntBr6CWgr0j/6Mcm50nDx5bVrNtYxlCqG75g9+rwWC0EZbPUXAXTQBt/xFldoU6Ql3Trbzmgs+JjA+zi+MFKZkNh43wLPlGqoUiwU7aRr8HY13ptI1g0X9MF3JoVQPKpBC90PKShF2chy1YVqPQAzt5dp+hckI2ReTiWCcze6nQZ4m9ziYTtZmehH/RguCXi2jUu60iHoNk9liRWYSQBTh7yD+/dZXt4PEZnB0/IXLdClLb4Yv3Zr4ifw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by DM4PR11MB7375.namprd11.prod.outlook.com
 (2603:10b6:8:101::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 09:46:51 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 09:46:51 +0000
Date: Wed, 16 Dec 2026 09:46:42 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>
Subject: Re: [PATCH i-g-t v3 3/4] Use ARRAY_SIZE() instead of open-coded
 sizeof(a) / sizeof(a[0])
Message-ID: <uvsdgsim5rh6mpvvwzwpbovlnrp52fzicupl26bdlq5r7pwfls@xh3o6kiahlyt>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1797328495.git.sebastian.brzezinka@intel.com>
 <49cd08b03860354bf38d49bb28e1a42279926a35.1797328495.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <49cd08b03860354bf38d49bb28e1a42279926a35.1797328495.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: WA3PEPF00000512.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::666) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|DM4PR11MB7375:EE_
X-MS-Office365-Filtering-Correlation-Id: a6537696-9acf-4430-02dc-08df5b5982e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|6133799003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: 5vEa+N/k6xdQ+m80NQvV8ImixX6eYi0EUIF50k7Tur/XSWsjxdX/I96N25zs0UIGADPpM/SIWM+g0nmlm9ZidKvnLqEGnk0YUzPxFJA20cN45+vSY0Y9O08E6kbYtJSpGQXY65i2vcFAbg/i6j0ddtDEBq++//s2Lx2QFfU8iXQ4O1U41seCCWNJKq+PgJPeKL9vKIfan/DsoBw8+2R+sYO5iqUMK/oMrW9q9C4uUbm1g5A0K9c/9TT7aMg49VvjpIaIC+e6NXXqujhVH3DxlLbkxvaTnNoApY3i6+7g5ryACDljSn2UVtBKa/MIIPKA4H20vUMUbSMjSOa78BVVLAW6CB4FL1dnU0Aav2vLm6xU9jg7HPUyOlkcd+Zo8mv7secMEbWYbelPvrAWFKqqjr5Um1LAx5yyknwmOyC1/xCJ2Mv1b1O7GitNg0TYiYmv8wJJeKPYH1ejIW+xu50FNIVQNRhMeJdC5c4xySfrjLBS8ZqVN9GrZiKQR2MeX/rRUxvJahTGeAJq5EETAlKzBD2CQMQ0/ybizNvjaFhejRpHy0UDo1cxeQyArXMGmAkD3q/8WQ+jRnw8bgZe8sRue0vtbML1SBogkRMAJT5I6s2zupCcgeQqANFcnjWwGTfwz7csIsYMYxWKob1ajw/eowgINCXh82siBsUEIncFhJo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(6133799003)(56012099006)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L2J4MVA2ei9ZeE9vT0w1YVJCMC91UDBnQTVlZVRoc25ZcTBMaFU3SWxHNE5z?=
 =?utf-8?B?dkxENU45am5COWEvQWhxL1EzaXZxeDB0MklOSjE5dFJ2cFRhSnhUQ2xJaUtt?=
 =?utf-8?B?MDlKeldlWFNabzZKYTNSR0UyTnBybFJVM3UzQnNOSEJIN3QveDlGdmlLRFE3?=
 =?utf-8?B?a2pRa05WMHEyczVpNEZYb3lHaU4wbm83S3Y4L2JCMUV3ZTVPbkc0bUl2dnRZ?=
 =?utf-8?B?QklyeUMrV0RWc1FwVUdsTllPWWxxY2NWalRkN09LWUtoOVRCQVpUUU1iM3dB?=
 =?utf-8?B?T1k5M2RvSCttQ1VXajBSbTB1SDU2YktGd0NrMloySlZWdGhHNzUrQjVaUVZT?=
 =?utf-8?B?MjNYeVJCUTR5RlZDRkFFM2E1MDFJNlErOE5yeTRwcVJyd2loTlNMN2lHUjJY?=
 =?utf-8?B?dzR0aTBtL1g2THFqS05ReG5UcHBmaU1hbzJXanVWeXJacUlRNjhKeUtndGgv?=
 =?utf-8?B?WXVRUWR4RkIyK0FyYzlvdGJTSDkyVTJyazFLNm5MNnlwUk9FaVEvbTFuTDh6?=
 =?utf-8?B?RmNQZnI4QlVHREI0TS9QSHlvZENad2VVSDZhR2d3M1JYNkgvTnczdC9YNGNH?=
 =?utf-8?B?ajQ4OUc1NnVCdTByckVuQlNjbE5DSmFIMGdINXpndldCWC9ZY3BHRk9MNnNU?=
 =?utf-8?B?aDVFZWpCQXZzQkZBK1FKZE1QbDlqNEJqM2lnaE9LaFJyc3I5OStHQU0yY215?=
 =?utf-8?B?b2NwS0JkaDY5dWRBOXRpK3pzTVF3akdwZjRYVDRwVHB5ZGR6TFhXMjlmVVlT?=
 =?utf-8?B?MXdDR05OZVZ3Sm1mZnIrNU0xZjdIZjlvRTRiS01MQVlKdjVIRXRtanBUOUsv?=
 =?utf-8?B?Nko1NXl1Ty9YaWNFOXdlTG1RbEpERmZkczdyUWdFaEZFeW5VeEYxOW9Ua1ZJ?=
 =?utf-8?B?Y1ZkUERjTGoyUmtXdWh2MkNWQjNnR0UwbkpsQkw4TjRTb0l3TnJYUy9iaDJE?=
 =?utf-8?B?emxwbzZ2RXU3QURmN2JpSjB0ZDVXZ3J1L2ZVcHdYcThSR3FhcjFXVkFKVVpC?=
 =?utf-8?B?MnhHdU96MGc3eXk1NmFuUzB4YzlWTWNnMnhQL08rK01vbEx6N2FqZ3A0blVO?=
 =?utf-8?B?UG5RdjNmWFZoaXptVXpvTWdwQkZwMmV6RHRGSGRxUEoxQnI3VElTNG1TY3JP?=
 =?utf-8?B?a1ZmSXV4b2tQbFB0RUtSTG1rbmU4TGJSK2JQN3NFSHJOcUszc1IrNjJ0VEJz?=
 =?utf-8?B?TlJ2TkRHVE9ENDZWWHRPUU5aTmJSd0tKTnNFSmVma2M1eHZtV01ueVJqNVVa?=
 =?utf-8?B?QkpEMmdmZ2ZnY3Jhako1WnhiK3MwWThHTXJRUGhBVUNzMVdqeW1CLzFGb1Zj?=
 =?utf-8?B?Yys3SVIrZ1g3dXJaTnBYcXBJK2ovWGY1d1NEMU9USkVBbmJhWEFEdjRqRk0r?=
 =?utf-8?B?RHpuN0dvbnRBb0hZRUgyWi85UTJsVWJqWFJUdVo5RXYxcGRReGdSOElIZVor?=
 =?utf-8?B?WTlhTVF0N1ppc0tDNE45ZFBmQ2hpb0NLUEVXemVzOXJGcTE3aVZvcXFTc29V?=
 =?utf-8?B?R3VwcE9QR28xd3JUbFgrZkNSckNRQzRPN0ZNYXl2eEpxd0VEditZL3JrcGhT?=
 =?utf-8?B?cEJZNGxtUTUrWlUzMVJBSGRydDB2QWhkY1pLZWhrTkVMWHFRUVJlb2xXTDE1?=
 =?utf-8?B?SjBRdTRhR2hpbmg0d0RxOUNuQURvdVlPVXNkRGc0RE5UQkFlditXMDkwWG5y?=
 =?utf-8?B?TUs0SGVSR0QzS0c3THA4SkpzVU9wWEpvZlhEU1V6cUlkT1Z6MG1vNUJhZGsz?=
 =?utf-8?B?TERXTUxMVllIYkdkT092OW9va3hXZGE5eEhiM2xOSUswemdwVGR5WnFLT0pU?=
 =?utf-8?B?SmdLUjBabUI3czFOUDdwVW12S3QwTjlxMXIzSW1ndzFtREpncy9JYWtoUmt4?=
 =?utf-8?B?RlZhWGVYeVNxZXQvYzhQZEU4UjlxbEt3MEZrL1FMU3ZuU3c4V1JaTnlUeHBP?=
 =?utf-8?B?a08zT3p3czdoWFNIdjJWY0RVcjJ0cWhyV1lDTzF2SWpuUmZuc1lmd2hDOFdv?=
 =?utf-8?B?bTVnVGFFdXg2RkhwZUNWK1ZQcTRTZmhOV042TlY2RVZPaW1tNG5aZkJTT2JS?=
 =?utf-8?B?aXN0eGZrM3FjOXk3WGVZdDFpbG9tdm5pYjloblozL3ZBTzRSdU1Dd1FoL1NY?=
 =?utf-8?B?ZVpkRGRtVnVURUZmbW5TblJ2OGpqMEVjdTRYYUVxTXJkb2xmK0xYTXkrRERF?=
 =?utf-8?B?T3JSWCtPTGkyWVZ5RDFXREpNcnVpSGZjbXl0UllqcDRiYUp2VStFTG1QVG9q?=
 =?utf-8?B?QXdiSGtTZzVTRzN5emNaVFBTY29seE9hMWlWS1lIU1ExOHQ3T3hKeWhaTTZP?=
 =?utf-8?B?SlZlbEhvYy9yV0dvRGVGdEFoSnU0RC82b2JOMVR1ZFYvK05LZ2F3SkZ4SnVs?=
 =?utf-8?Q?788PJfWzJ1l4ibzc=3D?=
X-Exchange-RoutingPolicyChecked: YTIxMgdA1hErPNOSPwobyQLaA//G3JpN0+zDKNJQhd8muouAMHPaNXmrIKLeJsmMQZlYKU4RZDtnAO10SLJK9GsYZqTrgXxDT1hvqibm1HSjVtyUzUqRBTncxj5XWaWqv+cD6N7KAbC7ySqDTgy3m45yVhRdxtjsFikeKQ+QWYy1H5SDrQPfnGjOeMPJDcu5mnxo3QVqw1ZD7oIrgyciBijmEgFdAPUZSUD0qQK2o10k68yKJo5+9chhemZprsqQAmtPRqoy7Qsbjwo8b5v94err3N+IwSW+0b5sUyZ9mz+6YO0iK2t6Tq5CqAXqO1B7w3sukQCLnwSHTPyBPMAFcw==
X-MS-Exchange-CrossTenant-Network-Message-Id: a6537696-9acf-4430-02dc-08df5b5982e9
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:46:51.7238 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uEQ1N50vYC9yMLTBzruYZxtvTHbOACC38QW3EEN+vKDmyPeHh4VlsmGVoj1Lm1nMnZiEpd6lr7gvfcDZB50qFpETvN5P38cs7qyBaFu4vTY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7375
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-15 at 11:12:55 +0100, Sebastian Brzezinka wrote:
> Replace  array element count with the ARRAY_SIZE() helper from
double space here.

Apart from that the change looks good:
Reviewed-by: Krzysztof Karas <krzysztof.karas@intel.com>

Did you consider changing:

static char *
get_sysfs_path(const char *which)
{
	static const char fmt[] = "/sys/class/drm/card%1d/gt_%3s_freq_mhz";
	char *path;
	int ret;

#define STATIC_STRLEN(string) (sizeof(string) / sizeof(string [0]))
	ret = asprintf(&path, fmt, device, which);
	assert(ret == (STATIC_STRLEN(fmt) - 3));
#undef STATIC_STRLEN

	return path;
}

in igt-gpu-tools/tools/intel_gpu_frequency.c as well?

> igt_macros.h, and include that header where it was not yet included.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  benchmarks/gem_userptr_benchmark.c        | 9 +++++----
>  lib/i915/intel_decode.c                   | 6 +++---
>  lib/igt_infoframe.c                       | 5 +++--
>  lib/tests/igt_audio.c                     | 3 ++-
>  lib/tests/igt_hook.c                      | 3 ++-
>  lib/tests/igt_hook_integration.c          | 5 +++--
>  runner/resultgen.c                        | 3 ++-
>  tests/amdgpu/amd_vrr_range.c              | 3 ++-
>  tests/chamelium/kms_chamelium_audio.c     | 3 ++-
>  tests/intel/gem_eio.c                     | 2 +-
>  tests/intel/kms_busy.c                    | 2 +-
>  tests/intel/prime_mmap.c                  | 2 +-
>  tests/intel/xe_exec_queue_property.c      | 3 ++-
>  tests/intel/xe_sysfs_preempt_timeout.c    | 2 +-
>  tests/intel/xe_sysfs_scheduler.c          | 3 ++-
>  tests/intel/xe_sysfs_timeslice_duration.c | 2 +-
>  tests/kms_flip.c                          | 7 ++++---
>  tools/dpcd_reg.c                          | 4 +++-
>  tools/intel_vbt_decode.c                  | 4 ++--
>  19 files changed, 42 insertions(+), 29 deletions(-)
> 
> diff --git a/benchmarks/gem_userptr_benchmark.c b/benchmarks/gem_userptr_benchmark.c
> index 30472d26f..cba7b414f 100644
> --- a/benchmarks/gem_userptr_benchmark.c
> +++ b/benchmarks/gem_userptr_benchmark.c
> @@ -46,6 +46,7 @@
>  
>  #include "drm.h"
>  #include "i915_drm.h"
> +#include "igt_macros.h"
>  
>  #include "drmtest.h"
>  #include "intel_batchbuffer.h"
> @@ -310,7 +311,7 @@ static void do_impact_tests(unsigned int n, const char *pfix, const char *pfix2,
>  
>  static void test_impact_overlap(int fd, const char *prefix)
>  {
> -	unsigned int total = sizeof(nr_bos) / sizeof(nr_bos[0]);
> +	unsigned int total = ARRAY_SIZE(nr_bos);
>  	unsigned int subtest, i;
>  	uint32_t handles[nr_bos[total-1]];
>  	void *block = NULL;
> @@ -348,7 +349,7 @@ static void test_impact_overlap(int fd, const char *prefix)
>  
>  static void test_impact(int fd, const char *prefix)
>  {
> -	unsigned int total = sizeof(nr_bos) / sizeof(nr_bos[0]);
> +	unsigned int total = ARRAY_SIZE(nr_bos);
>  	unsigned int subtest, i;
>  	uint32_t handles[nr_bos[total-1]];
>  	void *ptr;
> @@ -405,8 +406,8 @@ static void test_multiple(int fd, unsigned int batch, int random)
>  	int i;
>  	unsigned long map_size = batch * BO_SIZE + PAGE_SIZE - 1;
>  
> -	assert(batch < (sizeof(handles) / sizeof(handles[0])));
> -	assert(batch < (sizeof(map) / sizeof(map[0])));
> +	assert(batch < ARRAY_SIZE(handles));
> +	assert(batch < ARRAY_SIZE(map));
>  
>  	ptr = mmap(NULL, map_size, PROT_READ | PROT_WRITE,
>  			MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
> diff --git a/lib/i915/intel_decode.c b/lib/i915/intel_decode.c
> index 330174b58..b720616bb 100644
> --- a/lib/i915/intel_decode.c
> +++ b/lib/i915/intel_decode.c
> @@ -258,7 +258,7 @@ decode_mi(struct intel_decode *ctx)
>  	}, *opcode_mi = NULL;
>  
>  	/* check instruction length */
> -	for (opcode = 0; opcode < sizeof(opcodes_mi) / sizeof(opcodes_mi[0]);
> +	for (opcode = 0; opcode < ARRAY_SIZE(opcodes_mi);
>  	     opcode++) {
>  		if ((data[0] & 0x1f800000) >> 23 == opcodes_mi[opcode].opcode) {
>  			len = 1;
> @@ -348,7 +348,7 @@ decode_mi(struct intel_decode *ctx)
>  		return len;
>  	}
>  
> -	for (opcode = 0; opcode < sizeof(opcodes_mi) / sizeof(opcodes_mi[0]);
> +	for (opcode = 0; opcode < ARRAY_SIZE(opcodes_mi);
>  	     opcode++) {
>  		if ((data[0] & 0x1f800000) >> 23 == opcodes_mi[opcode].opcode) {
>  			unsigned int i;
> @@ -552,7 +552,7 @@ decode_2d(struct intel_decode *ctx)
>  		return len;
>  	}
>  
> -	for (opcode = 0; opcode < sizeof(opcodes_2d) / sizeof(opcodes_2d[0]);
> +	for (opcode = 0; opcode < ARRAY_SIZE(opcodes_2d);
>  	     opcode++) {
>  		if ((data[0] & 0x1fc00000) >> 22 == opcodes_2d[opcode].opcode) {
>  			unsigned int i;
> diff --git a/lib/igt_infoframe.c b/lib/igt_infoframe.c
> index 2e14fe70b..36fc06126 100644
> --- a/lib/igt_infoframe.c
> +++ b/lib/igt_infoframe.c
> @@ -24,6 +24,7 @@
>   */
>  
>  #include "config.h"
> +#include "igt_macros.h"
>  
>  #include <string.h>
>  
> @@ -51,7 +52,7 @@ static const int sampling_freqs[] = {
>  	192000,
>  };
>  
> -static const size_t sampling_freqs_len = sizeof(sampling_freqs) / sizeof(sampling_freqs[0]);
> +static const size_t sampling_freqs_len = ARRAY_SIZE(sampling_freqs);
>  
>  static const int sample_sizes[] = {
>  	-1, /* refer to stream header */
> @@ -60,7 +61,7 @@ static const int sample_sizes[] = {
>  	24,
>  };
>  
> -static const size_t sample_sizes_len = sizeof(sample_sizes) / sizeof(sample_sizes[0]);
> +static const size_t sample_sizes_len = ARRAY_SIZE(sample_sizes);
>  
>  bool infoframe_avi_parse(struct infoframe_avi *infoframe, int version,
>  			 const uint8_t *buf, size_t buf_size)
> diff --git a/lib/tests/igt_audio.c b/lib/tests/igt_audio.c
> index e57449856..ad7ebcbd5 100644
> --- a/lib/tests/igt_audio.c
> +++ b/lib/tests/igt_audio.c
> @@ -24,6 +24,7 @@
>   */
>  
>  #include "config.h"
> +#include "igt_macros.h"
>  
>  #include <stdlib.h>
>  
> @@ -38,7 +39,7 @@
>  
>  static const int test_freqs[] = { 300, 700, 5000 };
>  
> -static const size_t test_freqs_len = sizeof(test_freqs) / sizeof(test_freqs[0]);
> +static const size_t test_freqs_len = ARRAY_SIZE(test_freqs);
>  
>  #define TEST_EXTRA_FREQ 500
>  
> diff --git a/lib/tests/igt_hook.c b/lib/tests/igt_hook.c
> index 0328c3a3c..5f6b6fc31 100644
> --- a/lib/tests/igt_hook.c
> +++ b/lib/tests/igt_hook.c
> @@ -9,6 +9,7 @@
>  
>  #include "igt_core.h"
>  #include "igt_hook.h"
> +#include "igt_macros.h"
>  
>  static const char *env_var_names[] = {
>  	"IGT_HOOK_EVENT",
> @@ -20,7 +21,7 @@ static const char *env_var_names[] = {
>  	"IGT_HOOK_RESULT",
>  };
>  
> -#define num_env_vars (sizeof(env_var_names) / sizeof(env_var_names[0]))
> +#define num_env_vars ARRAY_SIZE(env_var_names)
>  
>  static int env_var_name_lookup(char *line)
>  {
> diff --git a/lib/tests/igt_hook_integration.c b/lib/tests/igt_hook_integration.c
> index 3b35065ab..6d8778f81 100644
> --- a/lib/tests/igt_hook_integration.c
> +++ b/lib/tests/igt_hook_integration.c
> @@ -9,6 +9,7 @@
>  #include <string.h>
>  
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  
>  #include "igt_tests_common.h"
>  
> @@ -49,7 +50,7 @@ const char *pre_subtest_b_env[] = SUBTEST_ENV("pre-subtest", "b", "");
>  const char *post_subtest_b_env[] = SUBTEST_ENV("post-subtest", "b", "SUCCESS");
>  const char *post_test_env[] = TEST_ENV("post-test", "FAIL");
>  
> -#define num_env_vars (sizeof(pre_test_env) / sizeof(pre_test_env[0]))
> +#define num_env_vars ARRAY_SIZE(pre_test_env)
>  
>  static void set_fake_argv(const char *arg0, ...)
>  {
> @@ -64,7 +65,7 @@ static void set_fake_argv(const char *arg0, ...)
>  
>  	for (arg = arg0; arg != NULL; arg = va_arg(ap, typeof(arg))) {
>  		internal_assert(buf_size + strlen(arg) < sizeof(fake_argv_buffer));
> -		internal_assert((size_t)fake_argc < sizeof(fake_argv) / sizeof(fake_argv[0]));
> +		internal_assert((size_t)fake_argc < ARRAY_SIZE(fake_argv));
>  
>  		strcpy(fake_argv_buffer + buf_size, arg);
>  		fake_argv[fake_argc++] = fake_argv_buffer + buf_size;
> diff --git a/runner/resultgen.c b/runner/resultgen.c
> index 94cdd0e2e..f399a5885 100644
> --- a/runner/resultgen.c
> +++ b/runner/resultgen.c
> @@ -15,6 +15,7 @@
>  
>  #include "igt_aux.h"
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  #include "runnercomms.h"
>  #include "resultgen.h"
>  #include "settings.h"
> @@ -180,7 +181,7 @@ static void parse_result_string(const char *resultstring, size_t len, const char
>  	}
>  
>  	*result = NULL;
> -	for (i = 0; i < (sizeof(resultmap) / sizeof(resultmap[0])); i++) {
> +	for (i = 0; i < ARRAY_SIZE(resultmap); i++) {
>  		if (!strncmp(resultstring, resultmap[i].output_str, wordlen)) {
>  			*result = resultmap[i].result_str;
>  			break;
> diff --git a/tests/amdgpu/amd_vrr_range.c b/tests/amdgpu/amd_vrr_range.c
> index 0312e22c2..83856393f 100644
> --- a/tests/amdgpu/amd_vrr_range.c
> +++ b/tests/amdgpu/amd_vrr_range.c
> @@ -21,6 +21,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "igt_device.h"
>  #include "igt_amd.h"
> @@ -206,7 +207,7 @@ static int find_test_edid_index(uint32_t connector_type)
>  {
>  	int i;
>  
> -	for(i = 0; i < sizeof(edid_database)/sizeof(edid_database[0]); ++i) {
> +	for (i = 0; i < ARRAY_SIZE(edid_database); ++i) {
>  		if (edid_database[i].connector_type == connector_type) {
>  			return i;
>  		}
> diff --git a/tests/chamelium/kms_chamelium_audio.c b/tests/chamelium/kms_chamelium_audio.c
> index f091c034b..4aaa11386 100644
> --- a/tests/chamelium/kms_chamelium_audio.c
> +++ b/tests/chamelium/kms_chamelium_audio.c
> @@ -34,6 +34,7 @@
>  
>  #include "igt_eld.h"
>  #include "igt_infoframe.h"
> +#include "igt_macros.h"
>  #include "kms_chamelium_helper.h"
>  
>  /**
> @@ -136,7 +137,7 @@ static const snd_pcm_format_t test_formats[] = {
>  };
>  
>  static const size_t test_formats_count =
> -	sizeof(test_formats) / sizeof(test_formats[0]);
> +	ARRAY_SIZE(test_formats);
>  
>  static void audio_state_init(struct audio_state *state, chamelium_data_t *data,
>  			     struct alsa *alsa, struct chamelium_port *port,
> diff --git a/tests/intel/gem_eio.c b/tests/intel/gem_eio.c
> index 81c9af101..9367b940c 100644
> --- a/tests/intel/gem_eio.c
> +++ b/tests/intel/gem_eio.c
> @@ -1175,7 +1175,7 @@ int igt_main()
>  		};
>  		unsigned int i;
>  
> -		for (i = 0; i < sizeof(waits) / sizeof(waits[0]); i++) {
> +		for (i = 0; i < ARRAY_SIZE(waits); i++) {
>  			igt_subtest_f("wait-%s", waits[i].name)
>  				test_wait(fd, 0, waits[i].wait);
>  
> diff --git a/tests/intel/kms_busy.c b/tests/intel/kms_busy.c
> index a8eb4bf33..6d89b5aa8 100644
> --- a/tests/intel/kms_busy.c
> +++ b/tests/intel/kms_busy.c
> @@ -535,7 +535,7 @@ int igt_main_args("e", NULL, help_str, opt_handler, NULL)
>  		igt_disallow_hang(display.drm_fd, hang);
>  	}
>  
> -	for (i = 0; i < sizeof(tests) / sizeof (tests[0]); i++) {
> +	for (i = 0; i < ARRAY_SIZE(tests); i++) {
>  		struct gem_engine_properties saved_gpu_timeouts[GEM_MAX_ENGINES];
>  		int num_engines;
>  
> diff --git a/tests/intel/prime_mmap.c b/tests/intel/prime_mmap.c
> index 3cd727ed7..240fbff8a 100644
> --- a/tests/intel/prime_mmap.c
> +++ b/tests/intel/prime_mmap.c
> @@ -471,7 +471,7 @@ test_invalid_sync_flags(uint32_t region, uint64_t size)
>  
>  	igt_assert(__gem_create_in_memory_regions(fd, &handle, &size, region) == 0);
>  	dma_buf_fd = prime_handle_to_fd(fd, handle);
> -	for (i = 0; i < sizeof(invalid_flags) / sizeof(invalid_flags[0]); i++) {
> +	for (i = 0; i < ARRAY_SIZE(invalid_flags); i++) {
>  		memset(&sync, 0, sizeof(sync));
>  		sync.flags = invalid_flags[i];
>  
> diff --git a/tests/intel/xe_exec_queue_property.c b/tests/intel/xe_exec_queue_property.c
> index 31a2ec2a7..e51790581 100644
> --- a/tests/intel/xe_exec_queue_property.c
> +++ b/tests/intel/xe_exec_queue_property.c
> @@ -31,6 +31,7 @@
>  #include <sys/types.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "lib/igt_syncobj.h"
>  #include "lib/intel_reg.h"
> @@ -219,7 +220,7 @@ int igt_main()
>  
>  	const char *property[][3] = { {"timeslice_duration_us", "timeslice_duration_min", "timeslice_duration_max"},
>  	};
> -	int count = sizeof(property) / sizeof(property[0]);
> +	int count = ARRAY_SIZE(property);
>  	bool has_sysfs;
>  	int xe;
>  	int gt;
> diff --git a/tests/intel/xe_sysfs_preempt_timeout.c b/tests/intel/xe_sysfs_preempt_timeout.c
> index d8d297803..08c9f5b29 100644
> --- a/tests/intel/xe_sysfs_preempt_timeout.c
> +++ b/tests/intel/xe_sysfs_preempt_timeout.c
> @@ -186,7 +186,7 @@ int igt_main()
>  	const char *property[][3] = { {"preempt_timeout_us",
>  				       "preempt_timeout_min",
>  				       "preempt_timeout_max"}, };
> -	int count = sizeof(property) / sizeof(property[0]);
> +	int count = ARRAY_SIZE(property);
>  	int gt_count = 0;
>  	int fd = -1, sys_fd, gt;
>  	int engines_fd[MAX_GTS], gt_fd[MAX_GTS];
> diff --git a/tests/intel/xe_sysfs_scheduler.c b/tests/intel/xe_sysfs_scheduler.c
> index cbf25762a..edb6d6221 100644
> --- a/tests/intel/xe_sysfs_scheduler.c
> +++ b/tests/intel/xe_sysfs_scheduler.c
> @@ -44,6 +44,7 @@
>  #include <unistd.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  
>  #include "xe_drm.h"
> @@ -238,7 +239,7 @@ int igt_main()
>  	};
>  
>  	unsigned int store[MAX_GTS][XE_MAX_ENGINE_INSTANCE][3][3];
> -	int count = sizeof(property) / sizeof(property[0]);
> +	int count = ARRAY_SIZE(property);
>  	int gt_count = 0;
>  	int xe = -1;
>  	int sys_fd;
> diff --git a/tests/intel/xe_sysfs_timeslice_duration.c b/tests/intel/xe_sysfs_timeslice_duration.c
> index 661b4b747..187246bbe 100644
> --- a/tests/intel/xe_sysfs_timeslice_duration.c
> +++ b/tests/intel/xe_sysfs_timeslice_duration.c
> @@ -162,7 +162,7 @@ int igt_main()
>  	const char *property[][3] = { {"timeslice_duration_us",
>  				       "timeslice_duration_min",
>  				       "timeslice_duration_max"}, };
> -	int count = sizeof(property) / sizeof(property[0]);
> +	int count = ARRAY_SIZE(property);
>  	int gt_count = 0;
>  	int fd = -1, sys_fd, gt;
>  	int engines_fd[MAX_GTS], gt_fd[MAX_GTS];
> diff --git a/tests/kms_flip.c b/tests/kms_flip.c
> index 103f16f65..2e52becd0 100755
> --- a/tests/kms_flip.c
> +++ b/tests/kms_flip.c
> @@ -30,6 +30,7 @@
>   */
>  
>  #include "config.h"
> +#include "igt_macros.h"
>  
>  #include "igt.h"
>  #include "i915/intel_drrs.h"
> @@ -2169,7 +2170,7 @@ int igt_main_args("cep", NULL, help_str, opt_handler, NULL)
>  
>  		if (should_skip_ts_checks()) {
>  			igt_info("Skipping timestamp checks\n");
> -			for (i = 0; i < sizeof(tests) / sizeof(tests[0]); i++)
> +			for (i = 0; i < ARRAY_SIZE(tests); i++)
>  				tests[i].flags &= ~(TEST_CHECK_TS | TEST_VBLANK_EXPIRED_SEQ);
>  		}
>  		max_dotclock = igt_get_max_dotclock(drm_fd);
> @@ -2179,7 +2180,7 @@ int igt_main_args("cep", NULL, help_str, opt_handler, NULL)
>  	igt_subtest("nonblocking-read")
>  		test_nonblocking_read(drm_fd);
>  
> -	for (i = 0; i < sizeof(tests) / sizeof (tests[0]); i++) {
> +	for (i = 0; i < ARRAY_SIZE(tests); i++) {
>  		igt_describe("Basic test for validating modeset, dpms and pageflips");
>  		igt_subtest_with_dynamic_f("%s%s",
>  			      tests[i].flags & TEST_BASIC ? "basic-" : "",
> @@ -2195,7 +2196,7 @@ int igt_main_args("cep", NULL, help_str, opt_handler, NULL)
>  	}
>  
>  	igt_fork_signal_helper();
> -	for (i = 0; i < sizeof(tests) / sizeof (tests[0]); i++) {
> +	for (i = 0; i < ARRAY_SIZE(tests); i++) {
>  		/* relative blocking vblank waits that get constantly interrupt
>  		 * take forver. So don't do them. */
>  		if ((tests[i].flags & TEST_VBLANK_BLOCK) &&
> diff --git a/tools/dpcd_reg.c b/tools/dpcd_reg.c
> index 7d497e36a..12505efe7 100644
> --- a/tools/dpcd_reg.c
> +++ b/tools/dpcd_reg.c
> @@ -36,6 +36,8 @@
>  #include <limits.h>
>  #include <stdbool.h>
>  
> +#include "igt_macros.h"
> +
>  #define MAX_DP_OFFSET	0xfffff
>  #define DRM_AUX_MINORS	256
>  
> @@ -269,7 +271,7 @@ static int dpcd_dump(int fd)
>  	size_t count;
>  	int ret, i;
>  
> -	for (i = 0; i < sizeof(dump_list) / sizeof(dump_list[0]); i++) {
> +	for (i = 0; i < ARRAY_SIZE(dump_list); i++) {
>  		count = dump_list[i].count ? dump_list[i].count: 1;
>  		ret = dpcd_read(fd, dump_list[i].offset, count);
>  		if (ret != EXIT_SUCCESS) {
> diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
> index 04d9df748..0f3325272 100644
> --- a/tools/intel_vbt_decode.c
> +++ b/tools/intel_vbt_decode.c
> @@ -858,7 +858,7 @@ static const struct {
>  	{ DEVICE_TYPE_MIPI, "MIPI" },
>  };
>  static const int num_child_device_types =
> -	sizeof(child_device_types) / sizeof(child_device_types[0]);
> +	ARRAY_SIZE(child_device_types);
>  
>  static const char *child_device_type(unsigned short type)
>  {
> @@ -922,7 +922,7 @@ static const struct {
>  	{ .handle = DEVICE_HANDLE_LFP2, .name = "LFP2",                 },
>  };
>  static const int num_child_device_handles =
> -	sizeof(child_device_handles) / sizeof(child_device_handles[0]);
> +	ARRAY_SIZE(child_device_handles);
>  
>  static const char *child_device_handle(struct context *context,
>  				       uint16_t handle)
> -- 
> 2.56.1
> 

-- 
Best Regards,
Krzysztof
