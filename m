Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02418606A320
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 06:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QatVi3tG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9EBE110E086;
	Wed,  9 Dec 2026 06:21:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5C2D10E086
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 06:20:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796797252; x=1828333252;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=WJM/H7hm+0L109eyuBgANM+8LU7DrQb+5hKVmhrPo0k=;
 b=QatVi3tG2SqesKfIDUuB+zsr9IpGay4cxfRungT7F6he6J4Q+DxugXwC
 aEF5lnYMF1oQ3HdANszFjWUPbpoBX5x8eqwVS/ZzKN+sbRFrWr9u/Q4iJ
 wP1lit5LJvuZjnf48UoGmGFywYCPtzbv9uGKzzVddO+l+SQdMK1RqbvMg
 2WPRQiu/bDfvPWou5fNBDso1RCkvHcmlMBxWjh9w0xgJNPhq+/hwM+mde
 ByGqNGa9cc5PjaTW7kQcZoksGOng1W3NVqWM5kY88t8NjnDPfcS6nej+6
 FbHQu6JNzMdYJevL7seoC1Bd1WWDmn27VsqnG0bAjduqGAiJiBy8oyqAt A==;
X-CSE-ConnectionGUID: UwDQ9+pxS9Ki5IGwkUbMKQ==
X-CSE-MsgGUID: AtdXAw38Qw6dvXez3Eva0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="290259"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="290259"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 22:20:52 -0800
X-CSE-ConnectionGUID: 6tQ42KJhQYSILqhxEq2EBg==
X-CSE-MsgGUID: TFnjwTQlQiCvJYuq0XAFag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15209420"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 22:20:50 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 22:20:49 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 22:20:49 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.20) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 22:20:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lvYo+b+nDQymfzefEbHlfl1JpFc/PRGf1T8NjmnjLbbDRQGh1yIFgTdrs/T29j7NizF3dSH95vkk0NqVKZFQfruUPxCy2f+3+6UsTDsJSOnOPUwGFEiPPGWbfMHLBwoi+C1X0JovKEVNE7fC3BkPvUlinhGF5ivpGH5RlcKo6MMEMhTsqMci8vRKnwpLPKRgWSbzmQmr115we54Ovr66FmlD7ZGgPnirN2HH1lGkN3dogtIbBEXBRWLgPs9R2+CVNk/0R/0U7/crGvU13v/fQQ5fCoWY602N7IwYnXnqRfcZ4CbqY/N5IzsFZYZMwR+Nduj+F9GBXXmqj0PQsM5oxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WCHgLIy1UJ065QrfF9i3L+4m+DbG59kLPyDNu+f/U0k=;
 b=u5idX9YzGmuslcvfVTCUoHrspruE0lCZ0EqppjCrSZMhkGBLtB7cpSnN+/h4xbn5AZF4tvaSCqKlv6J57F8dl8EwDTgitEOVZhzswb0ps4g9FdYY5z53TVKbFvEnr5G0Tie0Hxe0/CSLHlAaH1dPEInP7DarJ8qUy8EHb32ZlqlsZE7EeCXtRRJwWNKm1f8AaAby0cWEMHLcCoDe8V31xSnYukLRanjDCAwZ2FrqFk5O5jOxXTfe4Gsg4W+kWx1VkcrpR0FB6ZmUhHmF/ioAcHzcUTu3KFRwUf8DkaiYsdiKgq+fBXyg7srT5LpU3tCs0bsR5CI0FyH0o+E4v5TZAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by CH3PR11MB7204.namprd11.prod.outlook.com (2603:10b6:610:146::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 06:20:47 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 06:20:46 +0000
Message-ID: <ac79547c-e5a6-4376-9c80-b01428ceafe6@intel.com>
Date: Wed, 9 Dec 2026 11:50:36 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/4] tests/xe_err_injection: add CPER record header
 validation
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <badal.nilawar@intel.com>, <riana.tauro@intel.com>,
 <anshuman.gupta@intel.com>, <raag.jadav@intel.com>,
 <mallesh.koujalagi@intel.com>, <sk.anirban@intel.com>
