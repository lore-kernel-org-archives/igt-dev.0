Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A98F606A31C
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 09:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nH4XW9v8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2063210EDE7;
	Mon, 30 Nov 2026 09:26:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 755AF10EDEC
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 09:25:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796030704; x=1827566704;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=WWjyOVznlEDCa1fWspkMYKM7T5sboUNGgf0FTS4eOY4=;
 b=nH4XW9v8EeXOKWw6ffAo2tHf4jgiTULYEK1gGeigO7b7NbD4nHYB2dhh
 Q1WTBNnWAIkLtGUxt8N6/I6vlSK9weN4OVSHPszYN7Dl9D/bJpasf9eRP
 ieQlQi73Vgs73SaYcMay1nzNIHZaFd+izv3BZaTPj4kKjOb4Qj34VAZKP
 kJh/2fVZvacxFEHffjwsJK+KIJdxD1372jc1lEK/LgfWgUkXbDbhHUNZU
 W6UmIav0/txkhPIXJg3qwhqgBTzMUiIb5kFXYeDwWgbMy8lUolroyYkEw
 DyoWS2Vop+QSZeOyfFLC4oIVf0PTpD3l8vAjBkfH1TcTLl+SFMFe0kVwu g==;
X-CSE-ConnectionGUID: TQrwDx83TnadP6cOKlmr1g==
X-CSE-MsgGUID: TEiq1uVcT9aFFlWIghZD/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4767906"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4767906"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:24:42 -0800
X-CSE-ConnectionGUID: lg3LKdYxSXOT8zpMc3r2Jg==
X-CSE-MsgGUID: xz+iiyrYT3eL4g+ZlVe1MA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13058276"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:24:41 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:24:40 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:24:40 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.16) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:24:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DFxbTZKwqeXeeBHfCTPsNF73Mp9Dyqa0y2oFhwqxWe63Gk+KKxzJJ/8Sw728bXZjCKaVkwe0/19Ti8wxpZ3hH9Je3+uNoqpomGGUWtl0naqkKMdbiJL63BnKfMXA1X3wE13U+FyMQSpblCLfk2Z8G2wNuvAxDopDUQmAVfhQrIdDmGvLKi1z/GTOqFGFte8SzK/FfSZuj9WN7y6IBL3QMExaRkCl0d+XAR9Wb62+8m5LOreguWJSzMUWQbZlHLEMtvuoMJ/w9Q51xoE7H53bkeifAjjbQ5n/YyVmiwjbjWdMjpPakRCeDzAhv2jatuAbVOYU+nZKwtHGo83MQRjZQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WWjyOVznlEDCa1fWspkMYKM7T5sboUNGgf0FTS4eOY4=;
 b=Tmrvm3SIeJ4HXu6dCcAxfI33XGKoziY/YWJ50xK+F0TGL/hX1hDUnj597Y4yD5KWGqBEVrMsZV+/ndDY1wbfCThS2W+LhplGQlwRTCis+9S2FK+pgJlJvtdQkqbsRe1ws/VdQxgeugCAlEtrOzeVgmEszRxTZdvi/w3cKqFOydtPSB7Xipb78kbxaeh2sFc2GpLu6GbF1iDud8SKsdN9kBDBDAaxnjGSbA+m2UGfbdTuUPYt0plElPLlehBii3u8ETRTStBrzVFG/RHC/KOw1mJZGmfcpiOAYGMpq8t94JvPN2g9Dwq/KtNUY90z5jW/ePQrGyXil3CzrqLw5A3IsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6407.namprd11.prod.outlook.com (2603:10b6:8:b4::11) by
 CY8PR11MB7315.namprd11.prod.outlook.com (2603:10b6:930:9e::15) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Mon, 30 Nov 2026 09:24:38 +0000
