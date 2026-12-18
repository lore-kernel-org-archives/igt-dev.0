Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359B1606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 12:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bHi6Mq0L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DBC8D113671;
	Fri, 18 Dec 2026 12:39:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D829113672
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 12:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797597496; x=1829133496;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=wkVilfdnNjQM4Wh/Y1lLot/aHo9u2TjDbGEh+/jYaFQ=;
 b=bHi6Mq0LxIb24ICjPPjQz9WxPFCRTZOKYTyTN13nRzDsPfbpu8eveexI
 GEhrROBqfs9LqW+LcE695psmDtAhruepuPlViKigBidwCOc2MyqDewUvA
 E9m0cJdx60KDCedmt0lPXGU0B0NrgU5CmQ9ZKs4Y8VKvg/7WJ31sZPWwL
 uUqHiLQZ98jKh5wmsPRHAjPPlLyR81es8RQlfKUoIAjAsMOyhARTqhoI/
 qXVOucPgGmIeZoVNAYI7nPTZYz/A+hPmRllQzD6njdn4SuZyoQrw8qmgS
 56DpS1tGioKXoB8F7cEpU3a1JwzOiCh/QzuS/EE6KPXNw7Ns7XA7u6/Bi g==;
X-CSE-ConnectionGUID: hPsYFwMaTM+oGJiNAyYD0w==
X-CSE-MsgGUID: 9X3PZ2H6SwKokv3dE2UVdw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6660605"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6660605"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 04:38:16 -0800
X-CSE-ConnectionGUID: ycoD7kvAR4ybcO8+9PmDRw==
X-CSE-MsgGUID: 5MqbZ4z8TXa5xOaOWnFN6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19634127"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 04:38:16 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:38:15 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 04:38:15 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.70) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:38:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hpKm/fdKWoplOZeKBPADDBh0jxnOhKaLwNxFxFXj1CD+zB3lViIztYgYcIv82mVyVW/dkZn98s/mCDuG7US/TTgB2y+x59cWdI9KBoxkYRBMiaZNWobo3CgyIECmJ/Z+c25ZfJcs8AGL1EX7B6n4fOf8NIeDYKMbA3rlbg9tde0wvxcmopqLO4EY7Bq4sQOVlS1D79A7ex8Gpsfamu1r/h+TBslfrwJJDp6jMvOcOxcNPxeJjsyZDBX34HnBQrfJ8eCG+uwZNRlKhB/YHnTlLXFAS9QiH/I1Giq2ZHo4Er6VgNgudm5TRHFXv4xgsci+thrF6M0w8NeHUa9ctA5vhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wkVilfdnNjQM4Wh/Y1lLot/aHo9u2TjDbGEh+/jYaFQ=;
 b=ESo/0t/tttA7MERTgHLqibsEwWVLsQLIpHL1NdU/Ewfoh4qN8Y/k62BZmj9z4JWHAz2WxeEGAHqTDAUtwXTKjeqGOkVm3rVbL6Mlt84uaPnn5F0RtJ5AwvQ8ls9VvYkJHab4+NhiLl2DLY7WyNzJEQLmfTpRY6Z70F2CCYQu/f2N6ppHdXJLD6KZLrbEv7sx8Bp5Oi5iSLAqOTerQDe7Ge2VbpkkafjsmbfVaDkL0zUv5m/M5VhZEFjHlzQRG/Q7CeNF1QabGa4WTeVg3Rohisx8f9ymIjG1g9w5wNfK923FtSXvlubEL37quGYZ6/5BL08zz43AZL3siu4t5dxFqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by IA3PR11MB9226.namprd11.prod.outlook.com (2603:10b6:208:574::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 12:38:07 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 12:38:07 +0000
Message-ID: <31d0f735-b83c-4c77-9928-6ca37661840e@intel.com>
Date: Fri, 18 Dec 2026 18:07:58 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t 1/1] tests/intel/hwmon: Add fan control test coverage
To: Karthik Poosa <karthik.poosa@intel.com>, <igt-dev@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>
References: <20260730170752.3750843-1-karthik.poosa@intel.com>
 <20260730170752.3750843-2-karthik.poosa@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20260730170752.3750843-2-karthik.poosa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0074.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b3::8) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|IA3PR11MB9226:EE_