References: <20261116145410.1649875-1-ravi.kishore.koppuravuri@intel.com>
 <20261116145410.1649875-4-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261116145410.1649875-4-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0073.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b3::6) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|CH3PR11MB7204:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c4f8b23-129f-47b6-5237-08df55bc8f8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|22082099003|10067099003|261022075727099003|261022115727099003|261009223027099003|261021121427099003|261102123227099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|18002099003|4143699003|11063799006|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: nWQt3fCK21fmyiMPuhJetiwc2NEA1Ziq4k2/azvJW4BecZjsZIp1XB7RddCW6m6OEU/3z1+/JYn+nf9l926JJjlEmKhmE3xx9OODspxOOqalSiO66uh9Uap3xCk9dfTAaIne3YRXfoCzDxw/xx5Nfngcz2cwGfMRSn/iAMN4sXuWY0akrkJMP/eqmVLwpoXJhYlGj4SlDvkGYGWw09ZlZHn5Y8FZe/I9dcklm3y9DUqW8uAnZG0NFtW4p6mXLVR2mw8wzCAwYLAabxzrkRxfeq8tkrXZOI5Hgxd4LxtuFtpIEoIvJJJJB7WvKLQztbtP80j1Q2o9StQRHdnSFuLDPglHtFz2iHzPWF6q45yiifhvBLdHCaFXwWdBDevmG/iMoJY/oO1MWLWuPCK8w28vGV51f8yPdQSkhD3Tl1jUdahoGrIhSjCGeNj7cMW8p79HNLjN+e4NKZfkQ+g1fpZUoSUaKSdVzHXUoy4TSqKvEO3pLaQyUyn6S+ssT7q6rBBXjKy9kdCe4MAjX1bZiAZ22ijrFbz+N8eZOjkgPIbKsjIZHsLKc+IOVMm6ucTn2SC2+2/FZVz524x659OMD30hediWkqHSmce+grEvrABGxfJoO+1i4ajNCkLXhtoEyHBNhPkIO3ZrL0wa1hlXBpAX5+HsgXbaTy/hyIoMbSIUOrM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(10067099003)(261022075727099003)(261022115727099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(18002099003)(4143699003)(11063799006)(56012099006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NDJnUjVVTjJwclA2MFgxL1hzZ21HdmxiZ0plTWNHZnNQYlpTNnozWXMrdVpX?=
 =?utf-8?B?bytNR1h6WThaZ2tTc2xFb25aTVFKS2JOMTF5MktPMkxtSFk1aThCUTJSNER0?=
 =?utf-8?B?b0w0VCs3eGUxeXYxNVoxMEdobGtIVUFoM2tEOEUzMUdYTEo1UzNwNHZoNjA0?=
 =?utf-8?B?c2ppcU5wTGlSZHUvT3JRcmZ1Yllrc3g2bGN2OTVGdUd1TzhGMHJ4c3hNeThE?=
 =?utf-8?B?T3FjMTdjZForZjFKLzdKS0Y4VGpqRXpHZFNpL0M4OGZVTkRnZkJXWnMvclBw?=
 =?utf-8?B?QXpaaDJkVjcxZjJZQW1PTjdsNkRnUG9tbXlOb2syazU1UWZBTlI3ZjRxZE5F?=
 =?utf-8?B?MUNoTXJrdkhQWlZFY09FeWR0VzBSekFIazJ5dHNBQk00VzZKNnFFMEc4VUNK?=
 =?utf-8?B?R1l2SCtMTTEyRUpzZWRRTFY4ZFRGVExVeUFrM3NvNWNpV2tYN212ci9leThs?=
 =?utf-8?B?S0x2dDAycDNNaEtlbVBrZE5abThWUm13b2t0aDRFdE54WGRQMHNEYjNWNVZa?=
 =?utf-8?B?ZDBVMlpZZ2s4RWtWUGdHZHJtZDNQWUgxcEhhdFdhcVBOcW43alZZeDY4bUZM?=
 =?utf-8?B?NTNGL1hiU3RvVWExeXpTT3FXeTNCLytJUjE3ZVN0MGpVbUp2OENKSWJPNTJs?=
 =?utf-8?B?NjVMRkxQM3V1dFljWmpBek5tYTkrYzVBWC9UR0hYeWZrSkJoTG5Ld3JVb09W?=
 =?utf-8?B?SXo1WTFFYnAwRnl3L2t5NW5lKytEeEFhbDVET29rU0Zua1krK2gzSFhJTU9Q?=
 =?utf-8?B?WjJzQi9SUFRjVTRnUjEvYmg2c2kwY0RYTEo5RWtNQ0wxbEVGdFpicU5Qa3Bv?=
 =?utf-8?B?ZUhLblhTdDEvZllWbzBkY2E3ZHlBYlI5cDljZ0RPdzNZQWRpa2JCWldTTlln?=
 =?utf-8?B?blQzUVJDMnA5VmFhVW4rdC9oellOR2g4ekFqVktPNUIwbGxjNTRyQ0NZeThN?=
 =?utf-8?B?TTg4VTJ2YmowOG9wNzlVUGhJbDJDVk5nem9Qd1FQOUM4VFhRaGVQaHJ4eWRP?=
 =?utf-8?B?clNibjN3YUttN2pWUkQ0UUdoT2ROMllSYTZHRXdlanJSSUcxZ1prUER2bHJZ?=
 =?utf-8?B?YzJZWjRlekV4SDNkczh1NENCYzZEcnVXT0ZUcGZ0WTMwMDJORGpNZkJSblV0?=
 =?utf-8?B?d0hWOWYwZkw3a0l1a1pYZ0RhUnRuQXhMUTB5VGg1dm1hUXNXZnEvalJYYTRj?=
 =?utf-8?B?UklWdzV6U3U0TVozbm1ielEzSWZuMFRMNE91NWRBOTJVekZ6b3hjTTdlVWdF?=
 =?utf-8?B?SVpSeklQeHpkUGVaTWNMUTFKeU45Mjg1YWw3S1NqbTlaeGZZVWNlcTF0Y3Ry?=
 =?utf-8?B?VjhJN3QxQzR4aHpsUmpGNENNUTF1bUtPQlAvU1RLQXE0YTRvenBmRXNCbzcy?=
 =?utf-8?B?dDNvOXJUOFZDSWk2L25ha1JlSEI0TWZ5cmhKS2RzcTg0QXh5dHlRL1JXakVC?=
 =?utf-8?B?a0VsYTFqcnJzQUp1TkNkMkx1akpvSmlOTGlRdnpZUkZ6alFYeU1vSnkzem5Y?=
 =?utf-8?B?cXRFbnd5eXpXR1JoenNKTUQ2NVU2UlJtOEVRcGVpZVRNeFZrMlo5UHNaSFY2?=
 =?utf-8?B?VFNqbm1ISkJvaUJ3dTl1eEE2YjBuQ2loS0VUWmlFTjdSYTJVMk95ZW14blho?=
 =?utf-8?B?SVVVZ1BJQ0V1bnhncmxicFQzYlM2dUJMQzdiOVNOOGkxY2I3Z0VSaEoxa0RF?=
 =?utf-8?B?Z1A0eVlmZ1ptMExSWDNNMVNQNUI0ZHoyZGhkRmoyUHY4OEFVNHVyRWg1bFli?=
 =?utf-8?B?QytjanF2b2ZhUnh0SDBxMEU5eGN0LzRGL09jWndvNmUzT1JwcUF0MGJxbjha?=
 =?utf-8?B?Ky9OZzk1enEvdHpEc0VBMmowdS8rUUdYTzZxQVFRREN2NysrbGZobm5jSE9m?=
 =?utf-8?B?V3I4ZThvNFU3MmlPQSs5YVFaaGZYbFBlUzMraHJjNzdvK21iVGZ6WTVHUFg3?=
 =?utf-8?B?c0dnSXBFWGpHYUUyNVUreU5Zdnd6a1RLNC90MTczeGpIek5nckk1blpEMjNK?=
 =?utf-8?B?MGRreFB4L3VOdHN3R292NlZsM0tzVzk5MUJEU3F3M1lPcDljUlhaM2d5aWUx?=
 =?utf-8?B?RGE5cGVDdFRKelF6SkhmZkp4S29LSkFnMjJhVjE3bTRoNW5UNnQvdGd4UzdP?=
 =?utf-8?B?cklzQlVkYThRdC9FejFuZ2VSWENTUktPd25sUU4rYkJNdVZ3NmYvdG9ZTW12?=
 =?utf-8?B?TTVDVm1oNXp4LzFUZWl3NEp1WHdpKzQyVUtzVFA0STI5Sk94VlhyYnF5V1ZK?=
 =?utf-8?B?di9OUUgwckVveXp6Y3IwY2tacVVaUjlyUlh2OTg5bm5HVk1hRGt3SHVpNWlx?=
 =?utf-8?B?cHMvbjE5Q21zR2JwQXIwL3hkcy9nMjI5dDI5YzlDSmVmZTRWZHFST091U1o5?=
 =?utf-8?Q?ndRHsTfg3It6N/68=3D?=
X-Exchange-RoutingPolicyChecked: H0mYj676qHYmEymsSH72q6TQqAnyGguNFsbxFq1TN7A4sPubgJmLDiCd0Bdjo4muz7xPVWNioj+tQIzHLgKBf2jkjrWsgznb0TnlKqrMqEgxF+8G/Q3WsBusQyswLmdPYPBiPENBba1JKmqYng5v17xhZA5e5Z++QmIau+4+K0hwY56NRF09TB6UcFtM5bKemdylwrLtv8AhN/NtlfbJ5+mu6QOJ8WLiHD3hwiEJ9tENvrNDIGJSWl+Jkcp2cBzNUhIYOc9nBCskAcU1Yyh2tvnUzkB3/NIYx5h7rCxEfBeun/JRL8Al3Ah/39wSJe/4uPZn5PKl7W4ejB2alo4DRQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c4f8b23-129f-47b6-5237-08df55bc8f8b
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 06:20:46.3632 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +vCzSL6j/fgWkqcnuuIg3V/iCn6jw+yxgtbEJ0hVZXire85+XmbbYg8Voy7t31zWa0eC5rWV/hpW4lyLDylNDQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7204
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ravi,

On 16-11-2026 20:24, Ravi Kishore Koppuravuri wrote:
> Add the cper-record-header test to capture the xe_error_cper trace
> event and validate the CPER signature, revision, signature terminator,
> section count, severity, and record length.
>
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
> v3:
>    - Added support to read the error counter before waiting for the CPER trace event
>    - Cosmetic changes
> ---
>   tests/intel/xe_cper.h          |  21 +++++++
>   tests/intel/xe_err_injection.c | 102 +++++++++++++++++++++++++++++++++
>   2 files changed, 123 insertions(+)
>
> diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
> index 706c63715..ff061d35b 100644
> --- a/tests/intel/xe_cper.h
> +++ b/tests/intel/xe_cper.h
> @@ -18,4 +18,25 @@
>   /* Timeout waiting for a trace event to appear (seconds) */
>   #define CPER_EVENT_TIMEOUT_SEC		10
>   
> +/* Standard UEFI CPER record header signature: "CPER" in little-endian */
> +#define CPER_SIG_RECORD			0x52455043U  /* "CPER" */
> +#define CPER_SIG_END			0xFFFFFFFFU
> +#define CPER_REVISION			0x0100U
Could these names be made more specific, e.g. CPER_RECORD_SIG_END and 
CPER_RECORD_REVISION?
> +
> +/* CPER error_severity values (UEFI spec Table N-3) */
> +#define CPER_SEV_RECOVERABLE		0U
> +#define CPER_SEV_FATAL			1U
> +#define CPER_SEV_CORRECTED		2U
Only CPER_SEV_INFORMATIONAL is used in this patch.
> +#define CPER_SEV_INFORMATIONAL		3U
> +
> +/* Intel Accelerator section type GUID string representation */
> +#define INTEL_CPER_SECTION_ACCEL_GENERIC_STR \
> +	"ea9d8f84-4258-5227-8028-b9b13e6d58b0"
> +
> +/* Sizes from the spec */
> +#define CPER_RECORD_HEADER_SIZE		128U
> +#define CPER_SECTION_DESC_SIZE		72U
> +#define CPER_INTEL_PUB_HDR_SIZE		328U
CPER_SECTION_DESC_SIZE and CPER_INTEL_PUB_HDR_SIZE are unused in this 
patch. Should they be moved to the patch that uses them, or marked with 
a TODO?
> +#define UUID_SIZE			16U
UUID_SIZE is a generic name and may clash with other headers. Would 
CPER_UUID_SIZE be better?
> +
>   #endif /* XE_CPER_H */
> diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
> index 0b50effb3..747a727bf 100644
> --- a/tests/intel/xe_err_injection.c
> +++ b/tests/intel/xe_err_injection.c
> @@ -848,6 +848,99 @@ static void test_cper_validate_tracefs_event(int drm_fd)
>   	igt_assert_eq(buf[0], '0');
>   }
>   
> +/**
> + * SUBTEST: cper-validate-record-header
> + * Description: Inject a correctable hardware error and verify the CPER
> + * record header fields (signature "CPER", revision 0x0100, record_length,
> + * section_count >= 1, error_severity) by reading the xe_error_cper
> + * tracefs event output.
> + */
The igt_describe() text below differs from this one. Should both use the 
same text?
> +
> +/**
> + * test_cper_validate_record_header - inject a correctable error, capture the
> + * xe_error_cper trace event and validate CPER record header fields from
> + * the cper_raw hex dump:
> + *   bytes  0-3:   signature == "CPER" (0x52455043)
> + *   bytes  4-5:   revision  == 0x0100
> + *   bytes  6-9:   signature_end == 0xFFFFFFFF
> + *   bytes 10-11:  section_count >= 1
> + *   bytes 12-15:  error_severity in [0..3]
> + *   bytes 20-23:  record_length >= CPER_RECORD_HEADER_SIZE
> + */
> +static void test_cper_validate_record_header(int drm_fd)
> +{
> +	char *event_line;
Should event_line be initialized to NULL, so it can be freed safely on 
every exit path?
> +	const char *cper_raw;
> +	uint32_t sig, sig_end, rec_len, sev, counter;
> +	uint16_t rev, sec_cnt;
reverse-xmas-tree order?
> +
> +	igt_require_f(is_dir_exist(XE_CPER_EVENT_DIR),
> +		      "xe_error_cper trace event not present at %s\n"
> +		      "(kernel xe driver may not have CONFIG_TRACING enabled)\n",
> +		      XE_CPER_EVENT_DIR);
> +
> +	start_cper_tracing(drm_fd);
> +	counter = get_counter(NODE_ID_CORRECTABLE_ERROR, ERROR_ID_CORE_COMPUTE);
> +	if (counter < 0) {
counter is uint32_t, so counter < 0 is never true. get_counter() returns 
int, so a failure (negative value) is never detected. Should an int be 
used here?
> +		stop_cper_tracing(drm_fd);
> +		igt_assert_f(false, "Failed to read error counter after injection\n");
The message says "after injection", but no error is injected in this test.
> +	}
> +
> +	event_line = wait_for_cper_event(drm_fd);
> +	igt_assert_f(event_line,
> +		     "No xe_error_cper trace event received within %d seconds "
> +		     "after injecting CSC hardware error\n",
"CSC" does not match the ERROR_ID_CORE_COMPUTE used above. Should the 
terminology be consistent?

> +		     CPER_EVENT_TIMEOUT_SEC);
This path asserts without calling stop_cper_tracing(). The tracefs event 
and cper_on_query stay enabled after the failure.
> +
> +	igt_info("Captured trace event: %s\n", event_line);
> +	stop_cper_tracing(drm_fd);
> +
> +	cper_raw = parse_cper_event_field(event_line, "cper_raw");
> +	igt_assert_f(cper_raw, "cper_raw field not found in trace event\n");
event_line leaks if this or any later assert fails. Could free() be 
moved before the asserts ?
> +
> +	/* signature: bytes 0-3 LE == "CPER" */
> +	sig = hexbuf_get_u32le(cper_raw, 0);
> +	igt_assert_f(sig == CPER_SIG_RECORD,
> +		     "CPER signature mismatch: got 0x%08x, expected 0x%08x\n",
> +		     sig, CPER_SIG_RECORD);
> +
> +	/* revision: bytes 4-5 */
> +	rev = (uint16_t)hexbuf_get_byte(cper_raw, 4) |
> +	      ((uint16_t)hexbuf_get_byte(cper_raw, 5) << 8);
The offsets 0, 4, 6, 10, 12 and 20 are magic numbers. Should they be 
named macros ? The same 16-bit read is repeated here (and again in the 
following test). Would a shared hexbuf_get_u16le() helper, next to 
hexbuf_get_u32le(), be better?
> +	igt_assert_f(rev == CPER_REVISION,
> +		     "CPER revision mismatch: got 0x%04x, expected 0x%04x\n",
> +		     rev, CPER_REVISION);
> +
> +	/* signature_end: bytes 6-9 */
> +	sig_end = hexbuf_get_u32le(cper_raw, 6);
> +	igt_assert_f(sig_end == CPER_SIG_END,
> +		     "CPER signature_end mismatch: got 0x%08x, expected 0x%08x\n",
> +		     sig_end, CPER_SIG_END);
> +
> +	/* section_count: bytes 10-11 */
> +	sec_cnt = (uint16_t)hexbuf_get_byte(cper_raw, 10) |
> +		  ((uint16_t)hexbuf_get_byte(cper_raw, 11) << 8);
> +	igt_assert_f(sec_cnt >= 1,
> +		     "CPER section_count must be >= 1, got %u\n", sec_cnt);
> +
> +	/* error_severity: bytes 12-15 */
> +	sev = hexbuf_get_u32le(cper_raw, 12);
> +	igt_assert_f(sev <= CPER_SEV_INFORMATIONAL,
The check accepts any value from 0 to 3. The test targets a correctable 
error, so the exact value could be checked instead.
> +		     "CPER error_severity out of range: got %u\n", sev);
> +
> +	/* record_length: bytes 20-23 */
> +	rec_len = hexbuf_get_u32le(cper_raw, 20);
> +	igt_assert_f(rec_len >= CPER_RECORD_HEADER_SIZE,
Should record_length also be checked against the raw dump length, or 
against CPER_RECORD_HEADER_SIZE + sec_cnt * CPER_SECTION_DESC_SIZE?
A bare minimum check may miss a truncated record.
> +		     "CPER record_length too small: got %u, min %u\n",
> +		     rec_len, CPER_RECORD_HEADER_SIZE);
> +
> +	igt_info("\nCPER record header status: OK\nsignature=0x%08x\nrevision=0x%04x"
> +		 "\nsection_count=%u\nerror_severity=%u\nrecord_length=%u\n\n",
> +		 sig, rev, sec_cnt, sev, rec_len);
Could this be a short single-line print? The leading and trailing blank 
lines make the log noisy.
The setup is duplicated from test_cper_validate_tracefs_event() and the 
following test, i.e. igt_require_f(), start_cper_tracing(), 
get_counter(), wait_for_cper_event(), stop_cper_tracing() and 
parse_cper_event_field(). Could a common helper that returns the 
cper_raw buffer be added?
> +
> +	free(event_line);
> +}
> +
>   enum xe_err_injection_type {
>   	XE_CORE_COMPUTE_UNCORR_ERR_INJ,
>   	XE_CORE_COMPUTE_UNCORR_ERR_INJ_POST_RECOVERY_WL,
> @@ -881,6 +974,7 @@ static void inject_error(enum xe_err_injection_type injection, struct xe_mmio *m
>   
>   enum xe_cper_test {
>   	XE_CPER_VALIDATE_TRACEFS_EVENT,
> +	XE_CPER_VALIDATE_RECORD_HEADER,
>   };
>   
>   static void run_cper_test(enum xe_cper_test test, int fd)
> @@ -889,6 +983,9 @@ static void run_cper_test(enum xe_cper_test test, int fd)
>   	case XE_CPER_VALIDATE_TRACEFS_EVENT:
>   		test_cper_validate_tracefs_event(fd);
>   		break;
> +	case XE_CPER_VALIDATE_RECORD_HEADER:
> +		test_cper_validate_record_header(fd);
> +		break;
>   	default:
>   		igt_info("Invalid CPER test specified\n");
The default: branch only prints "Invalid CPER test specified" and does 
not fail. Should it be removed or turned into a failure?
>   	}
> @@ -944,6 +1041,11 @@ int igt_main()
>   	igt_subtest("cper-validate-tracefs-event")
>   		run_cper_test(XE_CPER_VALIDATE_TRACEFS_EVENT, fd);
>   
> +	igt_describe("Inject a correctable error and verify the CPER record header fields in the "
> +		     "xe_error_cper trace event.");
Could this be shortened and use the same wording as the sibling 
cper-validate-tracefs-event subtest?

Regards,
Soham
> +	igt_subtest("cper-validate-record-header")
> +		run_cper_test(XE_CPER_VALIDATE_RECORD_HEADER, fd);
> +
>   	igt_fixture() {
>   		xe_mmio_access_fini(&mmio);
>   		drm_close_driver(fd);
