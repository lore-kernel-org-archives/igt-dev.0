Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559F6606A322
	for <igt-dev@archiver.kernel.org>; Fri,  4 Dec 2026 13:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gSWBF2ZW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0ECD210EB84;
	Fri,  4 Dec 2026 13:25:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F3F510E6EC
 for <igt-dev@lists.freedesktop.org>; Fri,  4 Dec 2026 13:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796390690; x=1827926690;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=bbalnEFmbaes58+kNWLDZzfoChfkQQG8h8aVX0+YW94=;
 b=gSWBF2ZWWee3TIxfyAX9F/+JsfWShERQNdQFip/WaBY6e9uQxjNQcUrx
 yoLykJnJT6g3fM4hso05w9WnsQSmkXTo8R2TkMARz+DwA/b2BNc0z6l3P
 /G9hxv1KzNat+av4mvPKLpT2OQ5C+NC9pdkrgtl+ozma5soy8rtMP+kFW
 KWLH9HKcFs4iu3vBV0mJ60UugArqP9SYtP9IPwqyHXKnLW6r9RaCEUU3L
 cquDs+X55L8ZE40BgKSs5qX9KpVxdA3hDW9e7658owcLaRqzkKRYwXTUP
 dmqUTWoLdwEAroeKulMWUo7f9YFs3KbgrV9941e+ecVIL6sU/ARMmoY49 Q==;
X-CSE-ConnectionGUID: ZMKSRvf3S9KZpdlDtt9zyQ==
X-CSE-MsgGUID: 8+sCvav3R4uYTAcWJNm/mg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5229059"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5229059"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 05:24:42 -0800
X-CSE-ConnectionGUID: UIjNWObISYOt0acQS7iU4A==
X-CSE-MsgGUID: SycLYl+pQzW0MQZMQfrI6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14275798"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 05:24:42 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 05:24:41 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 05:24:41 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.2) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 05:24:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=khVXizBQ2aWFVNEu6WlkJj5TTF/xz+gfp1yyvcy/GZ6Enu6Eo91tMTD35CSPwY+bGUCZWGI9mXqe/YvoL0ViRF7yn6iKGX9qhC2aORcL1efHJ5YA/b+mOeIQPjkVB4SbKwZIhyLtYLIkB0726KVSmSXCWR8NLjGxNOjS1z2NpxisxXDNybdlmkHhfzgfhTS2Udt6HHgmmH6Y3yYYbggC/d6A6abK5yxmE0pwuYlQ5bnYaQObYH+bS9xshNq05RuzqSmPfYYOTjKkbUt4YAX9P66i75tU8K1GVIEvsNWCnDbdABYBJj5Bpn8Sez7+2llmBbK+y0j/i0uku/y0om6vLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bbalnEFmbaes58+kNWLDZzfoChfkQQG8h8aVX0+YW94=;
 b=A1uNMdW0YsWtqgGAxluls/DPpZPX8lFwKEq+C29jjOgr8sNgT778/LueiAGmIVp52aKGMji2gk1D/FWFZWNkyIAufK/qJfOAT84k6WUhXIQ5fhv4yE1Fg9/uOWh+rt31wCHCkL1GcLOhU5R1dqX/uNbM8zpO0aCPIDr/R/4eOHucl8kI5u/UgATWUR367K6AHbvdpobfWnopezPqamcmuC+r58tejowhQ0Q0+BS7GujVvwjvA0NzevFunyUq3aYl1jf6pgAJLc2eGEVfzGqc8Vs/8dv4Agt0GCkiMeCcgvhY57iN9vz/nGV3+7ucfKXsBC2hdsVlASNLRNAawOkOjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH7PR11MB6403.namprd11.prod.outlook.com (2603:10b6:510:1f9::9)
 by DS6PR11MB446038.namprd11.prod.outlook.com (2603:10b6:8:468::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 13:24:32 +0000
Received: from PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7]) by PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 13:24:31 +0000
Message-ID: <86466cc6-35a8-44db-a9d1-8fcca64b23ed@intel.com>
Date: Fri, 4 Dec 2026 18:54:24 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t v3] tests/intel/i915_pm_rpm: Print reason for
 skipping PC8 subtest
To: Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <badal.nilawar@intel.com>,
 <riana.tauro@intel.com>, <karthik.poosa@intel.com>, <raag.jadav@intel.com>,
 <soham.purkait@intel.com>, <mallesh.koujalagi@intel.com>
