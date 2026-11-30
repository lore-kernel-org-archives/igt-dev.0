Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716AD606A327
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 13:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NbdudFeY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2560910E368;
	Mon, 30 Nov 2026 13:18:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4032710E368
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 13:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796044617; x=1827580617;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=h+jBGXL2c8DasjXRijvnkBk6EV2wYTPhWAF6ghPdfZ8=;
 b=NbdudFeYLLwQsyiLt6Yqj/lZIDxL1tqPKDBGOiYGpOJ13OjDzt/5Q5K0
 AW3bAuHABoCS5/j3cScIbf1eBpKWCbTi+AU1lUDEIeT/9LMhUBNErobVu
 aVSh3N7ZQUEoxkoUgwcsHoUPHXytjjK6IVsu5wN+ZSGM9d1LkydHmm9cX
 zdHmS4MdeskJxbgZnBQ7Jfg532zF/fJ2dUFIIYiUSl3Ny4ySO6/7yfqmS
 sLCbkBDRZ958rlcPnMcCCXwphtHxumxC0lBnsWV0ECibI4cOD8TxtFWPo
 sb/LG3zdZa5G3HiAHV3s0U2eRSeoZrsWgzwykylpzOq8wqSGXLI7cKlb6 Q==;
X-CSE-ConnectionGUID: 6tpDsi3eTCGG8NPJK0wToQ==
X-CSE-MsgGUID: kR6qjZ52QJ6mcWHw62LKaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4871207"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4871207"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 05:16:57 -0800
X-CSE-ConnectionGUID: wcbwnDXZS/KBMQMe6ngQfA==
X-CSE-MsgGUID: 5OavQw9XQrC1bYZreG9NiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13535254"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 05:16:57 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:16:56 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 05:16:56 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.22) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:16:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UByDCuQ0y1CHdbu+HjekkvrICiCYSdP741NNs7p2JiX0jUluR3Ts+JN0U97yDAtLOPx51m3phHWtcvSU/0RFoRXb6yZ1ZejUhTtCiajHK+fIDLUFtl01+AILad3KOtC/x41KFpMFLf59BzY4FeEqWSTbx0ngyOyz0A62rIzrDD4sYaaEuthbirtYapF1AQOxpynq+iEBEFjz21FtD1rkrDxl8P45WQ1nwOxPgz6HgnW/jyqdtUREn5m2/Ik82NQ7ucehjZrXOLJCnd2FWf4WBhUuldROKgFwpKteewgw4Bo4z67/p01EJWJ53E1nqg8vKhT59DQWAPtucyOjoxCPHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h+jBGXL2c8DasjXRijvnkBk6EV2wYTPhWAF6ghPdfZ8=;
 b=IKp1R4wBH4U0o72CmIJl2PuxaI3j0ogECCUvzaMOAuNu4pduigMflkd8nkUAwCxLaa0fbHarCuBMIyLMuQzHKjDSgi08Mu3/5kYK6YD6P501+MjqR8H11wvC6CQSW778EO0e9duRZ8fWbaySOliaAnhTdyEYrCPVo0D+mCuaEvRxNcvgy9RoYMBMq89F/QQ7Dj01PG3cVA8kOy8i6Xk20lf3f0zi73n5AtTZf20zkGQ28G9PjPE7Kd4A0gCy62VbBM2mTUXc+0BgorzqNkoD6kgb1LZv3CSI/RVmBoblBOdRQhpeL4lvLL5QoMpH83QmVpaaVP0zgB43sBL1Olz6Lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7651.namprd11.prod.outlook.com (2603:10b6:8:149::8) by
 SA2PR11MB4889.namprd11.prod.outlook.com (2603:10b6:806:110::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 13:16:54 +0000
Received: from DS0PR11MB7651.namprd11.prod.outlook.com
 ([fe80::901e:b308:292b:1b2f]) by DS0PR11MB7651.namprd11.prod.outlook.com
 ([fe80::901e:b308:292b:1b2f%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 13:16:54 +0000
Message-ID: <49017246-897f-42ee-bbe5-77ba863d0dd6@intel.com>
Date: Mon, 30 Nov 2026 18:46:47 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t] drm-uapi/drm: sync with kernel a1b6cf8e5e7e
To: Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: David Francis <David.Francis@amd.com>
References: <20261127120012.79600-1-kamil.konieczny@linux.intel.com>
Content-Language: en-US
From: "Koppuravuri, Ravi Kishore" <ravi.kishore.koppuravuri@intel.com>
In-Reply-To: <20261127120012.79600-1-kamil.konieczny@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0231.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f4::18) To DS0PR11MB7651.namprd11.prod.outlook.com
 (2603:10b6:8:149::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7651:EE_|SA2PR11MB4889:EE_
X-MS-Office365-Filtering-Correlation-Id: 2dc2c798-0d8c-4b34-83f4-08df4ee433f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261022115727099003|261022113327099003|261021123027099003|261021121427099003|261102130727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: olIODIDLxSJLpy/bfcm9mbDE8eKOKNBQz/Q1qOg6y12TwQTA9UoKun0n5EGI6jWhMtym7ED9/E/9LfY2MoYANxZc0yAKieU/um9rX5D4W5xAsTWkPE4i9PDZIfU9DPhjRas0qFPrxqEeyObzWRnlNuY6OmEFjJgqYTECTFydoCFCw24TZXeYnqN9QyXaUSlDPcd0CC2zqXg+FEINJhK98nb+q5s9yTd4ldbfk0I0+QLUYPVZblSnQ2Scf48PFUKs+i5dK9frC6hp1dvo5LlHmRaXogpty1dxmVebftY4e1OLfnX1FwYYnBkZDOjtgcpdy0rOrAYXSMKclspRVgGB6CNCo8u9upiUf+ZUl6TxzThyX0krlP2/EfQTHU5JRWRRnS3yfV30dOdpYWcQ8oSnT6l+GHneGH9tbkqJO5WgkIFThopu8Ljbpv38pLhcP6wOt4R5oM6HLWy6Z3q3SWbp6vY6Q3+VKHrCO3/LNRXXONr+lk/p58fcClczB9ogo8/f43pzn20mr+SITKZK3Kngf1z4qEAhD8SFf8WRHBYo0XJCZzwWj8bKQqRbxSWUSzMiJKhv4XP4WAy828Rk+CHa6peeDDGLIjPitFzcdXi4HCcj63JCxEantDStZZaRGm2xfP7HuyhHvIL4jJytEqTqVIwUl/0miCjbjb2UDKmVd9k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7651.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261022115727099003)(261022113327099003)(261021123027099003)(261021121427099003)(261102130727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MjVibEtnTzBPZ1YyeGlsemV1RGJ1SS8ycllWVEVSRUVvYXA0RmljcDg1OG5D?=
 =?utf-8?B?YXYxNkFvcXh6d0VSZURuTzlPOXZFdThqdEFEY2RWWWpZVDJ0cUhCUFJhWUdj?=
 =?utf-8?B?KzBTUEhEU285RytoWmFqOVFldTYyWkswNkNvOHNheldVNkNoaTJmVlMrK2ds?=
 =?utf-8?B?Nnk1MFJXc3ZWeWN6dFdRS212Uy8ya3V6S0NsaGlROFdQZmYrSVVMR1JMNE1C?=
 =?utf-8?B?dER6WFFHN3dFVWFEbUVCQk5SSlNOOERvU3dXTlp0bGZ5eW1uSVVVcDJFWlda?=
 =?utf-8?B?QWs4YUNaSE5HeVFmWGs2RS9QQ1c4dWRFbkYwYTNuNGlRaWloakVqTWNwUFhj?=
 =?utf-8?B?eStmajE3bGc0ZkMzN2h0YzFka204NkRZN0ZWYWw0Uy92YnFrQ3NhYUVCZjc5?=
 =?utf-8?B?Ry9WNVRvQjF1QTkwckp2MnpZSjAzUUJ5cEpjbnVCaVpHM0lPbTJWaXRQeUVp?=
 =?utf-8?B?YS9KclNseEFMTVhSZjJXVTk1eVlzaEF6cUdGOFZ0bnRwUmdGb1NheEREM01M?=
 =?utf-8?B?NkkxK1REdkhiUjQzVUFxUGU1NHY1dnFwWjlLbkFITkJnNmRmenVVNFdsS0JO?=
 =?utf-8?B?YjMySVZjVWlTZDJqaDR0S29BRjc2bGx3Y0JGS0EwNnVHYi9oMEtNbjAzcmdJ?=
 =?utf-8?B?ZVZ6NW5yTE1KQWk2MzcxUlZrc0oxRlRBZC93aXBraERvN3NLekxFc3lIUHNO?=
 =?utf-8?B?Nkk3WjBHOGdkUTRSeWJhVHpsY3MyRkhHL0Rnd3BwT0RrN2NxblgwN3hoQXZu?=
 =?utf-8?B?OXIxdTc0MUQ2SU1RY2x5bU1RR0J4azZCSkRWV2pwTDZBREI0QUYrczM5MTE5?=
 =?utf-8?B?WWxwcEJJMTlCQUVFV3RqU3BVYll6eDIrYVgrK3pRSFI1VzdkSVdtTGdsSTAy?=
 =?utf-8?B?T2JGR253M2xZa2M1MmdjN1YzRVFIUzlJT0ErMG45Ym9hWU9pd3hqemI1bm5w?=
 =?utf-8?B?SE5XL0ZLUmo4RnBXQTN1VWtuS2lLaVhBbUNkMERZNnk4LzJ1L1l5Njk1Z3FF?=
 =?utf-8?B?eWJtZDZ1NEJhd3NYeExJL09jcWtFVTdKMFd5dTBoQlVDaXpSMWRpeUtwY0VN?=
 =?utf-8?B?UGpzMDJOODNPZkxZaW1tVzFoajY3bFdQbFVlczd1Q2UwUzJJdEhYWjhNVVBy?=
 =?utf-8?B?akNCQzR2WkV6aGR0V1oyRCtranpGZUFwcE5nT1M0bnNrUUdSYUVyYlRIckdG?=
 =?utf-8?B?MmtCc3BVZmdXb1RxSytiNEhqNHhmQ25FRGJKVXNpQmpXdU5ZenRqN1E4QU4z?=
 =?utf-8?B?TS9YSng2MnR2WGpJVGtSb0JXMXhJOUJLYnMyazVlTnNzSVZFNTYzRmtRY0Vo?=
 =?utf-8?B?SHJMZ3BZQ3RsV3plN05RU0tnK0Nud3AxVlA3YUZITVh3ZGZLOG80UmNoNjVU?=
 =?utf-8?B?S3puK0VyaGVtTUdEOEJ2R0ZsaDJCdjJVS2xEWG9YWjVCU3l5MkV2L2p6Sjhx?=
 =?utf-8?B?dC90ejNPeDNENEQ2Y3JZcGh3NzIzemV2TjBJOEJhWnNKTkc5QjR6T3JudTMy?=
 =?utf-8?B?WCt6aTNpOEJGSU0xSExreGMrUmk0RGdsWisyU0gvaUhPZXJkVEVpUHFsNkNr?=
 =?utf-8?B?VU5IdEw1cEwwZDV6Vkk0RkdhZDlnUHVtQnhER1lBQ3V0b0p3YUtlUDNta3JL?=
 =?utf-8?B?MWhPV09WYlBYenRCcXpsTFAveWMyYnR3SG9hcEdqWTUzcXRrTGh2UVc4QXJP?=
 =?utf-8?B?ckE1N25sTU90eFRGV2Z4bFgvVHIweEllbXBvWjBwR24wejh1cHdSMXozb2hl?=
 =?utf-8?B?OHkrSWt6ZGY1U2ZZUUQwLzZEK0xHZklQSlQ5alYzRlQzVEI1bFZaK2g4cjh4?=
 =?utf-8?B?NE1HQTVOY2o4aVAvdXJCS1BLTWF3NUVpT1BLekpIL0l1YTRWU3VxMkQ2UlBv?=
 =?utf-8?B?WWE3b2tIRnJBeU1kZjBtNmlCdlZMSm1sMmkxSUU5QjhSK0RDUnlMZ0xSWm9Y?=
 =?utf-8?B?QlJFWjZBVS8vT0d2VHd0c2xINzJ6TlBSWXJYdENYbFdTY2VBSUplVDRGakhY?=
 =?utf-8?B?dTYyR2IxOWVHRThnMmM2Y2VsV0twSHlMaUdFUmNCek8ycFV1cmVUZGRLNkVi?=
 =?utf-8?B?Y3ZEYkxPaGdhbUF6dUhuOFJtUFNOdXY0SlF2RWpud21iZVk0Vlk3alNTY28z?=
 =?utf-8?B?dEV3SG1FSjBCMkU3TEswMldBQVJMcWxxOFFVMkp1aFIrRkhPRFVlN3hQMld3?=
 =?utf-8?B?clpLQ2xpU2gzLzJJQ090SkFac1p1OFNHejdjeHRRV1lPU3RpMGlhdlZjK2p6?=
 =?utf-8?B?emppWnIvbzhLTDR3MDI0YlFtWldaTnJSQnNLYVVBZm13amVDUXJIRTJaOXhT?=
 =?utf-8?B?QThoWDNGRTkzTXlnOVpnSSs5UXVkSW9ud0o4SFhpdmJNYWdoTUhvMUMzckF6?=
 =?utf-8?Q?P+RAOwMJ6s3itZFJSH1BXmXC13jpgd7mmelgO?=
X-Exchange-RoutingPolicyChecked: Azk2od6px5vvJyB1qXe2eofe5YqeZyMpR1xE0qfeK1sEVrivPGEKzR3dKyKW/QsmBCOWQSFD9C5xi3kLextRzlsUopGoiXa9szeuzazk+u6og6dzN2oyT8DSVHFZP420VmEPRPAPymOHHdahOxeb29XHw5obsBDUo4xR+ZLwt2VRWGNiP34xm40pVTbz+AAECeCIROV8HqARs4cG1phrQ+Zig/FDNhJb1s/cBK+ieRH2FAy55g4aG0zG+5SkoTvp3+pzOJfEDT3DdU35QoLezApFtWjsaJURBqB9xwI7cjeVrW1SdYl99bfVmXWcHgWYJay0gxVDNJaY7Jwj4Zk66w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2dc2c798-0d8c-4b34-83f4-08df4ee433f1
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7651.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:16:54.2072 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IYIKxgqvOM+Zztgmdd1tv5D4r86pTUAJpk5/oUG9Y7cZUqVK2Hk+n6xX+Enu8Yx1vU8zpG6YezG9389uvSkZJfmVCQdTi3/nJZNS8WstNT6bBLd+k8v89YfZdzcsxr77
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4889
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

Hi Kamil,

On 27-11-2026 17:30, Kamil Konieczny wrote:
> Sync drm.h with drm-next kernel, this will bring following
> changes:
>
> a1b6cf8e5e7e ("drm: uapi: Use SPDX in DRM core uAPI headers")
> dc2d30e7db83 ("drm/doc: document DRM_IOCTL_SYNCOBJ_EVENTFD")
>
> Cc: David Francis <David.Francis@amd.com>
> Cc: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> Signed-off-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

LGTM
Reviewed-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>

Regards,

Ravi Kishore K.

> ---
>   include/drm-uapi/drm.h | 124 +++++++++++++++++++++++++++++------------
>   1 file changed, 87 insertions(+), 37 deletions(-)
>
> diff --git a/include/drm-uapi/drm.h b/include/drm-uapi/drm.h
> index baa620e3f..b051d2da4 100644
> --- a/include/drm-uapi/drm.h
> +++ b/include/drm-uapi/drm.h
> @@ -1,3 +1,4 @@
> +/* SPDX-License-Identifier: MIT */
>   /*
>    * Header for the Direct Rendering Manager
>    *
> @@ -11,25 +12,6 @@
>    * Copyright 1999 Precision Insight, Inc., Cedar Park, Texas.
>    * Copyright 2000 VA Linux Systems, Inc., Sunnyvale, California.
>    * All rights reserved.
> - *
> - * Permission is hereby granted, free of charge, to any person obtaining a
> - * copy of this software and associated documentation files (the "Software"),
> - * to deal in the Software without restriction, including without limitation
> - * the rights to use, copy, modify, merge, publish, distribute, sublicense,
> - * and/or sell copies of the Software, and to permit persons to whom the
> - * Software is furnished to do so, subject to the following conditions:
> - *
> - * The above copyright notice and this permission notice (including the next
> - * paragraph) shall be included in all copies or substantial portions of the
> - * Software.
> - *
> - * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
> - * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
> - * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
> - * VA LINUX SYSTEMS AND/OR ITS SUPPLIERS BE LIABLE FOR ANY CLAIM, DAMAGES OR
> - * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
> - * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
> - * OTHER DEALINGS IN THE SOFTWARE.
>    */
>   
>   #ifndef _DRM_H_
> @@ -591,34 +573,65 @@ struct drm_set_version {
>   	int drm_dd_minor;
>   };
>   
> -/* DRM_IOCTL_GEM_CLOSE ioctl argument type */
> +/**
> + * struct drm_gem_close - Argument for &DRM_IOCTL_GEM_CLOSE ioctl.
> + * @handle: Handle of the object to be closed.
> + * @pad: Padding.
> + *
> + * Releases the handle to an mm object.
> + */
>   struct drm_gem_close {
> -	/** Handle of the object to be closed. */
>   	__u32 handle;
>   	__u32 pad;
>   };
>   
> -/* DRM_IOCTL_GEM_FLINK ioctl argument type */
> +/**
> + * struct drm_gem_flink - Argument for &DRM_IOCTL_GEM_FLINK ioctl.
> + * @handle: Handle for the object being named.
> + * @name: Returned global name.
> + *
> + * Create a global name for an object, returning the name.
> + *
> + * Note that the name does not hold a reference; when the object
> + * is freed, the name goes away.
> + */
>   struct drm_gem_flink {
> -	/** Handle for the object being named */
>   	__u32 handle;
> -
> -	/** Returned global name */
>   	__u32 name;
>   };
>   
> -/* DRM_IOCTL_GEM_OPEN ioctl argument type */
> +/**
> + * struct drm_gem_open - Argument for &DRM_IOCTL_GEM_OPEN ioctl.
> + * @name: Name of object being opened.
> + * @handle: Returned handle for the object.
> + * @size: Returned size of the object
> + *
> + * Open an object using the global name, returning a handle and the size.
> + *
> + * This handle (of course) holds a reference to the object, so the object
> + * will not go away until the handle is deleted.
> + */
>   struct drm_gem_open {
> -	/** Name of object being opened */
>   	__u32 name;
> -
> -	/** Returned handle for the object */
>   	__u32 handle;
> -
> -	/** Returned size of the object */
>   	__u64 size;
>   };
>   
> +/**
> + * struct drm_gem_change_handle - Argument for &DRM_IOCTL_GEM_CHANGE_HANDLE ioctl.
> + * @handle: The handle of a gem object.
> + * @new_handle: An available gem handle.
> + *
> + * This ioctl changes the handle of a GEM object to the specified one.
> + * The new handle must be unused. On success the old handle is closed
> + * and all further IOCTL should refer to the new handle only.
> + * Calls to DRM_IOCTL_PRIME_FD_TO_HANDLE will return the new handle.
> + */
> +struct drm_gem_change_handle {
> +	__u32 handle;
> +	__u32 new_handle;
> +};
> +
>   /**
>    * DRM_CAP_DUMB_BUFFER
>    *
> @@ -872,14 +885,15 @@ struct drm_get_cap {
>   /**
>    * DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE
>    *
> - * If set to 1, the DRM core will
> - * - expose plane COLOR_PIPELINE properties for pre-blending color management.
> - * - reject setting of these plane properties:
> - *   - COLOR_ENCODING
> - *   - COLOR_RANGE
> + * If set to 1 the DRM core will allow setting the COLOR_PIPELINE
> + * property on a &drm_plane, as well as drm_colorop properties.
>    *
> - * The client must enable &DRM_CLIENT_CAP_ATOMIC first.
> + * Setting of these plane properties will be rejected when this client
> + * cap is set:
> + * - COLOR_ENCODING
> + * - COLOR_RANGE
>    *
> + * The client must enable &DRM_CLIENT_CAP_ATOMIC first.
>    */
>   #define DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE	7
>   
> @@ -913,13 +927,17 @@ struct drm_syncobj_destroy {
>   };
>   
>   #define DRM_SYNCOBJ_FD_TO_HANDLE_FLAGS_IMPORT_SYNC_FILE (1 << 0)
> +#define DRM_SYNCOBJ_FD_TO_HANDLE_FLAGS_TIMELINE         (1 << 1)
>   #define DRM_SYNCOBJ_HANDLE_TO_FD_FLAGS_EXPORT_SYNC_FILE (1 << 0)
> +#define DRM_SYNCOBJ_HANDLE_TO_FD_FLAGS_TIMELINE         (1 << 1)
>   struct drm_syncobj_handle {
>   	__u32 handle;
>   	__u32 flags;
>   
>   	__s32 fd;
>   	__u32 pad;
> +
> +	__u64 point;
>   };
>   
>   struct drm_syncobj_transfer {
> @@ -1032,6 +1050,13 @@ struct drm_crtc_queue_sequence {
>   	__u64 user_data;	/* user data passed to event */
>   };
>   
> +#define DRM_CLIENT_NAME_MAX_LEN		64
> +struct drm_set_client_name {
> +	__u64 name_len;
> +	__u64 name;
> +};
> +
> +
>   #if defined(__cplusplus)
>   }
>   #endif
> @@ -1274,6 +1299,13 @@ extern "C" {
>    */
>   #define DRM_IOCTL_MODE_GETFB2		DRM_IOWR(0xCE, struct drm_mode_fb_cmd2)
>   
> +/**
> + * DRM_IOCTL_SYNCOBJ_EVENTFD - Register an eventfd to be signalled by a syncobj.
> + *
> + * This can be used to integrate a syncobj in an event loop.
> + *
> + * The IOCTL argument is a struct drm_syncobj_eventfd.
> + */
>   #define DRM_IOCTL_SYNCOBJ_EVENTFD	DRM_IOWR(0xCF, struct drm_syncobj_eventfd)
>   
>   /**
> @@ -1296,6 +1328,24 @@ extern "C" {
>    */
>   #define DRM_IOCTL_MODE_CLOSEFB		DRM_IOWR(0xD0, struct drm_mode_closefb)
>   
> +/**
> + * DRM_IOCTL_SET_CLIENT_NAME - Attach a name to a drm_file
> + *
> + * Having a name allows for easier tracking and debugging.
> + * The length of the name (without null ending char) must be
> + * <= DRM_CLIENT_NAME_MAX_LEN.
> + * The call will fail if the name contains whitespaces or non-printable chars.
> + */
> +#define DRM_IOCTL_SET_CLIENT_NAME	DRM_IOWR(0xD1, struct drm_set_client_name)
> +
> +/**
> + * DRM_IOCTL_GEM_CHANGE_HANDLE - Move an object to a different handle
> + *
> + * Some applications (notably CRIU) need objects to have specific gem handles.
> + * This ioctl changes the object at one gem handle to use a new gem handle.
> + */
> +#define DRM_IOCTL_GEM_CHANGE_HANDLE    DRM_IOWR(0xD2, struct drm_gem_change_handle)
> +
>   /*
>    * Device specific ioctls should only be in their respective headers
>    * The device specific ioctl range is from 0x40 to 0x9f.
