Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40D2606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 10:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nKss8eUT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9A4C11354D;
	Fri, 18 Dec 2026 10:14:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64DF710E5B9
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 10:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797588806; x=1829124806;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=e9BodBogUxEesnwRAqIBtSdGrxntXVTF8YUQfMN81kc=;
 b=nKss8eUTP5YhvjqOqJyifjE5OZL8KSN8IPYBMu0LBVkLETTWLImnp5Cf
 tLQDKAEJxrMd0osohh6r7i6txCSwFpEA8MXDLm1VnEBQE7VitmzZczJSM
 VF6T8udVrKKoD3BY+8t13iS4q+wROYXyfpWbFYGk/PnbXXfNz/P62tRG9
 NTkiiTG8hJ6GDfdBUhsZLd5miamMUwMcRMxmMPLhn3Cy4XY61C0M5GT3z
 rKQWXHWu/2gZM/bGl/zV+w4StbRdTEQwXe4mOZj5wOiXVhzHbW8U4RGYe
 rbevb6D8P5y+b5qe73317CHWqEieOiDpDdYgv3VQI17HsL9GIph/vbFHq w==;
X-CSE-ConnectionGUID: keWDsZzdSnesp2ppH48aBQ==
X-CSE-MsgGUID: E6+Ag2EPS/mYi10s34/pZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6752179"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6752179"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:13:26 -0800
X-CSE-ConnectionGUID: 0LPhtkm1TS64tqPQIJhtQA==
X-CSE-MsgGUID: rjqdH0jQTzm2knjT+8+enw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18719909"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:13:26 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 02:13:25 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 02:13:25 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.45) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 02:13:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=us1hv2jf7n1NR9P2r2NqQylfeVM/GybZN6Gs1MXyS2zOxZsvPSKyRWiUeLXne5vm2WHtLSAGz78wfH/E1n2yNC+k1zhm0oSdRQvnibBVxWb1grS+1XrhH1/r5JaLFdChyEoFP5/YpnuX+IlulqdE6vTzkQFchYsiO7kjW30fM+gZqvzs1HgMzCOVWzW/pTldIL3Y/PPWxJjmHXu/LkS4TbDivfjkI2v5Kw5vmCo+YnutRe+K8lkWRjGoKOrwqlKxuJY/BIChpUzBtgug9hqX59UdFqswelyQ8F0MVpzxCnD3TnYxYkUVGAoqCOWZ6cm3G7wGRYAizO6yHhpbRK6Tlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e9BodBogUxEesnwRAqIBtSdGrxntXVTF8YUQfMN81kc=;
 b=qoKLCYSDVNRqFXa83/TXH7mSKPuvgruIXvsM2Djgpvbqop3+AfYbPlylPHgXdOt9h2UC+D1ku+ZM6k//+xse1OoBbDzn2Xey+3NdS1QJaKaOMpnzwRSasShtXG01/84pn1TpzU83V4N1B6noMLnH3lzE8xETsLLBPCn5/WX/eQO0fvlLgVI9gX7/pTftbYCnIeG3uiIl1MxBpZHI2WgbOUzD6kD2uZOEn1htB6AHU3LDiewDg5AeOD6SxLNiP+A99JpOZHP5KtSVvLKIh26Jh4RYL7xFgkGRJtdW7ZNLpkC8IszmmgCdBHr7VS8U7DTA0fdjNV0nw9NNfYd4SKWydw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by SJ2PR11MB7545.namprd11.prod.outlook.com (2603:10b6:a03:4cc::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 10:13:17 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 10:13:17 +0000
Message-ID: <d6a1a7c4-487e-435b-b4a1-ee1aba45fe0f@intel.com>
Date: Fri, 18 Dec 2026 15:43:07 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] tests/intel/xe_err_injection: add CPER record
 header validation
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <badal.nilawar@intel.com>, <riana.tauro@intel.com>,
 <anshuman.gupta@intel.com>, <raag.jadav@intel.com>,
 <mallesh.koujalagi@intel.com>, <sk.anirban@intel.com>
