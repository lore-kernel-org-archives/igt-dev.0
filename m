Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A01606A31A
	for <igt-dev@archiver.kernel.org>; Wed, 23 Dec 2026 18:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bOf6dML6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49CEC10FDA0;
	Wed, 23 Dec 2026 18:18:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A17510E77D
 for <igt-dev@lists.freedesktop.org>; Wed, 23 Dec 2026 18:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798049822; x=1829585822;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Bfryh47zT29zDqpPBUnsgR1No+TPYsEWcKzWNKj4sdI=;
 b=bOf6dML6jyIP64ttmskTx3h3tP5z6LqguK8vQymTA2EoeU5h1EF9TlcU
 zoSTT4gXGc5ItCbnVTJQ9uLgXONAqWplNkHCuKUdLBE7uzJyOBxbhHfis
 DtW7yurJOrqQXQr+JBxL1QO8g629/8y+XyQ1aN3p0NFVYiqU7DVmRKFnt
 mXfIpzIeotB7iVthsoPxe6SItA3mRQ/nglTneQSLcunWtr+vXYEbc/8dl
 g3Pu1JFeQGrfB2UoSzBh8uXJ+H0eGLdyK+xu5FvLnjrlaWoicddGo6PrQ
 +K2MpnuVO3JtGJda4PepDvs7CcOMcwSrDghSIams3rsn1fGMffBMVMckb g==;