References: <20261201173002.582665-1-hiresh.kumar.yadav@intel.com>
Content-Language: en-US
From: "Anirban, Sk" <sk.anirban@intel.com>
In-Reply-To: <20261201173002.582665-1-hiresh.kumar.yadav@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0173.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a9::7) To PH7PR11MB6403.namprd11.prod.outlook.com
 (2603:10b6:510:1f9::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR11MB6403:EE_|DS6PR11MB446038:EE_
X-MS-Office365-Filtering-Correlation-Id: b50827a7-c018-4bfd-191e-08df5209ee2c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261022113327099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: FDWD4VexMXfur0c8u20Ftrd/FZU8+Q0Zi16KrcosGS1/ej5rl9fqaUDB4UocnqC6p8QX0pAb12gwf851d+sj1jhEoIAF0i97Kmg+fefeqNJloVrFjPZv2PdDx3UKOjyW40Csdk2IEU4KR+NVUPto377i2FQNlzYrkcPk295Ewr5qXkQrAceQiqizNO4PBqfIfwpruzwoF6ooRne2niwFtLyz0396ST2aOG8i9f50jGz9x6/iv8x5Bg4NdxcXZ0mWNb2sRy/P1ktUXFo3lurqXNGBrKZMWEH/uKD8FkyLXdc+Gt95zSn5AqosG07iyARgaSIVhIo6745cebJny8QemoNhm4+7ogNXlqMfdJoI6VW3H9GkZEruKYdXqHyyaks9nZ7sPqrt7HdZXaIa3BS3b1mWzRrJU/aXPr0whR/mqKPxm0GFQ3Dm5jYFH5OHkOhFD6mENT6u4KEY6CMqqO110l8tjdn8m91xU6uQFuvqtnTAMUpR6CHQCpNkRGs//z2bm/sdxuqw7axmqntD2hnvDvh3WLixx87XUarPV90aIaF8Qpa3DelQFRJKkHXgBHVeVjK4C0rJKB8ubhTZMWleqzNgEVmuvoe7eFTn/5T6X8oWHLxYHhEeOFAAWyu76Io9nWNdE0PjPIV125geDDKmHxijPnw7BWX/bS5ZQLVekyU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR11MB6403.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261022113327099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aFpiMGpDMlFGM3pYV0J4dExkeWk1TXAyUitkb3N1OGNoSkJZcXc2NWZFQVp1?=
 =?utf-8?B?amtqOXRPVXRMQkFmbGk4Qy9pMWdTbHlUWERqTnNhenRIVkk2VUwrdU9MOGVi?=
 =?utf-8?B?eDhCSFplT1VlaFlLeEVOUEVObHJsYXZ0endVck5YTGMyWWRDb3EzRkNtNERs?=
 =?utf-8?B?bXppa0NkSkU0bm41RXlEcUkwbmxXYjZ6ZU9MUmdnaVFNVGVMZnVtSlNLWUMr?=
 =?utf-8?B?Z0I2UnY1MzdDTFVnTWhPZ3lJay9LNlZCZlFVN1A1QnZhSUY2V2pHQitYa0FY?=
 =?utf-8?B?UUc1aUJUbWhVVTUrcUdpN1ZCRzVkMEkzemVCY21wbFUwYitNMC9YZUJMNUdK?=
 =?utf-8?B?NmFUSzh6ek1WTnVHSENQcnM3aFlwRHFYcmZDc0Y0d0ludUl3d3RKVTg3YWhz?=
 =?utf-8?B?bmhaR0ZiVjRJeUljdldGRHRKeDduY3VsR1NRc0dtd1ZLU0pNc1NSN0R3cjZO?=
 =?utf-8?B?VUtvNXhhaG5GYkFRSTZhTTdKVzhJYlN2dEdkTW9zZzE0UERDYzl4ckIwc2Nz?=
 =?utf-8?B?WUVLSm9Yci9XTmh0U0dsdmhMNzM4MGR3NWVkY0hKbFMrTXBCZHhRNEZCc0FQ?=
 =?utf-8?B?MUVjUktLUzljbjhsanJQS0JWWlNtZEJPQTgxMTkyQm5udjc2eG1TZGJPZlAv?=
 =?utf-8?B?Vk5PQmJwYlNzV21NbitQTFh1V3Fib1hKdk5yQmRSL2RrVTdRWndUUGI0QlZ6?=
 =?utf-8?B?ZzkyQzJieWdYSU1KVHZKLzJOaWgvQ3FKMjFYWEtQb3VaYkp6Rk1ENDhrSmpE?=
 =?utf-8?B?ZW0xd0xPSUZXSmdLM00zYkhMMjZCRXdKMEk1dUEwY0QxenBVdzFuSFd1aTRV?=
 =?utf-8?B?Qndja2xoTVJNQVBnN3AwU3JjZytENk43cjRiOXFtRURqQllDTjJhajZBU28y?=
 =?utf-8?B?TWtUMVFjTkl0alRnQkZlaG05cUZwbUp5dkJvU2VkbU1GcHdWMTAzYzBMZi9r?=
 =?utf-8?B?bEx6RW5jdW9wRkZTdDVneHZBZFlpeEVOSURvcmlEamIvaGlaVXBkZ0NYNkw1?=
 =?utf-8?B?M3pHWm9jQ0pXRlpCWFZlMXB0TkZRQm5ialZJUXdlZVRjVG4vaDlLTmh3M0Vq?=
 =?utf-8?B?d2tqbEhYSTNOVTBkczVQeUtOa29SV1crWUtBcGVKYUdsMEliSHNrb1Fmdk4y?=
 =?utf-8?B?VmQ5WXpZU3FjbnJDRmt1Mld4dFB2VFR3bTZROEN1ZUhVOVp4WDhJR29VZllw?=
 =?utf-8?B?MS9NSDRmOVhrTXZoUlJtUlZobE12WmZOTW1ZUHlSVkRQOThYYWw0eGZCOWhi?=
 =?utf-8?B?MUVmYW1lNnVJVUdLUFVPd1UxOGhZRjFqTFBZakNxNGk4THA3WERHOURTUmpF?=
 =?utf-8?B?cUlQeHJ6ZDg1TkExcStpU2NxVHVxM0dsYXNsL3htTEtOekdnRXliSGdmL1FM?=
 =?utf-8?B?WU9QVW9JVFFQWk9WNEZWQzBRbWdLa1RlL2FsS01PcWx0bkk5TFpiems0ekpj?=
 =?utf-8?B?UXJEM3NtdGhSM1hTTHIvSXdKK253S1ZlODBENUllKzdKd2VUUHFkUTBEK2U2?=
 =?utf-8?B?cllta0QyZXo0ZjBUc0dYdTBKclR1UnhEbzhiOU9Nc3NOOWM3Y055U0Q4RFdV?=
 =?utf-8?B?RmoyVXl3MVZTbnNJbUNvLzFyZ2x6VDNzUS9SMlorOVlNeGJ4YzhFMEdKSmxr?=
 =?utf-8?B?T3dkODJWM0tDN2JoNkl5aVF0ZEpqVytEOGFTckJxS0IxMEJPdFZQZWFia09F?=
 =?utf-8?B?WnMwbWRxOVFKSTEwSkNNbW92RWFDcy9EdHJXd0RqaEJCdElNR1hialJHOTFk?=
 =?utf-8?B?ZHR1MTdvNGZCUk85M1dVSDZySTJBeDR2NldMR2xQUlU3M1B2N3Rvc25HMjNU?=
 =?utf-8?B?MXN1VmNTSEJkU3V3UWdQbkRCUmRlZG9lZ3hCbDJZdkRoZ0dEbE1lY1k3bVVi?=
 =?utf-8?B?dkNrQ2swdEpmUWF0NjZvb0tOcFBCOHViSEFIZ1ZOd1p6VnFzdVJoaExqTWxx?=
 =?utf-8?B?VWs4cndVVUNvMVVaTlZTY2xqVTA2b0l0T2ZKN2F4d2RmeWVyc0tMYmFiNW51?=
 =?utf-8?B?RStDTFFXZnhIVXpvb1RySEpNVGplemtMY1hva0toOE8zSFVsOWdEU2lGZFFD?=
 =?utf-8?B?UzN3V3pSWlpBUklpVmtjN0dLejkxa21NdmQ1ZlNZbHlrWGY0VGJNbkxFZ1VZ?=
 =?utf-8?B?WDdqaWZzRDczSzZ6MjkrZjdCcXZxb3EyMmJWN0wxdkhsOGVROWdvaXJ3UThu?=
 =?utf-8?B?RjZDUjlQWHNRMGFMUk04T0dSUUg3SS9RNkt5dGlPTWZ6Q3MxVnU1UlRXNS9O?=
 =?utf-8?B?YUpyUUZITjBvRU1NOWc2L0FMb3cxMEdxQkltR1VzMkI0RW9qMjlLTTFiSEI5?=
 =?utf-8?B?akQ4cE4wS25uY3p0M1FpSEMwVGtxeTB3ZFZCWGRZenplWkdUbVF4QT09?=
X-Exchange-RoutingPolicyChecked: OmneEuaBLx8WngwVfRq9bZxvKhurkLssheyOSAdmtWOJsrL2gEH3yXTg6pZDCvVDW3TH7hsIeNRX2hhnb9gcHwY7BY//XUHSuicRVG4kevRVvE+flJcIckfQIrF1qj4PfTLSCL93rh/aAKte/jo2cj8Wa6WgsievSF9jirmp/qAC3mXTs/KtRmWW78y9NA/WYdK3jTg2R5Kcft28Vr8jjj1SgEXf93on37Ssb6dPnmSWN35iWpFg5pLEK/n9gEfxEtN9kx1fCkvvb3EWJ2eBJ7BVXtB8jvxkjcTDUL9LPGVa7EsmMUddBqmSJRdntDB+ZeMoAF6RJndomjwVsq3QEw==
X-MS-Exchange-CrossTenant-Network-Message-Id: b50827a7-c018-4bfd-191e-08df5209ee2c
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB6403.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:24:31.7613 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qExKhkzAAmMuRZTYvw8ariDZVZO2lCn4xjC9BXN5qjXPOXqdkBxA5/3pLMpFFDW+uQIdUrx7k1/wGsFHxtdNIQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB446038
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hiresh,

On 01-12-2026 23:00, Hiresh Kumar Yadav wrote:
> gem-execbuf-stress-pc8 skips with only "Test requirement: has_pc8",
> which doesn't tell the user why PC8+ support is unavailable.
>
> Record the specific reason in setup_pc8() (unsupported platform,
> PC8+ residency MSRs not readable, or package C-states limited by
> BIOS) and print it when skipping.
>
> v2:
> - Drop unreachable skip reason (Anirban)
> - Use neutral reason when PC8+ C-states aren't enabled (Anirban)
> - Drop cause when residency MSRs are unreadable (Anirban)
> - Removed printing platform/codename (Anirban)
>
> v3:
> - Reword skip reason (Anirban)
>
> Signed-off-by: Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>
> ---
>   tests/intel/i915_pm_rpm.c | 22 +++++++++++++++++-----
>   1 file changed, 17 insertions(+), 5 deletions(-)
>
> diff --git a/tests/intel/i915_pm_rpm.c b/tests/intel/i915_pm_rpm.c
> index b4da27b21..510f4623c 100644
> --- a/tests/intel/i915_pm_rpm.c
> +++ b/tests/intel/i915_pm_rpm.c
> @@ -131,6 +131,7 @@ enum plane_type {
>   int drm_fd, msr_fd, pc8_status_fd;
>   int debugfs;
>   bool has_runtime_pm, has_pc8;
> +static const char *pc8_skip_reason;
>   struct mode_set_data ms_data;
>   
>   /* Stuff used when creating FBs and mode setting. */
> @@ -222,15 +223,24 @@ static bool supports_pc8_plus_residencies(void)
>   
>   	rc = pread(msr_fd, &val, sizeof(uint64_t), MSR_PC8_RES);
>   	if (rc != sizeof(val))
> -		return false;
> +		goto no_msr;
>   	rc = pread(msr_fd, &val, sizeof(uint64_t), MSR_PC9_RES);
>   	if (rc != sizeof(val))
> -		return false;
> +		goto no_msr;
>   	rc = pread(msr_fd, &val, sizeof(uint64_t), MSR_PC10_RES);
>   	if (rc != sizeof(val))
> +		goto no_msr;
> +
> +	if (!igt_pm_pc8_plus_residencies_enabled(msr_fd)) {
> +		pc8_skip_reason = "PC8+ package C-state support unknown (BIOS-limited or MSR unreadable)";
>   		return false;
> +	}
>   
> -	return igt_pm_pc8_plus_residencies_enabled(msr_fd);
> +	return true;
> +
> +no_msr:
> +	pc8_skip_reason = "PC8/PC9/PC10 residency MSRs not readable";
> +	return false;
>   }
>   
>   static uint64_t get_residency(uint32_t type)
> @@ -550,8 +560,10 @@ static void setup_pc8(void)
>   	has_pc8 = false;
>   
>   	/* Only Haswell supports the PC8 feature. */
> -	if (!IS_HASWELL(ms_data.devid) && !IS_BROADWELL(ms_data.devid))
> +	if (!IS_HASWELL(ms_data.devid) && !IS_BROADWELL(ms_data.devid)) {
> +		pc8_skip_reason = "PC8+ residency is only supported on Haswell/Broadwell";
>   		return;
> +	}
>   
>   	/* Make sure our Kernel supports MSR and the module is loaded. */
>   	igt_require(modprobe("msr") == 0);
> @@ -1147,7 +1159,7 @@ gem_execbuf_stress_subtest(int rounds, int wait_flags,
>   	igt_require_gem(drm_fd);
>   
>   	if (wait_flags & WAIT_PC8_RES)
> -		igt_require(has_pc8);
> +		igt_require_f(has_pc8, "%s\n", pc8_skip_reason);
>   
>   	i = 0;
>   	batch_buf[i++] = MI_NOOP;

Reviewed-by: Sk Anirban <sk.anirban@intel.com>

Please reply to the failure mails to get the patch merged.