References: <20261216103500.2583912-1-ravi.kishore.koppuravuri@intel.com>
 <20261216103500.2583912-4-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261216103500.2583912-4-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0110.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:11d::7) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|SJ2PR11MB7545:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b929a17-3e53-4088-9fe3-08df5cef8876
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|261022075727099003|261021121427099003|10067099003|261026140227099003|261021123027099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: UDv6UhlBr0pzEs6k1A510bp8iN5ehNv0j5j385Mry5PPyHDEf9RpC7d2/zpdQsiarRnmR129mLFErcjJjX711ej33JyFOIhC+c4PfxXr7YsR13tLhMU/eWx9UwKw5TIoZFMYxEFBIIoQmP8ptlaV4Y/fd40P0Bj5TVhgA3BU0LGkj00m5Iaagsz7LM+cMZSzNIvc5b84mgQu/NBQCljr8NO3DnkgNNLoL/hh3lsPPleJqIMJ1dM1vyy4WIxh5+jFVKwq52eYxMMIPztNQ+y9Xm+p+ZSNUPPxk0qmpt0yhtxam7Ubl8ZqCvoMFjveTGT84B6t6rVqvKooJs6FMM9IRAR/KPQyuDALc0wD9ZsmjoPfAmApeEOvm2kKn3axKCBJBgJ8nfTsigmfDEkz7nULaXv76mTOgBYC5PlHjDqtCBxhySvp/4YRz50DYl2tHvYrf5lGYJBanbBYv6nlYnFNdToPg7gwdz56Lewufa2TwqvhKetv5ukD52MfHkGQ2bqt7FyK0iSe1rKuROhWw2qQaKaeD5mYIRLkKfI8Jlp1H+e9kXGAvCzzR9GKezIACc/lksGKYmh+clb52Z8d+W+Wgemh+PJu9CzNc4ST3yhrvA4GuPccaxDj3it4djpvERtKEBD6TI9q8+caHVRYDKRpqPGRDoguU2Yv/NaGHKbGmx0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(261022075727099003)(261021121427099003)(10067099003)(261026140227099003)(261021123027099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OW8xLzJaaUZENjJGenpIT0pReU5HRVBSdmZJZ2l3RUorM25uaDF0WC9oa3Zo?=
 =?utf-8?B?TTJSQnQ3N0syR2d6TWpnRnprUjVXQlBOOTlHL1JvaWpPNTdVYVBOVmdLUGxr?=
 =?utf-8?B?NGhSU09RU2IrTzZ4cUF2cWFNQVIwdVgrQWQrTmw1VXU0cm93OTdVTXZlbUFs?=
 =?utf-8?B?aWpwTEdsOHp1SitrT2RKRHU4cDlkU3ZlbTJmMTU0MTNubmFlSWltSFdEVHlM?=
 =?utf-8?B?L1UycjkvMkZDZ1dadWZPcHNyT05kSDVuSklWN0pzRXJtMmhjeVRONE9idExp?=
 =?utf-8?B?dlcxZi9qbDY1Yk1WNlh6N2pnR0dCNnl4Z1RGYUZBK0ZzZXlwem4yeGlFRmFi?=
 =?utf-8?B?Y3Bab3lRcWdYWU5KaGp3YUJnL1NRYzVqdENrMG1UR2JXWEVFVUtKeGx2eFQ3?=
 =?utf-8?B?TjFDN1FtYkdCOVdtbVBIb1YyNVdCZ0JVbUgzQ3Y0c1N5K3dPZk5vODR4Q2g1?=
 =?utf-8?B?YTlxdUlCZUFQV1JKdE93ZlZMZWJhUnlqc2E0NzREUk03b1E2ZjRhcFRyVWJY?=
 =?utf-8?B?enlOZUFXVTNJM2xIQ2M0cDZtMm1XMEZWZXN2dkN3aGpuQnVBY0NHdkljdnBU?=
 =?utf-8?B?YzNxdHBwNU9XSnVtOFljeUtHMTBHQlowdFJCYWtadThKQ2kzbEtyUUJPaVY3?=
 =?utf-8?B?NG5NcE0rRDI4VGxmWEkvSzFGZVdlZ2d5clpPNDV4Wm1BM09hL3FOS3dqT1Zy?=
 =?utf-8?B?d1VyMDF5eDVpQXAwTWw5UzhhaStuY3YySHpvVTFLQWVsaWZTdEQ0N3BjcnQ1?=
 =?utf-8?B?QzhnV1A0RmpVVjZJTUdnSnVYaXVCVXkvNExOYi9HZ3puN2tMRFlvMmZFMTJx?=
 =?utf-8?B?dVdEaXFvYmpmVTJsb3Z3b2ZUZ0pSeHYyVnBBZ2xCVFZTSWwyWUQxZ1ZkWmY1?=
 =?utf-8?B?djgySzR0TVYyTkVtQlc1Q09xZjFFcnpVeEFkdk8vdGdidm90dUYwdXplQ1lH?=
 =?utf-8?B?a2tEaXhyVHFKNzJsNEVaTGlSd09NS2tvN3lMS2Npb0w0aUpYc3l0dWNudGlr?=
 =?utf-8?B?b3BhN25nM0lrS3NWbzB4Z1E3dE9rc1I4UXY5MjlZckVUd1dNem9xa2ZzZXNL?=
 =?utf-8?B?akpUY2ZvVDBJK29kNDBnSGdwNWJhazVIMGszc2FmeTBCL0phMW9Samw3M215?=
 =?utf-8?B?ZmxmVUtUeWw1enpzZFE2dnMxbnB5a0F2ak5HcE5QMk9OcEY3OTluVzAxeDg0?=
 =?utf-8?B?NElzdzlGVHM2c3c0cHVWOWk0TmRDZ3V1bkJsRUxlY1BFUGNkODZhTEZ6QThM?=
 =?utf-8?B?SGh1NzExZjh1YXRMQ1pkNUNKbmxMZTJoZ1lmRTQ0QXRPMnBhUzU3SnZtT3Uy?=
 =?utf-8?B?OVQzWThlNnFKays2Q3dHbzlFSGppTmJtYU9LMEF4MGJKem5vSW02bUNwMmtB?=
 =?utf-8?B?cVkwcmdGVUcrd0pLREkrQmxmbEZCRWFXVW5najVzRHJwUjc2L0o0dFdFbWNE?=
 =?utf-8?B?L3FzdCtWRElUYUkxbll5R3hJM2pXbXZ6cm9DR25jZWJWUjROdHFqeGQxenBF?=
 =?utf-8?B?QTgyaWNJMCsySWs2M0JHZENqMTJLdk90ZHhVM01BNUx0RjdoVE5PS0FJRUdv?=
 =?utf-8?B?eVJyeW1YM3o0eGZ6c3Y2bG5XdjFKMlJKVWcwaGcxL1Z4YXNOT1NxUUtiQVFY?=
 =?utf-8?B?YzE0NjlGdm1ZeENkMjdiR083WWlwVFFJQmMvVE9wb1RCTW5XRnVJQ0pMa0Ny?=
 =?utf-8?B?RG5ZZWkzQkRzbHBRS0gxQXlMYk1zUkkrM3ZrVEZRcTVyN3lLOEtseGxQVXlN?=
 =?utf-8?B?TElVeTA2KzIwbzdOSDhuTDFGUzBaZTVXWS9ydWtBVHVzZWJZWG5qVXRqSzA4?=
 =?utf-8?B?RzI0enJxL3pXZWFYTnBlMGRVWXhKWithNDJzaVhLQmFISllISjdqczZ3S056?=
 =?utf-8?B?RXZSOVI2VzJhM3BLbkdPa04vYXpBRlpOS2IzVmN5UlloMlVsbE9iWGZZbTZi?=
 =?utf-8?B?OGdSejVmaFp5WlVZTjZjUis2NVZmNEdvZVJia0ptL0k2aUcxTUxmdzVVOCtW?=
 =?utf-8?B?U0tSLytzTVFuZzU2cmhyZ2NJR2RHRXdPR1ZaSVNjMmtJNGRoRG1RclR2eFgz?=
 =?utf-8?B?Q0VQREpwVHlLODNpbFVuZmJYV1FNa2NXTFZ2UWhsa1dZQlUwV3VRZGVSZndq?=
 =?utf-8?B?Lzl5N1phUGd4emo4MElnRDVjTnNKdUVxVXQraktWaExhOTdXQUpobFRCQUNt?=
 =?utf-8?B?U3hUQ3ZRS1Z0WUZEcTZFd3VpWjFTQmZ0SDYrb3d2UlFMMXVraU1PUVZObXZn?=
 =?utf-8?B?TkRiVk5sNmxidmFSUSsvam5IZG12cjYyTzNLaDBPUEJDd3dlZExOY0xTRlBQ?=
 =?utf-8?B?MXpHaVJqSkpkekxxNGxMb2NDL2RwMmN0VEZ2WUlXRW9Nb0gxQXlYUT09?=
X-Exchange-RoutingPolicyChecked: YT+YKuIZ1hUQkJK1Akov5CVjMfKsYwbfei7LoI0BcHVbHgsMlairHY23TLfHlw7HMX7rKxVbwVwq5vjyVjpgIFSS6sGOh7Ua16HmXK0xSS4ZMCnkWbizVaJTPBJ4a+5YZ/3LULEuq25gIaCAowjexRS1W464iWCFv8MO4jsDcRifY5taztHuM5ygzVQZN+saCuPH4NSilfq6Y6LJB8DmLX8s3e8iV97oz1jNoptLRtW9kQv3I/DqmhPaNtlz1mM2j8UwfVO/ec82Kibbx+RWl8znB7IakoTlHeC82G6ULmuST7t8Xhczywbs7bmOCJl09PjnP0LOrbzxwJhOn+MblQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b929a17-3e53-4088-9fe3-08df5cef8876
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:13:16.9638 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GsqE63Qo7YwljZ+asAfAV0rO0hSSTcgaWssKX4dn65wtDHRO3HvPPKD2peawSyxT3ANvu9PJ4dHyXTIAhnNyGQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7545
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ravi,

On 16-12-2026 16:04, Ravi Kishore Koppuravuri wrote:
> Add the cper-record-header test to capture the xe_error_cper trace
> event and validate the CPER signature, revision, signature terminator,
> section count, severity, and record length.
>
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
> v4:
>    - Move the common CPER record capture functionality out of the subtests into
>      a get_cper_raw_bytes() helper (Soham)
>    - Release acquired resources on error paths before asserting on failure (Soham)
>    - Replace numeric constants with macros
>    - Align all assert messages to a common pattern
>    - Cosmetic changes (Soham)
>
> v3:
>    - Added support to read the error counter before waiting for the CPER trace event
>    - Cosmetic changes
> ---
>   tests/intel/xe_cper.h          |  36 +++++++++
>   tests/intel/xe_err_injection.c | 135 ++++++++++++++++++++++++++++++++-
>   2 files changed, 170 insertions(+), 1 deletion(-)
>
> diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
> index 3ab780611..bb46f104d 100644
> --- a/tests/intel/xe_cper.h
> +++ b/tests/intel/xe_cper.h
> @@ -25,4 +25,40 @@
>   /* Max size of a parsed trace event field value, including '\0' */
>   #define CPER_FIELD_VAL_SIZE		512
>   
> +/* Standard UEFI CPER record header signature: "CPER" in little-endian */
> +#define CPER_RECORD_SIG			0x52455043U  /* "CPER" */
Already CPER is mentioned.  Is the comment needed ?
> +#define CPER_RECORD_SIG_END		0xFFFFFFFFU
> +#define CPER_RECORD_REVISION		0x0100U
> +
> +/* Byte offsets of CPER record header fields */
> +#define CPER_RECORD_SIG_OFFSET		0U
> +#define CPER_RECORD_REVISION_OFFSET	4U
> +#define CPER_RECORD_SIG_END_OFFSET	6U
> +#define CPER_RECORD_SEC_COUNT_OFFSET	10U
> +#define CPER_RECORD_SEVERITY_OFFSET	12U
> +#define CPER_RECORD_LENGTH_OFFSET	20U
> +
> +/**
> + * CPER error_severity values (UEFI spec Table N-3)
> + * CPER_SEV_RECOVERABLE == 0
> + * CPER_SEV_FATAL == 1
> + * CPER_SEV_CORRECTED == 2
> + * CPER_SEV_INFORMATIONAL == 3
> + */
> +#define CPER_SEV_CORRECTED		2U
Should all of them be defined in an enum ?
> +
> +/* Intel Accelerator section type GUID string representation */
> +#define INTEL_CPER_SECTION_ACCEL_GENERIC_STR \
This macro is not used in this patch. Could it move to the patch that 
adds the section descriptor test?
> +	"ea9d8f84-4258-5227-8028-b9b13e6d58b0"
> +
> +/**
> + * CPER Sizes from the spec
> + * CPER_RECORD_HEADER_SIZE		128U
> + * CPER_SECTION_DESC_SIZE		72U
> + * CPER_INTEL_PUB_HDR_SIZE		328U
> + * CPER_UUID_SIZE		16U
Tab alignment  differs from the other entries.
> + */
Is this comment required ? It is not describing anything about these 
macros.
> +#define CPER_RECORD_HEADER_SIZE		128U
> +#define CPER_SECTION_DESC_SIZE		72U
Tab alignment  differs from the other entries.
> +
>   #endif /* XE_CPER_H */
> diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
> index c00b06a21..d325d5c50 100644
> --- a/tests/intel/xe_err_injection.c
> +++ b/tests/intel/xe_err_injection.c
> @@ -886,6 +886,54 @@ static uint32_t byte_arr_get_u32le(const uint8_t *byte_arr, size_t len, size_t o
>   	return word_val;
>   }
>   
> +/**
> + * get_cper_raw_bytes - trigger a CPER dump by querying the error counter,
> + * capture the xe_error_cper trace event and decode its cper_raw field. The
> + * byte count is stored in @len. Caller must free() the returned array.
> + */
> +static uint8_t *get_cper_raw_bytes(int drm_fd, size_t *len)
> +{
> +	const char *cper_raw;
> +	uint8_t *byte_arr;
> +	char *event_line;
> +	int counter;
> +
> +	igt_require_f(access(XE_CPER_EVENT_DIR, F_OK) == 0,
> +		      "xe_error_cper trace event not present at %s\n"
> +		      "(kernel xe driver may not have CONFIG_TRACING enabled)\n",
> +		      XE_CPER_EVENT_DIR);
> +
> +	start_cper_tracing(drm_fd);
The cper_on_query sysfs presence is not checked here. A kernel without
it would hit an assert in start_cper_tracing() instead of a skip.
Should the same igt_require_f() be added?
> +	counter = get_counter(NODE_ID_CORRECTABLE_ERROR, ERROR_ID_CORE_COMPUTE);
> +	if (counter < 0) {
> +		stop_cper_tracing(drm_fd);
> +		igt_assert_f(false, "Failed to read error counter (ret=%d)\n", counter);
> +	}
> +
> +	event_line = wait_for_cper_event();
> +	if (!event_line) {
> +		stop_cper_tracing(drm_fd);
> +		igt_assert_f(false,
> +			     "No xe_error_cper trace event received within %d seconds\n",
> +			     CPER_EVENT_TIMEOUT_SEC);
> +	}
> +
> +	igt_debug("Captured trace event: %s\n", event_line);
> +	stop_cper_tracing(drm_fd);
> +
> +	cper_raw = parse_cper_event_field(event_line, "cper_raw");
> +	if (!cper_raw) {
> +		free(event_line);
> +		igt_assert_f(false, "cper_raw field not found in trace event\n");
> +	}
> +
> +	byte_arr = hexbuf_to_byte_arr(cper_raw, len);
> +	free(event_line);
> +	igt_assert_f(byte_arr, "Malformed cper_raw hex dump in trace event\n");
> +
> +	return byte_arr;
> +}
> +
>   /**
>    * SUBTEST: cper_validate_tracefs_event
>    * Description: Verify that the xe_error_cper tracefs event exists, that its
> @@ -953,6 +1001,83 @@ static void test_cper_validate_tracefs_event(int drm_fd)
>   	assert_attr_value(cper_on_query_path, '0');
>   }
>   
> +/**
> + * SUBTEST: cper_validate_record_header
> + * Description: Validate the CPER record header fields in the xe_error_cper
> + *		tracefs event.
> + */
> +
> +/**
> + * test_cper_validate_record_header - get the raw CPER record with
> + * get_cper_raw_bytes() and validate its record header fields:
> + *   bytes  0-3:   signature == "CPER" (0x52455043)
> + *   bytes  4-5:   revision  == 0x0100
> + *   bytes  6-9:   signature_end == 0xFFFFFFFF
> + *   bytes 10-11:  section_count >= 1
> + *   bytes 12-15:  error_severity == CPER_SEV_CORRECTED
> + *   bytes 20-23:  record_length >= CPER_RECORD_HEADER_SIZE + section_count *
> + *                 CPER_SECTION_DESC_SIZE, and <= raw dump length
> + */
> +static void test_cper_validate_record_header(int drm_fd)
> +{
> +	uint32_t sig, sig_end, rec_len, sev;
> +	uint16_t rev, sec_cnt;
> +	uint8_t *byte_arr;
> +	size_t len;
> +
> +	byte_arr = get_cper_raw_bytes(drm_fd, &len);
> +
> +	if (len < CPER_RECORD_HEADER_SIZE) {
> +		free(byte_arr);
> +		igt_assert_f(false, "CPER raw dump too short: got %zu bytes, min %u\n",
> +			     len, CPER_RECORD_HEADER_SIZE);
> +	}
> +
> +	/* Decode all header fields */
> +	sig = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_SIG_OFFSET);
> +	rev = byte_arr_get_u16le(byte_arr, len, CPER_RECORD_REVISION_OFFSET);
> +	sig_end = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_SIG_END_OFFSET);
> +	sec_cnt = byte_arr_get_u16le(byte_arr, len, CPER_RECORD_SEC_COUNT_OFFSET);
> +	sev = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_SEVERITY_OFFSET);
> +	rec_len = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_LENGTH_OFFSET);
> +	free(byte_arr);
> +
> +	/* signature: bytes 0-3 LE == "CPER" */
> +	igt_assert_f(sig == CPER_RECORD_SIG,
> +		     "CPER signature mismatch: got 0x%08x, expected 0x%08x\n",
> +		     sig, CPER_RECORD_SIG);
> +
> +	/* revision: bytes 4-5 */
> +	igt_assert_f(rev == CPER_RECORD_REVISION,
> +		     "CPER revision mismatch: got 0x%04x, expected 0x%04x\n",
> +		     rev, CPER_RECORD_REVISION);
> +
> +	/* signature_end: bytes 6-9 */
> +	igt_assert_f(sig_end == CPER_RECORD_SIG_END,
> +		     "CPER signature_end mismatch: got 0x%08x, expected 0x%08x\n",
> +		     sig_end, CPER_RECORD_SIG_END);
> +
> +	/* section_count: bytes 10-11 */
> +	igt_assert_f(sec_cnt >= 1,
> +		     "CPER section_count too small: got %u, min 1\n", sec_cnt);
> +
> +	/* error_severity: bytes 12-15 */
> +	igt_assert_f(sev == CPER_SEV_CORRECTED,
> +		     "CPER error_severity mismatch: got %u, expected %u\n",
> +		     sev, CPER_SEV_CORRECTED);
> +
> +	/* record_length: bytes 20-23 */
> +	igt_assert_f(rec_len >= CPER_RECORD_HEADER_SIZE + sec_cnt * CPER_SECTION_DESC_SIZE,
> +		     "CPER record_length too small: got %u, min %u\n",
> +		     rec_len, CPER_RECORD_HEADER_SIZE + sec_cnt * CPER_SECTION_DESC_SIZE);
The same expression (CPER_RECORD_HEADER_SIZE + sec_cnt * 
CPER_SECTION_DESC_SIZE) is computed twice. Would a local min_len be cleaner?

