Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52EB9606A31F
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 13:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=coLaHitW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 038D710EECB;
	Mon, 28 Dec 2026 13:50:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 965E410EECF
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 13:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798465745; x=1830001745;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=phzpWLVS5wm2ZEoKAD1iMoN/9wtrieqsfEC9re0zJvY=;
 b=coLaHitWHl6GHn2Xd6GiGEJooS9IvpRGxvYd78g8aSC+Q5A+H9R/J8G5
 kvJ/qteRpcsWOdX7KxMbjb7/5+s7F2Z3Sv/zGtW1cotlyO/x4NmStYryz
 f1Gic8XM5TVmtQkaY+RrGjSZzK6HSxsF6JeYz/KANnb+gEfcaEOc9DsHP
 LkFUPAwGH0WL7lM1fSUPnmmMbdHXxmrV6sUtXVyOFLVEv4jxDUNwtJjgi
 E+qSySrOLjKaVvXnVZrAOqqksE8k2qdo6ESQVd8pfHYB1Wm6l1ub8Wzz4
 cSbvSsIHVSbbQUVVebxuPqELt5Gwv9//wjgSOz0h9qavk+6GniQ10mYpB w==;
X-CSE-ConnectionGUID: 6vM1T6k6RmaXTDWskxUZHw==
X-CSE-MsgGUID: ikevVJU+RF6nPVADHxO14w==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7362732"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7362732"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:49:05 -0800
X-CSE-ConnectionGUID: dUHc2KGyTGGuh2m0NxZ2+A==
X-CSE-MsgGUID: FtDEkBkmS56EiTuVZyBcCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20387298"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:49:05 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:49:04 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 05:49:04 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.66) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:49:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HU/w+mAN/gQkRpYQ1++zmNxMExbf5tIs3+C+qaikJ12uMJHIefxwL2DQFNwTuIvs4RbhE+jkjda6L9vDo6qRe+vHzUhnEzCFy3BIwIDPNzBm9Q04Q3CjnyXf2ZzyY9WCn9QvBtwSgx8ccMPFUT4dT1/2STDHhbflqB39Dm5/XgBZpnfBohBDrYIWjMC+E2cuNgXzhMagKcrXu0ytFwuwC/Tn0gg2IJlh/l01+KmRWPb44V8bkUkvLcbQIw77UMvY4czM4bCTI+mkW0FklWHi1PgGU/AF2ngYQboB58I+cdFkONQJ4bameM086mfY+LyGeZmfcriHYfRdw/Qx+eihBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=phzpWLVS5wm2ZEoKAD1iMoN/9wtrieqsfEC9re0zJvY=;
 b=xOyexzlyKjvt0wllShr4z/Pqu2HCSfrE57vkwCurkXKAjuWT1qRUfHj6/bRBPoAZxr8UcfaRG6GurMliN/GJf0M/Aahu8HI1tV1vPll3wfSYz109MDDZd6H9N9qG4/xBnBKcoXsqF1scqSSD2wKeazE2sHm01+pkIVbvXu95FZFgKLmhMQH54mR6GjU7L5c7u9oSuymrNe1/qHCMktMmRh0okUnZiatgLPFFM5Pd/vXGGhWymBPoZV+CQfAcoae55PFr+bplIrpfWAPyJgbfN0UInxYW5g8ZwQdJHBw+kgvQ6siGzVIIUDzVNbW+cQbsZgfQuv8rL6pIFFkvHB2p1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by SA1PR11MB8859.namprd11.prod.outlook.com (2603:10b6:806:469::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 13:49:01 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 13:49:01 +0000
Message-ID: <8164d1e3-76ab-4552-84b6-b4f7a32eacb9@intel.com>
Date: Mon, 28 Dec 2026 19:18:53 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 3/4] tests/intel/xe_ras: add CPER record header
 validation
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <badal.nilawar@intel.com>, <anshuman.gupta@intel.com>,
 <mallesh.koujalagi@intel.com>
References: <20261226105806.1218346-1-ravi.kishore.koppuravuri@intel.com>
 <20261226105806.1218346-4-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261226105806.1218346-4-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0178.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1af::14) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|SA1PR11MB8859:EE_
