Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA15606A32C
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 23:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BODbZJvr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8036610E158;
	Wed,  2 Dec 2026 23:15:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 330A210E158
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 23:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796253261; x=1827789261;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=3H13Wz/flA7qEuzOmemHfK1cJYtJL6n41s8mbWlbo+w=;
 b=BODbZJvroLphmxyJWkxWayddHUU0L+LEd5svFCRGoDTUfRXAORe0zpq3
 70jGYs8AZ2AnBquncxhkca5lCOJ8V7ICdNjl75KWQu2Bct+CXViCCklKh
 bBV73P92PNrJ7iq9h85DRbBIRUe0nazq/b6FAevUIez0QJH+cXnaM6bXv
 UVi1KsnVsX7z2+lE3Nld7TuPN4CuUE1NIEfDGp9EWCXK4FSvgcKDXMs8/
 Grqz1ODpHP1YOQUB3zi1OnnSvQ50AeKshZCaUuxneQeRN7H3VSwbnv9d6
 ymy4KWk23R26NM6eRJ54UQ7oDLnOXVhZGS1oIHb9noR9Jet0f8eWrNgAZ A==;
X-CSE-ConnectionGUID: Vx/sou7FRmasoFu0SSB7dA==
X-CSE-MsgGUID: 1cmmrkElSgGxPX5CEXRSgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5204018"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5204018"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 15:14:20 -0800
X-CSE-ConnectionGUID: lDlfCXHaS0S+uHIpP3n/JQ==
X-CSE-MsgGUID: O/2EsNu+T3aLkLnBuRjdcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13955625"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 15:14:20 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 15:14:19 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 15:14:19 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.35)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 15:14:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SHjRlZgNsJGFNMEJ2lhvMP7wuieUthEKLPKjFsapRvdnPvc8sHFX0WS7UOELJHMldorR7Dksbd0w+JJEZRewn0Eus48hS2F+RulHDaj2d+vJDU0ZVGOnRz94+aPdGeRzmG9Iaqi1Tm1XyXRbJrduV6WCaJx6HepLCtB4Eb0xqEwUxQdbWJ5Pe6IVm87GSh/GmHXjvTuRitNPaPrW9NMe+X0yCKAuWy6H8vSjHOtpQL9TJmCtYs1hiuI5oBxF9N2VQJ8ihkKhrKcTddnePIHPvuyqPso7uDNo2/Xf9XQ3MsA2zhO8wKh7l5Bx3qPWDV6EeGYy9XMiFEsvgrwgYbLv2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3H13Wz/flA7qEuzOmemHfK1cJYtJL6n41s8mbWlbo+w=;
 b=C9FKIy/QLvpCh6x/tQqZ/jM5/nLPVX+hVMqnJSACHsgB3Xv6+wOW2MohQclu+v+Rs0tFmXNN4QI60lu8XpCYStjY8LEu+GOH7uEKEhJ6AFT31LSy2NviHtOKMsenXB1nGueJ4gyEeW8F2XFC2Iht2dd3SRfs4o5/2cTDyC3YXHeMJqm+vWi4j3quUNV38+0C6Yq/vWtsWG62XZjYT8pXSi4yRIt4HZJx/abZdEJzgDTUs2bmbpfFDPRzXXD5Etb7zXuLCjF+XcG3tcfuT7ZFu3GkoZMoARjeQsl+HRfkImBb/3info/llOlyQjWzDXYjinPHV/Iewr80bK+2dSXEaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS3PR11MB619106.namprd11.prod.outlook.com (2603:10b6:8:43e::11)
 by SJ0PR11MB6743.namprd11.prod.outlook.com (2603:10b6:a03:47c::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 23:14:15 +0000
Received: from DS3PR11MB619106.namprd11.prod.outlook.com
 ([fe80::3637:8d63:f875:b4ee]) by DS3PR11MB619106.namprd11.prod.outlook.com
 ([fe80::3637:8d63:f875:b4ee%7]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 23:14:15 +0000
Message-ID: <632064b7-4384-45a6-b233-6263490f03fe@intel.com>
Date: Wed, 2 Dec 2026 15:14:13 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] tests/intel/xe_pm_residency: Wait for stable C6
 before measuring
To: Zongyao Bai <zongyao.bai@intel.com>, <igt-dev@lists.freedesktop.org>
CC: <shuicheng.lin@intel.com>
References: <20261119005009.364632-1-zongyao.bai@intel.com>
 <20261119005009.364632-3-zongyao.bai@intel.com>
Content-Language: en-US
From: "Yao, Jia" <jia.yao@intel.com>
In-Reply-To: <20261119005009.364632-3-zongyao.bai@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0367.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::12) To DS3PR11MB619106.namprd11.prod.outlook.com
 (2603:10b6:8:43e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS3PR11MB619106:EE_|SJ0PR11MB6743:EE_
X-MS-Office365-Filtering-Correlation-Id: c88e5f55-dbb3-4585-c743-08df50c9fbcb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|42112799006|1800799024|366016|23010399003|376014|6133799003|4143699003|18002099003|22082099003|56012099006|261022105027099003|11063799006|10067099003|261026140227099003|261102123227099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: +MJzK35tl8EMKrYKH9yqtoOOn/EFcx5mvNAscYQKcv4HnxCPDPspHl9acn9rXWpLWgnUuwOjwQr1Cz2NT92KK2W4rARvnrSU9zSfEVqwm4DlP3kfj6AwnuyQ5gBYyWxeUmavN5FhV2N3EL078+Elzwue3qNT7D7J4IHKpVxCSgHNsNxUfznDUbtGAyjjGXlHWCg41e1vIjUcYWdRSEh1OZmVb6teWzJEXqLnqlSD+FeIlTFGxGAXKkVZD69t4i436PJ8E/PUewjCsXj6BjAMG87AGS59SRWl16AumE6+C8XLIsTzXv826Ooes75EItSeV512fltf7qIB7bj7/Y/1on6s44IgHRytcaFHYLpiR2mXdIibDRHmvwrzZjg/pIQ/bRKmBxSsIjl+4rsVhXBevpfVRpaLCwolIwlh1v30qGJFb5K/kgIaiaSS+39z2NDrMs6BvozEYOOVe2n65YfTtuWTqeVZO/Tq5bAaWC4f1VNKCMPEZKOrIke55iQRuLgnepV6R9irm0JZLoHUyU7ZYRjeqr83gjMPM0oBXQcX+nbjc47LKRimBF7pWF0DQlh2CrUtc4p0fV33ewpQvDoxfgzKZYGDz7/piV6melR+PdbC8D31yeA/VgWoZ0aCawEOWZ1y7j0jF7uQu7LvtP3pBhNUi5M+Z5F1ibkPkoxwfoA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS3PR11MB619106.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(42112799006)(1800799024)(366016)(23010399003)(376014)(6133799003)(4143699003)(18002099003)(22082099003)(56012099006)(261022105027099003)(11063799006)(10067099003)(261026140227099003)(261102123227099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Ty9rRlpNUUZhZ1ZwOHQ4eThrTVVjZ0ZqWFVXMUdacmkxRHdGclpmcGdGNThZ?=
 =?utf-8?B?UnhQb3hFUXZvKzh1NmFVTnA0Q2xnd0FsQXBDK1FyV1dTWHdIM3B5cS9KWThq?=
 =?utf-8?B?cTIxTDJPK0hTZXdPbVo3Z3llano0cVkrUkJsajY4Zk8ybGQrVGYzdnU4Qmhw?=
 =?utf-8?B?UGd3b1BNOUhpRlpabzlRVGZzbGxLcDFDL3lNWkgxME8wQ3luMWppMFBzdkcr?=
 =?utf-8?B?RFV6cnN5SXI1N0tIVE9kMXp5VmVudlBaSytiU1hkOXY1d1VNZmdySS9hNnl2?=
 =?utf-8?B?MGZ6WmJUVUw1QUcyUXNIcVBtK2tON3B4RUtIdkdxR3FxZlljeVFmZmZoaUY4?=
 =?utf-8?B?NS9QQ2NEVEhMOFNDRVhiekRrVnNBRUwrRDVwem95ZktNY0d6MjU3a0lEMjVJ?=
 =?utf-8?B?QjI3UGM2Ty9tTVk2ZC9UNWtJN1hEWEpaZGMvT3FYdU9tZ1JkTjZ5ei8xcTF6?=
 =?utf-8?B?ZkdMeFJNRzRtbk5zQXFuTkphempCcEI1Z0VjM2djWXB4MHZWWG5DTmZhUzZL?=
 =?utf-8?B?Yzd2VUdHK0lWVWV6bm9hT2hWS3haTHFhL3BFK1VSd0puNWEyWTNUYitic2pP?=
 =?utf-8?B?SlRsVFYxMWliUU16SUxVdUF6bFAwcTRZK3M4T3BNelNmV0V4TmRLTXN4emVF?=
 =?utf-8?B?d3JnWmVRZW40NXRaTnM4RXZnOWRGNlRHdC9wRzN0Sm4yamJtSkhObExMOVAz?=
 =?utf-8?B?Skl3eW1PM1R4bWZxY0QzL1ZWTmxnV01IM0haYTZHdGFwa2xQN2lpSUthQldD?=
 =?utf-8?B?NldqdjVKZkRVUW4yb2F1T2sxdEVCWVpWd25CUWpJdHIrY3JWNTFjYmFwSDdN?=
 =?utf-8?B?bnlDMko5Wkd3c2EvU3VLRHBkY3VMUWJFZVk2Q3pYT0Z3L05tTjYzRThmb2tw?=
 =?utf-8?B?VTkwMU9YMC9hWkw4M3BuczY4RDZmRXNVaHU0QUxHRi9lVWN5TElmTCt1dklH?=
 =?utf-8?B?WkpRb2xWU2tkQ01TRGw3TFZVSERST2RQYXBDTXhqTjdhWWd6c1ZDakI5YzhD?=
 =?utf-8?B?MWVmS3FGaTlGRnZEY1liM24zMVhNSU1Uay8wd1hiOTZmR2ltYjNGaHRmdkhC?=
 =?utf-8?B?RXhROFVvb2tFTS9yMGtFcTdybThMbFpKaGNrbmlhS1BSUVZVYXU4bDdoc0tE?=
 =?utf-8?B?dEttVWd2UkhYdFo1M2tGMlMydGh4cFN2cU1XTG52eVFWQ0NIZmpSTWhzdUxG?=
 =?utf-8?B?TzlFd25HRzZzaVIrVm9HMU9WbHZKWkZaUXo0RjNvYVN2Q2w0S3VFNUtOaGJq?=
 =?utf-8?B?SitnZVIzaFVBWFpKZXh0d1UvQ2VCRmU1LzlnbEh4aU12MlpNbHNaRmdocEk4?=
 =?utf-8?B?ZStXZUlJQUVMSVMxQU9GSkQ1WnkzaEhjcTFiRlNHbUlzMmNjZDM4bHJMRWc3?=
 =?utf-8?B?cWRTK3pjUGlyVDByZnJ3cG1HTDVuUm9Wb2IvR2YvcW1kSWYxUDY5TmdXKzg2?=
 =?utf-8?B?cnZxYmhrZ2NaallYditSV3c5SzU2bjJBWkp5ZTZlelNnM282TEhNblNpSmZa?=
 =?utf-8?B?YmhzRTZpQ0dpNitUYnJONTF4Qm80QldlaVZpa3ZQSHJ1QjZiNzZGQU1md3Vx?=
 =?utf-8?B?YkFHVS9FSk1HZHN4dCtLK0dtNnRKODVsZFE4VnNHbXp3QndYMGR4S3FmeUVD?=
 =?utf-8?B?TVVOV25RNkMzdUQzZy9yajJIRURiVVdwblVGUUQrRFZhR200a1p6SzJrejFw?=
 =?utf-8?B?YjljdC8waXd1dnc1WURPV0ZTKzRkdEdnTDlZeGk5VTd1eGxiUkNXbHN1WG9G?=
 =?utf-8?B?YlowV3BFZGh0Q25nUHVYc3l4bXc0Qk5vcnN6a2RPOUVIUEJJUWtKQzFxanpF?=
 =?utf-8?B?OHBudHF6V3VVSWZuVzVzYjg1QkY5UE12WlFLTkFUOXhGb255WEp6ZWJyMEZQ?=
 =?utf-8?B?UFpNMmN1Y1hrbC9MYnh1enVwRHQvL1VsRk5MRFNqZ2l5ZWQ2amR2MTJ0Y0FD?=
 =?utf-8?B?R2Vjc3BTN2lwWEhrZVd2WllYUzk5QlRJSDcvNUtoNTNvb3FFOS9rWkgxQWdJ?=
 =?utf-8?B?RzMwRVM5SVpqNTZGdnZpZVZkamhoc3VCTXJJUnI5NGpRNWYxRzVaVUtCS1pE?=
 =?utf-8?B?eEJ2Nm5jM1BpZkVmbTZTOXA2UXBPd3hsN1lvN0xoUWppb284VUVLeThNZ2py?=
 =?utf-8?B?azFSbjhIN3lRT1dDWUN5dXdaK21vdHBYQk9iYWRBQU8rdERPUGtwTHRtYTNW?=
 =?utf-8?B?R3FJcHFweHl4b3doakZYbHVVblB3ZWo1WEErdnFRNEE2WkRZcHdlVFBVWldM?=
 =?utf-8?B?RGNnZmplUTNOcWFQbWdrTUtSU1FGdU1LMTMrd0V3bEJYN21LRHlTalVZZHFx?=
 =?utf-8?B?YmlzMFlyYWRHekgxZ2xBNExFUUowUXBmOXBZNmx5anNBdGxOckVCUT09?=
X-Exchange-RoutingPolicyChecked: JYOXkWMkg4bzkj3PEpGazoeRZi57Uvxju5qOX3YclseFSehe+0zv6qVnxAR/pICHl7Scn56qhCC3JkywChq+YgMvIkL9D6vv9+0BYsvjUDoErAYhkxG7lMTigukdXn/QqfoaFdBnvVIJvxnAIxkm5PviBS+kdLTxMsBYHEx5QDtnGa5+mXUoZW+3CPsLMGE6Kr9/1wU4oUQ3clq9aP2IuUb5flT/V4VfhA6xu0vsVpLnm5A/v/qhg9lONGOUhENuer3DFNVIFD9pn1dQp5YYA9GigfGN2oLwdIrG6ZGgNme04FLBUWoO7cHdRikrG9CWrcc6pXAyuEdMbbNbdGv6Og==
X-MS-Exchange-CrossTenant-Network-Message-Id: c88e5f55-dbb3-4585-c743-08df50c9fbcb
X-MS-Exchange-CrossTenant-AuthSource: DS3PR11MB619106.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 23:14:15.4435 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dOlWYvSbXTrxQ5D8Ek7R1gQQvGtdEd0kEnsrqxtbhZVO9/iJyJEgp/nG4V3CpHDCO8qCDXKU+4hjbDOD3coP4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB6743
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LGTM.

Reviewed-by: Jia Yao <jia.yao@intel.com>

On 11/18/2026 4:50 PM, Zongyao Bai wrote:
> test_idle_residency() (idle-residency and gt-c6-freeze) waited only once
> for xe_gt_is_in_c6() and then immediately started the 3s measurement. If
> the GT had just visited C6 while deferred cleanup work from the previously
> executed test was still running (observed after xe_pat@pat-index-auto,
> which leaves ~1s of GT activity at fd close), the measurement window
> included that activity and the test failed with residency well below 90%.
>
> Wait for 500ms of uninterrupted C6 (with the residency counter following)
> before opening the measurement window, using xe_gt_wait_c6_stable(). This
> also removes the dependency on test execution order.
>
> In toggle-gt-c6 do the same only once, before sampling the C6 power; the
> other repetitions only check the C0/C6 transitions and keep the quick
> single-shot wait.
>
> Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
> ---
>   tests/intel/xe_pm_residency.c | 21 ++++++++++++++++++---
>   1 file changed, 18 insertions(+), 3 deletions(-)
>
> diff --git a/tests/intel/xe_pm_residency.c b/tests/intel/xe_pm_residency.c
> index c5240378a..3f97e882d 100644
> --- a/tests/intel/xe_pm_residency.c
> +++ b/tests/intel/xe_pm_residency.c
> @@ -28,6 +28,8 @@
>   
>   #define NUM_REPS 16 /* No of Repetitions */
>   #define SLEEP_DURATION 3 /* in seconds */
> +#define C6_STABLE_MS 500 /* GT must stay in C6 this long before measuring */
> +#define C6_STABLE_TIMEOUT_MS 5000
>   
>   const double tolerance = 0.1;
>   int fw_handle = -1;
> @@ -217,9 +219,14 @@ static void test_idle_residency(int fd, int gt, enum test_type flag)
>   	unsigned long elapsed_ms, residency_start, residency_end;
>   	struct timespec ts_start, ts_end;
>   
> -	igt_assert_f(igt_wait(xe_gt_is_in_c6(fd, gt), 1000, 1) ||
> +	/*
> +	 * A single visit to C6 is not enough: deferred work of previous
> +	 * tests may still wake the GT up after it, which would be accounted
> +	 * in the measurement below. Wait for a stable C6 window first.
> +	 */
> +	igt_assert_f(xe_gt_wait_c6_stable(fd, gt, C6_STABLE_MS, C6_STABLE_TIMEOUT_MS) ||
>   		     xe_gt_dump_debug_info(fd, gt),
> -		     "GT %d not in C6\n", gt);
> +		     "GT %d not in stable C6\n", gt);
>   
>   	if (flag == TEST_S2IDLE) {
>   		clock_gettime(CLOCK_BOOTTIME, &ts_start);
> @@ -332,8 +339,16 @@ static void toggle_gt_c6(int fd, int n)
>   				     xe_gt_dump_debug_info(fd, gt),
>   				     "Forcewake released, GT %d should be in C6\n", gt);
>   
> -		if (n == NUM_REPS)
> +		if (n == NUM_REPS) {
> +			/* Only the power sample needs the GT to be really idle */
> +			xe_for_each_gt(fd, gt)
> +				igt_assert_f(xe_gt_wait_c6_stable(fd, gt, C6_STABLE_MS,
> +								  C6_STABLE_TIMEOUT_MS) ||
> +					     xe_gt_dump_debug_info(fd, gt),
> +					     "Forcewake released, GT %d should be in stable C6\n", gt);
> +
>   			measure_power(&gpu, &gt_c6_power);
> +		}
>   	} while (--n);
>   
>   	igt_power_close(&gpu);
