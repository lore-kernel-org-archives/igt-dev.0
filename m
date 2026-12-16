Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707F0606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 08:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n5L5csys
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1381D1125C3;
	Wed, 16 Dec 2026 08:59:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F2C11125C3
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 08:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797411499; x=1828947499;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=PhYHXUfaGmz69nTisZ8MYXGXYxDIV/lqzF6vU55Kfpw=;
 b=n5L5csysRbx3gmhZsJEO/Io0QCo/QWdKfoo4t+UyEBDg4jeIOT/GJsBx
 C5ZRU1n39HXAxlmrtLb3Nx7smtEJVcMSaZDPcuCowGNPBgFlhsx37WuO3
 vsLxZV2KHUDggKTcgUtsdA/zP44oMtClamea7OfRIaP8mY11bPDSVWqBP
 QWDb4FJ8KOc8qeSC1huVeLHROsUsV1WYfzoAR3sZYiTp7EtRri6h6roZE
 adi5NIzuWw/7jRS9ZeP4gDsQr4sW9vLQ1YjkUMWiXQy9DQPC5aRxgLMuB
 /e26YRBRgmPTipDmOn2Ai71/xzNKPlTvSpjizyPnLkm2BDXiZSPnpOQno A==;
X-CSE-ConnectionGUID: uBCgO7JNRdm2rdcgx+my0Q==
X-CSE-MsgGUID: zIzZGpoLTu27EXL9lkcS9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="151620"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="151620"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 00:58:18 -0800
X-CSE-ConnectionGUID: HeWa3CrWSbqVWGJa/V7GRQ==
X-CSE-MsgGUID: 5oQtoY+UQHSiGaTxckTySg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17344904"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 00:58:17 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 00:58:17 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 00:58:17 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.15) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 00:58:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CmMI3WE+GKSFEwnEWMMOS5VI8TpEHaLpO5ImbVjJcuJJVfAO9Qt+cMsWv16rDjmZToIOEACz8V5/p6RTIaL2Njfnmt27FVvfdHVazF/XCAJI0L92HGLcZsHBkIGaSiO3HNTM45Q2zVh4VfvzqeCdmAmb9YbqXThEic5kY64wAlOrPaYcPPIugedLTFperMEDz9Emf2Xq6adWD9G5xxzP5Q6nSyt5TaneMxGhnZYdk10cYxVscY8ml57l/IoH5O3gGwfL/bGiSfMkeQK76Y5F5ip2FvYRXACI3zSgD2cQGnD1ytuRWWJ4ZCsTn6ul8ynMEQRDf8Y8qPnIqHsbobaV7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CbgtHojOAjWgGf+n+C8harrYZ51SHf7uhACNf8XEBqc=;
 b=MnPn+IV1LAsobcDCXe1VhGP8jJOgTSlSTf33K1LUwot/L4Rh6pBU/nPmFcG36WvTSNKJj2FYbvDHXLAqOkVz/BOiZxrD4KxVaL6Tq511+7xTZwJE0/3N9Nw70UVYQJfODrhokRRCtEs5U+5lGQcqryNrOU9wk+Ys58R25p0znj414byBH/DG/k4XUVL1FiqrAJluiILSZuIAdhVhX7bnU5lHL1zc9Goo5t3ouE0hYFe18HDBKQ35LYb+dyJz4ONV1I7w+jowjP3JHhD58pVe9YuiPGql1Ma9r3Fou5vWg41rl7biLCroheRdr0lddL49oX/ssNwZJScGDf3OURQSYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by CY8PR11MB7267.namprd11.prod.outlook.com
 (2603:10b6:930:9a::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 08:58:12 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 08:58:12 +0000
Date: Wed, 16 Dec 2026 08:58:03 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: Re: [PATCH i-g-t v3 12/12] tests/tools_test: add gputop PMU engine
 monitoring subtests
Message-ID: <jf3b4hyj6465gzshkr6zj6qz6tkofruxoqrvoitwa5r2n77hdt@h4lfyqwtn5dp>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
 <f73180c7bceec0a40f791f6916177881d6e61246.1796734916.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <f73180c7bceec0a40f791f6916177881d6e61246.1796734916.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: VI1PR04CA0096.eurprd04.prod.outlook.com
 (2603:10a6:803:64::31) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|CY8PR11MB7267:EE_
X-MS-Office365-Filtering-Correlation-Id: 58b8f8d6-b370-4453-3839-08df5b52b719
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|10067099003|6133799003|4143699003|11063799006|18002099003|22082099003|56012099006|261009223027099003|3023799007|261022075727099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 1mxdXi57SYp6/Rgo0zBC0qmn+q6DIicmJFvUuzHqH5KzQYiHsJ/TsIiGdmWcX4MdaUqygs+z/znVlrMuB9XRVEWSKF+GQHucdTNhfcOsb4VAWsQrdIlqSjWDBTaGHmCck58HecWl+lH5hbCQ/RgPATutwiENe7sMIU5EFoGwbziUiiYYLRMKHHrh14SkeER5B9TFuId5UuXsmz1ny9vnd9oA4EJ+u369jbAOQKzOJvgvFClyrxXksPnft3mqmBGLmPgaynV21sPWXDJvkwXUlqa2sCEIyyRBeFi/8W4lG0EX7dODnw49+pJiG8S5KUk4mgopTOJd66r34mckh87M8IkHdtV8t9WFrkj/FgInpsB0IKIKjQFtHx0nmLytZH7kGDAn8qcZ8VLkFMMnNxXC0nzNGpAZDUuCnsVWSjaJreW0TZbt8evj8cmMMMxcue6rmHcUDOLHdYKWJMtKfgIwKyT7pM8IcSLBvdnfmxC9wVfQaFHvah20gkcrEEUr+djrxPbVWxYHdz8orGDAow6JzBmcq5RjOU2e9s7TOPJa70QKbg+CkXX8NtbIYRg8qQwmjoOJqX54SkLPA9BDB20emQTPMLDXGqavcXyK1AsEyYBgxwnhCe1CzhVhL284gurCaaKEZjormOexLSoM2XDYYZSshRtb39Ix+NLb1ax6lpw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(10067099003)(6133799003)(4143699003)(11063799006)(18002099003)(22082099003)(56012099006)(261009223027099003)(3023799007)(261022075727099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cDVFajQwUWFYRVdKRkMvZDM5Y25vVTdRSWJxVlNQN3ZuM3V5K3VBc2pGUHlN?=
 =?utf-8?B?dFVFYjNVZTNjV2pVcW9hL2pjM004VHpVV2pMOHFMWE1CcmViYU9RbDRKVjVW?=
 =?utf-8?B?OWpOVkJjVnZEbkl0L1RqU0QrZUF1c3BXV1hJdXJ1enZiL1poZXBYUjJZWGpC?=
 =?utf-8?B?MU1TUUpFdWpieFJzVG1MQnR0b28wbGk5cS9wYVBNN2txVkE4TU1LRGhUbWgx?=
 =?utf-8?B?WE1WN3d2cEllcE1TQzZHekVKYUJKcGZQeGN3R05tTXV5UFZYeEp2SG01SWx5?=
 =?utf-8?B?aVBtNVNVSk5IQi9QRUdRZytHVllmVzZxTytXNkhHZlYwRTQvVFNneERTZ3dC?=
 =?utf-8?B?cnd5d2VQTEkrckU4QXV2N0FkS0todkRLdjlYSHVqb01JNGRQZzJQMEtZK0ho?=
 =?utf-8?B?OXZTMXRvcGttL3RmNG9mVHBuemlZM2VmcitiSTNkTWttWjlyOTZYNUhacjVO?=
 =?utf-8?B?a1ExUE16RHkwUk5MUFh5azZhYS85VXdOSDZnNGR3M2RRM0R6djV3T3UybXAy?=
 =?utf-8?B?aHZzSUJWdWJYSGZsZkw2NVQ1dFNkNFFidjZXWisxN1JVbFRWNFljQlBhMEV1?=
 =?utf-8?B?T0J5SjU4cUtpNzU1b000L3FTTExlOTh0b1pzZEkzVWZ5WHZNamxWOGpjelVK?=
 =?utf-8?B?VitPK1cyaGlRQWw1S21SM25tSWlLamdJWkN2MSthOHdnOFhrYTVjYUJMOHdM?=
 =?utf-8?B?U2xMTVcwQm9ISVJscmo2RGlQOXpscHBkbFd0UHczN0s2VC90R3RVRk5BSmgv?=
 =?utf-8?B?NjlGNnNtWmttOFV5V0dCK2hhTVJmcGJhQnN6NHJDRWwrKzFGR21wZW9xbEgw?=
 =?utf-8?B?UUdUelo5ekVZN2NXMVMveXdEcVJLS0hrcDBkZlBDZ1JOQlcxTnBIaUZ0a3pX?=
 =?utf-8?B?SnZMa3ZNREpDT1hPOTJVTm5jdTVrTTBIWEFuOXBLWkgvdm1hZGxNcmtMb1JF?=
 =?utf-8?B?VHJGMWEreC9CZHRGSnZFM2JNYlJ6RHovd1JZeWp2MHc4bTFoY0ZiZXRVaHV2?=
 =?utf-8?B?Y20xOW8wYndmcE5IUzg1STIyMmJkUHZSZUJieVlCMmJvVlo0QVJSbDV0blZa?=
 =?utf-8?B?TytHSlFrN0l3WHpwbE5VWkZYZWw2aDQ2WjVXaU9UODl2dlhndkhqQmdtemt0?=
 =?utf-8?B?aVZSK1BXNVJRV3hRUEtCaXMzL1ZBNWJGTWpnOWVKRE15cUtwMnU2MkIvNUxQ?=
 =?utf-8?B?K3MxYVJ2aHhYaTJsOUtkZXRzdmJ0OXBJWnp2WkV5YkZLbytsdDlJZFlTSTJD?=
 =?utf-8?B?VEdkeUtXS24vV0dBdk90UkQ5OGpzTk1MSnFWSmlWTThac1RBbk5seFowOWw0?=
 =?utf-8?B?MExSRjhFNDRaUS9TRVZVZjBJODF6YXBGOFVRUEp3MSsyNkk2bFI3SThmRUlv?=
 =?utf-8?B?bnRIRUVPZ0tkSzRORzR3Q05IMTltNjkwa0dvdVd1ZWFDaWRRYTFObURCSjg5?=
 =?utf-8?B?QjgrWkF3YTd2Q3JnYkhuYnRpMWQ4U1E4dEhnd0JSWEErTmc3R2dBY0x4dk1T?=
 =?utf-8?B?WEtkVzgvZTFyZCttT3dNVWo3QXVkUHVxdy9GWjJKTWNWRmQ1ZXBkcnRxQzdk?=
 =?utf-8?B?anR2UWszWVN1d3RNT25KQUxVQnNIMktQS3dodjl2eGhWR0NXSUJIYUROaXp6?=
 =?utf-8?B?cXA0a2FSV1pSbnZnT2J2SXpSTi95ajQrN0Z0enlzWkw0VkZ2T1lXYno5b05m?=
 =?utf-8?B?cVJEd05IUXo3dTM0Tm9SZy9wMDVwT1ZQSG0wa2l5em5BZ3NOSkRseFIrM1pY?=
 =?utf-8?B?N1E1TDkvZUQ2QXgzY1NZYU9qOFZOUXVhN0FwOENJUlhjVStGWFc5VFlMODM5?=
 =?utf-8?B?RlZsQXNDdWZxcnUvcXppRlV1RVNtMDJCYzJhOSt1cFJ5N0JSeGdmWlVrV3ZG?=
 =?utf-8?B?WWtkL29TRFhjZ0IxQVpFOHhMRUFaci9hZjVCU2FGL3hYY2VoS05XSmdJZkYr?=
 =?utf-8?B?a3hPazhjNVp0Tzd6TjRvdk9vZzNlMXFrZEFhWUpOTWthbzRzSWNGTUE3WG1H?=
 =?utf-8?B?VVRnZkVOVm5WYjhYS1dLbFBaa3ArZjU0VjB2V3VmSXoxTmwxSVBQTjR3Tkh6?=
 =?utf-8?B?Slo1aGhKeXNuWDY1U0NaQXBHNmdEczNlcTFvMFdNZEZOemo4dm5DbjJmV21J?=
 =?utf-8?B?VmVaUmt0VEl3OVlKdFY0eFlnTWlBK3RaOS8wL1NMaFR1eDJHL2oyazhjV3Nu?=
 =?utf-8?B?T1VMdjJRZHh1dFc3NDE2YVNrUzNtclE5V2RaVUMvRG9KeFp4eHNwbGEvajdS?=
 =?utf-8?B?VEFzWVhkNy9vaTJodDAxVDFQRlVzYlNLUnVWOEFYNTF0ZGhqQzlRdk9LUjdk?=
 =?utf-8?B?SytUZGVCYktmcUcyZTByMytISmFMdFBHSjkwWGhUZE9NdGhHZVNoK04zOXJ2?=
 =?utf-8?Q?LJ1mWn1hKmomVg18=3D?=
X-Exchange-RoutingPolicyChecked: kxfLhP3zt+8xzYfZyTP6XxesiYoRf5V3KoA2gL31FZTjOc2uD9VsHQrrDZpoiTqa4GfsVFIu3xe22vdfZn4XvGJSoqx/p1tnc+n/Aj/6iQn3h/Y7lrUBaED+A223ntzkwa9VnGxwfwAk0RnfIapT8GfJEqpUgYW19kwLZjKilHl9gCjPHbFma4chmKspoV9nGVV1AdSW49mCWzZM1NfbSmyKPS6+I4mr+0I47NZ6ZuZG1DsPy3WMCSyN2VUfdSleFkJwU7lV7yhRJswe4Kl+aQjwd2HV3WE6HZTXjp/zQACdoj1IpR7hIjC4UEoP7RpAaLQ3K/9FGpeMZkCYDbzvxg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 58b8f8d6-b370-4453-3839-08df5b52b719
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:58:12.8042 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hvQoNy22nQVCHSDBMw/583tSXIO2SD1QHlTIOAlDfjrZkJU+L/BMd3b80tY10WP6cbWpNzIAzBlS6iWnMnUJGwMOz5ON/g3Yve/b54Ja4VU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7267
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-08 at 14:08:36 +0100, Sebastian Brzezinka wrote:
> gputop_engine_discovery runs 'gputop -n 1' and verifies a DRIVER header,
> the engines table header and at least one engine row appear in the
> output. It is skipped when no i915 or xe device is present or its PMU
> cannot be opened.
> 
> gputop_no_crash_unprivileged runs 'gputop -n 1' as an unprivileged
> user and asserts the process does not crash, since gputop must exit
> gracefully when PMU access is denied by perf_event_paranoid. Dropping
> privileges needs root, so the subtest is skipped otherwise.
> 
> gputop_pmu_sampling is a root-only subtest that runs 'gputop -n 2' and
> checks that an engines table with engine rows is printed for every
> iteration, confirming that the sampling loop runs with an active PMU
> for both the i915 and xe backends. gputop skips a failed perf read
> silently, so this does not validate the sampled values. It is skipped
> when no i915 or xe device is present or its PMU cannot be opened.
> 
> gputop prints a line per DRM client and iteration, which overflows the
> 256 entry igt log buffer and silently drops the oldest lines, such as
> the PMU init error. Capture its stdout and stderr in temporary files
> created with mkstemp() instead of inspecting the log buffer.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  tests/tools_test.c | 194 +++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 194 insertions(+)
> 
> diff --git a/tests/tools_test.c b/tests/tools_test.c
> index 857f71d14..6e1a0e47b 100644
> --- a/tests/tools_test.c
> +++ b/tests/tools_test.c
> @@ -32,6 +32,8 @@
>  #include <linux/limits.h>
>  #endif
>  
> +#include "igt_device_scan.h"
> +
>  #define TOOLS "../tools/"
>  
>  struct line_check {
> @@ -62,6 +64,114 @@ static void assert_cmd_success(int exec_return)
>  	igt_assert_eq(exec_return, IGT_EXIT_SUCCESS);
>  }
>  
> +/* gputop only has PMU engine monitoring for these drivers */
This comment should be moved before the const_filters array.

> +static bool have_gputop_pmu_device(void)
> +{
> +	static const char * const filters[] = {
> +		"device:driver=i915,card=all",
> +		"device:driver=xe,card=all",
> +	};
> +
> +	for (unsigned int i = 0; i < ARRAY_SIZE(filters); i++) {
> +		struct igt_device_card *cards = NULL;
> +		int n = igt_device_card_match_all(filters[i], &cards);
> +
> +		free(cards);
> +		if (n > 0)
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
> +/*
> + * gputop prints a line per DRM client and iteration, which easily overflows
> + * the 256 entry igt log buffer and silently drops the oldest lines, e.g. the
> + * PMU init error. Capture stdout and stderr in files instead.
> + */
> +struct gputop_run {
> +	char out[32];
> +	char err[32];
> +};
> +
> +static int run_gputop(struct gputop_run *run, const char *args)
> +{
> +	char cmd[128];
> +	int fd, ret;
> +
> +	snprintf(run->out, sizeof(run->out), "/tmp/gputop-outXXXXXX");
> +	snprintf(run->err, sizeof(run->err), "/tmp/gputop-errXXXXXX");
> +	fd = mkstemp(run->out);
> +	igt_assert_fd(fd);
> +	close(fd);
> +	fd = mkstemp(run->err);
> +	igt_assert_fd(fd);
> +	close(fd);
> +
> +	snprintf(cmd, sizeof(cmd), "./gputop %s >%s 2>%s",
> +		 args, run->out, run->err);
> +	ret = igt_system_quiet(cmd);
> +
> +	return ret;
> +}
> +
> +static void gputop_run_cleanup(struct gputop_run *run)
> +{
> +	unlink(run->out);
> +	unlink(run->err);
> +}
> +
> +/* Count lines of @path for which @match returns true */
> +static int count_lines(const char *path, bool (*match)(const char *line))
> +{
> +	char *line = NULL;
> +	size_t len = 0;
> +	int count = 0;
> +	FILE *f;
> +
> +	f = fopen(path, "r");
> +	igt_assert(f);
> +	while (getline(&line, &len, f) >= 0)
> +		count += match(line);
> +	free(line);
> +	fclose(f);
> +
> +	return count;
> +}
> +
> +static bool is_driver_header(const char *line)
> +{
> +	return strstr(line, "DRIVER:");
> +}
> +
> +static bool is_engines_header(const char *line)
> +{
> +	return strstr(line, "ENGINES");
> +}
> +
> +static bool is_pmu_init_error(const char *line)
> +{
> +	return strstr(line, "failed to init PMU");
> +}
> +
> +/*
> + * Engine rows start with the class display name, e.g. "Render/3D/0 |"
> + * (or "GT:0 Render/3D/0 |" on xe). Client rows only use lowercase column
> + * names, so the capitalised class names don't match them.
> + */
> +static bool is_engine_row(const char *line)
> +{
> +	static const char * const classes[] = {
> +		"Render/3D/", "Blitter/", "Video/", "VideoEnhance/", "Compute/",
> +	};
> +
> +	for (unsigned int i = 0; i < ARRAY_SIZE(classes); i++)
> +		if (strstr(line, classes[i]))
> +			return true;
> +
> +	return false;
> +}
> +
>  static bool chdir_to_tools_dir(void)
>  {
>  	char path[PATH_MAX];
> @@ -171,4 +281,88 @@ int igt_main()
>  		igt_assert_eq(igt_system_quiet("./intel_reg dump"),
>  			      IGT_EXIT_SUCCESS);
>  	}
> +
> +	igt_subtest("gputop_engine_discovery") {
> +		int exec_return, pmu_err, drivers, headers, rows;
> +		struct gputop_run run;
> +
> +		igt_require(access("gputop", X_OK) == 0);
> +		igt_require_f(have_gputop_pmu_device(),
> +			      "no i915/xe device\n");
> +
> +		exec_return = run_gputop(&run, "-n 1");
> +		pmu_err = count_lines(run.err, is_pmu_init_error);
> +		drivers = count_lines(run.out, is_driver_header);
> +		headers = count_lines(run.out, is_engines_header);
> +		rows = count_lines(run.out, is_engine_row);
> +
> +		gputop_run_cleanup(&run);
> +
> +		igt_assert_eq(exec_return, IGT_EXIT_SUCCESS);
> +
> +		/* Engines are only listed for devices with a usable PMU */
> +		igt_skip_on_f(pmu_err, "PMU not accessible\n");
> +
> +		igt_assert_f(drivers, "no DRIVER header in gputop output\n");
> +		igt_assert_f(headers, "no engines table in gputop output\n");
> +		igt_assert_f(rows, "no engine rows in gputop output\n");
> +	}
> +
> +	igt_subtest("gputop_no_crash_unprivileged") {
> +		int exec_return;
> +
> +		igt_require(access("gputop", X_OK) == 0);
> +		igt_require_f(geteuid() == 0,
> +			      "dropping privileges requires root\n");
> +		igt_require_f(igt_system_quiet("command -v setpriv >/dev/null 2>&1") == 0,
> +			      "setpriv not available, cannot drop privileges\n");
> +		igt_require_f(have_gputop_pmu_device(),
> +			      "no i915/xe device\n");
> +
> +		/*
> +		 * gputop should exit cleanly even when perf_event_paranoid
> +		 * prevents PMU access. Run as an unprivileged user (uid/gid
> +		 * "nobody" 65534) via setpriv so PMU access is actually
> +		 * denied. Any non-signal exit code is acceptable, what we
> +		 * must not see is a crash. The shell reports death by a
> +		 * signal as 128 + signo, which is mapped to 99 here since
> +		 * igt_system_quiet() cannot tell a signal from an exit code.
> +		 */
It is still not clear to me why you need this special value here.
It'is true that there is no differentiation between signal and
exit code in igt_system_quiet(), but I do not see how this is
a justification for the mapping here.

> +		exec_return = igt_system_quiet("setpriv --reuid=65534 --regid=65534 "
> +					       "--clear-groups ./gputop -n 1; rc=$?; "
> +					       "if [ $rc -ge 128 ]; then exit 99; fi; "
> +					       "exit $rc");
> +		/* 126/127: the unprivileged user cannot exec ./gputop */
> +		igt_skip_on_f(exec_return == 126 || exec_return == 127,
> +			      "cannot run gputop as an unprivileged user\n");
> +		igt_assert_neq(exec_return, 99);
> +	}
> +
> +	igt_subtest("gputop_pmu_sampling") {
> +		int exec_return, init_err, headers, rows;
> +		struct gputop_run run;
> +
> +		igt_require(access("gputop", X_OK) == 0);
> +		igt_require_f(geteuid() == 0,
> +			      "PMU sampling requires root / CAP_PERFMON\n");
> +		igt_require_f(have_gputop_pmu_device(),
> +			      "no i915/xe device\n");
> +
> +		exec_return = run_gputop(&run, "-n 2");
> +		init_err = count_lines(run.err, is_pmu_init_error);
> +		headers = count_lines(run.out, is_engines_header);
> +		rows = count_lines(run.out, is_engine_row);
> +
> +		gputop_run_cleanup(&run);
> +
> +		igt_assert_eq(exec_return, IGT_EXIT_SUCCESS);
> +		igt_skip_on_f(init_err, "PMU not accessible\n");
> +
> +		/* One engines table per iteration and device */
> +		igt_assert_f(headers >= 2,
> +			     "expected an engines table per iteration, got %d\n",
> +			     headers);
> +		igt_assert_f(rows >= headers,
> +			     "engine rows missing from gputop output\n");
> +	}
>  }
> -- 
> 2.56.1
> 

-- 
Best Regards,
Krzysztof