X-CSE-ConnectionGUID: 2lhPQd02R82cKcdyBZg1sQ==
X-CSE-MsgGUID: i8WkT83uRFyeFM3bj9gJug==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7087639"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7087639"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 10:17:01 -0800
X-CSE-ConnectionGUID: yQ7ELkODRXOqGvDxkv3sGQ==
X-CSE-MsgGUID: QAxP+Rf/SouW2bjyz3yvlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19655269"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 10:17:02 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 10:16:59 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 10:16:59 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.54) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 10:16:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZZ4WXEDAisPA64u4E0VXfIys1plglUkVR1FgAceAtd21JAX7zKaXlVQK6Uv5bKkyiRWbyqIQZXiObSNlLTmJ2YO9bRthgf3+KjLNcLoCTzixIOZE2B5c49c7CJjOoTouQUvCj7OOs0c55QoAV8eow7N5l8dcokx405jy6uELHCoYnFV7uv6vVrnsH7sdNkbu77Iqr9iLgkPYQCtVbBANEUODWZ0bz6d7Raf4A6efQ8K9wwkyVfMj1WaV2MmOQj5JuDLQTcyfgZOJ8abQk6q0h/nPAXRy7labE+3tDVUwJpJB4Yz7QVdgOnmX5j2tHzwUcIl9W5Go8ar4/NnX7Rmk5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bfryh47zT29zDqpPBUnsgR1No+TPYsEWcKzWNKj4sdI=;
 b=j30E/lr07qYTtDiI07ShGLvdFUqG+z23qAgLREDGycwVJLNJUmPQQ1tBB8RP3o2YCAynkK0MO0EX+ZjGIsMXFnSOjUTHKTHzUPjge1qAVt/QlYq6UFTxP4+lMkFhItmcJyhcnPS/aJvNES1pxxTZXskk1aSBCFnLClEjVPp01Lc61lmo9nisSGcoPXGQ3UdXVv5ZqN0cffLjx1qEwM0BU2E1pqX3ZF0u7RJrUc5gl11RG/uHZrsFFCQiUrfEqvl0+OsQdfdGrZAgcAr1Cqv1vgEmBLqlzOdw2dGocido41FFtX5yOlXnRKu9gxKcVW6sJb9USHOZyCEWhJTpPJ3VYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB155101.namprd11.prod.outlook.com
 (2603:10b6:408:417::6) by CH3PR11MB7389.namprd11.prod.outlook.com
 (2603:10b6:610:14d::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 18:16:49 +0000
Received: from LV2PR11MB155101.namprd11.prod.outlook.com
 ([fe80::4f5c:66d9:5ed2:d263]) by LV2PR11MB155101.namprd11.prod.outlook.com
 ([fe80::4f5c:66d9:5ed2:d263%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 18:16:49 +0000
Message-ID: <e889b5ed-2b0d-404f-996e-0ce6eda3f016@intel.com>
Date: Wed, 23 Dec 2026 23:46:41 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/4] tests/intel/xe_ras: add CPER section descriptor
 validation
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <badal.nilawar@intel.com>, <anshuman.gupta@intel.com>,
 <mallesh.koujalagi@intel.com>
References: <20261223092807.2672026-1-ravi.kishore.koppuravuri@intel.com>
 <20261223092807.2672026-5-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261223092807.2672026-5-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0165.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ba::7) To LV2PR11MB155101.namprd11.prod.outlook.com
 (2603:10b6:408:417::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB155101:EE_|CH3PR11MB7389:EE_
X-MS-Office365-Filtering-Correlation-Id: a35e98d7-04c2-4d3e-22d7-08df6120e9a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|6133799003|22082099003|10067099003|3023799007|261102123227099003|261009223027099003|261021123027099003|261021121427099003|261026135527099003|261026121527099003|261021135927099003|261022075727099003|261028144727099003|261026140227099003|261022115727099003|261021133027099003|261026130827099003|261022105027099003|261022113327099003|4143699003|261021130227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: EEbzDHsveGC/J1OTw7czMHcBebCQijK99UhT8lcrpCuORR5dKXC3SgBR2zq+w1lVH274QzYOjNWbOr1Nf+UIPNU/FJcYnfvZcNJ7NpQo0Hah/KI+2VCUDER1BPR/k5b91h4MC05NF4TfJJVJKq/jwKIbRcsHaVtXYqMLpE9DQH5q4wAzKQOPmvhlRltcr0bqmKkQzW+OxQ/L8kHCkpdGSx+mPo+jrIz+zzsnf7Igh32xAruXtaYhRCkOJKZqrR6TnXFvNWcU6CoJJGDeWOTeDX3jGFu5AjcGTIqarD2jTtdpSOaAC7OdKhzu0XDg4n3HFedir4wbzTL2KtZ20Czv4kWrtSxSpjb8d4x5FxavprkTMw2VJOtBitd9i2xIaoHbF9LCjDkQ81aXzFVL3bHBbDrcFMV439Y3RqQ5veloHvUb3eyxAneZ0dua0qDSXWdJuToRfWRdaSVVI++nhvLc1AUKIq+mOTre3K2CX3iFNx+CQsASCbeHJO7jVkLJ4IWTZ8dl62HIcqeBYlh1pqapZWw1o3HgeeCpNPE5ilzLC/d+LLn8J1HVrc/PQqP4ORppAP7vDzVGOuKH5Y5QFgusGWI5aChP+HEHQiaxawYEDYbuETumcbFRvKztO86+vh+K6LL+tROA4uvmV7n8InpFs6wVR73Yw02otc1uJ6Hx5vM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB155101.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(6133799003)(22082099003)(10067099003)(3023799007)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026135527099003)(261026121527099003)(261021135927099003)(261022075727099003)(261028144727099003)(261026140227099003)(261022115727099003)(261021133027099003)(261026130827099003)(261022105027099003)(261022113327099003)(4143699003)(261021130227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Tnp1QnMrK2c1Qk9jQk9nVzl1NHhFOENUd3BhRkdBdGJqMjFLYWJQa3pldE1R?=
 =?utf-8?B?SjgwSDhLY3lndTFVOFVzaUV2ak8zV0hYMnpmenMrOWlmUE1MY1hXNTNmUE53?=
 =?utf-8?B?cFFGSk1nRUREVWxNRVNHWjBpSGdMQWxxVVg2WGU0Nm5DaERNTVF0RS8xejVY?=
 =?utf-8?B?WmJZb0NmKy9Qa0VaaGxFMzhHQkd5ZGZpamVDYmk2cnRkS3UxM1dxcG1haFQv?=
 =?utf-8?B?TFZwWVFseXhtR1Z5NENIVDVDcUFTeHRqU1hPNE5RbngwL2JqQTVCYU1CWjF2?=
 =?utf-8?B?TFVEdlg0bkpOeVYvTTZmeXNFZXkyTDROSmlnamxwRVhMWmt1YkFzbFBJbE9U?=
 =?utf-8?B?ZWlVZTdCT0dFL0E3bGk1L2hZR2cvblZ5cnJ2R01PZlUxS24xTWFBVFEvN3lr?=
 =?utf-8?B?UWM4QzllWnVUaFZjcmlSSUVIZ2VjbVptUVJWYmxlZDNvc2JXS2l2UDlSNnRI?=
 =?utf-8?B?em5uemFrWWl5alJ6bWZVQWd0aTBuRngwbFFXdmc4ZSsvd0hPVFFKSFdCWXZM?=
 =?utf-8?B?dEZNTjdCOUdqUFhCMmt4N21GVytWNG5QUWI0K3ROVjF0cFpwcXlIL1ErNitC?=
 =?utf-8?B?cmRONUhBRTFsZVlKTHhhSVk4V0RoR2E2SEpxZG5pMndGQnhlRU1JYXYzR1FG?=
 =?utf-8?B?YnIzZitWNUVidVBoZ0tRamZObVpPSlhzdFR2bGVMUXhUTmNlcnF0L3pQZkd5?=
 =?utf-8?B?ZlFWTDl1cUFuTEYxOXkzbUdpeFJ5SSs0clFPcE44Z2xnbWNkeFRJaVpCZmo3?=
 =?utf-8?B?RkhXU3ZnWllocExXWWl5TjFBMDZyK2dWQTJzM212MFVnSWxONlBEa3lGVmVR?=
 =?utf-8?B?dXpobTM3ZFhtSCtwajY2SEMwSjdBYWRPc1JJaU9TVzdOYW9EVlV2UjV6a0hS?=
 =?utf-8?B?SlJudnFIMmJzVU9WRk52VDRPRjZyLzF3bjZGWWJZVnVnQ3FPMXdrT0h4blB3?=
 =?utf-8?B?U2haMktzeFVjWXBKUWlWNFlnMG15cjBqQ1BjMXU0dlhMUkVnNkFpZW1BdkIr?=
 =?utf-8?B?d0V5QUlCdlJDblFaY3AwejFvaDlONEowbi91S0Q3Wk9YSEFuU2FNWWdXODdS?=
 =?utf-8?B?QjNGVFp0emhaaGNPb1dpVEdqQVRENUtLYzFpYWFHbHkwcXR0UkRyTjdpc0Nr?=
 =?utf-8?B?a0lqS3pLbE9tNTRqdTFvSDFJMmM2blIrS1B4aFhhVW9SbkI4VkFGYlNHSmN0?=
 =?utf-8?B?dk12STgvVnZ4Qm1QS0VqQkttYk44b1BlZlJTMmJJeEZCc3g3RUF1RWVVVTBI?=
 =?utf-8?B?MjRxcVhIWXpWYnExSTFZeTJRUnVjRFFtNDBFZEhXN05wKy9iZ1h2aS91c3BE?=
 =?utf-8?B?aWRKbVl2Z1BRWDMrV29pTXA3T3BTMzRZRyt6dXZUdzdSOUJ2OHNaRDN6enFS?=
 =?utf-8?B?eC9mWHFaenlDUVowa0RpYllWNEJxalVJck9wTXN0dG9GL2hKUmhHN2tnaVBw?=
 =?utf-8?B?aDBlY213TjB1UW5ibVNlb2pYMW8zZ0U5T1JET3VreVI3SGhNdEVaZmFhTVg5?=
 =?utf-8?B?TzhvRUVzT2tFQjJhUXlrT0xOOURoV2VoWGZUS3dVNG1QM0VHNE9tQmk4TW1T?=
 =?utf-8?B?TlY4ZEc5WFJuL1ZMTTNEM2xjLzh4ZW5lUzBJZElnN1VYVDhGcXNUZ1RScitK?=
 =?utf-8?B?OTRXTjVVeE9taEY0ZnVIVll2QmVTT292RytXUHdJY0xRVGYrSkN3V1JqY21O?=
 =?utf-8?B?NmVYY0drT3Z6NksyNjg4RmlyRVVXT0tURmoxcGFRdUdXTUZJOUVFSlNUcTc5?=
 =?utf-8?B?VEZabjdkekhsY2pTYVltNkxPaExrd1RpYnFLZjZWSGp3UkVnQXZYcWExSmd1?=
 =?utf-8?B?VjlsbkFWSzM3bVhPTE83V0owM1ZUamFVVGpoQmx4Qm1wbHFabysxMnU5Vitq?=
 =?utf-8?B?ZXdSeDJlcTdGME1RZEoxaloxbW1SU0p2bnBXaHZZaUhTQ2dzaTlLekFuaGRI?=
 =?utf-8?B?RGh4Tm9nU1FEV1Y0T2VybXdPUjF6NWpubTRkMTlZdGtnUzlNR0JkL1d2MTVw?=
 =?utf-8?B?MlNHU3FGWGlpbmUrS3lReDBwbDArRzhSSkVSYmM4ZlNkTFFndUhyZUREaU1n?=
 =?utf-8?B?R1JTSFdjUTFLemd3anJyY3o3SnN1TThtV01pRWo5bHlKalJ2U2V5SHd5OUlU?=
 =?utf-8?B?NERieFB2VWVYbDdYaXhNRWE5SE5PellHelNwZHlwWm9VRVlIQ25JNFRMNDZh?=
 =?utf-8?B?WkthS3lSaDdWSVZwVzRCTkFSMm1JQ0tibGtWVTBBMVlIYTF0LzJCL3RpSHNp?=
 =?utf-8?B?T1BYaWl0emlwalZlc3pzVElpNUpjRHJuMGw0K3FKUm5scjlBaGswVXZYSW9J?=
 =?utf-8?B?dUhkWGRDSVdSMWZoQ0hXU1JwMURpRnBHbWt5MmdNdE8vaWJHMGsvZz09?=
X-Exchange-RoutingPolicyChecked: iJqxtikgsVzHhhRerameVId1bC3TdjApoKNB+Yp2O7M305T1CiyxOLDF19yiEGeEWeDv21anYpKDRZQvY1LH4KyCE8hKtGV6ZXXcfmcDHEEhPnr7ArXtVQrKxsdh/Li0IxSmXn3HMC1eqQWaNhD08cjKZEOvG1viBxMbAcnT6B/1UdEPu7QHhi44tCmLBSkbv7O8/zgKZ9CAyi1FGIAsdKGPjePVrlbg+Fs/I6WLNEhqgIOhDIUC2nzjjmJ7BjAFbeAoH862fWPGNf8mQqQZ1GpciZCR7lI4MMYxKEBKuYMNomXSN8BQknhgenFsKU5/Kwi0sEaPYT1tedu3oANtIw==
X-MS-Exchange-CrossTenant-Network-Message-Id: a35e98d7-04c2-4d3e-22d7-08df6120e9a7
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB155101.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 18:16:49.7599 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y13hoXHbNeZHgdr6+BymtOKMoG6eess+nbVFXQ855ZfxqdEbh1o1YFDyg8tXskm/yhTfT/1WrDDXDAzuNdufEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7389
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ravi,

On 23-12-2026 14:58, Ravi Kishore Koppuravuri wrote:
> Add cper-section-descriptor test to validate the CPER section
> offset, length, revision, section type GUID, and section severity
> fields.
>
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
> v5:
>    - Moved the CPER section descriptor test from xe_err_injection.c to xe_ras.c
>    - Cosmetic changes (Soham)
> v4:
>    - Move the common CPER record capture functionality out of the subtests into
>      a get_cper_raw_bytes() helper (Soham)
>    - Compare the section_type GUID as a string against
>      INTEL_CPER_SECTION_ACCEL_GENERIC_STR instead of hard-coded byte array (Soham)
>    - Release acquired resources on error paths before asserting on failure (Soham)
>    - Replace numeric constants with macros
>    - Align all assert messages to a common pattern
>    - Cosmetic changes (Soham)
> v3:
>    - Cosmetic changes
> ---
>   tests/intel/xe_cper.h |  14 +++++
>   tests/intel/xe_ras.c  | 128 ++++++++++++++++++++++++++++++++++++++++++
>   2 files changed, 142 insertions(+)
>
> diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
> index 3591f5624..661874452 100644
> --- a/tests/intel/xe_cper.h
> +++ b/tests/intel/xe_cper.h
> @@ -26,6 +26,7 @@
>   #define CPER_RECORD_SIG		0x52455043U  /* "CPER" */
>   #define CPER_RECORD_SIG_END		0xFFFFFFFFU
>   #define CPER_RECORD_REVISION		0x0100U
> +#define CPER_SECTION_REVISION		0x0100U
>   
>   /* Byte offsets of CPER record header fields */
>   #define CPER_RECORD_SIG_OFFSET		0U
> @@ -35,6 +36,13 @@
>   #define CPER_RECORD_SEVERITY_OFFSET	12U
>   #define CPER_RECORD_LENGTH_OFFSET	20U
>   
> +/* Byte offsets of the first section descriptor fields, which follow the record header */
> +#define CPER_SECDESC_SEC_OFFSET	128U
> +#define CPER_SECDESC_SEC_LENGTH_OFFSET	132U
> +#define CPER_SECDESC_REVISION_OFFSET	136U
> +#define CPER_SECDESC_TYPE_OFFSET	144U
> +#define CPER_SECDESC_SEVERITY_OFFSET	176U
> +
>   /**
>    * CPER error_severity values (UEFI spec Table N-3)
>    * CPER_SEV_RECOVERABLE 		0
> @@ -44,7 +52,13 @@
>    */
>   #define CPER_SEV_CORRECTED		2U
>   
> +/* Intel Accelerator section type GUID string representation */
> +#define INTEL_CPER_SECTION_ACCEL_GENERIC_STR \
> +	"ea9d8f84-4258-5227-8028-b9b13e6d58b0"
> +
>   #define CPER_RECORD_HEADER_SIZE	128U
>   #define CPER_SECTION_DESC_SIZE		72U
> +#define CPER_UUID_SIZE			16U
> +#define CPER_GUID_STR_SIZE		37U
"UUID" and "GUID" are used for the same thing. could it be consistent ?
>   
>   #endif /* XE_CPER_H */
> diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
> index c242664dc..977b5a8d8 100644
> --- a/tests/intel/xe_ras.c
> +++ b/tests/intel/xe_ras.c
> @@ -642,6 +642,26 @@ static int get_counter(uint32_t node_id, uint32_t error_id)
>   }
>   #endif
>   
> +/**
> + * cper_guid_to_str - format a CPER GUID as a lowercase "8-4-4-4-12" string
> + * @guid: 16-byte GUID as stored in the record
> + * @guid_str: output buffer of CPER_GUID_STR_SIZE bytes
> + *
> + * The first three fields (4, 2 and 2 bytes) are stored little-endian in the
> + * record, so their bytes are reversed. The last two fields are in byte order.
> + */
> +static void cper_guid_to_str(const uint8_t guid[CPER_UUID_SIZE],
> +			     char guid_str[CPER_GUID_STR_SIZE])
> +{
> +	snprintf(guid_str, CPER_GUID_STR_SIZE,
> +		 "%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-"
> +		 "%02x%02x%02x%02x%02x%02x",
> +		 guid[3], guid[2], guid[1], guid[0],
> +		 guid[5], guid[4], guid[7], guid[6],
> +		 guid[8], guid[9], guid[10], guid[11], guid[12], guid[13],
> +		 guid[14], guid[15]);
> +}
> +
>   /**
>    * get_cper_raw_bytes - trigger a CPER dump by querying the error counter,
>    * capture the xe_error_cper trace event and decode its cper_raw field. The
> @@ -849,9 +869,110 @@ static void test_cper_validate_record_header(int drm_fd)
>   		 sig, rev, sec_cnt, sev, rec_len);
>   }
>   
> +/**
> + * SUBTEST: cper_validate_section_desc
> + * Description: Validate the CPER section descriptor fields in the
> + *		xe_error_cper tracefs event.
> + */
> +
> +/**
> + * test_cper_validate_section_desc - get the raw CPER record with
> + * get_cper_raw_bytes() and validate its first section descriptor, which
> + * immediately follows the record header:
> + *   bytes 128-131: section_offset >= CPER_RECORD_HEADER_SIZE + section_count *
> + *                  CPER_SECTION_DESC_SIZE and < record_length
> + *   bytes 132-135: section_length > 0, section_offset + section_length <=
> + *                  record_length
> + *   bytes 136-137: revision == 0x0100
> + *   bytes 144-159: section_type GUID == INTEL_CPER_SECTION_ACCEL_GENERIC_STR
> + *   bytes 176-179: section_severity == CPER_SEV_CORRECTED and equal to the
> + *                  record error_severity
> + */
> +static void test_cper_validate_section_desc(int drm_fd)
> +{
> +	uint32_t sec_off, sec_len, sec_sev, rec_len, rec_sev, min_len;
> +	char guid_str[CPER_GUID_STR_SIZE];
> +	uint8_t guid[CPER_UUID_SIZE];
> +	uint16_t sec_rev, sec_cnt;
> +	uint8_t *byte_arr;
> +	size_t len;
> +
> +	byte_arr = get_cper_raw_bytes(drm_fd, &len);
> +
> +	if (len < CPER_RECORD_HEADER_SIZE + CPER_SECTION_DESC_SIZE) {
> +		free(byte_arr);
> +		igt_assert_f(false, "CPER raw dump too short: got %zu bytes, min %u\n",
> +			     len, CPER_RECORD_HEADER_SIZE + CPER_SECTION_DESC_SIZE);
> +	}
> +
> +	/* Decode all fields */
> +	rec_len = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_LENGTH_OFFSET);
> +	rec_sev = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_SEVERITY_OFFSET);
> +	sec_cnt = byte_arr_get_u16le(byte_arr, len, CPER_RECORD_SEC_COUNT_OFFSET);
> +	sec_off = byte_arr_get_u32le(byte_arr, len, CPER_SECDESC_SEC_OFFSET);
> +	sec_len = byte_arr_get_u32le(byte_arr, len, CPER_SECDESC_SEC_LENGTH_OFFSET);
> +	sec_rev = byte_arr_get_u16le(byte_arr, len, CPER_SECDESC_REVISION_OFFSET);
> +	memcpy(guid, &byte_arr[CPER_SECDESC_TYPE_OFFSET], CPER_UUID_SIZE);
> +	sec_sev = byte_arr_get_u32le(byte_arr, len, CPER_SECDESC_SEVERITY_OFFSET);
> +	free(byte_arr);
> +
> +	cper_guid_to_str(guid, guid_str);
> +
> +	/* section_count: bytes 10-11 */
> +	igt_assert_f(sec_cnt >= 1,
> +		     "CPER section_count too small: got %u, min 1\n", sec_cnt);
Only the first section descriptor is checked when sec_cnt > 1, should 
the other descriptors be checked too?