Received: from DM4PR11MB6407.namprd11.prod.outlook.com
 ([fe80::26bd:1704:645f:7fd4]) by DM4PR11MB6407.namprd11.prod.outlook.com
 ([fe80::26bd:1704:645f:7fd4%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:24:37 +0000
Message-ID: <ea6fb1e9-4694-4246-a6b5-3380eb7f1984@intel.com>
Date: Mon, 30 Nov 2026 14:54:30 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t 1/2] tests/intel/xe_configfs: Avoid leaking configfs
 device groups
To: Soham Purkait <soham.purkait@intel.com>, <igt-dev@lists.freedesktop.org>, 
 <riana.tauro@intel.com>, <badal.nilawar@intel.com>,
 <kamil.konieczny@intel.com>
CC: <anshuman.gupta@intel.com>
References: <20261127102438.2249575-4-soham.purkait@intel.com>
 <20261127102438.2249575-5-soham.purkait@intel.com>
Content-Language: en-US
From: "Anirban, Sk" <sk.anirban@intel.com>
In-Reply-To: <20261127102438.2249575-5-soham.purkait@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0172.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1af::16) To DM4PR11MB6407.namprd11.prod.outlook.com
 (2603:10b6:8:b4::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR11MB6407:EE_|CY8PR11MB7315:EE_
X-MS-Office365-Filtering-Correlation-Id: 15b0a16a-29c3-4438-f41d-08df4ec3c135
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: ItzyOucw6xNn44fdHmCfCIyQEOloW7Uol3Io5pA5r/pfiJZ+SXuDU8YVG+yBaUkhdUEdG8tYQJ6a466poNiihLtbdNxGIhnLYkTijxFJ1dRZkMr07l3GWDRTzb8sgJ1ylq/RLpEB1s4WPID1vXHdDUOmwL5QrlJXUm2tEV8Kpk1iUiCjS3Clhw3nH2A6Hy4/vvRZXQB6H+HjvGBzeRLjE1ifXx1wUa8GjHuFb0Rwj5ndCzWHD03g0m+JLG7kTVgUiYS0qZhaTFLmaOsSeJVyGi3u2u8urPrXaM22jOvNtqwxP+1p0Y25M7UPWk3Xb406oUncMpC9+tWGRLJ0d/K7avqv2dAYAWokmzP1/6ow0wz5mze8j5cqD8DaJUWWRJp1nzPMU+n+EtK5ySBK7zZlMhQnuq8LWhh7pP9ALcyTJRvG55xVIyWzvmn4Nl//tj8U9gHjiLBM6tXRw8YY3swbTXtgEnEJK4YqPoaDpGM9kGfb/ml3UvdTFr8Ph3C2ikyy3WJw/0beij3n0qY+fKgLAcaKV00unCi3eR4dCMICfxQ7G6l7Qutzu2QsrSajQGP+V5KdQgOoo8CX19V5LbcAl19PwWheAyiCKOToxeIzR/FUAJgiyBB0A1qhtA7jomrK7H3JLDhXtXe6tUln5mQ90SbGaoN1IhDodv4GVhVvNQQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6407.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z2MvbmFHR3FnVmY4SDFna0F1aGp0eW5nV0xXMGRvVmFCRkMwYUNDK21ubUVG?=
 =?utf-8?B?UUxUVGFUMDFOcmV4dW4wSVErcVo4SDhrdUxRU2h6WGVDVndHZTgwNDBaemVh?=
 =?utf-8?B?WWthNHVWb05VRnAzSWlydkZuc3YwWlRPVmNwaCsvbFA4VVZDY1hVSFNkRDVm?=
 =?utf-8?B?dDF6WWZhMGFWMTRnV29TRTkwdlZBQ21YMzhRWWdIUjYvRkk1T3R1enp0aTRG?=
 =?utf-8?B?bFY1YU5UWlZPd3ZMQ2VnRmtpUmk3V0d1MnhEN2dTMUVkVFpvSzkvZnptNCt1?=
 =?utf-8?B?SmpxaWNyeG5hQXlpZFlvQjlHRWJGNng4am9zdUNrWmxQd3FoSS9JN2ZtLzl4?=
 =?utf-8?B?dVI4YXVuZjYwdUZ6K1liekxGRVV0anpGOUExUVQ4SHh0WmJCcC9SNEJTVkI1?=
 =?utf-8?B?QzBnamtZeUp5eDdBRW9HZE85NDVGWUFQUnhNKzhVNEZGWlVSRW8zcllLNnNM?=
 =?utf-8?B?UUtldUxiSlJ5LzVIalN2YVJ2Vm1MN0RnK09TK1dhY3ozU0VwWnJyZ2FOYmVw?=
 =?utf-8?B?bHBVTWxhS3pFcUdDSEx6bDlpYjZmaXdFZHJlRzVtNkpEMDdtWGE0WmdJNHlJ?=
 =?utf-8?B?dEtlWUNiNkFseVpqMzVtMTlJOHQvVDVHL1ByV2xrU3NBTnlHWVIzZUZzV0tC?=
 =?utf-8?B?WC9WVkZHeEM0NVp3eVU5ZGczZnRZbFRXbjVwcUh5UHlEYnBKL3hibmh0UDZv?=
 =?utf-8?B?WTAzdzg5UUgyL216d05Vdm8rblJ3UWpoN01jZENqZ1AvSkRNOHZ0bk56cjNW?=
 =?utf-8?B?Y0pac21iVmtMREl5alY0TjcvK2QrQjRRa0ExSXZ1VWpBN1I2Z3BPaVU0Mjcv?=
 =?utf-8?B?ZE5BaXlwcXlsazd5UVdOMFRVa054QWlaUkkzODB6bVhRZC9hZUhXZC9YUjhi?=
 =?utf-8?B?WTRjSHMvUFY5cmxRWkJzY3JFV0h5eXB4TXFZTUVmdERncHdUVFdJSlhlR3Zo?=
 =?utf-8?B?Zkx0enRVNmRaM1pDb21vaCt6VXRaSXRhTkJkRHRJRXBGR09kVE03SkdyaWMv?=
 =?utf-8?B?MVNITENNT0Q4NGRjcE9sU01YdFphdlB5RC93NFR0SkJoNmFLR29yemsybHNS?=
 =?utf-8?B?a0xHaHNjQjlLdnhxR0JtWHZJcDNPTHVIdDZNTnZnVFU5RzhQSXFPWmxXTm1L?=
 =?utf-8?B?YlpjbVNCaXc5angrSzF1dERYT25VNWdWMmRkeUxuTGlWU2tSS2taT011dHB0?=
 =?utf-8?B?ckNvTmVaKzJZS2NWRTdUdTNLc2hzaUF4dFZrUFVhR29ENVBHanFJanljMmVa?=
 =?utf-8?B?SUQzZXJza2Q0aFZ4UzZIRGRVTjhtMlJqS05ub2hZczBsMjhoOWtqWm5jOFFL?=
 =?utf-8?B?dlFLNTlGTTNTUUJSYjByTGQxbXZhK3EyNGZCL1FqU0JFVXc3S0xFeUVIb3ph?=
 =?utf-8?B?dTgyZjQzdm1mM2FlRDFrY20xTHJqaDJvS3VZeGxTcW1yTVBkeFp1ZTlDQVls?=
 =?utf-8?B?QjR1cDV0Q0NBZ1FGYlh0akFpd0tzR3RRcE91L2RGZHZUU1pzZVJ2VUpLUmRF?=
 =?utf-8?B?ZUg2a3ZpVTZ6UEc3dUJXMHExS0Z3TTlYZENadVFTZy9sNGZTejhoSTgrMHBn?=
 =?utf-8?B?S3hLMDM0VFU2WnVUc0pXUUl4L1gwbUx2dVdZYXZYZDUwT2FoME0xMGZwYmEr?=
 =?utf-8?B?ankvbkpZVmUrajZpSms0ckthUE9oaU5rMUJHU3VkZ0ROdEh4L2pLa05hNlRJ?=
 =?utf-8?B?WFZZSENhc0NMMkNMU0tzUUVGb1E3VUp4dDdOZUlVRHg1QzdrWEJhbEQ2cGlF?=
 =?utf-8?B?K3FEeC9qVGFCdk5sZFNrYXJUMklVNFBRN1lRdkY5bkgrV3lpUlRBL1ZPNHU2?=
 =?utf-8?B?SUpkbDBoczhZNzRaTXhoYW42VkFxTERLOE5JWnlrNWo1R0lrbFRvQ0Vwc1Nw?=
 =?utf-8?B?N012bXl1T0l2ZmRPS3FYVFBiYlNML3NsejBLUXVodFhXbjJTZTVSazlnM1pG?=
 =?utf-8?B?dTVFNVNqTlBScWZtK0tLczFjdGJncVZPRHY2eEs0NFY4V2NtUzBnVzRnUFRO?=
 =?utf-8?B?SDVkQ0c4TnhWQmJwL3MyZnU2VSs1U1VGQkhJRWNsMGlFUTFSMGl0SDg0MFVt?=
 =?utf-8?B?ZUg3dk9vNzEzUllkVDhNWVZyODNMaVpMaWJOTTNqOXYvMnhTeUw0cW1wRmFM?=
 =?utf-8?B?eEM0R1ZTNGtCR2tqNmp1S0Y4eXk0MnNTWHJodmxMQmw1dnFHa25leHdFejA3?=
 =?utf-8?B?L2I4bTZ6ZG9ONGlxVnVkVm55SzkwaVRoZkFxeVBscWVTbEZvekhLRWdmdy9E?=
 =?utf-8?B?MVNITGlMZURoWFBlVE8rOW81Ym1YcTJVUHZnaER6VFN2QkhxNmhjMmJPbE1j?=
 =?utf-8?B?UUJJdE5hbkErUFBLTTFuZlRpc1RjNi8yc3RHWC9kU3hpWWROdWk1Zz09?=
X-Exchange-RoutingPolicyChecked: kBQfLjyrR2NM2BCDgib95oHQ0e567tEKxFNVJkYNcQFElR52X+aTrX4CjC9FRaZYfWkXzsotgdI7FaZIBAfaJskRONsylbdUse++Fz81gyROklSf6EmpautdqNm2wnKL17BtMXua3cQOYBPbEkid1JBDf57nfyMEsj6EPR+gQhgpw3ErfwBqjTTWCPCf78pxBgb/v4TW6NTGW903Fh/dYM4EXOGsVQtqWPmzAxvDRibLuPTQf1npF4pHP0t2zRhLGHsSHkkbD90+PilUDRGWEEZQXFekyl908exD+3lPe/WHx731FGgxg2Q7WD5JtanWaxslRD/tTRIw2aT6UaEbZw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 15b0a16a-29c3-4438-f41d-08df4ec3c135
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6407.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:24:37.8606 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +pDL9nstcWH/h5zvOBgbnKH9MqAjjc3M/lU7MPqilKBbMFqaJQbhTWnJUAi+Mf33OypbVeX2dihEKoERmL+ciw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7315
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

Hi

On 27-11-2026 15:54, Soham Purkait wrote:
> Reuse pre-existing groups without removing them, and clean up
> test-created groups and fds in the configfs tests.
>
> v1:
>   - Split the patch. (Anirban)
>   - Rectify function description. (Anirban)
>   - Remove blank line. (Anirban)
>
> Signed-off-by: Soham Purkait <soham.purkait@intel.com>
> ---
>   lib/igt_configfs.c        |  6 ++-
>   tests/intel/xe_configfs.c | 87 +++++++++++++++++++++------------------
>   2 files changed, 51 insertions(+), 42 deletions(-)
>
> diff --git a/lib/igt_configfs.c b/lib/igt_configfs.c
> index 7bbeca746..0783127dc 100644
> --- a/lib/igt_configfs.c
> +++ b/lib/igt_configfs.c
> @@ -92,7 +92,8 @@ int igt_configfs_open(const char *name)
>    * igt_configfs_create_device_group: create or reuse a device's configfs group
>    * @configfs_fd: configfs directory fd
>    * @name: name of the device group
> - * @preexisting: set to true when @name already existed
> + * @preexisting: optional, may be NULL. If non-NULL, set to true when @name
> + * already existed, false otherwise
>    *
>    * Creates the configfs group @name under @configfs_fd. If the group already
>    * exists, it is opened and reused instead.
> @@ -106,6 +107,9 @@ int igt_configfs_create_device_group(int configfs_fd, const char *name,
>   	mode_t mode = S_IRWXU | S_IRGRP | S_IXGRP | S_IROTH | S_IXOTH;
>   	int device_fd;
>   
> +	if (preexisting)
> +		*preexisting = false;
> +
>   	device_fd = igt_fs_create_dir(configfs_fd, name, mode);
>   	if (device_fd == -EEXIST) {
>   		if (preexisting)
> diff --git a/tests/intel/xe_configfs.c b/tests/intel/xe_configfs.c
> index 161262a1a..3ebd8fc07 100644
> --- a/tests/intel/xe_configfs.c
> +++ b/tests/intel/xe_configfs.c
> @@ -26,7 +26,8 @@
>   static char bus_addr[NAME_MAX];
>   static struct pci_device *pci_dev;
>   static char *snd_driver;
> -
> +static int configfs_fd = -1;
> +static int configfs_group_fd = -1;
>   static bool configfs_group_preexisting;
>   
>   static bool check_registers(const uint32_t reg[], const uint32_t val[],
> @@ -54,18 +55,36 @@ out:
>   	return ret;
>   }
>   
> -static void restore(int sig)
> +static void close_configfs_group(void)
> +{
> +	if (configfs_group_fd < 0)
> +		return;
> +
> +	igt_configfs_close_device_group(configfs_fd, bus_addr, configfs_group_fd,
> +					configfs_group_preexisting);
> +	configfs_group_fd = -1;
> +	configfs_group_preexisting = false;
> +}
> +
> +static int create_configfs_group(void)
>   {
> -	int configfs_fd;
> +	close_configfs_group();
> +	configfs_group_fd = igt_configfs_create_device_group(configfs_fd, bus_addr,
> +							     &configfs_group_preexisting);
>   
> +	return configfs_group_fd;
> +}
> +
> +static void restore(int sig)
> +{
>   	igt_audio_driver_unload(&snd_driver);
>   	igt_kmod_unbind("xe", bus_addr);
>   
> -	/* Drop all custom configfs settings from subtests */
> -	configfs_fd = igt_configfs_open("xe");
> -	if (configfs_fd >= 0 && !configfs_group_preexisting)
> -		igt_fs_remove_dir(configfs_fd, bus_addr);
> -	close(configfs_fd);
> +	close_configfs_group();
> +	if (configfs_fd >= 0) {
> +		close(configfs_fd);
> +		configfs_fd = -1;
> +	}
>   
>   	/* Bind again a clean driver with no custom settings */
>   	igt_kmod_bind("xe", bus_addr);
> @@ -378,7 +397,7 @@ static void set_bus_addr(int fd)
>   
>   int igt_main()
>   {
> -	int fd, configfs_fd, configfs_device_fd;
> +	int fd, configfs_device_fd;
>   	bool is_vf_device;
>   	bool has_survivability;
>   	const char *engine = NULL;
> @@ -414,81 +433,67 @@ int igt_main()
>   	igt_subtest("survivability-mode") {
>   		igt_require(has_survivability);
>   		igt_require_f(!is_vf_device, "survivability mode not supported in VF\n");
> -		configfs_device_fd = igt_configfs_create_device_group(configfs_fd, bus_addr,
> -								      &configfs_group_preexisting);
> +		configfs_device_fd = create_configfs_group();
>   		test_survivability_mode(configfs_device_fd);
> -		igt_configfs_close_device_group(configfs_fd, bus_addr, configfs_device_fd,
> -						configfs_group_preexisting);
> +		close_configfs_group();
>   	}
>   
>   	igt_describe("Validate engines_allowed with invalid options");
>   	igt_subtest("engines-allowed-invalid") {
> -		configfs_device_fd = igt_configfs_create_device_group(configfs_fd, bus_addr,
> -								      &configfs_group_preexisting);
> +		configfs_device_fd = create_configfs_group();
>   		test_engines_allowed_invalid(configfs_device_fd);
> -		igt_configfs_close_device_group(configfs_fd, bus_addr, configfs_device_fd,
> -						configfs_group_preexisting);
> +		close_configfs_group();
>   	}
>   
>   	igt_describe("Validate engines_allowed");
>   	igt_subtest("engines-allowed") {
> -		configfs_device_fd = igt_configfs_create_device_group(configfs_fd, bus_addr,
> -								      &configfs_group_preexisting);
> +		configfs_device_fd = create_configfs_group();
>   		test_engines_allowed(configfs_device_fd);
> -		igt_configfs_close_device_group(configfs_fd, bus_addr, configfs_device_fd,
> -						configfs_group_preexisting);
> +		close_configfs_group();
>   	}
>   
>   	igt_describe("Validate gt_types_allowed");
>   	igt_subtest("gt-types-allowed") {
> -		configfs_device_fd = igt_configfs_create_device_group(configfs_fd, bus_addr,
> -								      &configfs_group_preexisting);
> +		configfs_device_fd = create_configfs_group();
>   		test_gt_types_allowed(configfs_device_fd);
> -		igt_configfs_close_device_group(configfs_fd, bus_addr, configfs_device_fd,
> -						configfs_group_preexisting);
> +		close_configfs_group();
>   	}
>   
>   	igt_describe("Validate ctx_restore_post_bb with invalid options");
>   	igt_subtest("ctx-restore-post-bb-invalid") {
>   		igt_skip_on_f(is_vf_device, "MMIO register readback not possible on VF\n");
> -		configfs_device_fd = igt_configfs_create_device_group(configfs_fd, bus_addr,
> -								      &configfs_group_preexisting);
> +		configfs_device_fd = create_configfs_group();
>   		test_ctx_restore_invalid(configfs_device_fd, "post");
> -		igt_configfs_close_device_group(configfs_fd, bus_addr, configfs_device_fd,
> -						configfs_group_preexisting);
> +		close_configfs_group();
>   	}
>   
>   	igt_describe("Validate ctx_restore_post_bb");
>   	igt_subtest("ctx-restore-post-bb") {
>   		igt_skip_on_f(is_vf_device, "MMIO register readback not possible on VF\n");
> -		configfs_device_fd = igt_configfs_create_device_group(configfs_fd, bus_addr,
> -								      &configfs_group_preexisting);
> +		configfs_device_fd = create_configfs_group();
>   		test_ctx_restore(configfs_device_fd, "post", engine);
> -		igt_configfs_close_device_group(configfs_fd, bus_addr, configfs_device_fd,
> -						configfs_group_preexisting);
> +		close_configfs_group();
>   	}
>   
>   	igt_describe("Validate ctx_restore_mid_bb with invalid options");
>   	igt_subtest("ctx-restore-mid-bb-invalid") {
>   		igt_skip_on_f(is_vf_device, "MMIO register readback not possible on VF\n");
> -		configfs_device_fd = igt_configfs_create_device_group(configfs_fd, bus_addr,
> -								      &configfs_group_preexisting);
> +		configfs_device_fd = create_configfs_group();
>   		test_ctx_restore_invalid(configfs_device_fd, "mid");
> -		igt_configfs_close_device_group(configfs_fd, bus_addr, configfs_device_fd,
> -						configfs_group_preexisting);
> +		close_configfs_group();
>   	}
>   
>   	igt_describe("Validate ctx_restore_mid_bb");
>   	igt_subtest("ctx-restore-mid-bb") {
>   		igt_skip_on_f(is_vf_device, "MMIO register readback not possible on VF\n");
> -		configfs_device_fd = igt_configfs_create_device_group(configfs_fd, bus_addr,
> -								      &configfs_group_preexisting);
> +		configfs_device_fd = create_configfs_group();
>   		test_ctx_restore(configfs_device_fd, "mid", engine);
> -		igt_configfs_close_device_group(configfs_fd, bus_addr, configfs_device_fd,
> -						configfs_group_preexisting);
> +		close_configfs_group();
>   	}
>   
>   	igt_fixture() {
> +		close_configfs_group();
>   		close(configfs_fd);
> +		configfs_fd = -1;
>   	}
>   }
LGTM.

Reviewed-by: Sk Anirban <sk.anirban@intel.com>
