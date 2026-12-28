Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62389606A31F
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 11:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bV8F1M3L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05A4710EDD9;
	Mon, 28 Dec 2026 11:14:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56B3E10EDD9
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 11:13:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798456406; x=1829992406;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ZfI6HApivEXrsWQvgcfWU26boPABC+UpDToAuGwzZJw=;
 b=bV8F1M3Lie0rpvQQLiDVxjp55BSaijiMFYilFo8cwinQqDxGCtNWc4+O
 tJO+U8/m78TLSgA3/wbQPNYpWdFUwd6Uwzf/yzYg8EvF7AQnJ0fdBi2Ov
 Mv/vIXoFKoZ98pA983xlwQvxtjD70Fg8hGuWXZ1eWr56FwjyUaoaTReOC
 26ISUjTKW2N19i40VZyyaaq420fcMk8OaIh09F4HJop5r0/Vs5zI8BZNz
 CLarG48iHOo+j4aQ94mdrmxO5VCJoga+yoE/ctEY3XJuN/MKj4ZaaPetT
 OvgZhvoc3HN14jSEi9lj6udtwRwOsH73KQD9ewKs7Y25cwqQTW9wCBCfw w==;
X-CSE-ConnectionGUID: SXP7mTuSTtm1nsqG7d+p6w==
X-CSE-MsgGUID: CxEjU26tRFqYqtY7fGq1dw==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="6996826"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="6996826"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 03:13:25 -0800
X-CSE-ConnectionGUID: mH487DAOQeiktm5pvFXsXg==
X-CSE-MsgGUID: BIhvrmSbRwiBxODqUFrY+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="19987812"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 03:13:24 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 03:13:23 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 03:13:23 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.14)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 03:13:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rtpPAgib7XAwIuoHBZIaYha3UpStYugktwV1r6VQlrUv2lwLHnbntIHV2Nagcxptm4lnTLB/qIJ1CDMY/w6VmsSxKIo6sh/LkKgTUARNSEaPnKTK88oVZbHIRVfzBmZmxJwfnJSH8WfFEmBPFCn7fFENi0gJxQOyreeyL08I1P0zvgcPcUCyIKKZH+aelFcJ5R/G22JJkjBVIr2/h30jyRqZINvvdupOUIlRRwsRlNgNdRtFVZpivdNLjiLRdD3ov9cjjSGHtvd63jl3utm181RhhFeLGfTzQ8ugev0Fj2Rw1zszsLdtGPzj3jzAOWJ58axA2CmZv/75eE4wB4SGVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZfI6HApivEXrsWQvgcfWU26boPABC+UpDToAuGwzZJw=;
 b=UCX/vo1KTKCAcT/DI+U0uy5VHogamyFJcwnX9WEnc6jPPPN81PgkRBPdbId/PYhLQf9Y757e+WD5EjRBV3PYRlktCbrtWQOcRdimAtQL1DRE1WszjfK6HDgChFQ89F0QyvZTvBKZWQgTzRLj8dZj1ofUnkS+d/AUl06HffsiNUeHvc2yUvC7MnTtoHDuUsCjIL4bbihgnaqS4LFdsFxPf4+jeUJqvmtFxI+KSGvpHiFQGCiv5ta2N2MKROEuRg7ZqWV+Did56Ja04AEVKcIol8LMrle77MJLz3qwgBS9fHgq3h9HoP1QCxjeg5rRnPLCejQWlA6SwxEpO3PmBCstxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7651.namprd11.prod.outlook.com (2603:10b6:8:149::8) by
 SABPR11MB9940.namprd11.prod.outlook.com (2603:10b6:806:4ee::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 11:13:21 +0000
Received: from DS0PR11MB7651.namprd11.prod.outlook.com
 ([fe80::901e:b308:292b:1b2f]) by DS0PR11MB7651.namprd11.prod.outlook.com
 ([fe80::901e:b308:292b:1b2f%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 11:13:21 +0000
Message-ID: <75518dc6-ac1a-4799-90cf-e0090358a749@intel.com>
Date: Mon, 28 Dec 2026 16:43:13 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t v5 02/11] lib/igt_tools_stub: Add igt_gettime() and
 igt_nsec_elapsed()
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, <sebastian.brzezinka@intel.com>, "Gupta
 Anshuman" <anshuman.gupta@intel.com>
References: <cover.1796078753.git.rodrigo.vivi@intel.com>
 <2087f327b8acf8c77a9f3747565382c641d63262.1796078753.git.rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Koppuravuri, Ravi Kishore" <ravi.kishore.koppuravuri@intel.com>
In-Reply-To: <2087f327b8acf8c77a9f3747565382c641d63262.1796078753.git.rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0104.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b5::12) To DS0PR11MB7651.namprd11.prod.outlook.com
 (2603:10b6:8:149::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7651:EE_|SABPR11MB9940:EE_
X-MS-Office365-Filtering-Correlation-Id: 53aa9f28-e6d4-40f1-7475-08df64d3952e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|11063799006|4143699003|56012099006|261009223027099003|6133799003|18002099003|22082099003|261022105027099003|261102123227099003|261028144727099003|261021135927099003|261026121527099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: URNN4kRNbQqYSjcq2opO1D3BkZq+cWL4ShgW/GMlrGpdsmJdnUoR/l5bk8JWdSvul2jxH6e8uYnfRxITGAKCGyEYB+HA4CgggXPY+/NM0WyBgw/jfvpmJHC1fFkeRLIG7XFaruiTn1GskuVRwerA2EyJaMloiAOxymryMdULAqMFSlc0l7W5x6/vDm4uBaBWWkuuncMTIsvkOqcwPren+nda+QsdloMv5hoA9FEfmCnkoukeznP2gjXncZVnS6UaunDwJSQep5wWRvZISmzqq0zIUOQudGUYw7xJ/Hux9BMM/TE+rk2G+pLFqLB0Xj+nweikHvliQuMUyjw4Jd0+UgE4PvLC+uC9y0lYu0+Nv3LiJRx+9b3H9afOrcmVOsGlBMgQoae21n1WtvetmSndf+oTn9LXGlykTBFQmvfNP+/kWostBR+yn6in+UomVi2gmsWoApv+/BUge0p1Z9kje2fBSX+r89jSC0M2dgqcu5J2xl/kjQ2/zRrCPRQxhWq2DZxqXuziRyD9Nh25Mk+YYYgL/5v7VOCBVZKyjI816i7HDMZd96kRBz/mFbrBiJaglQu8iQz5wrfk9HFbiEo/RemhY1kU/gqYGwtYwdtBgVGiydYzM3IMW+BWW1ob1mjS7Cy/SLNjZ0mboytFmo3B022B5ZIx73i2RtDWWJ/NH48=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7651.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021135927099003)(261026121527099003)(261026140227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ck5hSk5pMUJQZnhUMW5Lb25vaTBWSjNlS05VRm0wcTVFMXB4YXhxMXJGckRZ?=
 =?utf-8?B?VXZrYUZaS0JUTjNzTUtxRVJobmFGa2RJZW1pY1N0VG01VWRHTWlENFltU0FE?=
 =?utf-8?B?bVA0TXY4dG9zWWw5SHQ0aTBRN3Z5Z1JJYmlrZWN1ZVhuMzd4U2hVejJ5T2dt?=
 =?utf-8?B?NkhWQm1mZUUySWlxS2toVEc1K3ZmT05PNndUU3BnVWRnVWVoWlo0N0d3MzJS?=
 =?utf-8?B?bGV1MjVzbWZkSEhoNlNOWjVxcVBaaXpTMEoreDFuK05XNmdIOEFibnFNalVm?=
 =?utf-8?B?N3U0NW95TFZYMk1mTDJtZlJrdUVONjQrZkZJMmRoTzR5d3FadUd0YmJuWHQw?=
 =?utf-8?B?NU5RZmdiVW05cmJjaTZ6alRHWXEvU1Q1bENJZjg5cWdncWRaeElFcnJ5VXNr?=
 =?utf-8?B?eEJ0YlU5TlhoalBBRTMrb04wOTI0Y3ZLWVNRZVFWRldHRndYUVc3ZG5DT1Ex?=
 =?utf-8?B?aldvazVrL20vU3JYMVYxdC9GemFQS3lSRXc3Vk5GRTRYT1podFprTkNwRkh0?=
 =?utf-8?B?YmZIaTlYY1o5OU1xcVhXVlZZLzBwQkdOd1hZUUh1MVBKaFltM2NmT1lQVG5i?=
 =?utf-8?B?QUsrMmw4T3gzM0FpM25SR0pBNHlZeGVrckZEL2RMbjFIeU5EaVdpNnFtcXps?=
 =?utf-8?B?b2hTM2hBQVNjTmpPWkI5UlhTNlB4L3pqQTN2MUlkc1pZWTk5VXNiNUgrS2NE?=
 =?utf-8?B?Ty9EMkFURDVxL0lQcHlwL09uckFDclVjMXBTM2prbXh1M0dweGduM2tzVmFw?=
 =?utf-8?B?dDQ0SzJENmJEaVNvNGs3RnIrWmtTS3NwY1JzZzNRa3pIS21jVWhNRmU5V0I0?=
 =?utf-8?B?QW9xSDNMWVgySW9oSEdIZk82alYyZ1dibm5BVmVnSEZUa3B3c3ovc3plQjFX?=
 =?utf-8?B?Q1lFVHNsTkZyYlI1VmsrdlEwTVVScFk5TmRKNDQxWW80bUZOSWJUZENaT2s2?=
 =?utf-8?B?L0FJT1NFbVFPdS9lRWI3WWR4aDZnTFhpN0E5d0ROTFJxR01pbGYweUZraHRj?=
 =?utf-8?B?OWhxUWVLVjdoQTN6VzJhTWt1WXJzeDNUM29mL0xDa0ZHTUphVjZRUmlGc3Ar?=
 =?utf-8?B?TklOZDdHYmZEOURYc3A0cHA0SVNlRTdhWDROL0RmZGpCeWRYNG5kU3hQYytT?=
 =?utf-8?B?ZUVLa0g4VDEzY3VubVpvdTN0RnkxcHVzc1doNS9GMlVjTkFLQjhQM093QkZH?=
 =?utf-8?B?OVNQRjFWWUZDTnRFNXg1QlE2Q1VlZnJWd2FYbzJMelpKQWxZYXJaWVNyWWZR?=
 =?utf-8?B?QTd4dXhZd3N0czB6Z3N3RUJlMCtES2x5OWRNaXYrVzRpSE5aSUhkTExBUDBN?=
 =?utf-8?B?UFJvWGxERkk1WnorV0tqSjRuUk1ycDFQYm42TDh5TElqMmh1U1N6VlRpK0k0?=
 =?utf-8?B?UDRLYnJJR1h4MWZ4Wld3ODhnRWtzZHhraGdIdXdkdXJSY2lEdWplTk5adGlq?=
 =?utf-8?B?bmJWTG0zbjltdHRkVWMyekV1SkZoWXJ3dnlrRmhxMGt2aFVwaU9scERYRndz?=
 =?utf-8?B?ZWw5dlloRmFVS2VqMThQS1U1QStMYkxLeU1qQVJlbmd1UUU5ZEE0WnR5d2RU?=
 =?utf-8?B?M05PLytrNEl3T3gwTzFCbTRySk9Ycy9GWndvc1F4bnMzWkxkTzBrWmZ4b3Vy?=
 =?utf-8?B?b3Bub2Z4S2sycU5rTm5GZkNOa0ZDNFpOVEF2WVRINlJQdnRuMDlrcEd3cjJo?=
 =?utf-8?B?Rm1XS0JlL2pxWDk5QmU3YXhiWG10NjlJMUJ3YWdRL25tRm1rZ1VuckkzTzh1?=
 =?utf-8?B?U1k4aURDMlk1ZGRmbkVFMkZQci9JbGR3SnlZaU9Ba2lIU09EQVorYnNiZ2NK?=
 =?utf-8?B?ZUo1WjJ5UyszMWlScHBnZHpSa0JtMkE2RFVWbGVkckJtd3BGWVVBQ1B6STMx?=
 =?utf-8?B?WWpBdDdTQVc1YUlaTE42QWM0YVBWQnBDUDAzNUxxTmpNN2htenhIOG44TTF1?=
 =?utf-8?B?N0ExeTVxWFpjYUJXbi9pMGtQY3hqTG5xZUpsWklyY0NwUWMxZXl2Nzh4RVBq?=
 =?utf-8?B?RERldjZoS0pad1NZSkdDZFFQdDVySktvZERFeFZsTWJvMG94eHkwNk0wUCto?=
 =?utf-8?B?SThLRWtjd3k1K3V5WXdYNnMwR0Zwa0xJL3c2azR0empXZEo5SkxWQkVEUjND?=
 =?utf-8?B?WXZOVExTempFN3c1Y3UrandISldqN05BM0FTWHVua00ySW4xUlZ1MjRud2J1?=
 =?utf-8?B?M0JpRTE1WHprOS9EWHFpeFJJZGFjeFhmNnptV3U0dzZRbzk1bTRMeXYxeGZr?=
 =?utf-8?B?eWZtUzlTV0t2TVJzR0g1Ymp5ZTVoUTlsd0RtNUUyWkszdGsxRnZVd29MMDh1?=
 =?utf-8?B?M1BjcDVvdXB6ejU2dURRbGdRMnlzYU44WEVmUFp0dGZ6YjQvbXYwTmxZbVlI?=
 =?utf-8?Q?0uhOxXKbdVEEr2kFe7L9c1tQnJ9KWpOuhIvZZ?=
X-Exchange-RoutingPolicyChecked: dOenUaHEuydlX99STcqBdQMKSjlSxYI32mWMqxqvY+JHuycBYxLC83epc4p5tJ9hBvxh7MqKZQ0KvTEWJNDCKTXHqoEn2z3U4M3Y2Rl/6YG8nqpBqPgwlyzYfVnk4IDMT6Lir24P4Q8tThg2IZONlpGGmVUWYRJR0qv+uu+b5nzT9T0Eoc6wZ2/+kxKTaO/10PiG2YCnRKcyYJjeM6xafkdjnV/lmzllHs+QoE5ImOzU/tNBFDiDG7prIlCPKe2UKlFlYpSEqbh/f6gRdGMNV75glsGrtptIXbZM+9bV7VtCu89PelVz29rolpbAb9KiT/nCwl2vZ2uKbEM6rPIlLQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 53aa9f28-e6d4-40f1-7475-08df64d3952e
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7651.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 11:13:21.4761 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3QgqJdEBBvxi3dZCwJ8DpBApf/rM0nYTg9tcMXnzpPsmAVTopZuwk5PFXjT9G3HhgEfpK9YOLgTuBN10ZZgdzX3enVB8cpcHB0UArQN4tgkQrbgQHv6haTYsYUgTh9jz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SABPR11MB9940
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

Hi,

On 01-12-2026 06:43, Rodrigo Vivi wrote:
> Add tool stubs for the monotonic time helpers, so tools linking library
> code that uses them do not need to link the whole igt library.
>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   lib/igt_tools_stub.c | 22 ++++++++++++++++++++++
>   1 file changed, 22 insertions(+)
>
> diff --git a/lib/igt_tools_stub.c b/lib/igt_tools_stub.c
> index 21dc53f3f..ca1e07407 100644
> --- a/lib/igt_tools_stub.c
> +++ b/lib/igt_tools_stub.c
> @@ -28,6 +28,7 @@
>   #include <stdlib.h>
>   #include <sys/stat.h>
>   #include <sys/sysmacros.h>
> +#include <time.h>
>   #include <unistd.h>
>   
>   #include "igt_core.h"
> @@ -118,3 +119,24 @@ int igt_open_forcewake_handle_for_pcidev(const struct pci_device *pci_dev)
>   {
>   	return -1;
>   }
> +
> +/* Stub for igt_gettime: read the monotonic clock. */
> +int igt_gettime(struct timespec *ts)
> +{
Can "ts" be memset to 0 before using it
> +	return clock_gettime(CLOCK_MONOTONIC, ts);
> +}
> +
> +/* Stub for igt_nsec_elapsed: nanoseconds since @start, which is set if unset. */
> +uint64_t igt_nsec_elapsed(struct timespec *start)
> +{
> +	struct timespec now;
> +
> +	igt_gettime(&now);

return value of igt_gettime() is ignored here. in case if igt_gettime() 
fails, "now" will have some garbage value and which is being assigned to 
start; leads to random (garbage) start time

Thanks,

Ravi Kishore K.

> +	if ((start->tv_sec | start->tv_nsec) == 0) {
> +		*start = now;
> +		return 0;
> +	}
> +
> +	return (now.tv_nsec - start->tv_nsec) +
> +	       (uint64_t)NSEC_PER_SEC * (now.tv_sec - start->tv_sec);
> +}