X-MS-Office365-Filtering-Correlation-Id: e9149ee5-446f-4d09-dd63-08df64e9547d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|11063799006|4143699003|56012099006|261009223027099003|6133799003|22082099003|18002099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261026140227099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8mXApZadGc2hp8VyxoT/9FIk2Ha+7GGM3lnS/4XxusGYkHIOSYhsC+2gAZlqmnvwjGOT/gzjHpSnkpBr7aBGA/oLtSokJ6miHpUJM6l59tzYmF+mgBAbLcl9IWsTZe35pQQZqiXg3KwjUB5YyoGggDelHZIE6Mx+wXp6v/njShPLDbA65b0QDBzSmqbDwxOpD5c50pTkbyRK2twJXsALA47Ens3AAzGwWrXXh7tWhvnll76rlf0hCduxDyK9siGp91It4TjHz7si95FDkyoNHtxKFbwIJXj/9LPWk/aetiBQfs/UJdluEd+Y0wzNjj0oz8+0ynBWMCgA1VklV8EkHnGBtADi+IAu+e6XkOrctQjgsw/wq8M8DMm8fG9LtL6fMIE1Kk/YRoEs3oETOuQUDuRDvqaz53IeQkr/D6pDSlCnGunC/1jhMH0RvI+gDk4x2be+FCsk0PouwT2bDAY86uACdmbQLM3Hwl5coiFnByvz/idytKXq9JliJ/TUkLxhvBkPK8IERl2jhzIGXoG7OXuAXryHwVZCC7RgM17DIYYY0Z6SBl6R/5q8BPG6ByA5FNufjUuh3aX1b/5tRd0Z41n9o3vGIkpY2yVwKLmPR0YysrG4sN7OynvxKhhsBwBcSSxsMCyuS2ioHOw9WJ8uJJ0HsJGbm+fI3lbsE2sw/Bo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026140227099003)(261022105027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MDJNbFp2UWdtbXRxeWRjQzNzZkRzbElQWktEa3I1YXBBVG8xaVN6akZMbXY4?=
 =?utf-8?B?dEVRallmZ2kzenovc0J4d25hQ2V0Uk85NjlyYXBGb210UjZodDVpWmo0RU0r?=
 =?utf-8?B?cmRTOFdXZzlTVm91SkhMemdzWENQYkVwYzZTNk1LVXpZd1NwOUdiY1p0YTkv?=
 =?utf-8?B?WXgyZ1J6Tm1ZYkpwbDhuWXZOTlBRVlpYdFdaRldSanFBd2ljTldPK1RJR2Jm?=
 =?utf-8?B?Z0ROakIxNmw2VFZKa3ZYbTVwNnVrdWU1d29GbDY4eEp1ci8zcGVKS3NjV0pE?=
 =?utf-8?B?UDczU1ZzNlo2TmtPU29CQnFBV0VnYVQwYm1CY3dza3VLUHU2NGxFcEVnNTJX?=
 =?utf-8?B?dXkyN01Feno3Z3B3UU1vTytvR3RIT0FjcVlMWnpPNDJta2NkaU1SZ09WbjJs?=
 =?utf-8?B?TE54QVRJcFFCLzJ6S1BzdnVCVnNoMWNZREhubHJXbXVWZ0cxNFVzU1FjREZC?=
 =?utf-8?B?bjBrLzJNYTlZUnJubjRoR0d2bGw4QTdaOEM4WnVBQzM3cnFwRUMrYlBIQTQz?=
 =?utf-8?B?eDV2czlicHhqTVF5dlZWdjdEaHBEOWdqdi8yWi9KczlwOCt5dFB0RkxGdHFk?=
 =?utf-8?B?ZTZUbmRnekk3Y0dQTXpFVFQ5QUR3MWE5Q0Y2emhCUHYyRE1yZ3hIM1NFUTZ3?=
 =?utf-8?B?TjJPY1J6dlVvSkRSamEzamE2dFQ0NjIvQVJMM0pOZmZReWg5Y2hjS1Rtak84?=
 =?utf-8?B?RUZOK2QvdTFtWUFaNG9wME01Z0ZCeUhscmlMYWdweXUzVEVaWmN6RUU4N2RJ?=
 =?utf-8?B?aGtBN2FkM1VYRTQraUEvaFp4RmlGZUF2ekdwTUJFZE9TQmVIUEsrbzVSUVpw?=
 =?utf-8?B?NXB5dXlrczNOVEVMeFJpeUZRUVJOd3pqTXJvVm5Oczc0bFVJR2o0SmhrRVZ4?=
 =?utf-8?B?MUFKL1FiUUtlNlAxbnpqcjdPZVpDN1VTQ1pZKzVXVUtDcDBHMHoxalliTVVw?=
 =?utf-8?B?YVdGVmhDRGlYbW9Tdnp1MDY3aWwvMGdyNU5ZMVhYby92T2pIaHZHdnhuak1m?=
 =?utf-8?B?bDJ2eVFsdVJKTkllSnF5dDMwTGIrT20vcjNZR3d6dVdHU1lxNDgvOEJSK2xm?=
 =?utf-8?B?b3lGSGF3UkFVL0FobU1QSlphMkxQQVY2ckd5RVJOQTA4THorTnJRTVNveFhi?=
 =?utf-8?B?MDAwbHNWL2FRWWVCME5kQm04VjB4djUraDZoL0tLbjNXRlZ4TkNhdmpRSWpU?=
 =?utf-8?B?Z2ZRQW9LZUF1Nld4MzFHMnZ5Qi9udFgyTzlGOXA0ODJkenU2Sy9vU2ZjRkxj?=
 =?utf-8?B?R040ZElkVzRmckxEdGhZaUJRQk1ERDhvYXFnSDdJcjZlU0JTMHNGa2d1SDhr?=
 =?utf-8?B?WGljZ3hKSmR6WktzL0NWcmxzTnNGdnpQUkpRcXhKbndWRVZxbXVkK2dLOWlF?=
 =?utf-8?B?bm5vem9ENHdQZ01SVU1oWng2QmgxK2dxUEs1YzFBZ1ZPczAwcFBmNkJuSDVW?=
 =?utf-8?B?dHJUUGlJWGx6aGxFbmR4NVZVcW01WTdDeFNBaHVPTFZxQ2lGNGlYcTlTdFoy?=
 =?utf-8?B?REs1WWZVZFp0R1ZqS24vdWtkTnFacmtPSlZWaWR3WGNWeDA1clczR0Y1NHQx?=
 =?utf-8?B?LzZmc0dSVTc0U0JGaGZPam44MXFPNS9HMGVUenlLaENoQU9GL1djR2lSVk9i?=
 =?utf-8?B?RjBxY2h3VXVndGYvKy9ZaFRDNkpFVU9ML0EzcGxoSWorQmVBem8rUUZoWmxR?=
 =?utf-8?B?eS9TVmxwZnZlUDF5SVRjYlNCVjdjNS9YMkN4R0J4VGx3cG1rVUlCeWppM0dN?=
 =?utf-8?B?YVhIYlNlUkNNc1pRQkx5L0NsZTFqdlhIak1oSzN0UVFGOUZMTklsZlVodjhF?=
 =?utf-8?B?L2lpMFRkL2hVekx2bWxqWlN0NFBobjZyRWNqNTMxeGFIeHBxeWloK3lRUmJ1?=
 =?utf-8?B?cVdqWDFGKzdqTml6ak9UaFZXQzc0bXY5cnpXeGxZdVNGWWdyTXh1WkxwekdS?=
 =?utf-8?B?b2llcCtyVENSZ285WlowZS90bGV1Q1ZoNWhYRGNGS0R0RkZZSHJXYUNKa0RY?=
 =?utf-8?B?RG4rbTVjZUUzdUVBdXlNczB6a04xdVA2am1FYndMWGovMWlsOVJ3M0Y0QmhO?=
 =?utf-8?B?TUROL0FrSkFuNmlKcndhaG5tUmJObjYxZ25FZEltZ28yQyt6dDZBYmhMbWZi?=
 =?utf-8?B?Wml5Q1hHa1FqSklPWGoxNVdYRGVWQ2gzaWNpTzVnakxGWGlkVk9mM1dXV2l4?=
 =?utf-8?B?UnhmdGk2QVVCdU10UkwwWTRRTGdUMnNWUjlZa0xNQU1acVhhMXU0YlJSUkV5?=
 =?utf-8?B?RkYwZHV1NUNvcXh0bGFZQUUxOTRCNUY3VHU4aEswTW50WGxhYVdZbmxzNkJ1?=
 =?utf-8?B?b2xnWklMWnA0RzFjZ1NuRXphV29Icy9EUzlwQmphQXdCT2o1NlhVdz09?=
X-Exchange-RoutingPolicyChecked: TmUBAqcrF5M9SRudMyLxeYXAwIToBvtaZfuAx68pvoBHwu17uwd7VqTAaBjo/AWZex2n+nJLUqdcjPVNr/e94rjByRhjLYhLdKwP7gefu5TaKkewy1ex4Qf5WiZ8vs94oMDao9lFNi09H+KsZS0jO+9UmUOuoi/O3c6yglV/0xfj5TgPUyun0BkNoq0EQAF9i7L3ciq5UnKoAhRUitSxq7f5z7tLIq0RcsevJIW3MzrLquLGhXHjilMz6RwxULx5bRrUH34HLO1ULIvXeHosYd+CeDwT6l04E2OHuNinEoWzpW9w8/6Ci+t8auN39DzXfAuz74tn3WLYOtDah0ZUhA==
X-MS-Exchange-CrossTenant-Network-Message-Id: e9149ee5-446f-4d09-dd63-08df64e9547d
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 13:49:01.8739 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tCz9sL5lx5MWrUI9oZT+ZoIWWQRXhHWayLC3gfXjaFxqdA313XO/alt1fUHwEm4AI5qdQwofbGJbDQW2E7Y+Ow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8859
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ravi,

On 26-12-2026 16:28, Ravi Kishore Koppuravuri wrote:
> Add the cper-validate-record-header test to capture the xe_error_cper trace
> event and validate the CPER signature, revision, signature terminator,
> section count, severity, and record length.
>
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
> v6:
>    - Cosmetic changes (Soham)
> v5:
>    - Moved the CPER record header test from xe_err_injection.c to xe_ras.c
>    - Made libnl optional for xe_ras: libnl detection in meson.build now
>      comes before use and sets HAVE_LIBNL in config.h
>    - Added get_counter() to xe_ras.c; added guard to check libnl availability in get_cper_raw_bytes()
>    - Cosmetic changes (Soham)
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
>   meson.build           |  11 ++-
>   tests/intel/xe_cper.h |  34 ++++++--
>   tests/intel/xe_ras.c  | 186 ++++++++++++++++++++++++++++++++++++++++++
>   3 files changed, 219 insertions(+), 12 deletions(-)
>
> diff --git a/meson.build b/meson.build
> index 820a732ae..74649222e 100644
> --- a/meson.build
> +++ b/meson.build
> @@ -258,6 +258,13 @@ endif
>   have = cc.has_function('memfd_create', prefix : '''#include <sys/mman.h>''', args : '-D_GNU_SOURCE')
>   config.set10('HAVE_MEMFD_CREATE', have)
>   
> +libnl = dependency('libnl-3.0', required : false)
> +libnl_genl = dependency('libnl-genl-3.0', required : false)
> +have_libnl = libnl.found() and libnl_genl.found()
> +if have_libnl
> +	config.set('HAVE_LIBNL', 1)
> +endif
> +
>   add_project_arguments('-D_GNU_SOURCE', language : 'c')
>   add_project_arguments('-include', 'config.h', language : 'c')
>   
> @@ -408,10 +415,6 @@ endif
>   build_testplan = get_option('testplan')
>   build_sphinx = get_option('sphinx')
>   
> -libnl = dependency('libnl-3.0', required : false)
> -libnl_genl = dependency('libnl-genl-3.0', required : false)
> -have_libnl = libnl.found() and libnl_genl.found()
> -
>   subdir('scripts')
>   
>   subdir('lib')
> diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
> index c3f330915..3ca1452d8 100644
> --- a/tests/intel/xe_cper.h
> +++ b/tests/intel/xe_cper.h
> @@ -9,18 +9,36 @@
>   /* CPER: Common Platform Error Record, the UEFI-defined format for reporting hardware errors */
>   
>   /* tracefs paths */
> -#define TRACEFS_ROOT		"/sys/kernel/tracing"
> -#define XE_CPER_EVENT_DIR	TRACEFS_ROOT "/events/xe/xe_error_cper"
> -#define XE_CPER_ENABLE		XE_CPER_EVENT_DIR "/enable"
> -#define XE_CPER_FORMAT		XE_CPER_EVENT_DIR "/format"
> -#define TRACEFS_TRACE_PIPE	TRACEFS_ROOT "/trace_pipe"
> -#define TRACEFS_TRACE		TRACEFS_ROOT "/trace"
> +#define TRACEFS_ROOT			"/sys/kernel/tracing"
> +#define XE_CPER_EVENT_DIR		TRACEFS_ROOT "/events/xe/xe_error_cper"
> +#define XE_CPER_ENABLE			XE_CPER_EVENT_DIR "/enable"
> +#define XE_CPER_FORMAT			XE_CPER_EVENT_DIR "/format"
> +#define TRACEFS_TRACE_PIPE		TRACEFS_ROOT "/trace_pipe"
> +#define TRACEFS_TRACE			TRACEFS_ROOT "/trace"
>   
>   /* Timeout waiting for a trace event to appear (seconds) */
>   #define CPER_EVENT_TIMEOUT_SEC		10
>   
>   /* Initial trace buffer allocation; doubled on demand up to CPER_TRACE_BUF_MAX_SIZE */
> -#define CPER_TRACE_BUF_INIT_SIZE		65536
> -#define CPER_TRACE_BUF_MAX_SIZE		(16U * 1024 * 1024)
> +#define CPER_TRACE_BUF_INIT_SIZE	65536
> +#define CPER_TRACE_BUF_MAX_SIZE	(16U * 1024 * 1024)
> +
> +#define CPER_RECORD_SIG		0x52455043U  /* "CPER" */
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
> +/* CPER error_severity values (UEFI spec Table N-3) */
> +#define CPER_SEV_CORRECTED		2U

Either use ID or type on comment and in the macro.

> +
> +#define CPER_RECORD_HEADER_SIZE	128U
> +#define CPER_SECTION_DESC_SIZE		72U
>   
>   #endif /* XE_CPER_H */
> diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
> index 4d4345cd8..28bbc9136 100644
> --- a/tests/intel/xe_ras.c
> +++ b/tests/intel/xe_ras.c
> @@ -14,6 +14,9 @@
>   #include "igt.h"
>   #include "igt_sysfs.h"
>   #include "lib/igt_device.h"
> +#ifdef HAVE_LIBNL
> +#include "lib/igt_drm_ras_nl.h"
> +#endif
>   
>   #include "xe_cper.h"
>   
> @@ -588,6 +591,104 @@ static uint32_t byte_arr_get_u32le(const uint8_t *byte_arr, size_t len, size_t o
>   	return byte_arr_get_le(byte_arr, len, offset, 4);
>   }
>   
> +/* Node types for error counters */
> +#define NODE_ID_CORRECTABLE_ERROR 0
> +
> +/* Error types for error counters */
> +#define ERROR_ID_CORE_COMPUTE 1
> +
> +#ifdef HAVE_LIBNL
> +static int get_error_counter(uint32_t node_id, uint32_t error_id)
> +{
> +	struct igt_drm_ras_nl_context ctx;
> +	int ret;
> +
> +	ret = igt_drm_ras_nl_init(&ctx);
> +	if (ret < 0) {
> +		igt_warn("Failed to initialize socket for get_error command (ret=%d)\n", ret);
> +		return ret;
Is igt_drm_ras_nl_cleanup() needed when init fails ?
> +	}
> +
> +	ctx.node_id = node_id;
> +	ctx.error_id = error_id;
> +
> +	ret = igt_drm_ras_nl_get_error_counter(&ctx);
> +	if (ret < 0) {
> +		igt_warn("get_error_counter failed from error command path (ret=%d)\n", ret);
> +		igt_drm_ras_nl_cleanup(&ctx);
> +		return ret;
> +	}
> +
> +	/* No need to store error_value separately, just log it */
> +	igt_info("get_error_counter: node_id=%u error_id=%u value=%u\n",
> +		 ctx.node_id, ctx.error_id, ctx.error_value);
> +
> +	igt_drm_ras_nl_cleanup(&ctx);
> +
> +	return 0;
> +}
> +#else
> +static int get_error_counter(uint32_t node_id, uint32_t error_id)
> +{
> +	igt_assert_f(false, "libnl is required to read the error counter\n");
Should a missing libnl result in a skip (igt_require) rather than a 
failure?
> +	return -1;
> +}
> +#endif
> +
> +/**
> + * get_cper_raw_bytes - trigger a CPER dump by querying the error counter,
> + * capture the xe_error_cper trace event and decode its cper_raw field. The
> + * byte count is stored in @len. Caller must free() the returned array.
> + */
> +static uint8_t *get_cper_raw_bytes(int drm_fd, size_t *len)
> +{
> +	char cper_on_query_path[PATH_MAX];
> +	const char *cper_raw;
> +	uint8_t *byte_arr;
> +	char *event_line;
> +	int ret;
> +
> +#ifndef HAVE_LIBNL
> +	igt_assert_f(false, "libnl is required to read the error counter\n");
> +#endif
> +
> +	require_cper_tracefs();
> +
> +	get_cper_on_query_path(drm_fd, cper_on_query_path, sizeof(cper_on_query_path));
> +	igt_require_f(access(cper_on_query_path, F_OK) == 0,
> +		      "cper_on_query sysfs attribute not present at %s\n", cper_on_query_path);
> +
> +	start_cper_tracing(drm_fd);
> +	ret = get_error_counter(NODE_ID_CORRECTABLE_ERROR, ERROR_ID_CORE_COMPUTE);
> +	if (ret < 0) {
> +		stop_cper_tracing();
> +		igt_assert_f(false, "Failed to read error counter (ret=%d)\n", ret);
> +	}
> +
> +	event_line = wait_for_cper_event();
> +	if (!event_line) {
> +		stop_cper_tracing();
> +		igt_assert_f(false,
> +			     "No xe_error_cper trace event received within %d seconds\n",
> +			     CPER_EVENT_TIMEOUT_SEC);
> +	}
> +
> +	igt_debug("Captured trace event: %s\n", event_line);
> +	stop_cper_tracing();
> +
> +	cper_raw = parse_cper_event_field(event_line, "cper_raw", NULL);
> +	if (!cper_raw) {
> +		free(event_line);
> +		igt_assert_f(false, "cper_raw field not found in trace event\n");
> +	}
> +
> +	byte_arr = hexbuf_to_byte_arr(cper_raw, len);
> +	free(event_line);
> +	igt_assert_f(byte_arr, "Malformed cper_raw hex dump or allocation failure\n");
> +
> +	return byte_arr;
> +}
> +
>   /**
>    * SUBTEST: cper-validate-tracefs-event
>    * Description: Validate the xe_error_cper tracefs event format and its
> @@ -664,8 +765,86 @@ static void test_cper_validate_tracefs_event(int drm_fd)
>   	restore_cper_attrs(0);
>   }
>   
> +/**
> + * SUBTEST: cper-validate-record-header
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
> +	uint32_t sig, sig_end, rec_len, min_len, sev;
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
A common exit path with goto would have been better.

Regards,
Soham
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
> +	min_len = CPER_RECORD_HEADER_SIZE + sec_cnt * CPER_SECTION_DESC_SIZE;
> +	igt_assert_f(rec_len >= min_len,
> +		     "CPER record_length too small: got %u, min %u\n", rec_len, min_len);
> +	igt_assert_f(rec_len <= len,
> +		     "CPER record_length too large (truncated record): got %u, max %zu\n",
> +		     rec_len, len);
> +
> +	igt_info("CPER record header OK: sig=0x%08x rev=0x%04x sec_cnt=%u sev=%u rec_len=%u\n",
> +		 sig, rev, sec_cnt, sev, rec_len);
> +}
> +
>   enum xe_cper_test {
>   	XE_CPER_VALIDATE_TRACEFS_EVENT,
> +	XE_CPER_VALIDATE_RECORD_HEADER,
>   };
>   
>   static void run_cper_test(enum xe_cper_test test, int fd)
> @@ -674,6 +853,9 @@ static void run_cper_test(enum xe_cper_test test, int fd)
>   	case XE_CPER_VALIDATE_TRACEFS_EVENT:
>   		test_cper_validate_tracefs_event(fd);
>   		break;
> +	case XE_CPER_VALIDATE_RECORD_HEADER:
> +		test_cper_validate_record_header(fd);
> +		break;
>   	default:
>   		igt_assert_f(false, "Invalid CPER test specified: %d\n", test);
>   	}
> @@ -705,6 +887,10 @@ int igt_main()
>   	igt_subtest("cper-validate-tracefs-event")
>   		run_cper_test(XE_CPER_VALIDATE_TRACEFS_EVENT, xe);
>   
> +	igt_describe("Validate the CPER record header fields in the xe_error_cper tracefs event.");
> +	igt_subtest("cper-validate-record-header")
> +		run_cper_test(XE_CPER_VALIDATE_RECORD_HEADER, xe);
> +
>   	igt_fixture()
>   		drm_close_driver(xe);
>   }