X-MS-Office365-Filtering-Correlation-Id: 81af147e-5734-4778-fe3e-08df5d03c45a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261026121527099003|261022115727099003|261022075727099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261021135927099003|261009223027099003|6133799003|56012099006|4143699003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: VNqWappEIIMnHvm7fN9o5huXRzHN7pzRiEYewjgUGZs6sT6+wZTpRWDuHOyBh3e0NfvW9ci7XznHxJD2v7ZhluT3PHYBDD0YwB0yhuD65CGK3ovSzFQl9scC6muK0swGigxGEYik1yC5SjjuqGBUe25AdBaZG9Bi4bG93IU/zxbiUviWpfzVTKE+UiKdZ7x0YEM+7Zs2b0SBclrUClFqG8sOWjmo5zwuoKVmvvjnd3/HRxOP8riJkr5IqyY6gl4hYmY2kV8E13+DqadtJ/pWDmyEfRq1IpOYTrin/bm5A7MknYhSUhkqFOMc8rJJqSA/63rraIMaOEAPeyPq4xfY7Qc8TXSlZISVdWPwEF5sQlWssrulYE0G2XWFFBVK3xhsOgOqhRzkwUcqRdbr9HQI5DZxIqAhuaZPe+1j/E52/WRseMgQb2ai8Inpa/7popy+uYdkTrEqdtdzLNb5aCXbORVd/6RU6knuZa2FqTQgaYfBcAjTHn0cjMq47waIMzOMV0/MTvULKmbUiUhz17rbitTRszeXShsggtDSatkEqtS5Z6UxS0p5XbAmPFRBGOCykIjkighR//MpHX/ml6x/lIKamxlph1mo+cm7wDOHLZL7FEScPJZ/JcueRWTUJNwrfISCko0tpl5tHE1e6P5VHAI9z6tRZsebOhfnGPeERiA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261022115727099003)(261022075727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261021135927099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(5023799004)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M2RYV0FuVGdlK2tpd1pybytJdFIrdjB3Z0ZJSVlCS3o0d2xGc0hxTnZwL2kx?=
 =?utf-8?B?eVpKcXBpRmdTR1dHLzN3WDZsQjhYcHFnN0pESWl5OS9LeGFxT24zdkFRT0Ro?=
 =?utf-8?B?VWZhODUzYkRvc0x4dlB0OWZnbHczQUVudmVCK1d5Tzd0OTlZMVEvUEhNZkpR?=
 =?utf-8?B?eHVaQmFWTVFmMmQ4QUJia2thVklieHA5dDFnRUdocDZWZjN2RXlnMjBCRGV5?=
 =?utf-8?B?K0trUjZXekQxZHRDMHprSDBqdWF2d1djaS9pWkRDajVBZHFaeEtNcmFaZjJP?=
 =?utf-8?B?SGJpUXpKaGdleXcxaHNDL1VlWGhCL25JaTkwN2ZORUJiMkt5dDJITEJsellT?=
 =?utf-8?B?MnJJUVJEK0YxNy8xTnhiZDFkNDZ4L3FwMmppczQzVk1PVjhTRUFmeDFTSkpI?=
 =?utf-8?B?QU5OZlByNGFQeWlSQkN1Z0xkWnVIellYZE80SytlWWFRSEM5TERoM0ZuUUVS?=
 =?utf-8?B?VHRaaEdKb3VCbUdTejd4SC84Z1ZRb0ZPSmVxakNJSFc5bnBabkZ2R0tKSzRH?=
 =?utf-8?B?UENiUmlFS20yeU9SNWZHWXFITlJlajY5S1dYRnR4dXZpY3pnT2xsdDZOMHVz?=
 =?utf-8?B?Uzl2SFFBUkpiVlg1L2JiNlJPTmp5ZFA2TkFXendGMFIrdmFXLzladm5hQlhV?=
 =?utf-8?B?cWE2WkhMdmxuV1hXeGEvTU5DZ0xIblZMWk9YTG5KY0s3Vzd3cE1sSUxwNnJI?=
 =?utf-8?B?cU5XMVRYaUhMNEpiTGpBMEdaOXhmZzRObWNTR253UHNHSnZSSnRnY25PWHNa?=
 =?utf-8?B?TllEdlF5eFZsemwxSmM3UTB4MTduSGF5UVNuYmFZMmU1RmJiRWVqZ2IrOUFH?=
 =?utf-8?B?K0JUbkFXRFpsNDRvNVlucHo2bGlnNzkzN2NjMXBSUXFoZTE0aFlQek5sZW0r?=
 =?utf-8?B?SWFveUhTeEN3UDBxRVpGbnVrK2kxdTFjanIzeHFlOFo0Um5UMFlNK1dmRVg5?=
 =?utf-8?B?aENzY1pPY3BTemlvZGFwSCtOMmEyY3YrUHFndGk5ZEZPNEIzcWJydDZ3RnA5?=
 =?utf-8?B?a1BOd0FvMGM5cEJjMGlMbVFmZXlzWmgwQUx5ZTNSRG5henVhdEZ1R0t1S1JT?=
 =?utf-8?B?ZHh1ZGl3Tko4MVB2aUhzK3dHVmtQUmdCMlprNllVdkF4WU9kdWozbGlIZThR?=
 =?utf-8?B?WGVXM2RIK2s4d1dSMkhuZmFrbGpCeUlEOVQweDhFUzBHVzBSWkFFc2I4M2Fm?=
 =?utf-8?B?WmxhVjhFdVV6NFErL2NsN0lNVkFEUWp4cmtpUGVpUVpqQktZbzFTeFBiUUt0?=
 =?utf-8?B?U1dPV0YrYlUvV1lGSVdwZitQelRteGRObzNXbnZNSldKa1AxUVN5L3FhbFlr?=
 =?utf-8?B?RURINm8rbldGVjJWTFpzRHRwbE84ajVYQno5Y2xKM0VTVFhrU3FHWjlENis4?=
 =?utf-8?B?SDRWYzFJcStCaUlFRTE3ck9ncU9jZHBLUnJNeW1DK01WemxaQWFEcXM0MFlw?=
 =?utf-8?B?STFSSjRla1ZWVXordS9kM1ZTZXhXdEszMjdvc2kvQ1Q1UnhPRVRuZ1VZZjRI?=
 =?utf-8?B?MnIzSjloc1ZnRUFMWlF5Nk1NYS9MZmpYTDBtQjVodk5pZmtmd1VFVE8vVytY?=
 =?utf-8?B?K0tielNhcmNXbjc5WDZVK0hyOS90eTBVSjJXZVIwZHlKb05sSkZsUjNBS1pz?=
 =?utf-8?B?cVBOM0tIV2E1V2lqcXNrZWxySjd4OXlmM2JTRW1NcmdueWFRTFZoRDJ4NWlv?=
 =?utf-8?B?aVppY3JqZ3JJdVRJZkFtazJsUWpXdlhRa1ErYjJlMm9YM1ZxejJmY3pWNGwx?=
 =?utf-8?B?VStOZVlvR0IvQ3BYOEljcm1FcFo4K3dLTFBEaUdzcUJOSmpKcE5veVZyN3Ew?=
 =?utf-8?B?WUdJMDFsTlJ1NU1wclA2enI1Wm1zQnZpOWNxWlZ1N09QbzU1NFVZRUJDRTdw?=
 =?utf-8?B?dDRaaHhzdDdsVnFsdXRjbWJNcW1WYjVnak1DenVsSEhCTUVLd3V6S0xmM2h3?=
 =?utf-8?B?RDJ0UFkxaFdUL3dnMVgwNjUwNEc0cWhBeHpFRm9rZ1lnMHo5Qnk2ajc0VUgx?=
 =?utf-8?B?WjMyQ2JGUC9zQlB5ZEtpT2lqK29HdWRTSlZkbXBUaEpEakVxcFNvMUg4TU9o?=
 =?utf-8?B?R0dSWXZyM2dtWEVqVEtnelRhWTVDYWFZb0o2OVhDK1FpVWtZSXVsKy9peDJN?=
 =?utf-8?B?MUdGS1ZGeWJDclFNQXVCcmJIVmRUZ210VURhTW9YVjBCRHFGZVhYSmNiM01u?=
 =?utf-8?B?SXd0RlNueEkwMCtTWWFCYTV6b0JjdlhpMHgwT1BQK3BiTm9uZXJXckRPTnZY?=
 =?utf-8?B?Zm5QS3RQa0tvR0NhWjZ4YjNnNlNyNG1uQWFDUmNiYjNPVWxkRE9uU0wyVUtI?=
 =?utf-8?B?MFpQemJjTFJ6UUJBSDIxRmt1VzFWTWduYmQrZFNhbWR4cVdFQ0p5UT09?=
