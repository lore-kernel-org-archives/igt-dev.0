Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56FE5606A31F
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 14:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MbjgeOpr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FE3B10E6B4;
	Mon, 28 Dec 2026 14:42:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82EBA10E6B4
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 14:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798468875; x=1830004875;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=hZ2FQnUE6sHhjTC5xSYmbRQ8+BuZZLtDp6hBfVF4zZs=;
 b=MbjgeOpreCgKXAHUtluPMoKLjPSpE//q3CJaV0S50x2DyuRjleaMNGWY
 aWdlpOBrDGUmtzHp5U6y0/IXOfbVTTfrfxltV/inua251/MhXS1mOE2kB
 32lAtEWtFpCxdMibqQqTtaN0lAtiYns5pWtZV3DTjbtW6y+0WIu+VUlMo
 20vl0oTGS/2M9M88yWReqQNdWNEf/3wFkFRmSQp/a/MJsXGv4LNFRFxR6
 itbitsAFA8qUgucL5e2Fofgv0Ni1lP+55CBHn4utbnFR4zSFzHoqqJALa
 7S1hm7RQErn779gNVPcUOSu9/M8YcrNglw99I044ieD1w5toEd1u5QpTa A==;
X-CSE-ConnectionGUID: kpUxQ/epQl6ifotLn6RMuw==
X-CSE-MsgGUID: QTc5KYhqRBGtS1NWYV3xeg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7543390"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7543390"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 06:41:15 -0800
X-CSE-ConnectionGUID: 1R9Vvi9FRUupk0FYrD0Rmg==
X-CSE-MsgGUID: hZUk7QvETHezaej7bPSQRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20525725"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 06:41:14 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 06:41:13 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 06:41:13 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.2) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 06:41:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tuW0rcXMDdLTdmp2J9xmxZ4PCrIbKJYgOH3Ejrb+clsdRroJ4AvMbwTU/MZH4X7UCcCS8vl+LsyfC3n7ZhYGQiEScJ88TtDXWiOVI90IfMnuOLUDZmPdUSqSnYAM6piSrKO2uN74HM1kUzjnalDPEXq2bld37y5SUCcOytKNy0nAU1YgJr2sv69EiCZIJ4WlRKL1PQ2VWvtXLTAFvYyK7M1i0/neZsqPuUHjOGzJNmVTNiGJKDDo0untk2fMeBiqS7e9JkXABz8QpzNnC+f7/5ZGYUkbS/GS8VkhTvAiRahhcgBlWG2FvxMA3QpB73jXK/EtTllnk9p7nKrsxioPIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hZ2FQnUE6sHhjTC5xSYmbRQ8+BuZZLtDp6hBfVF4zZs=;
 b=w6kEkUG8U/fE8GBoso2p2o04ZF4Hw0boS+km735WxbMNWrMZCb5I44gHt4ZZBUubh8L2FDqfqdxuA7FtpOd89h8NiTeZ8Rb8iu6UwAQqJK1F/M88utZAxEnZBOmJ6LvTWYBYh+mCuKg+kkbfnBhSVEYw8V8Wbbtkn4H5K+4sQlGUWQf5KOF6nCCe0tE6ACRgXx9eMiIDHSpMqyUK60CRQOHQQOiYbYwYL8+pRu5LDFST69ZTnfiWR1mmKpqedlEOuXnkCOXgp5898gyhb+AL59k+B2P3n6WQQRYlBxbH8N8HarH60wNVqP+k+3981Ha3RubioZRDuP+UKiYx7jMbiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH7PR11MB8527.namprd11.prod.outlook.com (2603:10b6:510:2ff::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 14:41:11 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 14:41:11 +0000
Date: Mon, 28 Dec 2026 15:41:07 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t 5/9] tests/intel/xe_sriov_vgpu_profiles: Add
 invalid blobs and limits tests
Message-ID: <20261228144107.a2ejgxaz7algtwjj@intel.com>
References: <20261222105434.1358881-1-marcin.bernatowicz@linux.intel.com>
 <20261222105434.1358881-6-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222105434.1358881-6-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: DU7PR01CA0024.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50f::26) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH7PR11MB8527:EE_