Regards,
Soham
> +
> +	/* Section bodies start after all section descriptors */
> +	min_len = CPER_RECORD_HEADER_SIZE + sec_cnt * CPER_SECTION_DESC_SIZE;
> +
> +	/* record_length: bytes 20-23 */
> +	igt_assert_f(rec_len >= min_len,
> +		     "CPER record_length too small: got %u, min %u\n", rec_len, min_len);
> +	igt_assert_f(rec_len <= len,
> +		     "CPER record_length too large (truncated record): got %u, max %zu\n",
> +		     rec_len, len);
> +
> +	/* section_offset: bytes 128-131 */
> +	igt_assert_f(sec_off >= min_len,
> +		     "CPER section_offset too small: got %u, min %u\n",
> +		     sec_off, min_len);
> +	igt_assert_f(sec_off < rec_len,
> +		     "CPER section_offset too large: got %u, max %u\n",
> +		     sec_off, rec_len - 1);
> +
> +	/* section_length: bytes 132-135 */
> +	igt_assert_f(sec_len > 0,
> +		     "CPER section_length too small: got %u, min 1\n", sec_len);
> +	igt_assert_f(sec_len <= rec_len - sec_off,
> +		     "CPER section_length too large: got %u, max %u\n",
> +		     sec_len, rec_len - sec_off);
> +
> +	/* revision: bytes 136-137 */
> +	igt_assert_f(sec_rev == CPER_SECTION_REVISION,
> +		     "CPER section revision mismatch: got 0x%04x, expected 0x%04x\n",
> +		     sec_rev, CPER_SECTION_REVISION);
> +
> +	/* section_type GUID: bytes 144-159 */
> +	igt_assert_f(!strcmp(guid_str, INTEL_CPER_SECTION_ACCEL_GENERIC_STR),
> +		     "CPER section_type GUID mismatch: got %s, expected %s\n",
> +		     guid_str, INTEL_CPER_SECTION_ACCEL_GENERIC_STR);
> +
> +	/* section_severity: bytes 176-179 */
> +	igt_assert_f(sec_sev == CPER_SEV_CORRECTED,
> +		     "CPER section_severity mismatch: got %u, expected %u\n",
> +		     sec_sev, CPER_SEV_CORRECTED);
> +	igt_assert_f(sec_sev == rec_sev,
> +		     "CPER section_severity mismatch with record error_severity: got %u, expected %u\n",
> +		     sec_sev, rec_sev);
> +
> +	igt_info("CPER section descriptor OK: sec_off=%u sec_len=%u rev=0x%04x sev=%u GUID=%s\n",
> +		 sec_off, sec_len, sec_rev, sec_sev, guid_str);
> +}
> +
>   enum xe_cper_test {
>   	XE_CPER_VALIDATE_TRACEFS_EVENT,
>   	XE_CPER_VALIDATE_RECORD_HEADER,
> +	XE_CPER_VALIDATE_SECTION_DESC,
>   };
>   
>   static void run_cper_test(enum xe_cper_test test, int fd)
> @@ -863,6 +984,9 @@ static void run_cper_test(enum xe_cper_test test, int fd)
>   	case XE_CPER_VALIDATE_RECORD_HEADER:
>   		test_cper_validate_record_header(fd);
>   		break;
> +	case XE_CPER_VALIDATE_SECTION_DESC:
> +		test_cper_validate_section_desc(fd);
> +		break;
>   	default:
>   		igt_assert_f(false, "Invalid CPER test specified: %d\n", test);
>   	}
> @@ -898,6 +1022,10 @@ int igt_main()
>   	igt_subtest("cper_validate_record_header")
>   		run_cper_test(XE_CPER_VALIDATE_RECORD_HEADER, xe);
>   
> +	igt_describe("Validate the CPER section descriptor fields in the xe_error_cper tracefs event.");
> +	igt_subtest("cper_validate_section_desc")
Use hyphens.

Regards,
Soham
> +		run_cper_test(XE_CPER_VALIDATE_SECTION_DESC, xe);
> +
>   	igt_fixture()
>   		drm_close_driver(xe);
>   }