X-Exchange-RoutingPolicyChecked: UO5iwyeuclz2jx0Td/SJ65hvFVnQtUAOJlKRq0PUntZt6ZEOk/LQ9tALkmoYH94YPFjvpasHYh73gdQ5gccarQFSc0AgpxVO3N8WO5rkQ1TE7XCB9f9c8D6JEpxkKuj3dvDUk8jGrPrCLnlehPVksrRcBnm5ME5UrXJ1WuCHvhU4xPkW90pXqG7+WvcUV94Zf3iLXZlXktHB32ymMCXpVjbRCCog8cqbnZFWZuEHFtPitTtsb9w8V9m0ghUoLfepxs8sjso0oi4CtT9X/jsZly6+8bV2m1ruZyY6m5GNiRarLQt7cfBrqMaX27Df6ulGv+7YRchYpAPSoW+DNmzmKA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 81af147e-5734-4778-fe3e-08df5d03c45a
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:38:07.3953 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HZk7/s65TiASGerhNjhRENhU6ArqTpRUzEwm6p9hdzezBVVkKJOB1pu5I3Hr1wVJDqrcOmgGyXLJKiF9mGh7hA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9226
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

Hi Karthik,

On 30-07-2026 22:37, Karthik Poosa wrote:
> Introduce a comprehensive set of fan-control hwmon tests, including:
>
> Validate pwm_enable modes (full-speed, manual, and automatic control).
> Program and verify user-defined fan curves with point-by-point and
> readback checks.
> Negative test coverage for invalid PWM values and fan-curve configuration
> writes.
> Suspend/resume validation of both user-defined and default fan tables
> across freeze, mem, and disk power states.
>
> Assisted-by: Copilot:GPT-5.3-Codex
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> ---
>   tests/intel/intel_hwmon.c | 523 +++++++++++++++++++++++++++++++++++++-
>   1 file changed, 522 insertions(+), 1 deletion(-)
>
> diff --git a/tests/intel/intel_hwmon.c b/tests/intel/intel_hwmon.c
> index f185c1ca3..1ef69c983 100644
> --- a/tests/intel/intel_hwmon.c
> +++ b/tests/intel/intel_hwmon.c
> @@ -4,7 +4,10 @@
>    */
>   
>   #include <dirent.h>
> +#include <errno.h>
Is it being used ?
> +#include <stdlib.h>
>   #include <sys/stat.h>
> +#include <unistd.h>
>   #include "igt.h"
>   #include "igt_hwmon.h"
>   #include "igt_sysfs.h"
> @@ -22,10 +25,492 @@
>    *
>    * SUBTEST: hwmon-write
>    * Description: Verify writable hwmon attributes
> + *
> + * SUBTEST: fan-pwm-enable-modes
> + * Description: Verify pwmN_enable mode transitions and full-speed behavior
> + *
> + * SUBTEST: fan-curve-setup
> + * Description: Verify fan curve point programming and readback in manual mode
> + *
> + * SUBTEST: fan-negative-tests
> + * Description: Verify invalid fan-control writes are rejected
> + *
> + * SUBTEST: fan-suspend-resume-with-user-table-%s
> + * Description: Verify programmed user fan table persists across %arg[1] suspend/resume
> + *
> + * SUBTEST: fan-suspend-resume-without-user-table-%s
> + * Description: Verify stock table mode remains active across %arg[1] suspend/resume
Better to split the patch for each subtests.
> + *
> + * arg[1]:
> + *
> + * @freeze: freeze
> + * @mem: mem
> + * @disk: disk
>    */
>   
>   IGT_TEST_DESCRIPTION("Tests for intel hwmon");
>   
> +#define FAN_MAX_POINTS 10
> +#define HWMON_ATTR_NAME_MAX 64
> +
> +struct fan_curve_point {
> +	int temp;
> +	int pwm;
> +};
> +
> +struct fan_table {
> +	int point_count;
> +	struct fan_curve_point points[FAN_MAX_POINTS];
> +};
> +
> +enum fan_table_mode {
> +	FAN_TABLE_USER,
> +	FAN_TABLE_STOCK,
> +};
> +
> +/* Maximum number of fan channels to probe for. */
> +#define FAN_MAX_CHANNELS 32
> +
> +/* PWM tolerance for fan control tests. */
> +#define FAN_PWM_TOLERANCE 3
Can all the macros be grouped together before the structs?
> +
> +static const struct {
> +	const char *name;
Is this name table needed? The subtest name is already available.
> +	enum igt_suspend_state state;
> +} suspend_states[] = {
> +	{ "freeze", SUSPEND_STATE_FREEZE },
> +	{ "mem", SUSPEND_STATE_MEM },
> +	{ "disk", SUSPEND_STATE_DISK },
> +	{ NULL, 0 },
> +};
> +
> +/* Check whether a hwmon sysfs node exists. */
> +static bool hwmon_has_attr(int hwm, const char *attr)
> +{
> +	return !faccessat(hwm, attr, F_OK, 0);
> +}
> +
> +/* Read a signed integer from a hwmon sysfs node and assert success. */
> +static int hwmon_read_int_attr(int hwm, const char *attr)
> +{
> +	int val;
> +
> +	igt_assert_eq(igt_sysfs_scanf(hwm, attr, "%d", &val), 1);
> +
> +	return val;
> +}
> +
> +/* Write a signed integer to a hwmon sysfs node. */
> +static int hwmon_write_int_attr(int hwm, const char *attr, int val)
> +{
> +	return igt_sysfs_printf(hwm, attr, "%d", val);
> +}
> +
> +/* Filter fan/pwm nodes from generic rw checks; fan logic is mode-sensitive. */
> +static bool is_fan_control_attr(const char *attr)
> +{
> +	return !strncmp(attr, "fan", 3) || !strncmp(attr, "pwm", 3);
> +}
> +
> +/* Detect available fan channels by counting fanX_input nodes. */
> +static int hwmon_count_fans(int hwm)
> +{
> +	char fan_input_attr[HWMON_ATTR_NAME_MAX];
> +	int num_fans = 0;
> +
> +	for (int fan = 1; fan <= FAN_MAX_CHANNELS; fan++) {
> +		snprintf(fan_input_attr, sizeof(fan_input_attr), "fan%d_input", fan);
> +		if (hwmon_has_attr(hwm, fan_input_attr))
> +			num_fans++;
> +	}
> +
> +	/* Temporary workaround */
What is being worked around? A TODO with the reason could be added.
> +	return num_fans - 1;
> +}
> +
> +/* Build pwmN_auto_pointM_{temp,pwm} node names for a specific fan/point. */
> +static void pwm_point_attr_name(char *attr, size_t size, int fan, int point, const char *kind)
> +{
> +	snprintf(attr, size, "pwm%d_auto_point%d_%s", fan, point, kind);
> +}
> +
> +/* Count exposed curve points for a fan based on matching temp/pwm point nodes. */
> +static int fan_curve_point_count(int hwm, int fan)
> +{
> +	char temp_attr[HWMON_ATTR_NAME_MAX];
> +	char pwm_attr[HWMON_ATTR_NAME_MAX];
> +	int point_count = 0;
> +
> +	for (int point = 1; point <= FAN_MAX_POINTS; point++) {
> +		pwm_point_attr_name(temp_attr, sizeof(temp_attr), fan, point, "temp");
> +		pwm_point_attr_name(pwm_attr, sizeof(pwm_attr), fan, point, "pwm");
> +
> +		if (!hwmon_has_attr(hwm, temp_attr) || !hwmon_has_attr(hwm, pwm_attr))
> +			break;
> +
> +		point_count++;
> +	}
> +
> +	igt_info("fan %d exposes %d curve points\n", fan, point_count);
> +	return point_count;
> +}
> +
> +/* Program a monotonic user fan table so readback and mode tests are deterministic. */
> +static void fan_program_user_table(int hwm, int fan, struct fan_table *table)
> +{
> +	char temp_attr[HWMON_ATTR_NAME_MAX];
> +	char pwm_attr[HWMON_ATTR_NAME_MAX];
> +
> +	igt_assert_f(table->point_count > 0, "no fan curve points available\n");
> +
> +	for (int point = 1; point <= table->point_count; point++) {
> +		int temp, pwm;
> +
> +		table->points[point - 1].temp = 30000 + point * 3000;
> +		table->points[point - 1].pwm = 190 + point * 6;
> +
> +		table->points[point - 1].pwm = min(table->points[point - 1].pwm, 250);
Can the magic numbers be named ?
> +
> +		pwm_point_attr_name(temp_attr, sizeof(temp_attr), fan, point, "temp");
> +		pwm_point_attr_name(pwm_attr, sizeof(pwm_attr), fan, point, "pwm");
> +
> +		temp = table->points[point - 1].temp;
> +		pwm = table->points[point - 1].pwm;
> +
> +		igt_assert_lt(0, hwmon_write_int_attr(hwm, temp_attr, temp));
> +		igt_assert_lt(0, hwmon_write_int_attr(hwm, pwm_attr, pwm));
> +
> +		igt_debug("fan %d point %d programmed to temp=%d pwm=%d\n", fan, point, temp, pwm);
> +	}
> +}
> +
> +/* Verify that each programmed fan-table point can be read back from sysfs. */
> +static void fan_verify_table(int hwm, int fan, const struct fan_table *table)
> +{
> +	char temp_attr[HWMON_ATTR_NAME_MAX];
> +	char pwm_attr[HWMON_ATTR_NAME_MAX];
> +
> +	for (int point = 1; point <= table->point_count; point++) {
> +		int read_temp, read_pwm;
> +
> +		pwm_point_attr_name(temp_attr, sizeof(temp_attr), fan, point, "temp");
> +		pwm_point_attr_name(pwm_attr, sizeof(pwm_attr), fan, point, "pwm");
> +
> +		read_temp = hwmon_read_int_attr(hwm, temp_attr);
> +		read_pwm = hwmon_read_int_attr(hwm, pwm_attr);
> +
> +		igt_debug("fan %d point %d read back temp=%d pwm=%d\n",
> +			  fan, point, read_temp, read_pwm);
> +
> +		igt_assert_eq(read_temp, table->points[point - 1].temp);
> +		igt_assert_f(abs(read_pwm - table->points[point - 1].pwm) <= FAN_PWM_TOLERANCE,
> +			     "point %d pwm readback %d differs from %d by more than %d\n",
> +			     point, read_pwm, table->points[point - 1].pwm, FAN_PWM_TOLERANCE);
> +	}
> +}
> +
> +/* Snapshot the current fan-table points so they can be compared after resume. */
> +static void fan_read_table(int hwm, int fan, struct fan_table *table)
> +{
> +	char temp_attr[HWMON_ATTR_NAME_MAX];
> +	char pwm_attr[HWMON_ATTR_NAME_MAX];
> +
> +	for (int point = 1; point <= table->point_count; point++) {
> +		pwm_point_attr_name(temp_attr, sizeof(temp_attr), fan, point, "temp");
> +		pwm_point_attr_name(pwm_attr, sizeof(pwm_attr), fan, point, "pwm");
> +
> +		table->points[point - 1].temp = hwmon_read_int_attr(hwm, temp_attr);
> +		table->points[point - 1].pwm = hwmon_read_int_attr(hwm, pwm_attr);
> +	}
> +}
> +
> +/* Ensure basic nodes for fan control are present for the selected fan channel. */
> +static void fan_require_basic_controls(int hwm, int fan)
> +{
> +	char pwm_attr[HWMON_ATTR_NAME_MAX];
> +	char pwm_enable_attr[HWMON_ATTR_NAME_MAX];
> +	char fan_input_attr[HWMON_ATTR_NAME_MAX];
Maintain a  inverted Christmas tree order.
> +
> +	snprintf(pwm_attr, sizeof(pwm_attr), "pwm%d", fan);
> +	snprintf(pwm_enable_attr, sizeof(pwm_enable_attr), "pwm%d_enable", fan);
> +	snprintf(fan_input_attr, sizeof(fan_input_attr), "fan%d_input", fan);
> +
> +	igt_require_f(hwmon_has_attr(hwm, pwm_enable_attr),
> +		      "%s is not available\n", pwm_enable_attr);
> +	igt_require_f(hwmon_has_attr(hwm, pwm_attr),
> +		      "%s is not available\n", pwm_attr);
> +	igt_require_f(hwmon_has_attr(hwm, fan_input_attr),
> +		      "%s is not available\n", fan_input_attr);
> +	igt_require_f(hwmon_has_attr(hwm, "temp2_input"),
> +		      "package temperature sysfs %s is not available\n",
> +		      "temp2_input");
> +}
> +
> +/* Validate pwmN_enable mode behavior, including full-speed and stock/manual transitions. */
> +static void fan_test_pwm_enable_modes(int hwm)
> +{
> +	char pwm_attr[HWMON_ATTR_NAME_MAX], pwm_enable_attr[HWMON_ATTR_NAME_MAX];
> +	char fan_input_attr[HWMON_ATTR_NAME_MAX], fan_max_attr[HWMON_ATTR_NAME_MAX];
> +	int num_fans = hwmon_count_fans(hwm);
> +
> +	igt_require_f(num_fans > 0, "no fanX_input nodes found\n");
> +
> +	for (int fan = 1; fan <= num_fans; fan++) {
> +		int pwm, fan_max, fan_rpm, threshold;
> +
> +		snprintf(pwm_attr, sizeof(pwm_attr), "pwm%d", fan);
> +		snprintf(pwm_enable_attr, sizeof(pwm_enable_attr), "pwm%d_enable", fan);
> +		snprintf(fan_input_attr, sizeof(fan_input_attr), "fan%d_input", fan);
> +		snprintf(fan_max_attr, sizeof(fan_max_attr), "fan%d_max", fan);
> +
> +		fan_require_basic_controls(hwm, fan);
> +		igt_require_f(hwmon_has_attr(hwm, fan_max_attr),
> +			      "%s is not available\n", fan_max_attr);
> +
> +		/* Mode 0: full-speed override — firmware hands full duty cycle to hardware. */
> +		igt_info("Testing pwm%d_enable mode 0 (full-speed override) for fan %d\n",
> +			 fan, fan);
> +		igt_assert_lt(0, hwmon_write_int_attr(hwm, pwm_enable_attr, 0));
> +		igt_assert_eq(hwmon_read_int_attr(hwm, pwm_enable_attr), 0);
> +
> +		igt_info("pwm%d_enable set to 0 (full-speed override) for fan %d\n", fan, fan);
> +
> +		/* Read pwmX, 255 is the maximum duty cycle in mode 0. */
> +		pwm = hwmon_read_int_attr(hwm, pwm_attr);
> +		igt_assert_f(pwm == 255,
> +			     "%s expected near full speed in mode 0, got %d\n", pwm_attr, pwm);
The message says "near full speed", but the check is exact. Can they be 
aligned?
> +		igt_info("pwm set to %d for fan %d, PASSED\n", pwm, fan);
> +
> +		fan_max = hwmon_read_int_attr(hwm, fan_max_attr);
> +		igt_assert_f(fan_max > 0, "%s invalid: %d\n", fan_max_attr, fan_max);
> +
> +		/* 90% of max gives headroom for sensor lag while still confirming full-speed. */
> +		threshold = fan_max * 9 / 10;
> +		/* Poll up to 5 s for tach to spin up; fan must stay within rated max. */
> +		igt_assert_f(igt_wait((fan_rpm =
> +					hwmon_read_int_attr(hwm, fan_input_attr)) >=
> +				       threshold,
Can the assignment be moved out of the igt_wait() condition for 
readability?
> +				       5000, 100),
> +			     "%s did not reach >=90%% of %s (%d), last=%d\n",
> +			     fan_input_attr, fan_max_attr, fan_max, fan_rpm);
> +		igt_warn_on_f(fan_rpm > fan_max,
> +			      "%s exceeded %s (%d), last=%d\n",
> +			      fan_input_attr, fan_max_attr, fan_max, fan_rpm);
> +
> +		igt_info("%s reached %d rpm (>=90%% of %s=%d)\n",
> +			 fan_input_attr, fan_rpm, fan_max_attr, fan_max);
> +
> +		igt_info("pwm%d_enable set to 0 (full-speed override) for fan %d PASSED\n",
> +			 fan, fan);
> +		/* Mode 1: manual — userspace sets PWM directly via pwmN. */
> +		igt_info("Testing pwm%d_enable mode 1 (manual) for fan %d\n", fan, fan);
> +		igt_assert_lt(0, hwmon_write_int_attr(hwm, pwm_enable_attr, 1));
> +		igt_assert_eq(hwmon_read_int_attr(hwm, pwm_enable_attr), 1);
> +
> +		/* Sweep pwm values and verify writes stick within tolerance. */
> +		for (int i = 0; i <= 255; i++) {
> +			igt_assert_lt(0, hwmon_write_int_attr(hwm, pwm_attr, i));
> +			igt_assert_f(abs(hwmon_read_int_attr(hwm, pwm_attr) - i) <=
> +				     FAN_PWM_TOLERANCE,
> +				     "pwm write did not stick for %s\n", pwm_attr);
> +			igt_debug("manual mode pwm set to %d, ret %d for fan %d, PASSED\n",
> +				  i, hwmon_read_int_attr(hwm, pwm_attr), fan);
The sysfs node is read twice per iteration. Could it be be read once and 
reused?
> +		}
> +		igt_info("pwm%d_enable set to manual for fan %d PASSED\n", fan, fan);
> +
> +		/* Mode 2: auto — firmware drives the fan from the stock/user curve table. */
> +		igt_info("Testing pwm%d_enable mode 2 (auto) for fan %d\n", fan, fan);
Are the original pwmN_enable and curve restored when the subtest ends or 
fails? Can an exit handler be used for this? Currently the fan can be 
left in full-speed or manual mode, with a modified table.
> +		igt_assert_lt(0, hwmon_write_int_attr(hwm, pwm_enable_attr, 2));
> +		igt_assert_eq(hwmon_read_int_attr(hwm, pwm_enable_attr), 2);
> +		igt_info("pwm%d_enable set to auto for fan %d PASSED\n", fan, fan);
> +	}
> +}
> +
> +/* Validate user fan-curve programming and rough alignment with package temperature. */
> +static void fan_test_table(int hwm)
Would fan_test_curve_setup() be clearer, matching the subtest behavior
> +{
> +	char pwm_attr[HWMON_ATTR_NAME_MAX], pwm_enable_attr[HWMON_ATTR_NAME_MAX];
> +	int num_fans = hwmon_count_fans(hwm);
> +
> +	igt_require_f(num_fans > 0, "no fanX_input nodes found\n");
> +
> +	for (int fan = 1; fan <= num_fans; fan++) {
> +		struct fan_table table = {0};
> +
> +		snprintf(pwm_attr, sizeof(pwm_attr), "pwm%d", fan);
> +		snprintf(pwm_enable_attr, sizeof(pwm_enable_attr), "pwm%d_enable", fan);
> +
> +		fan_require_basic_controls(hwm, fan);
> +
> +		table.point_count = fan_curve_point_count(hwm, fan);
> +		igt_require_f(table.point_count > 0,
> +			      "no pwm%d_auto_point*_{{temp,pwm}} nodes found\n", fan);
> +
> +		igt_assert_lt(0, hwmon_write_int_attr(hwm, pwm_enable_attr, 1));
> +
> +		fan_program_user_table(hwm, fan, &table);
> +		fan_verify_table(hwm, fan, &table);
> +
> +		/* If temp2_input is available, ensure runtime pwm sits near programmed band. */
> +		if (hwmon_has_attr(hwm, "temp2_input")) {
Is this check needed? fan_require_basic_controls() already requires 
temp2_input.
> +			int temp2 = hwmon_read_int_attr(hwm, "temp2_input");
> +			int cur_pwm = hwmon_read_int_attr(hwm, pwm_attr);
> +
> +			if (temp2 >= table.points[0].temp &&
> +			    temp2 <= table.points[table.point_count - 1].temp) {
> +				int idx = 0;
> +				int pwm_low, pwm_high;
> +
> +				while (idx < table.point_count && table.points[idx].temp < temp2)
> +					idx++;
> +
> +				if (idx == 0) {
> +					pwm_low = table.points[0].pwm;
> +					pwm_high = table.points[0].pwm;
> +				} else if (idx >= table.point_count) {
Can idx >= point_count happen? temp2 is already checked to lie within 
the first and last points. Also, the block is silently skipped when 
temp2 is out of range. Can an igt_info() be added for that case?
> +					pwm_low = table.points[table.point_count - 1].pwm;
> +					pwm_high = table.points[table.point_count - 1].pwm;
> +				} else {
> +					pwm_low = table.points[idx - 1].pwm;
> +					pwm_high = table.points[idx].pwm;
> +				}
> +
> +				igt_assert_f(cur_pwm >= pwm_low - 20 && cur_pwm <= pwm_high + 20,
> +					     "%s=%d is not aligned with programmed table at temp2_input=%d\n",
> +					     pwm_attr, cur_pwm, temp2);
> +			}
> +		}
> +	}
> +}
> +
> +/* Validate rejection of out-of-range writes and mode-invalid curve programming. */
> +static void fan_test_negative(int hwm)
> +{
> +	char temp_attr[HWMON_ATTR_NAME_MAX];
> +	char pwm_attr[HWMON_ATTR_NAME_MAX];
> +	char pwm_enable_attr[HWMON_ATTR_NAME_MAX];
> +	int stable_pwm = 160;
> +	int num_fans = hwmon_count_fans(hwm);
Maintain a  inverted Christmas tree order.
> +
> +	igt_require_f(num_fans > 0, "no fanX_input nodes found\n");
> +
> +	for (int fan = 1; fan <= num_fans; fan++) {
> +		int point_count;
> +
> +		snprintf(pwm_attr, sizeof(pwm_attr), "pwm%d", fan);
> +		snprintf(pwm_enable_attr, sizeof(pwm_enable_attr), "pwm%d_enable", fan);
> +
> +		fan_require_basic_controls(hwm, fan);
> +
> +		point_count = fan_curve_point_count(hwm, fan);
> +		igt_require_f(point_count > 0, "no fan curve points exposed for fan %d\n", fan);
> +
> +		/* Enter manual mode and set a known-good baseline before probing invalid values. */
> +		igt_info("fan %d: setting manual mode with baseline pwm=%d\n", fan, stable_pwm);
> +		igt_assert_lt(0, hwmon_write_int_attr(hwm, pwm_enable_attr, 1));
> +		igt_assert_lt(0, hwmon_write_int_attr(hwm, pwm_attr, stable_pwm));
> +
> +		/* pwm range is 0-255; writes outside that must be rejected without side-effects. */
> +		igt_info("fan %d: testing out-of-range pwm writes (256 and -1)\n", fan);
> +		igt_assert_lt(hwmon_write_int_attr(hwm, pwm_attr, 256), 0);
Can the exact error be checked (e.g. -EINVAL) instead of "< 0"? This 
would help differentiate failures and make use of errno.h. The same 
applies to the other negative writes.
> +		igt_assert_f(abs(hwmon_read_int_attr(hwm, pwm_attr) - stable_pwm) <=
> +			     FAN_PWM_TOLERANCE,
> +			     "%s changed after invalid >255 write\n", pwm_attr);
> +
> +		igt_assert_lt(hwmon_write_int_attr(hwm, pwm_attr, -1), 0);
> +		igt_assert_f(abs(hwmon_read_int_attr(hwm, pwm_attr) - stable_pwm) <=
> +			     FAN_PWM_TOLERANCE,
> +			     "%s changed after invalid negative write\n", pwm_attr);
> +		igt_info("fan %d: out-of-range pwm writes correctly rejected, PASSED\n", fan);
> +
> +		/* Kernel only exposes up to FAN_MAX_POINTS per fan; point 11 must not exist. */
> +		igt_info("fan %d: verifying point 11 nodes do not exist\n", fan);
> +		pwm_point_attr_name(temp_attr, sizeof(temp_attr), fan, 11, "temp");
> +		pwm_point_attr_name(pwm_attr, sizeof(pwm_attr), fan, 11, "pwm");
Should it be  FAN_MAX_POINTS + 1 instead of the literal 11 (including 
the debug text)? Also, pwm_attr is reused here for point nodes. Can 
separate names be used?
> +		igt_assert_f(!hwmon_has_attr(hwm, temp_attr),
> +			     "unexpected %s node exists\n", temp_attr);
> +		igt_assert_f(!hwmon_has_attr(hwm, pwm_attr),
> +			     "unexpected %s node exists\n", pwm_attr);
> +		igt_info("fan %d: point 11 nodes absent, PASSED\n", fan);
> +
> +		pwm_point_attr_name(temp_attr, sizeof(temp_attr), fan, 1, "temp");
> +		pwm_point_attr_name(pwm_attr, sizeof(pwm_attr), fan, 1, "pwm");
> +
> +		/* Curve writes must be blocked in mode 0 (full-speed) and mode 2 (auto). */
> +		igt_info("fan %d: testing curve writes rejected in mode 0 (full-speed)\n", fan);
> +		igt_assert_lt(0, hwmon_write_int_attr(hwm, pwm_enable_attr, 0));
> +		igt_assert_lt(hwmon_write_int_attr(hwm, temp_attr, 40000), 0);
> +		igt_assert_lt(hwmon_write_int_attr(hwm, pwm_attr, 200), 0);
> +		igt_info("fan %d: curve writes in mode 0 correctly rejected, PASSED\n", fan);
> +
> +		igt_info("fan %d: testing curve writes rejected in mode 2 (auto)\n", fan);
> +		igt_assert_lt(0, hwmon_write_int_attr(hwm, pwm_enable_attr, 2));
> +		igt_assert_lt(hwmon_write_int_attr(hwm, temp_attr, 42000), 0);
> +		igt_assert_lt(hwmon_write_int_attr(hwm, pwm_attr, 210), 0);
> +		igt_info("fan %d: curve writes in mode 2 correctly rejected, PASSED\n", fan);
> +
> +		/* Writing beyond the last exposed point must also be rejected. */
> +		if (point_count < FAN_MAX_POINTS) {
This write fails with -ENOENT because the node does not exist. Is it 
meant to check the driver, or only that the node is absent? Can the 
expected error be asserted?
> +			igt_info("fan %d: testing write to unexposed point %d\n",
> +				 fan, point_count + 1);
> +			pwm_point_attr_name(temp_attr, sizeof(temp_attr), fan, point_count + 1, "temp");
> +			pwm_point_attr_name(pwm_attr, sizeof(pwm_attr), fan, point_count + 1, "pwm");
> +
> +			igt_assert_lt(hwmon_write_int_attr(hwm, temp_attr, 50000), 0);
> +			igt_assert_lt(hwmon_write_int_attr(hwm, pwm_attr, 220), 0);
> +			igt_info("fan %d: write to unexposed point %d correctly rejected, PASSED\n",
> +				 fan, point_count + 1);
> +		}
> +	}
> +}
> +
> +/* Validate that the selected fan table remains active and unchanged after resume. */
> +static void fan_test_suspend_resume_table(int hwm,
> +					  enum igt_suspend_state state,
> +					  const char *state_name,
> +					  enum fan_table_mode mode)
> +{
> +	char temp_attr[HWMON_ATTR_NAME_MAX], pwm_enable_attr[HWMON_ATTR_NAME_MAX];
> +	int num_fans = hwmon_count_fans(hwm);
> +
> +	igt_require_f(num_fans > 0, "no fanX_input nodes found\n");
> +
> +	for (int fan = 1; fan <= num_fans; fan++) {
> +		struct fan_table table = {0};
> +
> +		snprintf(pwm_enable_attr, sizeof(pwm_enable_attr), "pwm%d_enable", fan);
> +
> +		fan_require_basic_controls(hwm, fan);
> +
> +		table.point_count = fan_curve_point_count(hwm, fan);
> +		igt_require_f(table.point_count > 0,
> +			      "no fan curve points exposed for fan %d\n", fan);
> +
> +		if (mode == FAN_TABLE_USER) {
> +			igt_assert_lt(0, hwmon_write_int_attr(hwm, pwm_enable_attr, 1));
> +			fan_program_user_table(hwm, fan, &table);
> +			fan_verify_table(hwm, fan, &table);
> +			igt_info("fan %d: suspending with programmed table using %s\n",
> +				 fan, state_name);
> +		} else {
> +			pwm_point_attr_name(temp_attr, sizeof(temp_attr), fan, 1, "temp");
> +			igt_assert_lt(0, hwmon_write_int_attr(hwm, pwm_enable_attr, 2));
> +			fan_read_table(hwm, fan, &table);
> +			igt_info("fan %d: suspending in stock-table mode using %s\n",
> +				 fan, state_name);
> +		}
> +
> +		igt_system_suspend_autoresume(state, SUSPEND_TEST_NONE);
The system is suspended once per fan. Can all fans be programmed first, 
followed by a single suspend/resume and then verification of each fan?
> +
> +		igt_assert_eq(hwmon_read_int_attr(hwm, pwm_enable_attr),
> +			      mode == FAN_TABLE_USER ? 1 : 2);
> +		fan_verify_table(hwm, fan, &table);
> +
> +		if (mode == FAN_TABLE_STOCK)
> +			igt_assert_lt(hwmon_write_int_attr(hwm, temp_attr, 41000), 0);
temp_attr is set only in the stock branch and used only there. Can it be 
initialized or kept local to that branch?
> +	}
> +}
> +
>   static void check_if_temp_valid(int hwm, char *sysfs_name)
>   {
>   	int32_t cur_temp = 0, limit = 0;
> @@ -66,7 +551,6 @@ static void hwmon_read(int hwm)
>   
>   		if (!strncmp(de->d_name, "temp", 4))
>   			check_if_temp_valid(hwm, de->d_name);
> -
>   	}
>   	closedir(dir);
>   }
> @@ -94,6 +578,10 @@ static void hwmon_write(int hwm)
>   		if (!(st.st_mode & 0222))
>   			continue;
>   
> +		/* Fan-control nodes require mode-aware writes and are tested separately. */
> +		if (is_fan_control_attr(de->d_name))
> +			continue;
> +
>   		rw.attr = de->d_name;
>   		igt_sysfs_rw_attr_verify(&rw);
>   	}
> @@ -120,6 +608,39 @@ int igt_main()
>   		hwmon_write(hwm);
>   	}
>   
> +	igt_describe("Verify pwmN_enable mode transitions and full-speed behavior");
> +	igt_subtest("fan-pwm-enable-modes") {
> +		fan_test_pwm_enable_modes(hwm);
> +	}
> +
> +	igt_describe("Verify fan curve programming and readback in manual mode");
> +	igt_subtest("fan-curve-setup") {
> +		fan_test_table(hwm);
> +	}
> +
> +	igt_describe("Verify invalid fan-control writes are rejected");
> +	igt_subtest("fan-negative-tests") {
> +		fan_test_negative(hwm);
> +	}
> +
> +	for (int i = 0; suspend_states[i].name; i++) {
> +		igt_describe("Verify user fan table state persists across suspend/resume");
Can the descriptions in the doc header and igt_describe() be kept 
identical? The same applies to fan-curve-setup and the stock-table subtest.

Regards,
Soham
> +		igt_subtest_f("fan-suspend-resume-with-user-table-%s", suspend_states[i].name) {
> +			igt_info("Testing suspend/resume with user fan table using %s\n",
> +				 suspend_states[i].name);
> +			fan_test_suspend_resume_table(hwm, suspend_states[i].state,
> +						      suspend_states[i].name,
> +						      FAN_TABLE_USER);
> +		}
> +
> +		igt_describe("Verify stock fan table mode persists across suspend/resume");
> +		igt_subtest_f("fan-suspend-resume-without-user-table-%s", suspend_states[i].name) {
> +			fan_test_suspend_resume_table(hwm, suspend_states[i].state,
> +						      suspend_states[i].name,
> +						      FAN_TABLE_STOCK);
> +		}
> +	}
> +
>   	igt_fixture() {
>   		close(hwm);
>   		drm_close_driver(fd);