X-MS-Office365-Filtering-Correlation-Id: a3ec5be1-3001-4f88-78c6-08df64f09db1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|5023799004|11063799006|56012099006|4143699003|261009223027099003|18002099003|22082099003|261022075727099003|261022113327099003|261102123227099003|261028144727099003|261021123027099003|261022105027099003|261021135927099003|261021121427099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: vpRlrQ8g7nB7abnxJGsBoA1aHYuXDzqbR4CpkW59kH1uBFK/7ExVbn6+5qUxA4/Nw01Nv6yZQDkkjWAa1ERwFDRzaqe+8wF9NGM8N5LWri70jLWaNyaYLfQavXXoTHDyaChk8jAoChgX/BolQO4HX6AXtFxWexqc4+Id/OcZoyFhi0oW0iP0ub5+/bQZYsXA4qAOPwBGDZGgi/dgjr3Wmyaea9eQbTutXAsLHpjIwijPqQHh93fQC67Ded1s0SECjivWqf4Y7UIIblJy2OlVjQWDIapWcwfK7S/RYIVdnYh1LlKr+gaUxu8X+os0qbXZKad7FSU/VoxSHomuNNWZycPuZKP55z56PdrIkwDI0WsAOuaHYhSsZoqFlGHA1V0fy0QxHOfeC6KHWLyZYUyC0PL2Csdz01+w2AVLmAaEh2Sw/Mttu38wCB46Ng9hwlYMMajld70oBextuF6Zf4eUTMBKtG/0lAuFTITdzH7KSVJHOfRdYdBaR27H05ZbGjLWrHvqok6d1FVg7vEtqlQReFSdU0eQJ+00pbC0sq2SWqNrYVWTH39m0/gxnSWJlzc+JXC0ecr0Pv6zz/VUZBhonfBDbOqR7bBjusnVLBDJFSpb4uckqaVzw7NJFwYzRDQoMLdYprW2s+3LYtsdtIpoWl159Tb0fRR32PUtT0CaVOQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(5023799004)(11063799006)(56012099006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261022113327099003)(261102123227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021135927099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T1FybUQrR0hZMm16RTRQMVFKR2xuUVF2N3RSNUJxZytWTmtSZFpwR2czUHR2?=
 =?utf-8?B?YmdhbmFwQThSeXRTaHJuV2JXc0ZaZU5qRW5KaDNHMFlxeSszMXpVakZtYTdD?=
 =?utf-8?B?Tk9COEhoRXRXZjV2SXI4VmVJL2JqeW1YYldzY3BzSFVONXczb2RsV0Q5TjVO?=
 =?utf-8?B?NHlpVDJWQzhSRmpaVVlocWxJbVBkM00wbHVTaWFLSlZheU5sSE83RTVQTXhh?=
 =?utf-8?B?NDdmWDZCY01OaWZ4alJQczFuM0Z5dmkzMzQ4bUZYRnJETk9pbHcvYlhrZFl2?=
 =?utf-8?B?M3FLc2dlbmFuWUEvVGtHcDF0UGphZTdDRGRkU3kxRVY5VWhtRENIZ0FkanhH?=
 =?utf-8?B?N3hLQ1BZOVdESm5VbmRzdFpNcVdNSzB5bGdRUWd0NmhWdlRSNXNqUHppdExt?=
 =?utf-8?B?SExGa3JkUlYxSUNWdFJySldHL21SelNrdjhiQW5LdFdjeDg5RERITytWNVhJ?=
 =?utf-8?B?WWtHZmljQ1JkbWE5OWxKdCtobVo2Ly9EdTJzNHdZZHVIUFlvTksrK0h6S1Vw?=
 =?utf-8?B?MWI2YVdqWCtxZzFTSm1za0paaUQ2aHBpU3plbkdqRUtjOUZCZlhVQm40eENU?=
 =?utf-8?B?Q2RxdXNJM3RLeTdzTFdUSlk0ZHNFaWhTMW1idENNWFBOQjQ3cWdLMHg4OHZm?=
 =?utf-8?B?eHhWTE9HRXNKZGdHcGphS1cxSGFBRC9QTHkwK3hsZlhOa1YyNWkxNCtIaGs1?=
 =?utf-8?B?S3RWUXVuRXFLYnlMM1lhVHpwNm5jM0FBVVRzZUF1UG5GWU41NGU4eTQzZzlR?=
 =?utf-8?B?NUxEQ3ZqenZDNWhWcUZ0MjZFcFRtdnVWZG41L21mVTF3L0ZJZ2s2MDhESWE1?=
 =?utf-8?B?S3duMXB2ajJEdGFIVkR4OENaNjRxZXVxd0E1QnJ0anlUa3IvNFR1UzkwU2pV?=
 =?utf-8?B?L0pOeHBlbDQvTTNSamtzMStHL0d2Y3FqMzRTMVcza1NaaktSWXA1c3o2ckxS?=
 =?utf-8?B?dE5NTHIxQ25jeTgydVU5dERsTDV2d0RCS2cremdZOE9iNGMvQzZYU01UOUZo?=
 =?utf-8?B?ZzdCcnU4VlFkYVZXeFFoUGlqd0o1ZDNzYkN4VGluN0dWdU4yKzdPTGczZ05z?=
 =?utf-8?B?WkNWUndoU0NDN0dVN2JpOHpXSlFBckY3amZ5dHJjajg5ZkdBdkNBZU9hcjJM?=
 =?utf-8?B?ZVlXQ0dpNGQ3UU9tZjJPb1hFaHE1bU5acis4bEJVbXc1L0lLb1dtNlpPT3FM?=
 =?utf-8?B?MG4vYWt0bWE5cVVrVXZvS2ZkbHhEck5aNm9KZXBUNkFmL3pVb0lTY1ZuMjdB?=
 =?utf-8?B?WXpIU0gyNjVTb3hKUjFoY3libmMzQURaazllT1dQYjIxUnV0Z1R3Tmx2NnU5?=
 =?utf-8?B?ZVZjWEFVd1FnK2pFa0JMbkhNcjVSVmJNMkd3QnlmRnI4UUV2N0xhbmJTM2tC?=
 =?utf-8?B?VFo4VC8zVFFnY3Q4TGFmVU9WcGtGZldxSklma2ZreGZSdlcvRWZtK3FHelo3?=
 =?utf-8?B?NExnZy9TQlkvVEZqcUtIc3JYV0hpc0RJZmZXajJGbkd4L1VSREtWQTBZVlFD?=
 =?utf-8?B?NEJBMUt1SVRBVDlvUnVYZE1hUGc0VkdMN0pTNGo1c1U5ZXZ0b24rVndURDh5?=
 =?utf-8?B?L2VoanlUVGhQZnQ5YkJVMSs5bjNJaVhkYzUyOWNhOGZBeXJrK29kZGdTdmwy?=
 =?utf-8?B?S1V6eERuWDlXNFphQVM3RXkzUmtYVEtUOVRVNTlQbE4xL1VQRWdaaEgwZzV5?=
 =?utf-8?B?d3NTNGd5TEI1bTRxb1h4cTkzUVVRMUhWbmIvczJuRzZKdHROakdNWStxWkE4?=
 =?utf-8?B?R3hzOXhlVENjNVN4NDJyS3lnaUNJL3V3bmZacU5xQ2x0YVFYM1N6U1dUQWM0?=
 =?utf-8?B?VDlWMkpjT1RkZDM2WXpXM0hoUWFnL2xTRjV4STVOcTQydW9xMFZUMkRZZ3ph?=
 =?utf-8?B?K0UrUFVUcVRVZ3Vvc2MyeWhkNlVoTklXUUY5NEliWmt5VlpRRjV0czA1akVK?=
 =?utf-8?B?cHFNMEo2MUdHUEVKejN6UVVLN3Urb0tWdkd5Y3UxbDZhVjFQWlZ4Q0tDQ0R1?=
 =?utf-8?B?VG52WWFCckhDT203eWRCbU84MGdEZTVFdUVYY1VWelFZRm10ZURaNktNU1l0?=
 =?utf-8?B?Sk5jem5tUFR2aXR2ekFKMWZmNURSY09qOCs3WHp1dEJpWE5yRG9aOFAreVc1?=
 =?utf-8?B?em56UFpPYk5ockJTYlVYUUVEcXNjb3pVYkFNVmtqZmVodURTTWtpN0l3UTBC?=
 =?utf-8?B?OXo3OEJEWUV4MUd1STkvNDU0cXV2K3crWURnTktUckZPdk03RFg2UFcvMUY5?=
 =?utf-8?B?YVI2bXZRRFpmMDg0c1lkRGFBY3hKTmhxNnhQUGJLODdrTit3Y0c5WmZINWpM?=
 =?utf-8?B?dC94eSs2bVJBeitPb1VQSWRJZjY1bG00ckxGZ2U3UFRUSkVEYnEwWUdDOXJa?=
 =?utf-8?Q?buJl5aoEAue6mr5Y=3D?=
X-Exchange-RoutingPolicyChecked: eeaIiceJJTw8bxOfAVHVUCS+4q2+cf+oPlaJM8KjfoBrXLB0dtwvkFP96vzPriehWb/rEb53FjKEa1J+GJ+0TiquxDmSDKPqiyv7Sqrnf2cyAUJ16v75D49oRzwv8D5OC4CQOyEkIaqnxv4lm84gJquHwXzRSw5/PnFgJrf5JZoIFhbgVILd7n1XQcrFE2l3X2hDKNDct0SCARCIwEaV/TO77ozVj1G2Fw13Wtl36i77Rl6V7kk3qeOQEbwsEUJjvq8deG/WqNeF/u5JQ9ReT/SmUuaGr1NfdDqp56yQ177p7QxDRx8rbuv9f3ZYPCb5h15Tpcwn5sfkupjXaTLSvQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a3ec5be1-3001-4f88-78c6-08df64f09db1
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 14:41:11.1700 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NNXGWWUDOf2zbXrEGCfRzk2FB2KtsRaLK1npkqaksgHpY1jYDqrwVhPrfcrBkLcWuEZQTfOVhhpdKoyxixEpDqhEIs0aN0WH0BwLL5tCq+A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8527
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-22 11:54:30 +0100]:
> Add negative tests for the VGPU profiles import, to verify that the
> driver rejects invalid blobs, and that the import is all or nothing:
> no profile from the rejected blob is imported and the
> already available profiles are kept, both when appending and when
> replacing.
> 
> The import-invalid-blob subtest is table driven and covers, among
> others, a missing or unsupported blob version, reserved or malformed
> profile names, missing required KLVs, out of range values, duplicated
> KLVs, invalid device IDs and descriptions, truncated, odd sized and
> oversized blobs.
> 
> Add also tests of the empty blobs and of the limit of the number of
> profiles that can be available at the same time.
> 
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>  tests/intel/xe_sriov_vgpu_profiles.c | 298 +++++++++++++++++++++++++++
>  1 file changed, 298 insertions(+)
> 
> diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
> index b3a12182c..b965c550c 100644
> --- a/tests/intel/xe_sriov_vgpu_profiles.c
> +++ b/tests/intel/xe_sriov_vgpu_profiles.c
> @@ -411,6 +411,284 @@ static void import_max_name_length(int pf)
>  	assert_profiles(pf, names, ARRAY_SIZE(names));
>  }
>  
> +/**
> + * SUBTEST: import-empty-blobs
> + * Description: Verify behavior of empty blobs and blobs with only version
> + */
> +static void import_empty_blobs(int pf)
> +{
> +	const char * const keep[] = { KEEP_PROFILE };
> +	struct xe_vgpu_blob blob;
> +
> +	reset_state(pf);
> +	import_simple(pf, false, keep, ARRAY_SIZE(keep));
> +
> +	/* nothing to append */
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import(pf, NULL, 0, false), 0);
> +	assert_profiles(pf, keep, ARRAY_SIZE(keep));
> +
> +	/* only the version: no profiles, nothing to append */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false), 0);
> +	assert_profiles(pf, keep, ARRAY_SIZE(keep));
> +
> +	/* but non-empty blob without applicable profile can't delete existing ones */
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true), -ENOENT);
> +	assert_profiles(pf, keep, ARRAY_SIZE(keep));
> +	xe_vgpu_blob_fini(&blob);
> +}
> +
> +/*
> + * Expected errno of the import, or ERR_ANY if it only has to fail. The exact error
> + * is checked where it has a well defined meaning, not for every validation done by
> + * the driver.
> + */
> +#define ERR_ANY		INT_MAX
> +
> +enum special_blob {
> +	SPECIAL_NONE,
> +	SPECIAL_NO_VERSION,
> +	SPECIAL_MAJOR_2,
> +	SPECIAL_DUP_PROFILE,
> +	SPECIAL_GOOD_THEN_BAD,
> +	SPECIAL_TRUNCATED,
> +	SPECIAL_ODD_SIZE,
> +	SPECIAL_OVERSIZE,
> +};
> +
> +enum tweak {
> +	TWEAK_NONE,
> +	TWEAK_ZERO_VFS,
> +	TWEAK_TOO_MANY_VFS,
> +	TWEAK_ZERO_GGTT,
> +	TWEAK_ZERO_CTXS,
> +	TWEAK_ZERO_VRAM,
> +	TWEAK_VF_PRIO_HIGH,
> +	TWEAK_PF_PRIO_INVALID,
> +	TWEAK_DESC_NON_PRINTABLE,
> +	TWEAK_DESC_TOO_LONG,
> +};
> +
> +struct invalid_blob {
> +	const char *test;
> +	int err;
> +	const char *name;
> +	unsigned int flaws;
> +	enum tweak tweak;
> +	enum special_blob special;
> +	bool needs_vram;
> +};
> +
> +static const struct invalid_blob invalid_blobs[] = {
> +	{ "no-version",		-EPROTO,	"igt_bad", .special = SPECIAL_NO_VERSION },
> +	{ "unsupported-major",	-EPROTONOSUPPORT, "igt_bad", .special = SPECIAL_MAJOR_2 },
> +	{ "duplicated-profile",	-EEXIST,	"igt_bad", .special = SPECIAL_DUP_PROFILE },
> +	{ "valid-then-invalid",	ERR_ANY,	"igt_bad", .special = SPECIAL_GOOD_THEN_BAD },
> +	{ "truncated",		ERR_ANY,	"igt_bad", .special = SPECIAL_TRUNCATED },
> +	{ "odd-size",		-EINVAL,	"igt_bad", .special = SPECIAL_ODD_SIZE },
> +	{ "oversize",		-EFBIG,		"igt_bad", .special = SPECIAL_OVERSIZE },
> +	{ "reserved-name-auto",	ERR_ANY,	XE_SRIOV_PF_MODE_AUTO },
> +	{ "reserved-name-custom", ERR_ANY,	XE_SRIOV_PF_MODE_CUSTOM },
> +	{ "reserved-name-profile", ERR_ANY,	"profile" },
> +	{ "name-with-space",	ERR_ANY,	"has space" },
> +	{ "name-with-dash",	ERR_ANY,	"a-b" },
> +	{ "name-not-ascii",	ERR_ANY,	"caf\xc3\xa9" },
> +	{ "name-empty",		ERR_ANY,	"" },
> +	{ "name-16-chars",	-ENAMETOOLONG,	"A234567890123456" },
> +	{ "name-too-long",	-ENAMETOOLONG,	"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA" },


These two cases test the same thing. add_string() adds the NUL, so the
16 char name needs 5 dwords. The driver rejects anything over 4 dwords
early, in the KLV decoder, the same way as the 40 char name.

To test the real 16 char limit, the name must fit in exactly 4 dwords,
without the NUL. Then the decoder accepts it, and is_canonical_name()
should reject it with -ENOTNAM. The description has the same gap:
256 chars in 64 dwords without the NUL should fail with -EILSEQ, but
"desc-too-long" uses 65 dwords and fails earlier with -E2BIG.

For both we need a way to add a string without the NUL, e.g. a new flaw
or a raw xe_vgpu_blob_add_klv().

> +	{ "missing-name",	-ENOKEY,	"igt_bad", XE_VGPU_FLAW_OMIT_NAME },
> +	{ "missing-devids",	-ENOKEY,	"igt_bad", XE_VGPU_FLAW_OMIT_DEVIDS },
> +	{ "missing-num-vfs",	-ENOKEY,	"igt_bad", XE_VGPU_FLAW_OMIT_NUM_VFS },
> +	{ "missing-pf-config",	-ENOKEY,	"igt_bad", XE_VGPU_FLAW_OMIT_PF_CONFIG },
> +	{ "missing-vf-config",	-ENOKEY,	"igt_bad", XE_VGPU_FLAW_OMIT_VF_CONFIG },
> +	{ "missing-vf-exec-quantum", -ENOKEY,	"igt_bad", XE_VGPU_FLAW_OMIT_VF_EQ },
> +	{ "missing-vf-contexts", -ENOKEY,	"igt_bad", XE_VGPU_FLAW_OMIT_VF_CTXS },
The driver also requires PF_EQ, PF_PT, VF_PT and VF_GGTT (see required[]
in vgpu_profile_validate()), but we don't test a profile without them.
Could we add "missing-" cases for these four too?


> +	{ "missing-vf-vram",	-ENOKEY,	"igt_bad", XE_VGPU_FLAW_OMIT_VF_VRAM,
> +	  .needs_vram = true },
> +	{ "zero-num-vfs",	-ERANGE,	"igt_bad", .tweak = TWEAK_ZERO_VFS },
> +	{ "too-many-vfs",	-ERANGE,	"igt_bad", .tweak = TWEAK_TOO_MANY_VFS },
> +	{ "zero-ggtt",		-ERANGE,	"igt_bad", .tweak = TWEAK_ZERO_GGTT },
> +	{ "zero-contexts",	-ERANGE,	"igt_bad", .tweak = TWEAK_ZERO_CTXS },
> +	{ "zero-vram",		-ERANGE,	"igt_bad", .tweak = TWEAK_ZERO_VRAM,
> +	  .needs_vram = true },
> +	{ "vf-priority-high",	-ERANGE,	"igt_bad", .tweak = TWEAK_VF_PRIO_HIGH },
> +	{ "pf-priority-invalid", -ERANGE,	"igt_bad", .tweak = TWEAK_PF_PRIO_INVALID },
> +	{ "duplicated-name-klv", ERR_ANY,	"igt_bad", XE_VGPU_FLAW_DUP_NAME },
> +	{ "duplicated-vf-klv",	ERR_ANY,	"igt_bad", XE_VGPU_FLAW_DUP_VF_EQ },
> +	{ "devid-reserved-bits", ERR_ANY,	"igt_bad", XE_VGPU_FLAW_DEVID_MBZ },
> +	{ "desc-non-printable",	ERR_ANY,	"igt_bad", .tweak = TWEAK_DESC_NON_PRINTABLE },
> +	{ "desc-too-long",	ERR_ANY,	"igt_bad", .tweak = TWEAK_DESC_TOO_LONG },
> +};
> +
> +static void apply_tweak(struct xe_vgpu_profile_def *def, enum tweak tweak)
> +{
> +	static char long_desc[XE_VGPU_KLV_DESC_MAX_CHARS + 2];
> +
> +	switch (tweak) {
> +	case TWEAK_NONE:
> +		break;
> +	case TWEAK_ZERO_VFS:
> +		def->num_vfs = 0;
> +		break;
> +	case TWEAK_TOO_MANY_VFS:
> +		/* more than any device can support, not just more than max_vfs */
> +		def->num_vfs = UINT16_MAX;
> +		break;
> +	case TWEAK_ZERO_GGTT:
> +		def->vf.ggtt_size = 0;
> +		break;
> +	case TWEAK_ZERO_CTXS:
> +		def->vf.num_ctxs = 0;
> +		break;
> +	case TWEAK_ZERO_VRAM:
> +		def->vf.vram_size = 0;
> +		break;
> +	case TWEAK_VF_PRIO_HIGH:
> +		def->vf.priority = XE_SRIOV_SCHED_PRIORITY_HIGH;
> +		break;
> +	case TWEAK_PF_PRIO_INVALID:
> +		def->pf.priority = XE_SRIOV_SCHED_PRIORITY_HIGH + 1;
> +		break;
> +	case TWEAK_DESC_NON_PRINTABLE:
> +		def->desc = "bad\x01 description";
> +		break;
> +	case TWEAK_DESC_TOO_LONG:
> +		memset(long_desc, 'd', sizeof(long_desc) - 1);
> +		def->desc = long_desc;
> +		break;
> +	}
> +}
> +
> +static void build_invalid_blob(struct xe_vgpu_blob *blob, const struct invalid_blob *c)
> +{
> +	const uint8_t major = c->special == SPECIAL_MAJOR_2 ? 2 : XE_VGPU_BLOB_VERSION_MAJOR;
> +	struct xe_vgpu_profile_def def;
> +
> +	init_def(&def, c->name, 1);
> +	apply_tweak(&def, c->tweak);
> +
> +	xe_vgpu_blob_init(blob);
> +	if (c->special != SPECIAL_NO_VERSION)
> +		xe_vgpu_blob_add_version(blob, major, XE_VGPU_BLOB_VERSION_MINOR);
> +
> +	switch (c->special) {
> +	case SPECIAL_GOOD_THEN_BAD:
> +		/* the second profile is invalid: reserved name */
> +		add_simple_profile(blob, "igt_good", 1);
> +		def.name = XE_SRIOV_PF_MODE_AUTO;
> +		xe_vgpu_blob_add_profile_flawed(blob, &def, c->flaws);
> +		break;
> +	case SPECIAL_DUP_PROFILE:
> +		xe_vgpu_blob_add_profile_flawed(blob, &def, c->flaws);
> +		xe_vgpu_blob_add_profile_flawed(blob, &def, c->flaws);
> +		break;
> +	case SPECIAL_TRUNCATED:
> +		xe_vgpu_blob_add_profile_flawed(blob, &def, c->flaws);
> +		blob->len -= 2;
> +		break;
> +	case SPECIAL_OVERSIZE: {
> +		uint32_t zero[256] = {};
> +
> +		while (xe_vgpu_blob_size(blob) <= XE_VGPU_BLOB_MAX_SIZE)
> +			xe_vgpu_blob_add_dwords(blob, zero, ARRAY_SIZE(zero));
> +		break;

This only checks that a blob bigger than 64 KiB is rejected. Could we
also check that a valid blob of exactly 64 KiB is accepted? It can be
padded with an unknown KLV, as the driver ignores it. That's a valid
case, so it fits better in import-profiles-limit than here.

> +	}
> +	default:
> +		xe_vgpu_blob_add_profile_flawed(blob, &def, c->flaws);
> +		break;
> +	}
> +}
> +
> +static int import_invalid(int pf, const struct invalid_blob *c, bool replace)
> +{
> +	struct xe_vgpu_blob blob;
> +	size_t size;
> +	int ret;
> +
> +	build_invalid_blob(&blob, c);
> +	size = xe_vgpu_blob_size(&blob);
> +	/* not a multiple of dword */
> +	if (c->special == SPECIAL_ODD_SIZE)
> +		size -= 2;
> +	ret = __xe_sriov_pf_vgpu_profiles_import(pf, blob.dw, size, replace);

All cases here write the blob with one write(). Could we add a case
where the first write() is fine and the next one fails (e.g. goes over
64 KiB)? The driver should then fail on close() and import nothing, not
even the valid data from the first write().

It could be a new SPECIAL_ entry in invalid_blobs[], with a raw
open/write/close here instead of the helper.

Thanks,
Piotr

> +	xe_vgpu_blob_fini(&blob);
> +
> +	return ret;
> +}
> +
> +/**
> + * SUBTEST: import-invalid-blob
> + * Description: Verify that malformed or invalid blobs are rejected with
> + *		expected error and without any change to available VGPU profiles
> + */
> +static void import_invalid_blob(int pf, const struct invalid_blob *c)
> +{
> +	const char * const keep[] = { KEEP_PROFILE };
> +
> +	for (int replace = 0; replace <= 1; replace++) {
> +		int ret;
> +
> +		reset_state(pf);
> +		import_simple(pf, false, keep, ARRAY_SIZE(keep));
> +
> +		ret = import_invalid(pf, c, replace);
> +		igt_debug("%s: %s -> %d (%s)\n", c->test, replace ? "replace" : "append", ret,
> +			  ret ? strerror(abs(ret)) : "success");
> +		if (c->err == ERR_ANY)
> +			igt_assert_f(ret < 0, "import unexpectedly succeeded\n");
> +		else
> +			igt_assert_eq(ret, c->err);
> +
> +		/* all or nothing */
> +		assert_profiles(pf, keep, ARRAY_SIZE(keep));
> +	}
> +}
> +
> +/**
> + * SUBTEST: import-profiles-limit
> + * Description: Verify that the number of VGPU profiles is limited
> + */
> +static void import_profiles_limit(int pf)
> +{
> +	struct xe_vgpu_blob blob;
> +	char names[XE_VGPU_PROFILES_MAX + 1][16];
> +	const char *ptrs[XE_VGPU_PROFILES_MAX + 1];
> +
> +	for (unsigned int i = 0; i <= XE_VGPU_PROFILES_MAX; i++) {
> +		snprintf(names[i], sizeof(names[i]), "igt_p%u", i);
> +		ptrs[i] = names[i];
> +	}
> +
> +	reset_state(pf);
> +
> +	/* the maximum number in the single blob */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	for (unsigned int i = 0; i < XE_VGPU_PROFILES_MAX; i++)
> +		add_simple_profile(&blob, names[i], 1);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, ptrs, XE_VGPU_PROFILES_MAX);
> +
> +	/* one more, appended */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	add_simple_profile(&blob, names[XE_VGPU_PROFILES_MAX], 1);
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false), -ENOSPC);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, ptrs, XE_VGPU_PROFILES_MAX);
> +
> +	/* too many in the single blob, replacing */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	for (unsigned int i = 0; i <= XE_VGPU_PROFILES_MAX; i++)
> +		add_simple_profile(&blob, names[i], 1);
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true), -ENOSPC);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, ptrs, XE_VGPU_PROFILES_MAX);
> +}
> +
>  int igt_main()
>  {
>  	bool autoprobe;
> @@ -475,6 +753,26 @@ int igt_main()
>  	igt_subtest("import-max-name-length")
>  		import_max_name_length(pf);
>  
> +	igt_describe("Verify behavior of empty blobs and blobs with only version");
> +	igt_subtest("import-empty-blobs")
> +		import_empty_blobs(pf);
> +
> +	igt_describe("Verify that malformed or invalid blobs are rejected with expected error and "
> +		     "without any change to available VGPU profiles");
> +	igt_subtest_with_dynamic("import-invalid-blob") {
> +		for (unsigned int i = 0; i < ARRAY_SIZE(invalid_blobs); i++) {
> +			if (invalid_blobs[i].needs_vram && !xe_has_vram(pf))
> +				continue;
> +
> +			igt_dynamic(invalid_blobs[i].test)
> +				import_invalid_blob(pf, &invalid_blobs[i]);
> +		}
> +	}
> +
> +	igt_describe("Verify that the number of VGPU profiles is limited");
> +	igt_subtest("import-profiles-limit")
> +		import_profiles_limit(pf);
> +
>  	igt_fixture() {
>  		restore_defaults(pf);
>  		if (autoprobe)
> -- 
> 2.53.0
> 

-- 
