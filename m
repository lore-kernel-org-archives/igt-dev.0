Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1929C606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 07:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ija1oFYC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C015F10F0A1;
	Tue, 29 Dec 2026 07:35:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2215810F0BE
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 07:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798529674; x=1830065674;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=2idOHjIaNvQet4hbyl1n2WU81R1Lgq3YRVOaS+QIUaU=;
 b=Ija1oFYCjOlOFWkholMA+xYjUaoNaBu8tf3x0XdlJw6d5e4OHS6rHhZW
 lXu7oBsFTCXjZb+9S2FvYPLQ68NVOdYPc3YrpFEsZ+6WNkebJks45CQQt
 Loc2Fi496jRxOUq85jNlNacrvrxOHtx8BM9NKOlq2J+srEV8g9utfqcbh
 9mD14oklNPynvfKsPwc3PNd3caU8nOMxXGC2qAO/nVeFxZolvlItFYw/5
 sXVnRCjx1JtbMQ4Pma+SKbKRFAXWh3cS5+RObgG3ryEzt614TGg5d7x+Z
 GsSD+4q3IBQg3138pEg6sT4mArt4oJrH3CcdvBWLQOVQ6gZT149J+ogKL A==;
X-CSE-ConnectionGUID: xWh28zrLSd+hRxm+bJbUDA==
X-CSE-MsgGUID: 3Q5CgO/DR6OlxnbYVmFu4w==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7426676"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7426676"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 23:34:34 -0800
X-CSE-ConnectionGUID: wdtIEMiTRLqzs1erJ5ZAzA==
X-CSE-MsgGUID: WdEbnRHmQJe9jvT7CaymUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20458087"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 23:34:33 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 23:34:32 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 23:34:32 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.15) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 23:34:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mVB3iuOsU9c+lBjFSNglhp2y/Qtb4i2HQgfh5rmhgxNp9raXLY087ucKffQmlhdz8a66x7RPJYIR+NR/6vBEJOPjwYFf8Q2wSS/1H+7FVCX4CCrKVMKDG7GNoz6ZQVxCHPa84o88FLfaJ8bEHIMEfYYvChgAlFIKcKSMP7XJ++5NHc0DDwzYyQ+9JRJKhYMGefhd5exq1MKb8f37J8nYBBjcTMt9bPdHsF6XwHcWfDSy5XR/Lf9r4jIudZ29wHiZvA+oDyMkFl75xAgPneR157vSelJja9ONgxVBeMX+l6pp/6ay2bTwra4FjJzssyRbKfeOoh8RkzzCt6mgFmDccA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2idOHjIaNvQet4hbyl1n2WU81R1Lgq3YRVOaS+QIUaU=;
 b=rcnQFxYrJ4GU9gGYcu3qolRQmH6XXdvYJvn86kYfyR7a7vgvonlxVWEd2QH97k0pWM3zVxDQY26ZINdRM8TkZVhybD0WtN1SkWAV5P17uOK+gZ26j98OPrSWp3Wkg2Nf6ri35GnllGgQwaSiFqQWEhKPxZm1hEPh4ezhZvtaIZKmJXdRkfz64MxY7LI1zVlQFUCi04EyjPrUEVbmb5domhxJ4k01RnYUMYUEbv3Z/reef/SiCVjysC3XEh0i2YPfl9dBdB9b9tSromQT4ikCbKA/RLh0nWIWzfVqLFgFYiHQdCiHnrGTn8yCIC3mnV+UYhpQzm561WLRm2wj6txbvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7768.namprd11.prod.outlook.com (2603:10b6:8:138::17)
 by CH3PR11MB733910.namprd11.prod.outlook.com (2603:10b6:610:363::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 07:34:29 +0000
Received: from DS0PR11MB7768.namprd11.prod.outlook.com
 ([fe80::1e3:2154:6739:a249]) by DS0PR11MB7768.namprd11.prod.outlook.com
 ([fe80::1e3:2154:6739:a249%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 07:34:29 +0000
Message-ID: <21eb95f2-f2b1-4e11-9d50-dfb645d9e372@intel.com>
Date: Tue, 29 Dec 2026 13:04:19 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t v2] benchmarks/kms_throughput: Add KMS atomic flip
 throughput benchmark
To: Mark Yacoub <markyacoub@google.com>, <igt-dev@lists.freedesktop.org>
CC: Kamil Konieczny <kamil.konieczny@linux.intel.com>, Jani Nikula
 <jani.nikula@intel.com>, =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?=
 <ville.syrjala@linux.intel.com>
References: <20261221203629.1586565-1-markyacoub@google.com>
Content-Language: en-US
From: "Sharma, Swati2" <swati2.sharma@intel.com>
In-Reply-To: <20261221203629.1586565-1-markyacoub@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0011.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:174::17) To DS0PR11MB7768.namprd11.prod.outlook.com
 (2603:10b6:8:138::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7768:EE_|CH3PR11MB733910:EE_
X-MS-Office365-Filtering-Correlation-Id: f2022b27-f7b2-4a55-5f5e-08df657e2c1f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|11063799006|5023799004|56012099006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: QN5N8xwRZVpmUmwgQd2MIVtDJn9jt3OnyVIjHkFzn9qwE6br42IG1NrrraOMR+h2d6TMOOW9rNGysSwg7B2zb/6ADUKbJbgN1RBOBsUgFJFhet4GzegpBOI7jANxYhIP9kudUugPtiigp22MckCh5iTXIxCo4GfZoEzCxNPWvbAAumXur0qPU1DDnXJqIb5aMdDMPlVwALcRnjdGb73Db3RbSF2Pq/p2Pyr+uKnbez7lpObX8DnSa5g8nlITNk2//iXQpTF8LXu5guAiTN3ggSC0ZO0uzc2hZGBXUBkDa6xYROPAWfjNkFnmirjEBYJG9k+s+Nyq/hX+vy3K7AYSDNfQjv/kc9NXJ1hMoh/QXjN/ja/MVkbMSpAtrEfQ7LzVEB3HIXXw/fjZxCo549AQdeULF784d5UtTBvqpU2df1QrXBxvbyQy0bgkDK99DyNppQmkNTbjuEyhA8iL2w85EM2B8h1DvIIRna1VguSlVEdpOZnaWnMkPZ5EJ+kai81yXGbuvBCKlg6RkXDJVm9SjMJKUKnE6L6hal05T+qy0d+hHYeRYTa9qSuJvP8+1Kph93LwcA/ynTmSq3eFmsxdSS4psusN/opCMawenKChccbLGCsZuc8ABMXznWZzIwNxM3ZVblQcITnBfdCkUsiPiPMx/i094oEUOUqc4Zd+yt0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7768.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(11063799006)(5023799004)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TTU0M1FHY3NZS0dGZEo2amxWVzFCdGtrdFFNcHJvUnZoUTg4bzdFWU03b0dt?=
 =?utf-8?B?eGlJak1CMzNxZFRtZ0tQa0FCMlJsU0I3NXlneVhSV01jd04zbEwvV3R0aWtk?=
 =?utf-8?B?RElRb25Wanl3K3VBWWhGMDR4QUdQWU5yaEloTjZiV3ZkMmQzVldMSGtzUG5m?=
 =?utf-8?B?NEN5MUd6OG5Hd2xIYzNwL0ZvcWcyS2JobGErQk53VFBWaDlBblp1NitieGdq?=
 =?utf-8?B?TjZoZGU1c2t0VEViVy9wdE1YcXB2bGcvNmFMbDFHYnV1cTk4cHcyeHJoL3JT?=
 =?utf-8?B?OC9hN2FyblQ0WmFaMnNOZHJzbG9xa01hYjQ3MENvNzZNK1JDbzFWQzRhY1FP?=
 =?utf-8?B?NEE5ODd4RVEwUnpoNGRyZDd6eDZJUi9EMXFxQ0MwUjBPbTgzZFJYNHNyWGFy?=
 =?utf-8?B?V3RybU94ZWNYTHVGSDhaRTkwTjlQVXI1aHN2VEJNM0RWYVRnMlRublBtblp3?=
 =?utf-8?B?cEVIWmd5MVhlQ0F3RWFwWXNOQ1JJWjJDYUpoRW5BaGYxL2FTYVpoS0djR0Vs?=
 =?utf-8?B?alZBT2R2ZDZaVHNZUjVnUnFoOW9scFNyemhBMzFidWlyYmpteDFYbmFQaG40?=
 =?utf-8?B?S3dCUHVpWWlhR3Vubk5UZTMxUTAyWDNJVDdrbmgvdU5mSWdIcVN1TTlJekxo?=
 =?utf-8?B?N2dZdUp5M1FPWFNBbUQvYjlEWDVYcTg0OFlubzhsY01UOVZhem10N3NrZkto?=
 =?utf-8?B?MkVXUERZd2VLMElXNWlnMllTNXFMZlliZDIzU3dUMlBCY2ZNTEYzSUo4Rlht?=
 =?utf-8?B?RTVvV0doQm5FR2NubmVJRHdmc1ZQb1lNR2hSWXR1NlVVcUFiOXU3OC9Mc3N5?=
 =?utf-8?B?OXp3Vy9wZXJLME9PQXlwNjdXYmlvL1cxU1VHY2E3dGJ3dU9JNHYvTGV4NzhY?=
 =?utf-8?B?TGU5NEc2TTRLVVgxZ005SndDVjlUbHlqRGowU1NkdlRxRTBGU1ExQXFxcnBq?=
 =?utf-8?B?cld6Y1FDZWhLcjBxZ1ZNWEtQRk43aWRIMWNqYzRwK2VzVE54ekZSdGJxSi8y?=
 =?utf-8?B?NVFLYXppRUtISXNIVG55NW9LVmVOWTBMblFSelhJQ3hZMnFsQ0I1RDd1V3dV?=
 =?utf-8?B?Nmh6QVRuZUlMNFJVdGlVVSt2ZndFY1didDFRZENqTW0xRzZjelNpQ252STUz?=
 =?utf-8?B?RVNZeE1pTjN5cFVBbEZjWlZpRzBNK2VxZXN2SXdZamxkdWNEaHlZekROWHky?=
 =?utf-8?B?cVFGY2hjSzd0M2RwbW0yQVI3cERWK2JSOU0xZzNIRVpZM2NzdmdPMVlRb29p?=
 =?utf-8?B?SFdtdDdMc0RQNmFOZzZUSWU4M1g0djBRRkFQMmxYM2k5aS9IVGFUYjFXVzBt?=
 =?utf-8?B?RmJldGlMejVEMlM4MkVYVnBlNkxMZGR1OFJuUXh1bUFxSGw1T0MwOStEdTlr?=
 =?utf-8?B?SDBlWEg5YXFnOER6YnpuNUMxV3FnRE4wVVhvWGs4RHpPWDNzTCt4eFAyclFU?=
 =?utf-8?B?b0VGT09QMTFiNjk1KzJNSU11MWZ3SnprY3pmTzllWlB5ME5UZ2ZIY0ZXRkp6?=
 =?utf-8?B?dnUxVVdJMXc1cXpuMG5GcmlHRTZ1RVdzUkNkb2Nlcm91RlE1RUQ2K3VmQTRQ?=
 =?utf-8?B?SmI1dmtyK0dYVlpqbGF0bW5kWHdkRzZ0L29VcGpab1l1YTYxWGRUb3h2WUc2?=
 =?utf-8?B?Q3puSGFKSkhoN0JvOUc3Sk1CZytEVVBjVFhYbmxhQkNWTnJ1KzdpaFBxTUFo?=
 =?utf-8?B?YUlDaS8zODMwdk9RWndpZG02bmgyZ3k0cUJWckgraTZRZUc5K2xmY2tybno5?=
 =?utf-8?B?ZnpRVm1kWWRXUFd4M3RMQmVzY1c4dGpuQ0wzb3ZHVVh6NTRpMkxYbExzcFpC?=
 =?utf-8?B?RW5JT3g3c2llMEdzNGJ3MEE5L2VhVXVqVXU0UXI3NEM2LzBFTmtXRC9VeDVJ?=
 =?utf-8?B?SUl5eGZkeVBpT0xlaVdxM3RMa0cwWVVPRXVJK0N4THMyUlB0MmQva0h3blhK?=
 =?utf-8?B?TXpHcEo1aUNNSEdwcEhENDFQWXA4U1lUdGFIR3RQaWlHbFdRL1h5UjByQjQ2?=
 =?utf-8?B?VHNPbXVFb2NrL2xTaWlNM3JRaXdFUGxra0tKMEZsUTlQZHQ0ZnhVWTMvNkl4?=
 =?utf-8?B?aEFmRG1mc0l5QnZOeUI3Ujg4NGYzejA4cHVhUFo3WXdTUzJQNHpJc2hIdWRS?=
 =?utf-8?B?a2cvc01TNWRhUlJEMTZFbXlzVjZKTWovMkZCbFgvKzc1QThjOThqMW9uenVV?=
 =?utf-8?B?R1ZIanppOXVCc1JWR2l5UEEvMEZJblR0Q2V2QThWMFEyQVJiT0RqL2tYVzl0?=
 =?utf-8?B?UUV0YVlDNUViTkxFTjJYV051NnRRK29LSnNHMHVjVlNuRGJpZG80cWMyNmJs?=
 =?utf-8?B?d3VIbGxGaVRXSzZHQ1hvOHRqQUdHWG1yZGx4Umg0Z2thL3dxVTlnZz09?=
X-Exchange-RoutingPolicyChecked: JmPXabJPYz2kwSythcZ25QSHzOFR3mgPetvMrqoC16Ae53kIT1gbySDDvF/ubXamX3s/DMcbmAyomALkXIzUK0HoqpYfVC61xhi+N6BiLQ+1Y4r2KFIB73p+qcTBiIi78QYKOEUaUb+7XUhZYD05yxaJSdbhHqOz72j3Rs0QWCGLrD/ZgnX3SImDIv7kumJ6bdjWWnH7jFPrNocvX1GiDhbYuwhaixLbFiSmxGPE0RewfoxkAv1WNfVcHuQ6zlExLAsRmBnYfpKZZX7we7X/aQiDu1Y5BQYQmL7ES1q94XnfMPKyQQKFZ2L0YjGCWb7kOY/CKOWsTeNWLK8bCHRupA==
X-MS-Exchange-CrossTenant-Network-Message-Id: f2022b27-f7b2-4a55-5f5e-08df657e2c1f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7768.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 07:34:29.1607 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jKbMSnqx7VJEqG9TWxBE9y5JOPRmMFQ5ZJG8r6brdQPV0pGzH7zP+ts7s/gJ+NLr3C4DJPb1Qu2f99I9lb13rg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB733910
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark

On 22-12-2026 02:06 am, Mark Yacoub wrote:
> Add a KMS benchmark that measures how fast a driver takes atomic plane
> flips at the most demanding mode of the first valid CRTC/output pair.
> It enables as many non-cursor planes as a TEST_ONLY commit accepts
> together, flips them 1000 times between two linear ARGB8888 (or
> XRGB8888) framebuffer sets and prints a per-commit latency histogram in
> ms. NUM_FBS, FB_WIDTH and FB_HEIGHT override the plane count and the
> framebuffer size.

Can you please add details in commit message on which platforms/drivers 
it was run on
and example output (a histogram) to show what a normal result looks like.

>
> Based on an Android benchmark by Sean Callanan <spyffe@google.com> and
> Alfredo Salido <salidoa@google.com>.
>
> v2: Rebase onto latest master, Cc upstream maintainers, warn if teardown
> also fails on flip error, and include the output name in the no-modes
> skip message.
>
> Signed-off-by: Mark Yacoub <markyacoub@google.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Swati Sharma <swati2.sharma@intel.com>
> Cc: Jani Nikula <jani.nikula@intel.com>
> Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
> ---
>   benchmarks/kms_throughput.c | 365 ++++++++++++++++++++++++++++++++++++
>   benchmarks/meson.build      |   1 +
>   2 files changed, 366 insertions(+)
>   create mode 100644 benchmarks/kms_throughput.c
>
> diff --git a/benchmarks/kms_throughput.c b/benchmarks/kms_throughput.c
> new file mode 100644
> index 000000000..4c8ae8811
> --- /dev/null
> +++ b/benchmarks/kms_throughput.c
> @@ -0,0 +1,365 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2019 Google LLC
> + */
> +
> +/** @file kms_throughput.c
> + *
> + * Benchmark for atomic KMS plane flip throughput at peak connector mode.
> + *
> + * Uses the first valid CRTC/output pair and its mode with the highest
> + * hdisplay * vdisplay * vrefresh. Enables as many non-cursor planes as an
> + * atomic TEST_ONLY commit accepts together, flips them 1000 times between
> + * two framebuffer sets and prints a per-commit latency histogram in ms.
> + *
> + * Optional environment variables (positive integers, else the run skips):
> + * - NUM_FBS: number of planes to use, at most 32. Skips if fewer can be
> + *   enabled.
> + * - FB_WIDTH, FB_HEIGHT: framebuffer size, mode size by default. Skips if
> + *   outside the device's framebuffer size limits. A plane that rejects this
> + *   size falls back to the mode size.
NUM_FBS, FB_WIDTH and FB_HEIGHT are read with getenv(). Nothing else in 
benchmarks/ does
that. The IGT convention is command-line options 
(igt_simple_main_args(), which already
exists in lib/igt_core.h). It also makes the options show up in --help.

Also, a bad value calls igt_require_f(), so the test SKIPs. A typo in a 
benchmark parameter
silently skipping is easy to miss in CI logs; igt_assert_f / a usage 
error would be safer.

NUM_ITERATIONS is fixed at 1000; consider making it an option too.

> + */
> +
> +#include <errno.h>
> +#include <limits.h>
> +
> +#include "igt.h"
> +
> +#define MAX_NUM_FBS 32
> +#define NUM_FB_SETS 2
> +#define NUM_ITERATIONS 1000
> +#define HISTOGRAM_BUCKETS 100
> +
> +struct bench {
> +	int count;
> +	igt_plane_t *planes[MAX_NUM_FBS];
> +	struct igt_fb fbs[NUM_FB_SETS][MAX_NUM_FBS];
> +	/* The kernel keeps zpos after we exit, so put back what we changed. */
> +	bool zpos_changed[MAX_NUM_FBS];
> +	uint64_t orig_zpos[MAX_NUM_FBS];
> +};
> +
> +struct histogram {
> +	struct timespec last_commit;
> +	size_t buckets[HISTOGRAM_BUCKETS];
> +};
> +
> +/* Returns 0 if @name is unset, else its value. Skips on a bad value. */
> +static int get_env_int(const char *name)
> +{
> +	const char *val = getenv(name);
> +	char *end;
> +	long ret;
> +
> +	if (!val)
> +		return 0;
> +
> +	errno = 0;
> +	ret = strtol(val, &end, 10);
> +	igt_require_f(end != val && !*end && !errno && ret > 0 && ret <= INT_MAX,
> +		      "%s=%s is not a positive integer\n", name, val);
> +	return ret;
> +}
> +
> +static void make_display(igt_display_t *display)
> +{
> +	display->drm_fd = drm_open_driver_master(DRIVER_ANY);
> +	kmstest_set_vt_graphics_mode();
> +	igt_display_require(display, display->drm_fd);
> +	igt_require(display->is_atomic);
> +}
> +
> +static void pick_output(igt_display_t *display,
> +			igt_crtc_t **crtc, igt_output_t **output)
> +{
> +	/* We are happy with the first valid CRTC/output pair. */
> +	for_each_crtc_with_valid_output(display, *crtc, *output) {
> +		igt_info("Using output %s on crtc %s with %d planes\n",
> +			 igt_output_name(*output), igt_crtc_name(*crtc),
> +			 (*crtc)->n_planes);
> +		igt_display_reset(display);
> +		igt_output_set_crtc(*output, *crtc);
> +		return;
> +	}
> +
> +	igt_skip("No valid crtc/output pair\n");
> +}
> +
> +static void histogram_update(struct histogram *h)
> +{
> +	struct timespec this_commit;
> +	size_t bucket;
> +
> +	igt_assert_eq(igt_gettime(&this_commit), 0);
> +	bucket = igt_time_elapsed(&h->last_commit, &this_commit) * 1000.0;
> +	/* The last bucket is a catch-all. */
> +	if (bucket >= HISTOGRAM_BUCKETS)
> +		bucket = HISTOGRAM_BUCKETS - 1;
> +	h->buckets[bucket]++;
> +	h->last_commit = this_commit;
> +}
> +
> +static void histogram_print(const struct histogram *h)

Add a summary line in the end.

> +{
> +	igt_info("Histogram buckets with 1 or more entries:\n");
> +
> +	for (int i = 0; i < HISTOGRAM_BUCKETS; ++i) {
> +		if (!h->buckets[i])
> +			continue;
> +
> +		igt_info("%d%s ms: %zu\n", i,
> +			 i == HISTOGRAM_BUCKETS - 1 ? "+" : "", h->buckets[i]);
> +	}
> +}
> +
> +static void repeat_flip(igt_display_t *display, igt_output_t *output,
> +			struct bench *b)
> +{
> +	struct histogram h = {};
> +	int ret = 0, teardown_ret;
> +
> +	igt_assert_eq(igt_gettime(&h.last_commit), 0);
> +
> +	for (int iter = 0; iter < NUM_ITERATIONS; ++iter) {
> +		/* Set 0 is already on screen from the modeset. */
> +		struct igt_fb *fbs = b->fbs[(iter + 1) % NUM_FB_SETS];
> +
> +		/* Same size fbs: only FB_ID changes, keep the loop lean. */
> +		for (int i = 0; i < b->count; ++i)
> +			igt_plane_set_prop_value(b->planes[i], IGT_PLANE_FB_ID,
> +						 fbs[i].fb_id);
> +
> +		igt_debug("Iteration %d: start commit\n", iter);
> +		/* On failure still run the teardown below, then fail. */
> +		ret = igt_display_try_commit_atomic(display, 0, NULL);
> +		if (ret)
> +			break;
> +		igt_debug("Iteration %d: end commit\n", iter);
> +		histogram_update(&h);
> +	}
> +
> +	histogram_print(&h);
> +
> +	for (int i = 0; i < b->count; ++i) {
> +		igt_plane_set_fb(b->planes[i], NULL);
> +		if (b->zpos_changed[i])
> +			igt_plane_set_prop_value(b->planes[i], IGT_PLANE_ZPOS,
> +						 b->orig_zpos[i]);
> +	}
> +	igt_output_set_crtc(output, NULL);
> +	teardown_ret = igt_display_try_commit2(display, COMMIT_ATOMIC);
> +
> +	if (ret && teardown_ret)
> +		igt_warn("Teardown commit failed: %d\n", teardown_ret);
> +	igt_assert_eq(ret, 0);
> +	igt_assert_eq(teardown_ret, 0);
> +}
> +
> +static uint64_t mode_complexity(const drmModeModeInfo *mode)
> +{
> +	return (uint64_t)mode->hdisplay * mode->vdisplay * mode->vrefresh;
> +}
> +
> +static drmModeModeInfo *get_peak_mode(igt_output_t *output)
> +{
> +	drmModeModeInfo *mode, *peak = NULL;
> +
> +	/* igt_output_set_crtc() reprobes, the connector may be gone now. */
> +	if (!output->config.connector)
> +		return NULL;
> +
> +	for_each_connector_mode(output, mode) {
> +		igt_debug("Mode %ux%u@%u\n",
> +			  mode->hdisplay, mode->vdisplay, mode->vrefresh);
> +		if (!peak || mode_complexity(mode) > mode_complexity(peak))
> +			peak = mode;
> +	}
> +
> +	return peak;
> +}
> +
> +/* Returns true if @plane has a mutable zpos, with its range in @min, @max. */
> +static bool get_mutable_zpos_range(int drm_fd, igt_plane_t *plane,
> +				   uint64_t *min, uint64_t *max)
> +{
> +	drmModePropertyPtr prop;
> +	bool ret = false;
> +
> +	if (!igt_plane_has_prop(plane, IGT_PLANE_ZPOS))
> +		return false;
> +
> +	prop = drmModeGetProperty(drm_fd, plane->props[IGT_PLANE_ZPOS]);
> +	igt_assert(prop);
> +
> +	if (!(prop->flags & DRM_MODE_PROP_IMMUTABLE) &&
> +	    (prop->flags & DRM_MODE_PROP_RANGE) && prop->count_values >= 2) {
> +		*min = prop->values[0];
> +		*max = prop->values[1];
> +		ret = true;
> +	}
> +	drmModeFreeProperty(prop);
> +
> +	return ret;
> +}
> +
> +/* Prefer ARGB8888; XRGB8888 has the same bandwidth. 0 if neither. */
> +static uint32_t plane_format(igt_plane_t *plane)
> +{
> +	if (igt_plane_has_format_mod(plane, DRM_FORMAT_ARGB8888,
> +				     DRM_FORMAT_MOD_LINEAR))
> +		return DRM_FORMAT_ARGB8888;
> +	if (igt_plane_has_format_mod(plane, DRM_FORMAT_XRGB8888,
> +				     DRM_FORMAT_MOD_LINEAR))
> +		return DRM_FORMAT_XRGB8888;
> +	return 0;
> +}
> +
> +/*
> + * Attaches a new @width x @height fb to @plane and TEST_ONLY commits it with
> + * the planes accepted so far. On failure detaches and removes the fb again.
> + */
> +static int try_plane(igt_display_t *display, igt_plane_t *plane,
> +		     uint32_t format, int width, int height, struct igt_fb *fb)
> +{
> +	int ret;
> +
> +	igt_create_fb(display->drm_fd, width, height, format,
> +		      DRM_FORMAT_MOD_LINEAR, fb);
> +	igt_plane_set_fb(plane, fb);
> +
> +	ret = igt_display_try_commit_atomic(display,
> +					    DRM_MODE_ATOMIC_TEST_ONLY |
> +					    DRM_MODE_ATOMIC_ALLOW_MODESET,
> +					    NULL);
> +	if (ret) {
> +		igt_plane_set_fb(plane, NULL);
> +		igt_remove_fb(display->drm_fd, fb);
> +	}
> +
> +	return ret;
> +}
> +
> +static void setup_planes(struct bench *b, igt_display_t *display,
> +			 igt_crtc_t *crtc, igt_output_t *output)
> +{
> +	int num_fbs = get_env_int("NUM_FBS");
> +	int width = get_env_int("FB_WIDTH");
> +	int height = get_env_int("FB_HEIGHT");
> +	drmModeModeInfo *mode = get_peak_mode(output);
> +	uint64_t next_zpos = 0;
> +	igt_plane_t *plane;
> +	drmModeRes *res;
> +
> +	igt_require_f(num_fbs <= MAX_NUM_FBS, "NUM_FBS=%d is over %d\n",
> +		      num_fbs, MAX_NUM_FBS);
> +	igt_require_f(mode, "No modes on output %s\n", igt_output_name(output));
> +	igt_output_override_mode(output, mode);
> +	igt_info("Chosen mode:\n");
> +	kmstest_dump_mode(mode);
> +
> +	if (!width)
> +		width = mode->hdisplay;
> +	if (!height)
> +		height = mode->vdisplay;
> +
> +	res = drmModeGetResources(display->drm_fd);
> +	igt_assert(res);
> +	igt_require_f((uint32_t)width >= res->min_width &&
> +		      (uint32_t)width <= res->max_width &&
> +		      (uint32_t)height >= res->min_height &&
> +		      (uint32_t)height <= res->max_height,
> +		      "FB size %dx%d is outside %ux%u..%ux%u\n", width, height,
> +		      res->min_width, res->min_height,
> +		      res->max_width, res->max_height);
> +	drmModeFreeResources(res);
> +
> +	for_each_plane_on_crtc(crtc, plane) {
> +		uint32_t format = plane_format(plane);
> +		uint64_t zpos = 0, min_zpos, max_zpos, orig_zpos = 0;
> +		bool mutable_zpos;
> +		int w = width, h = height;
> +
> +		if (b->count == MAX_NUM_FBS || (num_fbs && b->count == num_fbs))
> +			break;
> +		if (plane->type == DRM_PLANE_TYPE_CURSOR || !format)
> +			continue;
> +
> +		/* Stack the planes in the order they are added. */
> +		mutable_zpos = get_mutable_zpos_range(display->drm_fd, plane,
> +						      &min_zpos, &max_zpos);
> +		if (mutable_zpos) {
> +			zpos = next_zpos > min_zpos ? next_zpos : min_zpos;
> +			if (zpos > max_zpos)
> +				continue;
> +			orig_zpos = igt_plane_get_prop(plane, IGT_PLANE_ZPOS);
> +			igt_plane_set_prop_value(plane, IGT_PLANE_ZPOS, zpos);
> +		}
> +
> +		if (try_plane(display, plane, format, w, h,
> +			      &b->fbs[0][b->count])) {
> +			w = mode->hdisplay;
> +			h = mode->vdisplay;
> +			if ((w == width && h == height) ||
> +			    try_plane(display, plane, format, w, h,
> +				      &b->fbs[0][b->count])) {
> +				igt_info("Plane %d rejected, not using it\n",
> +					 plane->index);
> +				if (mutable_zpos)
> +					igt_plane_clear_prop_changed(plane,
> +								     IGT_PLANE_ZPOS);
> +				continue;
> +			}
> +			igt_info("Plane %d rejected %dx%d, using %dx%d\n",
> +				 plane->index, width, height, w, h);
> +		}
> +
> +		/* Stack the next plane above this one, fixed zpos or not. */
> +		if (!mutable_zpos && igt_plane_has_prop(plane, IGT_PLANE_ZPOS))
> +			zpos = igt_plane_get_prop(plane, IGT_PLANE_ZPOS) + 1;
> +		else if (mutable_zpos)
> +			zpos++;
> +		if (zpos > next_zpos)
> +			next_zpos = zpos;
> +		igt_create_fb(display->drm_fd, w, h, format,
> +			      DRM_FORMAT_MOD_LINEAR, &b->fbs[1][b->count]);
> +		b->zpos_changed[b->count] = mutable_zpos;
> +		b->orig_zpos[b->count] = orig_zpos;
> +		b->planes[b->count++] = plane;
> +	}
> +
> +	igt_require_f(b->count > 0, "No usable plane\n");
> +	if (num_fbs)
> +		igt_require_f(b->count == num_fbs,
> +			      "Only %d of NUM_FBS=%d planes usable\n",
> +			      b->count, num_fbs);
> +	igt_info("Using %d planes\n", b->count);
> +
> +	/* Do the modeset here so that the timed loop only flips. */
> +	igt_display_commit2(display, COMMIT_ATOMIC);
> +}
> +
> +int igt_simple_main()
> +{
> +	igt_display_t display = {};
> +	igt_crtc_t *crtc = NULL;
> +	igt_output_t *output = NULL;
> +	struct bench b = {};
> +	int drm_fd;
> +
> +	make_display(&display);
Instead of make_display(), setup_display() will be more appropriate.
> +	drm_fd = display.drm_fd;
> +
> +	pick_output(&display, &crtc, &output);
> +	setup_planes(&b, &display, crtc, output);
> +	repeat_flip(&display, output, &b);
> +
> +	for (int s = 0; s < NUM_FB_SETS; ++s)
> +		for (int i = 0; i < b.count; ++i)
> +			igt_remove_fb(drm_fd, &b.fbs[s][i]);
> +
> +	igt_display_fini(&display);
> +	drm_close_driver(drm_fd);
> +
> +	/* Some downstream runners match this exact, case-sensitive line. */
> +	igt_info("Success\n");
IGT already prints its own result line ("SUCCESS (x.xxxs)" / exit code 
0). This seems to be redundant.
> +}
> diff --git a/benchmarks/meson.build b/benchmarks/meson.build
> index 080eeab11..a92a10d81 100644
> --- a/benchmarks/meson.build
> +++ b/benchmarks/meson.build
> @@ -18,6 +18,7 @@ benchmark_progs = [
>   	'intel_upload_blit_large_map',
>   	'intel_upload_blit_small',
>   	'kms_fb_stress',
> +	'kms_throughput',
>   	'kms_vblank',
>   	'prime_lookup',
>   	'vgem_mmap',