Regards,
Soham
> +	igt_assert_f(rec_len <= len,
> +		     "CPER record_length too large (truncated record): got %u, max %zu\n",
> +		     rec_len, len);
> +
> +	igt_info("CPER record header OK: sig=0x%08x rev=0x%04x sec_cnt=%u sev=%u rec_len=%u\n",
> +		 sig, rev, sec_cnt, sev, rec_len);
> +}
> +
>   enum xe_err_injection_type {
>   	XE_CORE_COMPUTE_UNCORR_ERR_INJ,
>   	XE_CORE_COMPUTE_UNCORR_ERR_INJ_POST_RECOVERY_WL,
> @@ -986,6 +1111,7 @@ static void inject_error(enum xe_err_injection_type injection, struct xe_mmio *m
>   
>   enum xe_cper_test {
>   	XE_CPER_VALIDATE_TRACEFS_EVENT,
> +	XE_CPER_VALIDATE_RECORD_HEADER,
>   };
>   
>   static void run_cper_test(enum xe_cper_test test, int fd)
> @@ -994,8 +1120,11 @@ static void run_cper_test(enum xe_cper_test test, int fd)
>   	case XE_CPER_VALIDATE_TRACEFS_EVENT:
>   		test_cper_validate_tracefs_event(fd);
>   		break;
> +	case XE_CPER_VALIDATE_RECORD_HEADER:
> +		test_cper_validate_record_header(fd);
> +		break;
>   	default:
> -		igt_info("Invalid CPER test specified\n");
> +		igt_assert_f(false, "Invalid CPER test specified: %d\n", test);
>   	}
>   }
>   
> @@ -1049,6 +1178,10 @@ int igt_main()
>   	igt_subtest("cper_validate_tracefs_event")
>   		run_cper_test(XE_CPER_VALIDATE_TRACEFS_EVENT, fd);
>   
> +	igt_describe("Validate the CPER record header fields in the xe_error_cper tracefs event.");
> +	igt_subtest("cper_validate_record_header")
> +		run_cper_test(XE_CPER_VALIDATE_RECORD_HEADER, fd);
> +
>   	igt_fixture() {
>   		xe_mmio_access_fini(&mmio);
>   		drm_close_driver(fd);
